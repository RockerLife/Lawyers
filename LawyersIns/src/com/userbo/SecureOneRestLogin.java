package com.userbo;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

import org.json.JSONObject;

final class SecureOneRestLogin {
    private SecureOneRestLogin() { }

    static JSONObject authenticate(String endpoint, String loginId, String password) throws Exception {
        JSONObject response = post(endpoint, "strAlsId", loginId, "strPwd", password);
        return response == null ? null : parseSuccess(response.toString());
    }

    static JSONObject lookup(String endpoint, String resource, String... fields) throws Exception {
        return post(new URL(new URL(endpoint), "../lookup/" + resource).toString(), fields);
    }

    static JSONObject write(String endpoint, String resource, String... fields) throws Exception {
        return post(new URL(new URL(endpoint), "../write/" + resource).toString(), fields);
    }

    private static JSONObject post(String endpoint, String... fields) throws Exception {
        String key = System.getenv("SECUREONE_REST_API_KEY");
        if (key == null || key.isEmpty()) throw new IllegalStateException("SECUREONE_REST_API_KEY is missing");
        if (fields.length % 2 != 0) throw new IllegalArgumentException("Form fields must be name/value pairs");
        URL requestUrl = new URL(endpoint);
        if (!"https".equalsIgnoreCase(requestUrl.getProtocol()))
            throw new IllegalArgumentException("SecureOne REST endpoint must use HTTPS");
        HttpURLConnection connection = (HttpURLConnection) requestUrl.openConnection();
        connection.setRequestMethod("POST");
        connection.setInstanceFollowRedirects(false);
        connection.setConnectTimeout(5000);
        connection.setReadTimeout(endpoint.endsWith("/write/password/reset") ? 60000 : 10000);
        connection.setRequestProperty("X-API-Key", key);
        connection.setRequestProperty("Content-Type", "application/x-www-form-urlencoded; charset=UTF-8");
        connection.setDoOutput(true);
        StringBuilder form = new StringBuilder();
        for (int i = 0; i < fields.length; i += 2) {
            if (i != 0) form.append('&');
            form.append(URLEncoder.encode(fields[i], "UTF-8")).append('=')
                    .append(URLEncoder.encode(fields[i + 1], "UTF-8"));
        }
        try {
            try (OutputStream output = connection.getOutputStream()) { output.write(form.toString().getBytes(StandardCharsets.UTF_8)); }
            int status = connection.getResponseCode();
            if (status == 401 || status == 404) return null;
            if (status != 200) throw new IOException("SecureOne REST returned HTTP " + status);
            try (InputStream input = connection.getInputStream();
                 BufferedReader reader = new BufferedReader(new InputStreamReader(input, StandardCharsets.UTF_8))) {
                StringBuilder body = new StringBuilder();
                char[] buffer = new char[4096];
                int count;
                while ((count = reader.read(buffer)) != -1) {
                    if (body.length() + count > 1048576) throw new IOException("SecureOne REST response is too large");
                    body.append(buffer, 0, count);
                }
                JSONObject response = new JSONObject(body.toString());
                if (!"true".equals(response.getString("result"))) throw new IOException("Invalid SecureOne REST response");
                return response;
            }
        } finally { connection.disconnect(); }
    }

    static JSONObject parseSuccess(String body) throws IOException {
        try {
            JSONObject response = new JSONObject(body);
            if (!"true".equals(response.getString("result")) || response.isNull("user"))
                throw new IOException("Invalid SecureOne REST success response");
            response.getJSONObject("user").getString("fst_nme");
            response.getJSONObject("user").getString("lst_nme");
            return response;
        } catch (org.json.JSONException invalid) {
            throw new IOException("Invalid SecureOne REST success response", invalid);
        }
    }
}
