package com.userbo;

import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import com.manage.managecomponent.components.SetParametersForStoredProcedures;
import com.manage.managemetadata.functions.commonfunctions.RuleUtils;
import com.ormapping.ibatis.SqlResources;
import com.util.Context;
import com.util.IContext;
import com.util.InetLogger;
import com.util.SystemProperties;

public class SecureUtils {

	private static InetLogger logger = InetLogger.getInetLogger(SecureUtils.class);

	public void saveRegistrationInfo(IContext ctx) throws Exception {
		try {
			String url = SystemProperties.getInstance().getString("appl." + ctx.getProject() + ".webserviceurl.SecureOneRest");
			String login = ctx.get("AccountEmail").toString().trim();
			String first = ctx.get("firstname").toString().trim();
			String last = ctx.get("lastname").toString().trim();
			String phone = ctx.get("WorkPhone").toString().trim();
			String result = SecureOneRestLogin.write(url, "create", "strAlsId", login, "firstName", first,
					"lastName", last, "email", login, "phone", phone, "password", ctx.get("PassWord").toString(),
					"producerCode", ctx.get("ProducerCode") == null ? "" : ctx.get("ProducerCode").toString()).getString("data");
			if (!"true".equalsIgnoreCase(result)) {
				LawyersUtils.populateError(ctx, "Registration", result);
				ctx.put("userSaved", "N");
				return;
			}
			boolean updated = Boolean.parseBoolean(SecureOneRestLogin.write(url, "profile", "strAlsId", login,
					"firstName", first, "lastName", last, "email", login, "phone", phone,
					"questionId", ctx.get("ChallengeQuesID").toString(), "answer", ctx.get("ChallengeAns1").toString().trim()).getString("data"));
			ctx.put("userSaved", updated ? "Y" : "N");
		} catch (Exception e) {
			LawyersUtils.populateError(ctx, "AccountEmail", "Please contact 1-877-569-4111 for assistance");
			ctx.put("userSaved", "N");
			logger.error("Unable to create user", e);
		}
	}

	public void validateUser(IContext ctx) throws Exception {

		try {

			String endPointUrl = SystemProperties.getInstance().getString(
					"appl." + ctx.getProject() + ".webserviceurl.SecureOneRest");
			if (endPointUrl == null) throw new IllegalStateException("SecureOne REST URL is missing");
			org.json.JSONObject login = SecureOneRestLogin.authenticate(endPointUrl,
					ctx.get("AccountEmail").toString(), ctx.get("PassWord").toString());
			String result = login == null ? "false" : "true";
			String primaryRoleName = login == null || login.isNull("primaryRoleName") ? null : login.getString("primaryRoleName");
			boolean isPrimary = primaryRoleName != null && !primaryRoleName.isEmpty();
			if ("true".equalsIgnoreCase(result)) {
				
				HttpServletRequest req = (HttpServletRequest) ctx.get("DocumentRequest");
				HttpSession sess = req.getSession();
				String userLoginKey = LawyersUtilities.generateUniqueId() + "-" + LawyersUtilities.generateRandomString();
				ctx.put("UserLoginKey", userLoginKey);
				ctx.put("UserEmail", ctx.get("AccountEmail").toString());
				ctx.put("RecordType", "I");
				ctx.put("LoginTimeStamp", new Timestamp(new Date().getTime()));
				
				LawyersUtils.updateLoginDetalis(ctx);

				org.json.JSONObject userDetail = login.getJSONObject("user");

				if (isPrimary) {
					// String email = ctx.get("AccountEmail").toString();
					//					
					// if(email.indexOf('@') >0)
					// email = email.substring(0,email.indexOf('@'));
					ctx.put("UserRoleName", primaryRoleName);
					String fstName = userDetail.getString("fst_nme").trim();
					String lstName = userDetail.getString("lst_nme").trim();
					String agentName = fstName + " " + lstName;
					
					if ("AccountRep".equalsIgnoreCase(primaryRoleName)) {
						// ctx.put("LastUpdateUserID", email);
						ctx.put("User", "Agent");
						ctx.put("role_id", SystemProperties.getInstance().getString("appl." + ctx.getProject()+ ".accountrep"));
						ctx.put("AgentName",agentName);
					} else if ("Mgt".equalsIgnoreCase(primaryRoleName)) {
						// ctx.put("LastUpdateUserID", email);
						ctx.put("User", "Agent");
						ctx.put("role_id", SystemProperties.getInstance().getString(
										"appl." + ctx.getProject()+ ".management"));
						
							ctx.put("AgentName",agentName);
					} else if ("Crum&Foster".equalsIgnoreCase(primaryRoleName)) {
						// ctx.put("LastUpdateUserID", email);
						ctx.put("User", "Agent");
						ctx.put("role_id", SystemProperties.getInstance().getString("appl." + ctx.getProject()+ ".crumfoster"));
						ctx.put("AgentName",agentName);
					} else if ("OtherMgt".equalsIgnoreCase(primaryRoleName)) {				// ctx.put("LastUpdateUserID", email);
						ctx.put("User", "Agent");
						ctx.put("role_id", SystemProperties.getInstance().getString("appl." + ctx.getProject()+ ".othermanagement"));
						ctx.put("AgentName",agentName);
					} else if ("Agent".equalsIgnoreCase(primaryRoleName)) {
						// ctx.put("LastUpdateUserID", email);
						ctx.put("User", "Agent");
						ctx.put("role_id", SystemProperties.getInstance().getString("appl." + ctx.getProject()+ ".accountrep"));
						ctx.put("AgentName",agentName);
					} 
					else if ("UnderWriter".equalsIgnoreCase(primaryRoleName)) {
						ctx.put("User", "Agent");
						ctx.put("role_id",SystemProperties.getInstance().getString("appl." + ctx.getProject()+ ".underwriter"));
						ctx.put("AgentName",agentName);
					}
					else if ("Subproducer".equalsIgnoreCase(primaryRoleName)) {
						ctx.put("User", "Agent");
						ctx.put("role_id",SystemProperties.getInstance().getString("appl." + ctx.getProject()+ ".Subproducer"));
						
//						HttpServletRequest req = (HttpServletRequest)ctx.get("DocumentRequest");
//				        HttpSession sess = req.getSession();
				        /*sess.setAttribute("ProducerCode","P0000001");
				        sess.setAttribute("ProducerCodefilter","P0000001");*/
						String ProducerCode = userDetail.optString("prdcr_cde", "");
						ctx.put("AgentName",agentName);
						
						ctx.put("ProducerCode",ProducerCode);
						sess.setAttribute("ProducerCode",ProducerCode);
						logger.debug("Producer Code for SubProducer ---" + ProducerCode);
						
					}
					else if ("ISMIE".equalsIgnoreCase(primaryRoleName)) {
						ctx.put("User", "Agent");
						ctx.put("role_id",SystemProperties.getInstance().getString("appl." + ctx.getProject()+ ".ISMIE"));
						ctx.put("AgentName",agentName);
					}
					else if ("hanover".equalsIgnoreCase(primaryRoleName)) {
						ctx.put("User", "Agent");
						ctx.put("role_id",SystemProperties.getInstance().getString("appl." + ctx.getProject()+ ".hanover"));
						ctx.put("AgentName",agentName);
					}
					else if ("Insured".equalsIgnoreCase(primaryRoleName)) {
						ctx.put("User", "insured");
						ctx.put("role_id",SystemProperties.getInstance().getString("appl." + ctx.getProject()+ ".insured"));
					/*	HttpServletRequest req = (HttpServletRequest)ctx.get("DocumentRequest");
				        HttpSession sess = req.getSession();
				     sess.setAttribute("SubProducerLogoDisplay", "Y");
					*/	
					}
					

					else
						LawyersUtils.populateError(ctx, "AccountEmail","Role is not defined for email id");
					
					//if(!"Insured".equalsIgnoreCase(primaryRoleName) || !"Crum&Foster".equalsIgnoreCase(primaryRoleName)){
						if(!"Insured".equalsIgnoreCase(primaryRoleName)){
						try	{
							new SetParametersForStoredProcedures().setParametersInContext(ctx, "ProducerCode,AccountEmail,AgentName");
						SqlResources.getSqlMapProcessor(ctx).update("FirmLW.ManageUserDetails_p", ctx);
						}
						catch(Exception e)
						{
			logger.error("Unable to call ManageUserdetails procedure", e);
						}
					}
					
				} else {
					ctx.put("User", "insured");
					ctx.put("role_id", SystemProperties.getInstance().getString("appl." + ctx.getProject()+ ".insured"));
				}
				ctx.put("SecureLoginId", ctx.get("AccountEmail").toString());
				logger.debug("User has been validated---");

				// System.out.println("Cookie is going to create-- ");
				//				
				// UserDetails userDetails =
				// bindingStub.getUserDetail(ctx.get("AccountEmail").toString());
				//				
				// long[] dateLong =
				// SecureDetails.getInstance().getCreationExpirationDate();
				// SecureOneUserDetails details = new
				// SecureOneUserDetails(userDetails.getUuid(), dateLong[0],
				// dateLong[1], null);
				//                
				// new SimpleSSOSecureValve(true,
				// details).invoke((HttpServletRequest)
				// ctx.get("httprequest"),(HttpServletResponse)
				// ctx.get("response"));
				//                
				// System.out.println("Cookie has been created-- ");
			} else {
				String result1 = "";
				String result2 = "";

				if (result.startsWith("Invalid User ID. Please try again")) {
					result1 = "This User ID does not exist.";
					result2 = "If you need assistance please call us at 1-877-569-4111";
				} else if (result
						.startsWith("user is currently disabled. Contact the System Administrator.")) {
					result1 = "User ID is disabled,";
					result2 = "Please contact 1-877-569-4111 for any assistance";
				} else if (result
						.startsWith("Invalid Credentials. 3 attempts left.")) {
					result1 = "Password is incorrect, 3 attempts left,";
					result2 = "Please contact 1-877-569-4111 for any assistance";
				} else if (result
						.startsWith("Invalid Credentials. 2 attempts left.")) {
					result1 = "Password is incorrect, 2 attempts left,";
					result2 = "Please contact 1-877-569-4111 for any assistance";
				} else if (result
						.startsWith("Invalid Credentials. 1 attempts left.")) {
					result1 = "Password is incorrect, 1 attempts left,";
					result2 = "Please contact 1-877-569-4111 for any assistance";
				} else if (result
						.startsWith("Your account is locked, please contact Administrator.")) {
					result1 = "User is locked,";
					result2 = "Please contact 1-877-569-4111 for any assistance";
				} else {
					result2 = "Please contact 1-877-569-4111 for any assistance";
				}

				LawyersUtils.populateError(ctx, "AccountEmail1", result1);
				LawyersUtils.populateError(ctx, "AccountEmail2", result2);
				logger.debug("User has not been validated---");
			}

			// ctx.put("User", "Agent");
			// ctx.put("role_id",
			// SystemProperties.getInstance().getString("appl."+ctx.getProject()+".management"));

		} catch (Exception e) {

			// This code when Secure one not working
			
//			  ctx.put("User", "Agent"); ctx.put("role_id",
//			  SystemProperties.getInstance().getString( "appl." +
//			  ctx.getProject() + ".management"));
			  /*ctx.getProject() + ".insured"));*/
			 
			 

			logger.error("Unexpected error", e);

			LawyersUtils.populateError(ctx, "AccountEmail",
					"Please contact 1-877-569-4111 for assistance");

		}
	}

	public void getPrivilagesList(IContext ctx) throws Exception {

		try {

			String endPointUrl = null;
			endPointUrl = SystemProperties.getInstance().getString(
					"appl." + ctx.getProject() + ".webserviceurl.SecureOneRest");

			if (endPointUrl == null)
				throw new IllegalStateException("SecureOne REST URL is missing");

			logger.debug("Going to get privilage ---");

			org.json.JSONObject response = SecureOneRestLogin.lookup(endPointUrl, "privileges",
					"strAlsId", ctx.get("AccountEmail").toString());
			if (response == null)
				throw new IllegalStateException("SecureOne privilege lookup returned no user");
			org.json.JSONArray privileges = response.getJSONArray("data");

			List privilagesList = new ArrayList();
			org.json.JSONObject privilege = null;
			for (int i = 0; i < privileges.length(); i++) {
				privilege = privileges.getJSONObject(i);
				Map mapPrivilege = new HashMap();
				mapPrivilege.put("rescr_url", privilege.optString("rescr_url", "")
						+ "?User=" + ctx.get("User").toString() + "&role_id="
						+ ctx.get("role_id").toString() + "&AccountEmail="
						+ ctx.get("AccountEmail").toString() + "&UserLoginKey="
						+ ctx.get("UserLoginKey").toString() + "&jsessionid="
						+ ctx.get("jsessionid"));
				mapPrivilege.put("rescr_shrt_nme", privilege.optString("rescr_shrt_nme", ""));
				privilagesList.add(mapPrivilege);
			}

			ctx.put("privilages_list_01", privilagesList);

			logger.debug("Privilage has been got---");

		} catch (Exception e) {
			logger.error("Unable to load SecureOne privileges", e);

			/**
			 * This code is to be used when secure one is down
			 */

			
			  List privilagesList = new ArrayList();
			  /*management*/
//			  Map mapPrivilege = new HashMap(); mapPrivilege.put("rescr_url",
//			  "http://localhost:8080/LawyersIns/lawyersrep.jsp" + "?User=" +
//			  ctx.get("User").toString() + "&role_id=" + "3" + "&AccountEmail=" +
//			  ctx.get("AccountEmail").toString() + "&jsessionid="
//						+ ctx.get("jsessionid"));
//			  mapPrivilege.put("rescr_shrt_nme", "lawyersLink");
//			  privilagesList.add(mapPrivilege); ctx.put("privilages_list_01",
//			  privilagesList);
			 
			 /* //for Insured
				Map mapPrivilege = new HashMap();
				mapPrivilege.put(
						"rescr_url",
						"http://localhost:8080/LawyersIns/lawyersrep.jsp"
								+ "?User=" + ctx.get("User").toString()
								+ "&role_id=" + "1" + "&AccountEmail="
								+ ctx.get("AccountEmail").toString()
								+ "&jsessionid=" + ctx.get("jsessionid"));
				mapPrivilege.put("rescr_shrt_nme", "lawyersLink");
				privilagesList.add(mapPrivilege);
				ctx.put("privilages_list_01", privilagesList);*/

			LawyersUtils.populateError(ctx, "AccountEmail",
					"Please contact  1-877-569-4111 for assistance");
			logger.debug("Privilage  has not been got---");

		}

	}

	public void validateChangePassword(IContext ctx) throws Exception {

		boolean isNotEmtpyPassword = false;
		if (ctx.get("old_pwd") == null)
			LawyersUtils.populateError(ctx, "old_pwd",
					"Old password is required.");
		else if (ctx.get("old_pwd") != null
				&& "".equals(ctx.get("old_pwd").toString().trim()))
			LawyersUtils.populateError(ctx, "old_pwd",
					"Old password is required.");

		if (ctx.get("new_pwd") == null)
			LawyersUtils.populateError(ctx, "new_pwd",
					"New password is required.");
		else if (ctx.get("new_pwd") != null
				&& "".equals(ctx.get("new_pwd").toString().trim()))
			LawyersUtils.populateError(ctx, "new_pwd",
					"New password is required.");
		else
			isNotEmtpyPassword = true;

		if (ctx.get("re_new_pwd") == null)
			LawyersUtils.populateError(ctx, "re_new_pwd",
					"Confirm password is required.");
		else if (ctx.get("re_new_pwd") != null
				&& "".equals(ctx.get("re_new_pwd").toString().trim()))
			LawyersUtils.populateError(ctx, "re_new_pwd",
					"Confirm password is required.");

		if (ctx.get("new_pwd") != null && ctx.get("re_new_pwd") != null) {
			if (!(ctx.get("new_pwd").toString().equals(ctx.get("re_new_pwd")
					.toString())))
				LawyersUtils.populateError(ctx, "new_pwd",
						"New password and re-enter password do not match.");
		}

		if (isNotEmtpyPassword) {
			ctx.put("PassWord", ctx.get("new_pwd"));
			Object obj = RuleUtils.executeRule(ctx,
					"LawyersRule.validatePassword");
			if (obj != null && obj instanceof Boolean) {
				boolean flag = (Boolean) obj;
				if (!flag)
					LawyersUtils.populateError(ctx, "new_pwd",
							"New password is not in correct format.");
			}
		}

	}

	public void changePassword(IContext ctx) throws Exception {
		try {
			String url = SystemProperties.getInstance().getString("appl." + ctx.getProject() + ".webserviceurl.SecureOneRest");
			String result = SecureOneRestLogin.write(url, "password/change",
					"strAlsId", ctx.get("SecureLoginId").toString(), "oldPassword", ctx.get("old_pwd").toString(),
					"newPassword", ctx.get("new_pwd").toString(), "reenteredPassword", ctx.get("re_new_pwd").toString()).getString("data");
			if (!"true".equalsIgnoreCase(result)) LawyersUtils.populateError(ctx, "old_pwd", result);
		} catch (Exception e) {
			LawyersUtils.populateError(ctx, "old_pwd", "Please contact 1-877-569-4111 for assistance");
			logger.error("Unable to change password", e);
		}
	}

	public void getSecurityData(IContext ctx) throws Exception {

		try {

			String endPointUrl = null;
			endPointUrl = SystemProperties.getInstance().getString(
					"appl." + ctx.getProject() + ".webserviceurl.SecureOneRest");

			if (endPointUrl == null)
				return;

			logger.debug("Going to get security data ---");

			org.json.JSONObject response = SecureOneRestLogin.lookup(endPointUrl, "challenge",
					"strAlsId", ctx.get("AccountEmail").toString());
			org.json.JSONObject qesans = response == null ? null : response.getJSONObject("data");

			if (qesans == null)
				LawyersUtils.populateError(ctx, "old_pwd",
						"Security question is not defined.");

			if (qesans == null) return;
			ctx.put("chlng_qns1", qesans.optString("ques1", ""));
			ctx.put("db_chlng_ans1", qesans.optString("ans1", ""));

			logger.debug("Security data has been got---");

		} catch (Exception e) {

			LawyersUtils.populateError(ctx, "old_pwd",
					"Please contact 1-877-569-4111 for assistance");
			logger.error("Unable to load security data", e);
		}

	}

	public void validateUserID(IContext ctx) throws Exception {

		if (ctx.get("AccountEmail") == null) {
			LawyersUtils.populateError(ctx, "AccountEmail",
					"User ID is required.");
			return;
		} else if (ctx.get("AccountEmail") != null
				&& "".equals(ctx.get("AccountEmail").toString().trim())) {
			LawyersUtils.populateError(ctx, "AccountEmail",
					"User ID is required.");
			return;
		}

		try {

			String endPointUrl = null;
			endPointUrl = SystemProperties.getInstance().getString(
					"appl." + ctx.getProject() + ".webserviceurl.SecureOneRest");

			if (endPointUrl == null)
				return;

			logger.debug("Going to validate AccountEmail ---");

			org.json.JSONObject userDetails = SecureOneRestLogin.lookup(endPointUrl, "user",
					"strAlsId", ctx.get("AccountEmail").toString());

			if (userDetails == null) {
				LawyersUtils
						.populateError(ctx, "AccountEmail",
								"User ID does not exist. Please contact 1-877-569-4111 for assistance.");
				return;
			}

			if (userDetails != null) {
				org.json.JSONObject qesans = SecureOneRestLogin.lookup(endPointUrl, "challenge",
						"strAlsId", ctx.get("AccountEmail").toString());

				if (qesans == null)
					LawyersUtils.populateError(ctx, "AccountEmail",
							"Security question is not defined.");
			}

			logger.debug("AccountEmail has been validated---");

		} catch (Exception e) {

			LawyersUtils.populateError(ctx, "AccountEmail",
					"Please contact 1-877-569-4111 for assistance");
			logger.error("Unable to validate account email", e);
		}
	}

	public void validateSecurityData(IContext ctx) throws Exception {

		if (ctx.get("chlng_ans1") == null)
			LawyersUtils.populateError(ctx, "chlng_ans1",
					"Challenge answer is required.");
		else if (ctx.get("chlng_ans1") != null
				&& "".equals(ctx.get("chlng_ans1").toString().trim()))
			LawyersUtils.populateError(ctx, "chlng_ans1",
					"Challenge answer is required.");

		if (ctx.get("chlng_ans1") != null && !"".equals(ctx.get("chlng_ans1"))) {
			if (ctx.get("chlng_ans1").toString().equals(
					ctx.get("db_chlng_ans1")))
				ctx.put("chlng_ans1_matched", "Y");
			else {
				ctx.put("chlng_ans1_matched", "N");
				LawyersUtils.populateError(ctx, "chlng_ans1",
						"Challenge answer is not matched.");
			}
		}

	}

	public void resetSecurityData(IContext ctx) throws Exception {
		try {
			String url = SystemProperties.getInstance().getString("appl." + ctx.getProject() + ".webserviceurl.SecureOneRest");
			String result = SecureOneRestLogin.write(url, "password/reset", "strAlsId", ctx.get("AccountEmail").toString()).getString("data");
			if (!"true".equalsIgnoreCase(result)) LawyersUtils.populateError(ctx, "old_pwd", "Unable to reset password.");
		} catch (Exception e) {
			LawyersUtils.populateError(ctx, "old_pwd", "Please contact 1-877-569-4111 for assistance");
			logger.error("Unable to reset password", e);
		}
	}

	public void updateRegistartionInfo(IContext ctx) throws Exception {
		try {
			if (ctx.get("LoginID") == null || ctx.get("LoginID").toString().isEmpty()) return;
			String url = SystemProperties.getInstance().getString("appl." + ctx.getProject() + ".webserviceurl.SecureOneRest");
			String login = ctx.get("LoginID").toString().trim();
			org.json.JSONObject challenge = SecureOneRestLogin.lookup(url, "challenge", "strAlsId", login);
			org.json.JSONObject detail = SecureOneRestLogin.lookup(url, "user", "strAlsId", login);
			if (challenge == null || detail == null) return;
			org.json.JSONObject answers = challenge.getJSONObject("data");
			org.json.JSONObject user = detail.getJSONObject("user");
			int questionId = getQuestionId(new QuestionDropdown().getDropDownData(ctx, ""), answers.optString("ques1", ""));
			if (questionId > 0) {
				String result = SecureOneRestLogin.write(url, "profile", "strAlsId", login,
						"firstName", user.getString("fst_nme"), "lastName", user.getString("lst_nme"),
						"email", ctx.get("AccountEmail").toString().trim(), "phone", user.getString("bus_ph_nbr"),
						"questionId", Integer.toString(questionId), "answer", answers.getString("ans1")).getString("data");
				if (!"true".equalsIgnoreCase(result)) logger.warn("Cannot update user Info");
			}
		} catch (Exception e) {
			LawyersUtils.populateError(ctx, "AccountEmail", "Please contact 1-877-569-4111 for assistance");
			logger.error("Unable to update user", e);
		}
	}

	private int getQuestionId(List questionList, String question) {

		int questionid = 0;
		if (questionList != null && question != null) {
			for (int i = 0; i < questionList.size(); i++) {

				Map questMap = (Map) questionList.get(i);

				if (questMap.get("ChallengeQuesDesc").toString()
						.equalsIgnoreCase(question)) {

					questionid = Integer.parseInt(questMap.get(
							"ChallengeQuesID").toString());
					return questionid;
				}
			}
		}
		return questionid;
	}
	
	public void resetPasswordInSecureOne(IContext ctx) throws Exception {
		try {
			ctx.remove("IsResetPassword");
			ctx.remove("AccountEmail_Secure");
			String login = ctx.get("LoginID") == null ? "" : ctx.get("LoginID").toString();
			if (login.isEmpty()) return;
			String url = SystemProperties.getInstance().getString("appl." + ctx.getProject() + ".webserviceurl.SecureOneRest");
			String result = SecureOneRestLogin.write(url, "password/reset", "strAlsId", login).getString("data");
			if ("true".equalsIgnoreCase(result)) {
				org.json.JSONObject detail = SecureOneRestLogin.lookup(url, "user", "strAlsId", login);
				ctx.put("AccountEmail_Secure", detail.getJSONObject("user").getString("email_add"));
				ctx.put("IsResetPassword", "Yes");
			}
		} catch (Exception e) {
			LawyersUtils.populateError(ctx, "AccountEmail", "Please contact 1-877-569-4111 for assistance");
			logger.error("Unable to reset password", e);
		}
	}

	public static void updateSubproducerStatus(Context ctx) {
		try {
			String url = SystemProperties.getInstance().getString("appl." + ctx.getProject() + ".webserviceurl.SecureOneRest");
			String result = SecureOneRestLogin.write(url, "producer/status",
					"producerCode", ctx.get("ProducerCode").toString(),
					"status", ctx.get("SubProducerAccess").toString()).getString("data");
			if (!"true".equalsIgnoreCase(result)) logger.warn("Subproducer status was not updated: " + result);
		} catch (Exception e) {
			logger.error("Unable to update subproducer status", e);
		}
	}


}
