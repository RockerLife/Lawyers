package com.userbo;

public final class SecureOneRestLoginCheck {
    public static void main(String[] args) throws Exception {
        String body = "{\"result\":\"true\",\"user\":{\"fst_nme\":\"Test\",\"lst_nme\":\"User\"},\"primaryRoleName\":\"AccountRep\"}";
        if (!"AccountRep".equals(SecureOneRestLogin.parseSuccess(body).getString("primaryRoleName")))
            throw new AssertionError("Primary role missing");
        try {
            SecureOneRestLogin.parseSuccess("{\"result\":\"false\",\"user\":null}");
            throw new AssertionError("Rejected login accepted");
        } catch (java.io.IOException expected) { }
    }
}
