
package com.userbo;

import com.util.InetLogger;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.manage.managemetadata.metadata.IDropDown;
import org.json.JSONArray;
import org.json.JSONObject;
import com.util.IContext;
import com.util.SystemProperties;


public class QuestionDropdown implements IDropDown
{
	private static final InetLogger logger = InetLogger.getInetLogger(QuestionDropdown.class);

	public List getDropDownData(IContext ctx, String field)throws Exception
	{
		List questionsList = new ArrayList();
		
		try{
				
			String endPointUrl = null;		
            endPointUrl = SystemProperties.getInstance().getString("appl."+ctx.getProject()+".webserviceurl.SecureOneRest");
						
			if(endPointUrl == null)
				return null;		
			
			logger.debug("Going to get questions ---");
			
            JSONObject response = SecureOneRestLogin.lookup(endPointUrl, "questions");
            JSONArray questions = response == null ? null : response.getJSONArray("data");
			if(questions == null)
				return null;
			
            JSONObject question = null;
            for(int i=0; i<questions.length(); i++)
			{
                question = questions.getJSONObject(i);
				Map mapPrivilege = new HashMap();
                mapPrivilege.put("ChallengeQuesID", question.getString("quesid"));
                mapPrivilege.put("ChallengeQuesDesc", question.getString("ques"));
				questionsList.add(mapPrivilege);					
			}
			
			logger.debug("Questions has been got---");
			
		}catch (Exception e) {
					
			LawyersUtils.populateError(ctx, "AccountEmail", "Please contact 1-877-569-4111 for assistance");
			logger.error("Unable to load questions", e);
		}
			
		return questionsList;
	}
	

}

