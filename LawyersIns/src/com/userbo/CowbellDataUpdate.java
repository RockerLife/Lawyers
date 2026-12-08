package com.userbo;

import java.io.FileOutputStream;
import java.io.IOException;
import java.net.URI;
import java.net.URL;
import java.nio.channels.Channels;
import java.nio.channels.ReadableByteChannel;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.ws.rs.core.MediaType;

import org.apache.commons.httpclient.HttpClient;
import org.apache.commons.httpclient.methods.GetMethod;
import org.apache.commons.httpclient.methods.PostMethod;
import org.json.JSONArray;
import org.json.JSONObject;

import com.mail.MailSender;
import com.ormapping.ibatis.SqlResources;
import com.util.Context;
import com.util.IContext;
import com.util.InetLogger;
import com.util.SystemProperties;

public class CowbellDataUpdate {
	
	private static InetLogger logger = InetLogger.getInetLogger(CowbellDataUpdate.class);
	
	public static void main(String[] args) {
		try {
			Context ctx = new Context();
			getCowbellQuoteData(ctx);
		}catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}
	}
	
	public static String generateCowbellAccessToken(String policyKey) {
		String accessToken = "";
    	try{

    		String userAgentKey = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.181 Safari/537.36";
	    	String webServiceURL = SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.webserviceurl");
			String accessTokenURL = SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.suburl.accesstokenurl");
			String client_id = SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.clientId");
			String client_secret = SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.clientsecret");
			
			JSONObject authRequest = new JSONObject();
			authRequest.put("clientId", client_id);
			authRequest.put("secret", client_secret);
			
			//----------------------------Fetch Cowbell Data ----------------------
			
			String result = postAuthorizeTransaction(authRequest, webServiceURL,  accessTokenURL, userAgentKey, "");
			
			logger.debug("Cowbell AccessToken Data for Policy " + policyKey + " has been called. Response... " + result);
			
			if(result.startsWith("#Sucesss#")) {
				result = result.replace("#Sucesss#", "");
				JSONObject captureCowbellAccessToken = new JSONObject(result);
				accessToken = captureCowbellAccessToken.getString("accessToken");
			}
    	} catch(Exception e){
    		e.printStackTrace();
		}
    	return accessToken;
	}
	
	@SuppressWarnings({ "unchecked", "rawtypes" })
	public static void getCowbellQuoteData(Context ctx){
		Context newCtx = null;
		try {
			logger.debug("Starting getCowbellQuoteData.....");
			
			newCtx = new Context();

			newCtx.setProject(ctx.getProject());
			newCtx.putAll(ctx);
			newCtx.put("MarketableProductKey", 2);

			List policyAddressList = (List)SqlResources.getSqlMapProcessor(newCtx).select("SqlStmts.UserStatementManualBoQueriesgetInsuredCowbellData", newCtx);
			Map policyAddressData = (Map)policyAddressList.get(0);
			
			HashMap insertData = new HashMap();
			insertData.putAll(policyAddressData);
			String policyKey = ""+newCtx.get("PolicyKey");

			String authtoken = "Bearer " + generateCowbellAccessToken(policyKey);//If you don't have a authtoken please refer this wiki https://zohocrmapi.wiki.zoho.com/using-authtoken.html

			int insuredNameLength = SystemProperties.getInstance().getInt("appl.LawyersIns.cowbell.insuredNameLength");
			int insuredAddress1Length = SystemProperties.getInstance().getInt("appl.LawyersIns.cowbell.insuredAddress1Length");
			int insuredAddress2Length = SystemProperties.getInstance().getInt("appl.LawyersIns.cowbell.insuredAddress2Length");
			int insuredCityLength = SystemProperties.getInstance().getInt("appl.LawyersIns.cowbell.insuredCityLength");
			int insuredCountyLength = SystemProperties.getInstance().getInt("appl.LawyersIns.cowbell.insuredCountyLength");
			
			String insuredName = insertData.get("AccountName").toString();
			if(insuredName.length() > insuredNameLength){
				insuredName = insuredName.substring(0, insuredName.substring(0,insuredNameLength).lastIndexOf(" "));
			}
			insertData.put("AccountName", insuredName);
			
			String insuredAddress1 = (insertData.get("Street") == null || insertData.get("Street").toString().isEmpty()) ? insertData.get("Address1").toString() : insertData.get("Street").toString();
			if(insuredAddress1.length() > insuredAddress1Length){
				insuredAddress1 = insuredAddress1.substring(0, insuredAddress1.substring(0,insuredAddress1Length).lastIndexOf(" "));
			}
			insertData.put("Address1", insuredAddress1);
			
			String insuredAddress2 = (insertData.get("Address2") == null || insertData.get("Address2").toString().isEmpty()) ? "" : insertData.get("Address2").toString();
			if(insuredAddress2.length() > insuredAddress2Length){
				insuredAddress2 = insuredAddress2.substring(0, insuredAddress2.substring(0,insuredAddress2Length).lastIndexOf(" "));
			}
			insertData.put("Address2", insuredAddress2);
			
			String insuredCity = (insertData.get("City") == null || insertData.get("City").toString().isEmpty()) ? "" : insertData.get("City").toString();
			if(insuredCity.length() > insuredCityLength){
				insuredCity = insuredCity.substring(0, insuredCity.substring(0,insuredCityLength).lastIndexOf(" "));
			}
			insertData.put("City", insuredCity);
			
			String insuredCounty = (insertData.get("CountyDesc") == null || insertData.get("CountyDesc").toString().isEmpty()) ? "" : insertData.get("CountyDesc").toString();
			if(insuredCounty.length() > insuredCountyLength){
				insuredCounty = insuredCounty.substring(0, insuredCounty.substring(0,insuredCountyLength).lastIndexOf(" "));
			}
			insertData.put("County", insuredCounty);
			
			String insuredContactPerson = (insertData.get("ContactPerson") == null || insertData.get("ContactPerson").toString().isEmpty()) ? "" : insertData.get("ContactPerson").toString();
			if(!insuredContactPerson.isEmpty() && insuredContactPerson.contains(" ")){
				insertData.put("ContactPersonFirst", insuredContactPerson.substring(0, insuredContactPerson.indexOf(" ")));
				insertData.put("ContactPersonLast", insuredContactPerson.substring(insuredContactPerson.indexOf(" ") + 1, insuredContactPerson.length()));
			} else {
				insertData.put("ContactPersonFirst", insuredContactPerson);
				insertData.put("ContactPersonLast", insuredContactPerson);
			}
			
			String policyEffectiveDate = insertData.get("PolicyEffectiveDate").toString();
			policyEffectiveDate = policyEffectiveDate.substring(0,10);
			insertData.put("PolicyEffectiveDate", policyEffectiveDate);
			
			try {
				Calendar calendarG = Calendar.getInstance();
				SimpleDateFormat sdfYYYYMMDD = new SimpleDateFormat("yyyy-MM-dd");
				SimpleDateFormat sdfMMDDYYY = new SimpleDateFormat("MM/dd/yyyy");
				
				Calendar calendarPEff = Calendar.getInstance();
				Date datePEff = sdfYYYYMMDD.parse(policyEffectiveDate);
				calendarPEff.setTime(datePEff);

				Date dateG = sdfMMDDYYY.parse(insertData.get("PolicyExpirationDate").toString());
			    calendarG.setTime(dateG);
				insertData.put("PolicyExpirationDate", sdfYYYYMMDD.format(calendarG.getTime()));
				
			} catch(Exception e) {
				e.printStackTrace();
			}

			insertData.put("OldAccountId", (insertData.get("oldAccountId") == null ? "" : insertData.get("oldAccountId").toString()));
			insertData.put("AccountEmail", insertData.get("AccountEmail").toString());
			insertData.put("Website", (insertData.get("Website") == null ? "" : insertData.get("Website").toString()));
			insertData.put("secondaryEmail", (insertData.get("secondaryEmail") == null ? "" : insertData.get("secondaryEmail").toString()));
			insertData.put("otherPhone", (insertData.get("otherPhone") == null ? "" : insertData.get("otherPhone").toString().replaceAll("\\D+","")));
			insertData.put("Zip", insertData.get("Zip").toString().replaceAll("\\D+",""));
			insertData.put("BusinessIncomeCoverage", insertData.get("BusinessIncomeCoverage").toString().replaceAll("\\D+",""));
			insertData.put("NoOfEmployeesAll", (Integer)insertData.get("NoOfEmployeesAll") + (Integer)insertData.get("TotalNumOfNonAttorneyStaff"));
			
//Premium TAX start

			String invoicedPremium = insertData.get("InvoicedPremium").toString();
			invoicedPremium = invoicedPremium.substring(0, invoicedPremium.indexOf("."));
			
			if(insertData.get("PolicyStatusDesc") != null && !"".equals(insertData.get("PolicyStatusDesc")) && "New".equals(insertData.get("PolicyStatusDesc"))){
				insertData.put("PolicyStatusCode", "NEW");
			} else if(insertData.get("PolicyStatusDesc") != null && !"".equals(insertData.get("PolicyStatusDesc")) && "Renew".equals(insertData.get("PolicyStatusDesc"))){
				insertData.put("PolicyStatusCode", "REN");
			}
			
//SubProducer Start
			if(insertData.get("ProducerCode") != null && !"".equals(insertData.get("ProducerCode")) && !"Y".equals(insertData.get("IsDriect"))){
				if(insertData.get("PolicyStatusDesc") != null && !"".equals(insertData.get("PolicyStatusDesc")) && "Renew".equals(insertData.get("PolicyStatusDesc"))){
					insertData.put("SubProducerCommission", Float.parseFloat(insertData.get("RenewalCommission").toString()));
				} else {
					insertData.put("SubProducerCommission", Float.parseFloat(insertData.get("NewCommission").toString()));
				}
				insertData.put("ProducerCode_McGowan", (insertData.get("ProducerCode_McGowan") == null || insertData.get("ProducerCode_McGowan").toString().isEmpty()) ? "Test" : insertData.get("ProducerCode_McGowan").toString());
				insertData.put("BillToEntityType", "Broker");
				insertData.put("BillingMode", "AgencyBilled");
				insertData.put("BillingModeValue", 0);
			} else {
				insertData.put("BillToEntityType", "Client");
				insertData.put("BillingMode", "DirectBilled");
				insertData.put("BillingModeValue", 1);
			}
//SubProducer end
			
			
			String webServiceURL = SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.webserviceurl");
			String userAgentKey = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.181 Safari/537.36";
			
///Register Account
//			String result = "";
//			String subURL = "";
//			String cowbellType = "";
//			String cowbellData = "";
//			String cowbellAccountId = "";
//			String cowbellComment = "";
//			JSONObject messageBodyJsonObject = null;
//			JSONObject jsonResult = null;
			
			String cowbellType = "Request Quote";
			
			logger.debug("Insured " + cowbellType + " Data is going to set in request");
			
			JSONObject messageBodyJsonObject = new JSONObject();
			String subURL = new CowbellDataUpdate().setRequestQuoteData(messageBodyJsonObject, insertData, policyAddressList);

			logger.debug("Cowbell Insert " + cowbellType + " Data for Policy " + policyKey + " is going to call. Request.. " + messageBodyJsonObject);
			
			String cowbellData = messageBodyJsonObject.toString();
			String result = postAuthorizeTransaction(messageBodyJsonObject, webServiceURL,  subURL, userAgentKey, authtoken);
			
			logger.debug("Cowbell Insert " + cowbellType + " Data for Policy " + policyKey + " has been called. Response... " + result);
			
			if(result.startsWith("#Sucesss#")) {
				deleteCowbellLogs(newCtx);
				result = result.replace("#Sucesss#", "");
				JSONObject jsonResult = new JSONObject(result);
				String cowbellAccountId = jsonResult.getString("accountId");
				JSONArray cowbellSubmissions = jsonResult.getJSONArray("submissions");
				JSONObject cowbellQuotesResult = cowbellSubmissions.getJSONObject(0);
				JSONArray cowbellQuotesSubmissions = cowbellQuotesResult.getJSONArray("quotes");

				if(cowbellQuotesSubmissions.length() > 0){	
	        		for(int i=0; i<cowbellQuotesSubmissions.length(); i++){
	        			JSONObject cowbellQuote = cowbellQuotesSubmissions.getJSONObject(i);
	        			String cowbellQuoteId = cowbellQuote.getString("quoteId");
	        			String cowbellComment = "";
	        			if (cowbellQuote.has("messages")) {
	        				cowbellComment = cowbellQuote.getString("messages");
	        			}
	        			float cowbellTotalPremium = cowbellQuote.getLong("totalPremium");
	        			setSucesssLogsData(newCtx, cowbellType, cowbellData, cowbellAccountId, cowbellQuoteId, cowbellTotalPremium, cowbellComment);
	        		}
//	                ctx.put("CowbellQuoteResult", "Sucesss");
	                ctx.put("CowbellAccessToken", authtoken);
				}
			} else {
				result = result.replace("#Failed#", "");
				setErrorLogsData(result, policyKey, newCtx, cowbellType, cowbellData);
			}
		}catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}
	}

	@SuppressWarnings({ "unchecked", "rawtypes" })
	public static void getCowbellQuotePDF(Context ctx){
		Context newCtx = null;
		try {
			logger.debug("Starting getCowbellQuotePDF.....");
			
			newCtx = new Context();

			newCtx.setProject(ctx.getProject());
			newCtx.putAll(ctx);
			newCtx.put("MarketableProductKey", 2);
			newCtx.put("CowbellQuoteResult", "Sucesss");

			List cowbellQuoteDataList = (List)SqlResources.getSqlMapProcessor(newCtx).select("SqlStmts.UserStatementManualBoQueriesgetCowbellQuoteData", newCtx);
			
			if(!cowbellQuoteDataList.isEmpty() && cowbellQuoteDataList.size() > 0) {
				
				Map cowbellQuoteDataData = (Map)cowbellQuoteDataList.get(0);
				
				HashMap insertData = new HashMap();
				insertData.putAll(cowbellQuoteDataData);
				String policyKey = ""+newCtx.get("PolicyKey");
				
				String authtoken = (newCtx.get("CowbellAccessToken") == null || "".equals(newCtx.get("CowbellAccessToken").toString())) ? "Bearer " + generateCowbellAccessToken(policyKey) : newCtx.get("CowbellAccessToken").toString();     //If you don't have a authtoken please refer this wiki https://zohocrmapi.wiki.zoho.com/using-authtoken.html
			
				String webServiceURL = SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.webserviceurl");
				String userAgentKey = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.181 Safari/537.36";
				String quoteNumber = ""+newCtx.get("QuoteNumber");
				
				String cowbellType = "Download Quote";
				
				String cowbellData = insertData.get("CowbellData").toString();
	//			insertData.put("CowbellAccountId", cowbellAccountId);
	//			insertData.put("CowbellQuoteId", cowbellQuoteId);
				
				logger.debug("Cowbell " + cowbellType + " Data is going to set in request");
				
				String subURL = new CowbellDataUpdate().downloadQuoteData(insertData);
				
				logger.debug("Cowbell " + cowbellType + " Data for Policy " + policyKey + " is going to call.");
		//		
				String result = getAuthorizeTransaction( webServiceURL,  subURL, userAgentKey, authtoken);
				
				logger.debug("Cowbell " + cowbellType + " Data for Policy " + policyKey + " has been called. Response... " + result);
				
				if(result.startsWith("#Sucesss#")) {
					result = result.replace("#Sucesss#", "");
					result = result.substring(1, result.length()-1);
					String cowbellPDFPath = SystemProperties.getInstance().getString("appl.home.dir") + "data/CowbellQuoteLetter_" + quoteNumber + ".pdf";
					try {
			            // Convert string to URI, then to URL
			            URL url = URI.create(result).toURL();
			            
			            // Open a channel to read the data from the URL
			            try (ReadableByteChannel rbc = Channels.newChannel(url.openStream());
			                 FileOutputStream fos = new FileOutputStream(cowbellPDFPath)) {
			                
			                // Transfer bytes from the web channel to the local file channel
			                fos.getChannel().transferFrom(rbc, 0, Long.MAX_VALUE);
			                System.out.println("PDF downloaded successfully!");
			                ctx.put("CowbellQuoteLetter_" + quoteNumber, cowbellPDFPath);
			            }
			        } catch (IOException e) {
			            System.err.println("Error downloading the PDF: " + e.getMessage());
			        }
				} else {
					result = result.replace("#Failed#", "");
					setErrorLogsData(result, policyKey, newCtx, cowbellType, cowbellData);
				}
			}
		}catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}
	}
	
	@SuppressWarnings("rawtypes")
	public String setRequestQuoteData(JSONObject messageBodyJsonObject, HashMap insertData, List policyAddressList) throws Exception {
		
		messageBodyJsonObject.put("productKey", SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.defaultvalue.productKey"));//Default Value
		
		JSONObject agencyJsonObject = new JSONObject();
		agencyJsonObject.put("id", SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.defaultvalue.agencyId"));//Default Value
		agencyJsonObject.put("agentEmail", SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.defaultvalue.agentEmail"));//Default Value

		messageBodyJsonObject.put("agency", agencyJsonObject);
		
		JSONObject firmographicsJsonObject = new JSONObject();
		firmographicsJsonObject.put("name", insertData.get("AccountName"));// + "_DA_PRO"
		firmographicsJsonObject.put("description", SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.defaultvalue.description"));//Default Value
		firmographicsJsonObject.put("noOfEmployeesAll", insertData.get("NoOfEmployeesAll"));
		firmographicsJsonObject.put("yearEstablished", insertData.get("YearOfFirmEstablished"));
		firmographicsJsonObject.put("ownershipType", SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.defaultvalue.ownershipType"));//Default Value
		firmographicsJsonObject.put("entityType", SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.defaultvalue.entityType"));//Default Value
		firmographicsJsonObject.put("classificationCode", SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.defaultvalue.naicsCode"));//Default Value
		
		JSONObject physicalAddressJsonObject = new JSONObject();
		physicalAddressJsonObject.put("addressLine1", insertData.get("Address1"));
		physicalAddressJsonObject.put("city", insertData.get("City"));
		physicalAddressJsonObject.put("state", insertData.get("StateCode"));
		physicalAddressJsonObject.put("zipCode", insertData.get("Zip"));
		physicalAddressJsonObject.put("country", SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.defaultvalue.country"));//Default Value
		
		firmographicsJsonObject.put("physicalAddress", physicalAddressJsonObject);
		
		JSONObject policyContactJsonObject = new JSONObject();
		policyContactJsonObject.put("firstName", insertData.get("ContactPersonFirst"));
		policyContactJsonObject.put("lastName", insertData.get("ContactPersonLast"));
		policyContactJsonObject.put("emailAddress", insertData.get("AccountEmail"));
		policyContactJsonObject.put("phoneNumber", insertData.get("WorkPhone"));

		firmographicsJsonObject.put("policyContact", policyContactJsonObject);
		
		firmographicsJsonObject.put("phoneNumber", insertData.get("WorkPhone"));
		firmographicsJsonObject.put("domesticRevenue", Integer.parseInt(insertData.get("BusinessIncomeCoverage").toString()));
		firmographicsJsonObject.put("foreignRevenue", 0);
		
		messageBodyJsonObject.put("firmographics", firmographicsJsonObject);
		
		JSONObject applicationDetailsJsonObject = new JSONObject();
		applicationDetailsJsonObject.put("training", SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.defaultvalue.training"));//Default Value
		applicationDetailsJsonObject.put("mfaEmail", SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.defaultvalue.mfaEmail"));//Default Value
		applicationDetailsJsonObject.put("mfaRemoteAccess", SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.defaultvalue.mfaRemoteAccess"));//Default Value
		applicationDetailsJsonObject.put("backupFrequency", SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.defaultvalue.backupFrequency"));//Default Value
		applicationDetailsJsonObject.put("patchingFrequency", SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.defaultvalue.patchingFrequency"));//Default Value
		applicationDetailsJsonObject.put("isAuthenticatingFundTransferRequestsAnswer", SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.defaultvalue.isAuthenticatingFundTransferRequestsAnswer"));//Default Value
		applicationDetailsJsonObject.put("pastCyberIncident", SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.defaultvalue.pastCyberIncident"));//Default Value
		
		JSONObject isSubsidiaryOrFranchiseJsonObject = new JSONObject();
		isSubsidiaryOrFranchiseJsonObject.put("isFranchise", SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.defaultvalue.isFranchise"));//Default Value
		isSubsidiaryOrFranchiseJsonObject.put("franchiseSystemConnectivity", SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.defaultvalue.franchiseSystemConnectivity"));//Default Value

		applicationDetailsJsonObject.put("isSubsidiaryOrFranchise", isSubsidiaryOrFranchiseJsonObject);
		
		JSONObject recentOrPendingMergerJsonObject = new JSONObject();
		recentOrPendingMergerJsonObject.put("changeInScope", SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.defaultvalue.changeInScope"));//Default Value
		recentOrPendingMergerJsonObject.put("changeInScopeDetail", SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.defaultvalue.changeInScopeDetail"));//Default Value

		applicationDetailsJsonObject.put("recentOrPendingMerger", recentOrPendingMergerJsonObject);

//		applicationDetailsJsonObject.put("numberOfPersonalIdentifiableRecords", SystemProperties.getInstance().getInt("appl.LawyersIns.cowbell.defaultvalue.numberOfPersonalIdentifiableRecords"));//Default Value
		applicationDetailsJsonObject.put("primaryDomain", insertData.get("Website"));
		applicationDetailsJsonObject.put("url", insertData.get("Website"));
		
		JSONArray secondaryDomainsJsonArray = new JSONArray();
		secondaryDomainsJsonArray.put(insertData.get("Website"));
		
		applicationDetailsJsonObject.put("secondaryDomains", secondaryDomainsJsonArray);
		
		JSONObject securityContactJsonObject = new JSONObject();
		securityContactJsonObject.put("company", insertData.get("AccountName"));
		securityContactJsonObject.put("firstName", insertData.get("ContactPersonFirst"));
		securityContactJsonObject.put("lastName", insertData.get("ContactPersonLast"));
		securityContactJsonObject.put("email", insertData.get("secondaryEmail"));
		securityContactJsonObject.put("phoneNumber", insertData.get("otherPhone"));
		securityContactJsonObject.put("title", "");//Default Value

		applicationDetailsJsonObject.put("securityContact", securityContactJsonObject);
		
		messageBodyJsonObject.put("applicationDetails", applicationDetailsJsonObject);
		
		JSONArray quotesJsonArray = new JSONArray();
		
		for(int count = 0 ; count < policyAddressList.size(); count++) {
			
			HashMap quoteData = (HashMap)policyAddressList.get(count);

			JSONObject quoteJsonObject = new JSONObject();
			quoteJsonObject.put("effectiveDate", insertData.get("PolicyEffectiveDate"));
			
			JSONObject globalsJsonObject = new JSONObject();
			globalsJsonObject.put("deductible",1000);
//			globalsJsonObject.put("deductible",Integer.parseInt(quoteData.get("OccuranceDeductible").toString().replaceAll("\\D+","")));
			globalsJsonObject.put("limit", Integer.parseInt(quoteData.get("OccuranceLimit").toString().replaceAll("\\D+","")));
			
			quoteJsonObject.put("globals", globalsJsonObject);
			
			quotesJsonArray.put(quoteJsonObject);
		}
		
		messageBodyJsonObject.put("quotes", quotesJsonArray);
		
		return SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.suburl.requestquoteurl");
	}
	
	@SuppressWarnings("rawtypes")
	public String downloadQuoteData(HashMap insertData) throws Exception {
		
		return SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.suburl.downloadquoteurl").replaceAll("#accountId#", insertData.get("CowbellAccountId").toString()).replaceAll("#quoteId#", insertData.get("CowbellQuoteId").toString());
	}
	
	@SuppressWarnings("deprecation")
	public static String postAuthorizeTransaction(JSONObject authRequest, String webServiceURL,  String subURL, String userAgentKey, String authtoken) {
		PostMethod post = null; // Execute http request
		try {
    	
			post = new PostMethod(webServiceURL + subURL);
			post.setRequestHeader("Content-Type", MediaType.APPLICATION_JSON);
		    post.setRequestHeader("Accept", MediaType.APPLICATION_JSON);
		    post.setRequestHeader("User-Agent", userAgentKey);
		    
		    if(!"".equals(authtoken))
		    	post.setRequestHeader("Authorization", authtoken);
		    
		    post.setRequestBody(authRequest.toString());

		    HttpClient httpclient = new HttpClient();
		    int result = httpclient.executeMethod(post);
		    
    		//System.out.print(result);
    		//System.out.print(post.getResponseBodyAsString());
		    
    		if (result == 201 || result == 200) {
		    	return "#Sucesss#" + post.getResponseBodyAsString();
			} else {
		    	return "#Failed#" + post.getResponseBodyAsString();
			}
		    
		} catch (Exception e) {
		    e.printStackTrace();
		} finally {
		    post.releaseConnection();
		}
		return null;
	}
	
	public static String getAuthorizeTransaction(String webServiceURL,  String subURL, String userAgentKey, String authtoken) {
		GetMethod get = null; // Execute http request
		try {
    	
			get = new GetMethod(webServiceURL + subURL);
		    get.setRequestHeader("User-Agent", userAgentKey);
		    
		    if(!"".equals(authtoken))
		    	get.setRequestHeader("Authorization", authtoken);

		    HttpClient httpclient = new HttpClient();

		    int result = httpclient.executeMethod(get);
		    
//    		System.out.print(result);
//    		System.out.print(get.getResponseBodyAsString());
		    
    		if (result == 201 || result == 200) {
		    	return "#Sucesss#" + get.getResponseBodyAsString();
			} else {
		    	return "#Failed#" + get.getResponseBodyAsString();
			}
		    
		} catch (Exception e) {
		    e.printStackTrace();
		} finally {
		    get.releaseConnection();
		}
		return null;
	}
	
//	@SuppressWarnings("deprecation")
//	public static String putAuthorizeTransaction(JSONObject authRequest, String webServiceURL,  String subURL, String userAgentKey, String authtoken) {
//		PutMethod put = null; // Execute http request
//		try {
//    	
//			put = new PutMethod(webServiceURL + subURL);
//			put.setRequestHeader("Content-Type", MediaType.APPLICATION_JSON);
//		    put.setRequestHeader("Accept", MediaType.APPLICATION_JSON);
//		    put.setRequestHeader("User-Agent", "Mozilla/5.0 (compatible; Java-HttpClient)");
//		    put.setRequestHeader("Authorization", authtoken);
//		    put.setRequestBody(authRequest.toString());
//
//		    HttpClient httpclient = new HttpClient();
//
//		    int result = httpclient.executeMethod(put);
//		    
//    		System.out.print(result);
//    		System.out.print(put.getResponseBodyAsString());
//		    
//    		if (result == 201 || result == 200) {
//		    	return "#Sucesss#" + put.getResponseBodyAsString();
//			} else {
//		    	return "#Failed#" + put.getResponseBodyAsString();
//			}
//		    
//		} catch (Exception e) {
//		    e.printStackTrace();
//		} finally {
//		    put.releaseConnection();
//		}
//		return null;
//	}
	
	@SuppressWarnings("unchecked")
	public static void setSucesssLogsData(IContext newCtx, String cowbellType, String cowbellData, String cowbellAccountId, String cowbellQuoteId, float cowbellTotalPremium, String cowbellComment)  throws Exception {
	    newCtx.put("CreatedBy", (newCtx.get("LastUpdateUserID") == null ? 0 : newCtx.get("LastUpdateUserID")));
		newCtx.put("CowbellType", cowbellType);
		newCtx.put("CowbellData", cowbellData);
		newCtx.put("CowbellAccountId", cowbellAccountId);
		newCtx.put("CowbellQuoteId", cowbellQuoteId);
		newCtx.put("CowbellTotalPremium", cowbellTotalPremium);
		newCtx.put("CowbellStatus", "Sucesss");
		newCtx.put("CowbellComment", cowbellComment);
		newCtx.remove("CreatedDate");
		
		insertCowbellLogs(newCtx);
	}
	
	@SuppressWarnings("unchecked")
	public static void setErrorLogsData(String error, String policyKey, IContext newCtx, String cowbellType, String cowbellData) throws Exception {
//    	String error = "";
//    	if(isValidJSON(result)) {
//	    	JSONObject json = new JSONObject(result);
//			json = json.getJSONObject("errors");
//			error = json.toString();
//    	} else {
//			error = result;
//    	}
    	
	    logger.debug("Cowbell Insert " + cowbellType + " Data for Policy " + policyKey + " has been called. Error Response... " + error);

	    newCtx.put("CreatedBy", (newCtx.get("LastUpdateUserID") == null ? 0 : newCtx.get("LastUpdateUserID")));
		newCtx.put("CowbellType", cowbellType);
		newCtx.put("CowbellData", cowbellData);
		newCtx.put("CowbellAccountId", null);
		newCtx.put("CowbellStatus", "Failed");
		newCtx.put("CowbellComment", error);
		newCtx.remove("CreatedDate");
		
		insertCowbellLogs(newCtx);
		sendCowbellError((Context)newCtx);
	}
	
	public static void insertCowbellLogs(IContext newCtx) throws Exception {
		SqlResources.getSqlMapProcessor(newCtx).insert("CowbellLogs.insert", newCtx);
	}
	
	public static void deleteCowbellLogs(IContext newCtx) throws Exception {
		SqlResources.getSqlMapProcessor(newCtx).delete("SqlStmts.UserStatementManualBoQueriesdeleteInsuredCowbellData", newCtx);
	}
	
	public static void sendCowbellError(Context newCtx) throws Exception {
		String toAddress = SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.error.to.email");
        String ccAddress = SystemProperties.getInstance().getString("appl.LawyersIns.cowbell.error.cc.email");
        
        logger.debug("Cowbell Error Mail is going---- ");
        MailSender mail = new MailSender();
        mail.setToAdd(toAddress);
        mail.setCcAdd(ccAddress);
        mail.setSubject("Cowbell Error");
        mail.setContentType("text/html");
        mail.setBody(generateCowbellErrorBody(newCtx));
        mail.sendMail(newCtx);
        logger.debug("Mail has sent---- ");
	}
	
	private static String generateCowbellErrorBody(Context newCtx) throws Exception {

		String msg = "<table cellpadding=\"5\" cellspacing=\"5\">";

	    msg = msg + "<tr><td colspan=\"2\">Hi" + "<br/><br/></td></tr>";

	    msg = msg + "<tr><td colspan=\"2\">The following error are getting in Cowbell" + "<br/><br/></td></tr>";

	    msg = msg + "<tr><td style=\"width:30%\">Law firm Name </td><td><b>:</b>&nbsp;&nbsp;" + newCtx.get("AccountName") + "</td></tr>";

	    msg = msg + "<tr><td style=\"width:30%\">Quote </td><td><b>:</b>&nbsp;&nbsp;" + newCtx.get("QuoteNumber") + "</td></tr>";

	    msg = msg + "<tr><td style=\"width:30%\">Error </td><td><b>:</b>&nbsp;&nbsp;" + newCtx.get("CowbellComment") + "</td></tr>";

	    msg = msg + "<tr><td style=\"width:30%\">CowbellType </td><td><b>:</b>&nbsp;&nbsp;" + newCtx.get("CowbellType") + "</td></tr>";

	    msg = msg + "<tr><td style=\"width:30%\">CowbellData </td><td>" + newCtx.get("CowbellData") + "</td></tr>";

	    msg = msg + "</table>";

	    return msg;

	}

}
