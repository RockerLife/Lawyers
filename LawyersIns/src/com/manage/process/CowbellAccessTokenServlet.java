package com.manage.process;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.Iterator;
import java.util.Timer;
import java.util.TimerTask;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.ws.rs.core.MediaType;

import org.apache.commons.httpclient.HttpClient;
import org.apache.commons.httpclient.methods.PostMethod;
import org.json.JSONObject;

import com.util.InetLogger;
import com.util.SystemProperties;

/**
 * Servlet implementation class CowbellServlet
 */
public class CowbellAccessTokenServlet extends HttpServlet {
	private static final InetLogger logger = InetLogger.getInetLogger(CowbellAccessTokenServlet.class);
	private static final long serialVersionUID = 1L;
	private CowbellTimer cowbellTimer;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public CowbellAccessTokenServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		processRequest(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		processRequest(request, response);
	}

	protected void processRequest(HttpServletRequest request, HttpServletResponse response) {
		generateCowbellCode(request, response);
	}
	
	public void generateCowbellCode(HttpServletRequest request, HttpServletResponse response){
		
//		GetMethod get = null;
//		try{
//			boolean erorr = generateCowbellAccessToken();
//			PrintWriter pwr = response.getWriter();
//			if(erorr){
//				pwr.print("Token is invalid.");
//			} else {
//				pwr.print("Access Token Created Successfully.");
//			}
//			
//		} catch (Exception e) {
//			e.printStackTrace();
//		}
	}

	@SuppressWarnings("unchecked")
	public boolean generateCowbellAccessToken() {
    	PostMethod post = null;
    	try{

    		String refreshToken = "";
    		boolean erorr = false;
	    	String webserviceurl = SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.webserviceurl");
			String accessTokenURL = SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.suburl.accesstokenurl");
			String client_id = SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.clientId");
			String client_secret = SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.clientsecret");
			String refreshtime = SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.refreshtime");
			
			JSONObject authRequest = new JSONObject();
			authRequest.put("clientId", client_id);
			authRequest.put("secret", client_secret);
			String userAgentKey = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.181 Safari/537.36";
			
			//----------------------------Fetch Cowbell Data ----------------------
			
			post = new PostMethod(webserviceurl+accessTokenURL);
		    post.setRequestHeader("content-type", MediaType.APPLICATION_JSON);
		    post.setRequestHeader("accept", MediaType.APPLICATION_JSON);
		    post.setRequestHeader("User-Agent", userAgentKey);
		    post.setRequestBody(authRequest.toString());
			
			HttpClient httpclient = new HttpClient();
			int result = httpclient.executeMethod(post);
			
			System.out.println(result);
			System.out.println("status     " + post.getResponseBodyAsString());
			
			JSONObject captureCowbellAccessToken = new JSONObject(post.getResponseBodyAsString());
			Iterator<String> captureKeys = captureCowbellAccessToken.keys();
			ServletContext context=getServletContext();
			while (captureKeys.hasNext()) {
				String captureKey = (String)captureKeys.next();
		        String captureKeyValue = captureCowbellAccessToken.getString(captureKey);
		        
		        if("accessToken".equals(captureKey)){
		        	context.setAttribute("CowbellAccessToken", captureKeyValue);
		        } else if("refreshToken".equals(captureKey)){
		        	refreshToken =  captureKeyValue;
		        } else if("error".equals(captureKey)){
		        	erorr = true;
		        }
			}
			if(!"".equals(refreshToken)){
				startCowbellTimer(refreshToken, Long.parseLong(refreshtime)*60000L);
			}
			
			return erorr;
    	} catch(Exception e){
    		e.printStackTrace();
    	} finally {
    		if(post != null)
				post.releaseConnection();
		}
    	return true;
	}

	private synchronized void startCowbellTimer(String refreshToken, long refreshIntervalMs){
		if(cowbellTimer != null)
			cowbellTimer.cancel();
		cowbellTimer = new CowbellTimer();
		cowbellTimer.setRefreshToken(refreshToken);
		cowbellTimer.setContext(getServletContext());
		cowbellTimer.createCowbellTimer(refreshIntervalMs);
	}

	@Override
	public synchronized void destroy(){
		if(cowbellTimer != null){
			cowbellTimer.cancel();
			cowbellTimer = null;
		}
		super.destroy();
	}
	
}

class CowbellTimer {
	private static final InetLogger logger = InetLogger.getInetLogger(CowbellTimer.class);
	private Timer timer;
    String refreshToken = "";
    ServletContext context = null;

	public String getRefreshToken() {
		return refreshToken;
	}

	public void setRefreshToken(String refreshToken) {
		this.refreshToken = refreshToken;
	}
	
    public ServletContext getContext() {
		return context;
	}

	public void setContext(ServletContext context) {
		this.context = context;
	}

	public void createCowbellTimer(long refreshIntervalMs) {
		if(refreshIntervalMs <= 0)
			throw new IllegalArgumentException("Cowbell refresh interval must be greater than zero.");
		cancel();
		timer = new Timer("CowbellAccessTokenRefresh", true);
		timer.scheduleAtFixedRate(new RemindTask(), refreshIntervalMs, refreshIntervalMs);
    }

	public void cancel(){
		if(timer != null){
			timer.cancel();
			timer.purge();
			timer = null;
		}
	}

	boolean isRunning(){
		return timer != null;
	}

    class RemindTask extends TimerTask {
        public void run() {
            System.out.println("Time's up!");
            generateCowbellRefreshAccessToken();
            //timer.cancel(); //Terminate the timer thread
        }
    }
	
	@SuppressWarnings("unchecked")
	public void generateCowbellRefreshAccessToken() {
		PostMethod post = null;
    	try{
	    	String webserviceurl = SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.webserviceurl");
			String accessTokenURL = SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.suburl.accesstokenurl");
			String client_id = SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.clientId");
			String client_secret = SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.clientsecret");
			
			JSONObject authRequest = new JSONObject();
			authRequest.put("clientId", client_id);
			authRequest.put("secret", client_secret);
			String userAgentKey = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.181 Safari/537.36";
			
			//----------------------------Fetch Cowbell Data ----------------------
			
			post = new PostMethod(webserviceurl+accessTokenURL);
		    post.setRequestHeader("content-type", MediaType.APPLICATION_JSON);
		    post.setRequestHeader("accept", MediaType.APPLICATION_JSON);
		    post.setRequestHeader("User-Agent", userAgentKey);
		    post.setRequestBody(authRequest.toString());
			
			HttpClient httpclient = new HttpClient();
			int result = httpclient.executeMethod(post);
			
			System.out.println(result);
//			System.out.println("status     " + post.getResponseBodyAsString());
			
			JSONObject captureCowbellAccessToken = new JSONObject(post.getResponseBodyAsString());
			Iterator<String> captureKeys = captureCowbellAccessToken.keys();
			while (captureKeys.hasNext()) {
				String captureKey = (String)captureKeys.next();
		        String captureKeyValue = captureCowbellAccessToken.getString(captureKey);
		        
		        if("accessToken".equals(captureKey)){
		        	getContext().setAttribute("CowbellAccessToken", captureKeyValue);
		        } else if("refreshToken".equals(captureKey)){
		        	refreshToken =  captureKeyValue;
//		        } else if("error".equals(captureKey)){
//		        	erorr = true;
		        }
			}
    	} catch(Exception e){
    		e.printStackTrace();
    	} finally {
    		if(post != null)
				post.releaseConnection();
		}
	}
}
