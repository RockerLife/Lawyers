<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.1"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:fo="http://www.w3.org/1999/XSL/Format"
	exclude-result-prefixes="fo"
	xmlns:fn="http://www.w3.org/2005/02/xpath-functions"
	xmlns:java="java">

  <xsl:template match="/">

    <fo:root>
      <fo:layout-master-set>
        <fo:simple-page-master master-name="A4-portrait" page-width="21cm"
                               page-height="29.7cm" margin-top="0.1in" margin-bottom="0.5in" margin-left="0.3in" margin-right="0.3in">
          <fo:region-body margin-top="0.6in"/>
          <fo:region-before extent="1.0in"/>
          <fo:region-after />
        </fo:simple-page-master>
      </fo:layout-master-set>

      <fo:page-sequence master-reference="A4-portrait">
        <fo:static-content flow-name="xsl-region-before">
          <fo:block text-align="right" color="LightGray">
            <!--  	<fo:external-graphic src="../LawyersIns/image/crum_logo.png" content-height="4em" content-width="12em"/>

            <fo:external-graphic src="../LawyersIns/image/crum2_logo.png" content-width="200px"/>-->
          </fo:block>
        </fo:static-content>

        <fo:static-content flow-name="xsl-region-after">
          <fo:table>
            <fo:table-column column-width = "85mm" />
            <fo:table-column column-width = "100mm" />
            <fo:table-body>
              <fo:table-row>
                <fo:table-cell>
                  <fo:block text-align="left" font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" color="grey">
                    <xsl:if test="response/policy_freeform_01/data/CompanyKey= 1">
                    	<xsl:choose>
							<xsl:when test="response/policy_freeform_01/data/StateCode= 'FL'">
								<fo:block text-align="left" font-size="8px" font-family="Arial" color="grey">  LPL–131 (01/20) FL</fo:block>	
							</xsl:when>
							<!-- <xsl:when test="response/policy_freeform_01/data/StateCode= 'CT'">
								<fo:block text-align="left" font-size="8px" font-family="Arial" color="grey">  LPL CT - 131 (01-20)</fo:block>	
							</xsl:when> -->
							<xsl:when test="response/policy_freeform_01/data/StateCode= 'NH'">	
								<fo:block text-align="left" font-size="8px" font-family="Arial" color="grey">  LPL NH - 131 (01/20)</fo:block>	
							</xsl:when>
							<xsl:when test="response/policy_freeform_01/data/StateCode= 'IA'">
								<fo:block text-align="left" font-size="8px" font-family="Arial" color="grey">  LPL IA – 131 (01/20)</fo:block>	
							</xsl:when>
							<xsl:otherwise>
								<fo:block text-align="left" font-size="8px" font-family="Arial" color="grey"> LPL–131 (01/21)</fo:block>	
							</xsl:otherwise>
					</xsl:choose>
					</xsl:if>
					<xsl:if test="response/policy_freeform_01/data/CompanyKey= 3">
                     <fo:block text-align="left" font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" color="grey">  ISMIE ALA-04-S002 (09/01/2021) </fo:block>
                  </xsl:if>
                  
                   <xsl:if test="response/policy_freeform_01/data/CompanyKey= 4">
		                        <fo:block text-align="left" font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" color="grey">  LPL- Pro 101 (10/21) </fo:block>
		                     </xsl:if>  
                  </fo:block>
                </fo:table-cell>
                <fo:table-cell>
                  <fo:block text-align="right" font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" color="grey">
                   Page <fo:page-number/> of 
						<fo:page-number-citation 
						ref-id="TheVeryLastPage"/>
                  </fo:block>
                </fo:table-cell>
              </fo:table-row>
               <fo:table-row>
	              <fo:table-cell number-columns-spanned="2">
	              
	              	<xsl:choose>
	              		<xsl:when test="response/policy_freeform_01/data/CompanyKey= 3">
	              			<fo:block text-align="center" font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" color="grey"> 
			                         ISMIE Mutual Insurance Company </fo:block>
	              		</xsl:when>
	              	<xsl:otherwise>
	              			<fo:block />
	              	</xsl:otherwise>
	              	</xsl:choose>
	              		    
	                 	
	              </fo:table-cell>
              </fo:table-row>
            </fo:table-body>
          </fo:table>
        </fo:static-content>

        <fo:flow flow-name="xsl-region-body">


           <xsl:if test="response/policy_freeform_01/data/CompanyKey= 1">
            <fo:block space-after="4mm">
            <fo:table>
              <fo:table-column column-width = "7.5in" />
              
              <fo:table-body>
			  <fo:table-row>
                  <fo:table-cell>
                     <fo:block text-align="right" color="grey" margin-bottom="10px">
					  <fo:external-graphic src="../LawyersIns/image/crum2_logo.png" content-width="200px"/>
					 </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                <fo:table-row>
                  
                  <fo:table-cell >
                    <fo:block font-size="10px" font-weight="bold" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right" >
                     UNITED STATES FIRE INSURANCE COMPANY 
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
				<fo:table-row>
                  
                  <fo:table-cell >
                    <fo:block font-size="10px" font-weight="bold" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right" >
                     305 MADISON AVENUE, MORRISTOWN, NJ 07962
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>
        </xsl:if>
         
          <xsl:if test="response/policy_freeform_01/data/CompanyKey= 3">
           <fo:block  color="grey" text-align="left">
			<fo:external-graphic
			src="../LawyersIns/image/ISMIE_logo.png" content-width="200px" />
			 </fo:block>
          </xsl:if>
          
          <xsl:if test="response/policy_freeform_01/data/CompanyKey= 4">
          <fo:block >
            <fo:table>
              <fo:table-column column-width = "70mm" />
              <fo:table-column column-width = "50mm" />
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell >
                    <fo:block font-size="12px" font-weight="bold" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" >
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell >
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" >
                      <fo:table>
                        <fo:table-column column-width = "4.7in" />


                        <fo:table-body>
						<fo:table-row>
                  <fo:table-cell>
                     <fo:block  color="grey"  text-align="right">
					 <xsl:choose>
								<xsl:when
									test="response/policy_freeform_01/data/CompanyKey= 4">
									<fo:external-graphic
										src="../LawyersIns/image/Protexure.png" content-width="200px" />
										
								</xsl:when>
								
							</xsl:choose>
					 </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                <xsl:if test="response/policy_freeform_01/data/CompanyKey= 4">
						<fo:table-row>
							<fo:table-cell>
									<fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;</fo:block>
							</fo:table-cell>
				  		</fo:table-row>
                          <fo:table-row>
                            <fo:table-cell >
                              <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"  text-align="right">4200 Commerce Court, Suite 102 Lisle, IL 60532</fo:block>
                		 </fo:table-cell>
                          </fo:table-row>
                          <fo:table-row>
                            
                            <fo:table-cell >
                              <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"  text-align="right"><fo:inline font-weight="bold">Phone:</fo:inline> 877-569-4111 / <fo:inline font-weight="bold">Fax:</fo:inline> (440) 333-3214 / <fo:inline font-weight="bold">Email:</fo:inline> info@protexure.com</fo:block>


                            </fo:table-cell>
                          </fo:table-row>
                          
                          
                          </xsl:if>
                        </fo:table-body>
                      </fo:table>

                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>
          </xsl:if>
          <fo:block  font-size="14px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center" space-after="4mm">
            LAWYERS PROFESSIONAL LIABILITY RENEWAL APPLICATION 
          </fo:block>

          <fo:block  font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify"  space-after="4mm">
            NOTICE: COVERAGE FOR WHICH THIS APPLICATION IS MADE IS WRITTEN ON A CLAIMS MADE AND REPORTED BASIS MEANING, EXCEPT AS OTHERWISE PROVIDED, COVERAGE APPLIES ONLY TO <fo:inline font-weight="bold"> CLAIMS </fo:inline> FIRST MADE AGAINST THE <fo:inline font-weight="bold"> INSURED </fo:inline> AND REPORTED TO THE <fo:inline font-weight="bold"> INSURER </fo:inline> DURING THE <fo:inline font-weight="bold">POLICY PERIOD</fo:inline> OR DURING ANY APPLICABLE EXTENDED REPORTING PERIOD.
        </fo:block>
          <fo:block  font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify"  space-after="4mm">
            CAREFULLY READ THE ENTIRE POLICY FOR WHICH THIS APPLICATION IS MADE.  WORDS AND PHRASES WHICH ARE PRINTED IN BOLD TYPEFACE HAVE SPECIFIC MEANING AND ARE DEFINED IN SECTION IV. OF THE POLICY.
          </fo:block>

          <fo:block  font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify"  space-after="4mm">
            THE APPLICATION, ITS ATTACHMENTS AND ALL PREVIOUS APPLICATIONS AND THEIR ATTACHMENTS SHALL SERVE AS THE BASIS OF THE POLICY, AND SHALL BECOME PART OF SUCH POLICY SHOULD A POLICY BE ISSUED, AS IF PHYSICALLY ATTACHED.  THE <fo:inline font-weight="bold"> INSURER </fo:inline> RELIES UPON THE APPLICATION IN ISSUING THE POLICY.  COMPLETION OF THIS APPLICATION DOES NOT IN ANY WAY IMPLY SUCH COVERAGE UNDER THE POLICY.  COVERAGE IS AFFORDED ONLY IF AND TO THE EXTENT INDICATED BY THE TERMS AND CONDITIONS OF THE POLICY IF ISSUED.
          </fo:block>

          <fo:block  font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="justify" text-decoration="underline" space-after="4mm">
            Wherever the word “You, Your or Firm” is used, it will be deemed to include all attorneys within the firm and any predecessor firms.
          </fo:block>
          
          <fo:block>
            <fo:table margin-top="3mm" border="0.5pt solid black" background-color="LightGray ">
              <fo:table-column></fo:table-column>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell>
                    <fo:block margin-top="1mm" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" font-size="10px">&#160;&#160;FIRM PROFILE </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                <fo:table-row>
                  <fo:table-cell>
                    <fo:block margin-top="1mm"></fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>
          
          <fo:block>
            <fo:table>
              <fo:table-column column-width="1in" />
              <fo:table-column column-width="4in"/>
              <fo:table-column  />
              <fo:table-column column-width="1.6in"/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell  padding-top="18pt">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left"
											>
                      1.&#160;&#160;Firm Name:
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  padding-top="18pt"  number-columns-spanned="3">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"
											border-bottom-width="0.9pt" border-bottom-style="solid"
											border-bottom-color="black">
                     <xsl:value-of select="response/policy_freeform_01/data/AccountName"/>

                    </fo:block>
                    <fo:block font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-style="italic" text-align="center"
											>
                      Legal name of the Firm to be insured

                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
				
				 <fo:table-row>
                  <fo:table-cell  padding-top="10px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right"
											>
                      Address:&#160;&#160;

                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  padding-top="10px"  number-columns-spanned="3">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"
											border-bottom-width="0.9pt" border-bottom-style="solid"
											border-bottom-color="black">
                     <xsl:value-of select="response/policy_freeform_01/data/Address1"/>

                    </fo:block>
                    <fo:block font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-style="italic" text-align="center"
											>
                      Physical location of Principal office

                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
				
                <fo:table-row>
                  <fo:table-cell  >
                    <fo:block font-size="10px" text-align="right" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" padding-top="10px">
                      Address Line2:

                    </fo:block>
                  </fo:table-cell>
               
		
		
			<fo:table-cell padding-top="10px" start-indent="0.3cm">
				<fo:block font-size="10px"
					font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"
					border-bottom-width="0.9pt" border-bottom-style="solid"
					border-bottom-color="black">
		
		
		
					<xsl:choose>
						<xsl:when test="response/policy_freeform_01/data/Address2 != '' ">
							<xsl:value-of select="response/policy_freeform_01/data/Address2"></xsl:value-of>
						</xsl:when>
						<xsl:otherwise>
							<fo:block>&#160;</fo:block>
						</xsl:otherwise>
					</xsl:choose>
		
					<!-- <xsl:value-of select="response/policy_freeform_01/data/Address2"></xsl:value-of> -->
				</fo:block>
		
		
		
		
			</fo:table-cell>

                  <fo:table-cell  padding-top="10px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right"
											>
                      County:&#160;&#160;

                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  padding-top="10px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"
											border-bottom-width="0.9pt" border-bottom-style="solid"
											border-bottom-color="black">
                    
				<xsl:choose>
					<xsl:when test="response/policy_freeform_01/data/CountyDesc != '' ">
						<xsl:value-of select="response/policy_freeform_01/data/CountyDesc"></xsl:value-of>
					</xsl:when>
					<xsl:otherwise>
						<fo:block>&#160;</fo:block>
					</xsl:otherwise>
				</xsl:choose>
		                       
                    </fo:block>

                  </fo:table-cell>

                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>



 
   <fo:block>
            <fo:table>
              <fo:table-column column-width="1in" />
              <fo:table-column column-width="2in"/>
              <fo:table-column column-width="0.5in" />
              <fo:table-column column-width="2in"/>
              <fo:table-column column-width="0.8in" />
              <fo:table-column column-width="1.0in"/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell  padding-top="10px" >
                    <fo:block start-indent="0.7in" font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      City:&#160;&#160;
					</fo:block>
                  </fo:table-cell>
                  <fo:table-cell  padding-top="10px" start-indent="2mm" >
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"
											border-bottom-width="0.9pt" border-bottom-style="solid"
											border-bottom-color="black">
                      <xsl:value-of select="response/policy_freeform_01/data/City"></xsl:value-of>

                    </fo:block>

                  </fo:table-cell>
                  <fo:table-cell  padding-top="10px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"
											>
                      &#160;&#160;&#160;&#160;State:&#160;&#160;

                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  padding-top="10px" start-indent="2mm" >
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"
											border-bottom-width="0.9pt" border-bottom-style="solid"
											border-bottom-color="black">
                      <xsl:value-of select="response/policy_freeform_01/data/StateDesc"></xsl:value-of>

                    </fo:block>

                  </fo:table-cell>
                  <fo:table-cell  padding-top="10px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                      Zip:&#160;&#160;

                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  padding-top="10px"  >
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"
											border-bottom-width="0.9pt" border-bottom-style="solid"
											border-bottom-color="black">
                      <xsl:value-of select="response/policy_freeform_01/data/Zip"/>&#160;<xsl:value-of select="response/policy_freeform_01/data/Zip4"/>

                    </fo:block>

                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>
 			<!-- <xsl:if test="(response/subproducernumber_freeform_02/data/SubProducerNumber != '')">
		  <fo:block>
            <fo:table>
              <fo:table-column column-width="1.5in" />
              <fo:table-column column-width="4in"/>
              <fo:table-body>
              <fo:table-row>
              <fo:table-cell  padding-top="10px" >
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      Sub Producer Number:
					</fo:block>
                  </fo:table-cell>
                  <fo:table-cell  padding-top="10px" start-indent="2mm" >
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"
											border-bottom-width="0.9pt" border-bottom-style="solid"
											border-bottom-color="black">
											
			<xsl:choose>
         <xsl:when test="(response/subproducernumber_freeform_02/data/SubProducerNumber != '') and 
		         (response/subproducernumber_freeform_02/data/SubProducerNumber != 'P0000001') and 
		         (response/subproducernumber_freeform_02/data/SubProducerNumber != 'P0000004') and 
		         (response/subproducernumber_freeform_02/data/SubProducerNumber != 'P0000007') and 
		         (response/subproducernumber_freeform_02/data/SubProducerNumber != 'P0000031') and 
		         (response/subproducernumber_freeform_02/data/SubProducerNumber != 'P0000040') and 
		         (response/subproducernumber_freeform_02/data/SubProducerNumber != 'P0000041') and 
		         (response/subproducernumber_freeform_02/data/SubProducerNumber != 'P0000042')">
             <xsl:value-of select="response/subproducernumber_freeform_02/data/SubProducerNumber"></xsl:value-of>
         </xsl:when>
         <xsl:otherwise>
          <fo:block>&#160;</fo:block>
         </xsl:otherwise>
       </xsl:choose>
											
                      
                    </fo:block>

                  </fo:table-cell>
                
              </fo:table-row>
              </fo:table-body>
              </fo:table>
              </fo:block>
		  </xsl:if> -->
 
 
 

          <fo:block space-after="4mm">
            <fo:table border="0.9pt solid white">
              <fo:table-column column-width="1.5in" />
              <fo:table-column column-width="2.0in"/>
              <fo:table-column column-width="1.8in" />
              <fo:table-column column-width="1.7in"/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell display-align="after" padding-top="4mm">
                    <fo:block  font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      Primary Contact Name: 
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.9pt solid black"  display-align="after">
                    <fo:block  font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                     <xsl:value-of select="response/policy_freeform_01/data/ContactPerson"/> &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block  font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      Secondary Contact Name:
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.9pt solid black" display-align="after">
                    <fo:block text-align="left" font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                     <xsl:value-of select="response/firm_freeform_01/data/secondayContactPerson"></xsl:value-of> &#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>

                <fo:table-row>
                  <fo:table-cell display-align="after" padding-top="4mm">
                    <fo:block  font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      Phone Number:
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.9pt solid black" display-align="after">
                    <fo:block text-align="left" font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                     <xsl:value-of select="response/policy_freeform_01/data/WorkPhone"/>&#160;<xsl:value-of select="response/policy_freeform_01/data/WorkExt"/> &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block  font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      Secondary Phone Number:
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.9pt solid black" display-align="after">
                    <fo:block text-align="left" font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                       <xsl:value-of select="response/policy_freeform_01/data/otherPhone"></xsl:value-of>&#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>

                <fo:table-row>
                  <fo:table-cell display-align="after" padding-top="4mm">
                    <fo:block  font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      Email:
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left"	border-bottom-width="0.9pt" border-bottom-style="solid"	border-bottom-color="black">
                     <xsl:value-of select="response/policy_freeform_01/data/AccountEmail"/> &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block  font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      &#160; Secondary Email:
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  display-align="after">
                    <fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left"	border-bottom-width="0.9pt" border-bottom-style="solid"	border-bottom-color="black">
                     <xsl:value-of select="response/policy_freeform_01/data/secondaryEmail"></xsl:value-of> &#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>

          <fo:block space-after="4mm">
            <fo:table border="0.9pt solid white">
              <fo:table-column column-width="1.5in" />
              <fo:table-column column-width="4in"/>             
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell display-align="after">
                    <fo:block  font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      Website Address:&#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left"	border-bottom-width="0.9pt" border-bottom-style="solid"	border-bottom-color="black">
                     <xsl:value-of select="response/policy_freeform_01/data/Website"></xsl:value-of> 
                    </fo:block>
                  </fo:table-cell>                 
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>
 		<fo:block page-break-before="always"/>
          <fo:block margin-top="20px" margin-bottom="20px">
            <fo:table margin-top="3mm" border="0.5pt solid black" background-color="LightGray ">
              <fo:table-column></fo:table-column>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell >
                    <fo:block margin-top="1mm" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" font-size="10px">&#160;&#160;ATTORNEYS </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                <fo:table-row>
                  <fo:table-cell>
                    <fo:block margin-top="1mm"></fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>

          <fo:block>
            <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
              <fo:list-item>
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">2.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="4mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm">
                              Has the status of any of your attorneys changed in the past year or have any attorneys left or joined the firm?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
							<xsl:choose>
                            <xsl:when test="response/firm_freeform_01/data/IsAttorneyAddedDeleted = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/firm_freeform_01/data/IsAttorneyAddedDeleted = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>                            
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        
                        
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" margin-top="7px">
                              If <fo:inline font-weight="bold" font-style="italic"> "Yes" </fo:inline>, please update the list below:
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                              &#160;
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
            </fo:list-block>
          </fo:block>
          
          <fo:block>
            <fo:table margin-top="1mm" start-indent="12pt">

              <fo:table-column/>
              <fo:table-body>
                <fo:table-row>

                  <fo:table-cell>
                    <fo:block>
                      <fo:table margin-top="2mm">
                        <fo:table-column column-width="1.5in"/>
                      <fo:table-column column-width="1.4in"/>
                      <fo:table-column column-width="1.4in"/>
                      <fo:table-column column-width="0.8in"/>
                      <fo:table-column column-width="0.9in"/>
                      <fo:table-column column-width="0.9in"/>
                      <fo:table-column column-width="0.7in"/>

                        <fo:table-body>
                          <fo:table-row>
                            <fo:table-cell border="0.5pt solid black">
                              <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-weight="bold" margin-right="3mm">Attorney Name</fo:block>
                            </fo:table-cell>
                            <fo:table-cell border="0.5pt solid black">
                              <fo:block font-size="10px" margin-left="-2mm" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-weight="bold">*Attorney Designation</fo:block>
                            </fo:table-cell>
                            <fo:table-cell text-align="center" border="0.5pt solid black">
                              <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" start-indent="2mm" font-weight="bold" margin-right="3mm">States Licensed to Practice Law</fo:block>
                            </fo:table-cell>
                            <fo:table-cell border="0.5pt solid black">
                              <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-weight="bold" margin-right="3mm">Annual Hours Worked</fo:block>
                            </fo:table-cell>
                            <fo:table-cell border="0.5pt solid black">
                              <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-weight="bold" start-indent="3mm" margin-right="3mm">Date Joined the Firm</fo:block>
                            </fo:table-cell>
                           <!--  <fo:table-cell border="0.5pt solid black">
                              <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-weight="bold">Prior Acts Date</fo:block>
                            </fo:table-cell>
                            --> <fo:table-cell border="0.5pt solid black">
                              <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-weight="bold" start-indent="2mm" margin-right="3mm"># of Years in Practice</fo:block>
                            </fo:table-cell>
                            <!--  	
									         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-weight="bold">Yrs. of Continuous Prof. Liab. Cov.</fo:block></fo:table-cell>
									         	-->
                          </fo:table-row>
                          <xsl:for-each select="response/attorneys_firm_list_01/data">
                            <fo:table-row>
                              <fo:table-cell border="0.5pt solid black">
                                <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                                  <xsl:value-of select="AttorneyName"/>
                                </fo:block>
                              </fo:table-cell>
                              <fo:table-cell border="0.5pt solid black">
                                <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                                  <xsl:value-of select="AttorneyDesg"/>
                                </fo:block>
                              </fo:table-cell>
                              <fo:table-cell border="0.5pt solid black">
                                <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                                  <xsl:value-of select="LicensedStates"/>
                                </fo:block>
                              </fo:table-cell>
                              <fo:table-cell border="0.5pt solid black">
                                <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                                  <xsl:value-of select="AnnualWorkedHours"/>
                                </fo:block>
                              </fo:table-cell>
                              <fo:table-cell border="0.5pt solid black">
                                <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" margin-right="3mm">
                                  <xsl:value-of select="AttorneyPriorActDate"/>
                                </fo:block>
                              </fo:table-cell>
                             <!--  <fo:table-cell border="0.5pt solid black">
                                <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                                  <xsl:value-of select="PriorActDateAttorneysNew"/>
                                </fo:block>
                              </fo:table-cell>
                              --> <fo:table-cell border="0.5pt solid black">
                                <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                                  <xsl:value-of select="NumberOfYearsInPractice"/>
                                </fo:block>
                              </fo:table-cell>
                              <!-- 
									         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="NumberOfYearsMalpracticeCov"/></fo:block></fo:table-cell>
									         		-->
                            </fo:table-row>
                          </xsl:for-each>
                        </fo:table-body>
                      </fo:table>
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>
          <fo:block space-after="10mm">
            <fo:table>
              <fo:table-column/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell  padding-top="8pt" >
                    <fo:block  font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" start-indent="24pt">
                      *Attorney Designations :

                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                <fo:table-row>
                  <fo:table-cell  >
                    <fo:block  font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" start-indent="24pt">
                      A=Associate, E=Employee, IC=Independent Contractor, OC=Of Counsel, P=Partner, RP=Retired Partner, O=Owner, S=Solo Practitioner

                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>
      <xsl:if test="response/firm_freeform_01/data/IsAOPChange != 'N'">
                         
          <fo:block break-after="page"/>
          </xsl:if>
          <fo:block >
            <fo:table margin-top="1mm" border="0.5pt solid black" background-color="LightGray ">
              <fo:table-column></fo:table-column>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell>
                    <fo:block margin-top="1mm" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" font-size="10px">
                      &#160;&#160;
                      AREA OF PRACTICE
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                <fo:table-row>
                  <fo:table-cell>
                    <fo:block margin-top="1mm"></fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>
          <fo:block >
            <fo:table>
              <fo:table-column  />
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell  padding-top="17pt" >
                  
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm">
                              3.&#160;&#160;a.&#160;&#160;   Has the distribution of your Areas of Practice changed?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
							<xsl:choose>
                            <xsl:when test="response/firm_freeform_01/data/IsAOPChange= 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/firm_freeform_01/data/IsAOPChange = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>                            
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        
                        
                        <fo:table-row>
                          <fo:table-cell>
                          <fo:block>
                          <xsl:if test="response/firm_freeform_01/data/IsAOPChange= 'Y'">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" margin-top="7px">
                              If <fo:inline font-weight="bold" font-style="italic"> "Yes" </fo:inline>, please update the list below:
                            </fo:block>
                            </xsl:if>
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                              &#160;
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                    <!-- <xsl:if test="response/firm_freeform_01/data/IsAOPChange= 'Y'">
                    <fo:block margin-top="3mm" font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      Enter the percentage of revenue for each area below in the past fiscal year. Indicate percentages in whole numbers next to the type of law the firm practices :
					</fo:block>
					</xsl:if>
					 -->
                  </fo:table-cell>


                </fo:table-row>
                
                
              </fo:table-body>
            </fo:table>
          </fo:block>
          
		 
          <xsl:if test="(response/isBeforeLitigation = 'Y') and (response/firm_freeform_01/data/IsAOPChange != 'N') ">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    Please complete the following chart for the past fiscal year, providing a breakdown of the firm’s litigation practice based on case information:
         
         
         
          <fo:table margin-top="1mm"   start-indent="8pt">
            <fo:table-column column-width="3.7in"/>
            <fo:table-column column-width="3.7in"/>
            <fo:table-body>
              <fo:table-row>

                <fo:table-cell>
                  <fo:block>
                    <fo:table margin-top="2mm">
                      <fo:table-column column-width="3.0in"/>
                      <fo:table-column column-width="0.7in" />
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell border="0.5pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-weight="bold">AREA OF PRACTICE</fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.5pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-weight="bold">% OF REVENUE</fo:block>
                          </fo:table-cell>

                        </fo:table-row>
                        <xsl:for-each select="response/aopData_list_01/data">
                          <fo:table-row>
                            <fo:table-cell border="0.5pt solid black">
                              <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                               <xsl:value-of select="DisplaySequence"/>. <xsl:value-of select="AOPDesc"/>
                              </fo:block>
                            </fo:table-cell>
                            <fo:table-cell border="0.5pt solid black">
                              <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                                <xsl:value-of select="percentage"/>
                              </fo:block>
                            </fo:table-cell>

                          </fo:table-row>
                        </xsl:for-each>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:table-cell>
                <fo:table-cell>
                
                
                
                  <fo:block >
                    <fo:table margin-top="2mm">
                      <fo:table-column column-width="3.0in"/>
                      <fo:table-column column-width="0.7in"/>
                      


                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell border="0.5pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-weight="bold">AREA OF PRACTICE</fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.5pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-weight="bold">% OF REVENUE</fo:block>
                          </fo:table-cell>

                        </fo:table-row>
                        <xsl:for-each select="response/aopData_list_02/data">
                          <fo:table-row>
                            <fo:table-cell border="0.5pt solid black">
                              <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              <xsl:value-of select="DisplaySequence"/>.  <xsl:value-of select="AOPDesc"/>
                              </fo:block>
                            </fo:table-cell>
                            <fo:table-cell border="0.5pt solid black">
                              <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                                <xsl:value-of select="percentage"/>
                              </fo:block>
                            </fo:table-cell>

                          </fo:table-row>
                        </xsl:for-each>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                  <fo:block>
		            <fo:table border="0.5pt solid black">
		               <fo:table-column column-width="3.0in"/>
                      <fo:table-column column-width="0.7in"/>
                      
		                <fo:table-body>
		                <fo:table-row>
		                  <fo:table-cell  border="0.5pt solid black">
		                  <fo:block  font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
		                      
							Other Desc:
		                    </fo:block>
		                    
		                  </fo:table-cell>
						 <fo:table-cell  border="0.5pt solid black">
		                  <fo:block  font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
		                      
							<xsl:value-of select="response/AOP_CommentDesc_25"/> 
		                    </fo:block>
		                    
		                  </fo:table-cell>
		
		                </fo:table-row>
		              </fo:table-body>
		             
		               <fo:table-body>
		                <fo:table-row>
		                  <fo:table-cell  border="0.5pt solid black">
		                  <fo:block  font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
		                      
							Total:
		                    </fo:block>
		                    
		                  </fo:table-cell>
		                  <fo:table-cell  border="0.5pt solid black">
		                  <fo:block  font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
		                      
							<xsl:value-of select="response/aop_total"/> %
		                    </fo:block>
		                    
		                  </fo:table-cell>
		
		
		                </fo:table-row>
		              </fo:table-body>             
		            </fo:table>

          </fo:block>
                </fo:table-cell>
              </fo:table-row>
            </fo:table-body>
          </fo:table>
        
        
         </fo:block>
         
         </xsl:if>
         
         
      
      <!--  <xsl:if test="response/isBeforeLitigation='N'">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    Please complete the following plaintiff litigation on providing the approximate largest case size for the past fiscal year  for each area of the firm's
           		 		plaintiff litigation practice:  
         
      
      
          <fo:table margin-top="1mm">
							<fo:table-column column-width="70mm"/>
							<fo:table-column column-width="25mm"/>
							<fo:table-column column-width="65mm"/>
							<fo:table-column column-width="25mm"/>
							<fo:table-body>
								<fo:table-row>
									<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-weight="bold">AREA OF PRACTICE</fo:block></fo:table-cell>
									<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-weight="bold">% OF REVENUE</fo:block></fo:table-cell>
									<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-weight="bold">AREA OF PRACTICE</fo:block></fo:table-cell>
									<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-weight="bold">% OF REVENUE</fo:block></fo:table-cell>
								</fo:table-row>
								<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;1 . Administrative or Regulatory</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_54"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;36 . International</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_42"/> %</fo:block></fo:table-cell>
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;2 . Admiralty and Maritime</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_28"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;37 . Investment Counseling / Money Management</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_15"/> %</fo:block></fo:table-cell>
					         	</fo:table-row>	
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;3 . Alternate Dispute Resolution</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_2"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;38 . Juvenile or Guardianship</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_43"/> %</fo:block></fo:table-cell>
					         	</fo:table-row>	
					         <fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;4 . Anti-trust</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_1"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;39 . Labor Management</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_44"/> %</fo:block></fo:table-cell>
					         	</fo:table-row>	
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;5 . Appellate Practice </fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_4"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;40 . Labor Union</fo:block></fo:table-cell>
					         		<fo:table-cell border="0	.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_17"/> %</fo:block></fo:table-cell>
					         	</fo:table-row>	
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;6 . Aviation </fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_30"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;41 . Litigation - Other - Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_64"/> %</fo:block></fo:table-cell>
					         	</fo:table-row>	
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;7 . Bankruptcy/Insolvency and Reorganization(1)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_3"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;Desc</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/AOP_CommentDesc_56"/> </fo:block></fo:table-cell>
					         	</fo:table-row>	
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;8 . Civil Litigation - Defense </fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_64"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;42 . Litigation Other - Plaintiff (7)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_67"/> %</fo:block></fo:table-cell>
					         	</fo:table-row>	
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;9 . Civil Litigation - Plaintiff (7)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_55"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;Desc</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/AOP_CommentDesc_65"/> </fo:block></fo:table-cell>
					         	</fo:table-row>	
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;10 . Civil Rights or Discrimination</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_4"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;43 . Mass Tort Litigation / Class Actions -Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_59"/> %</fo:block></fo:table-cell>
					         	</fo:table-row>
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;11 . Collections / Repossession</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_31"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;44 . Mass Tort Litigation / Class Actions -Plaintiff (7)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_59"/> %</fo:block></fo:table-cell>
					         	</fo:table-row>
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;12 . Communications / Media</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_32"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;45 . Medical Malpractice - Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_69"/> %</fo:block></fo:table-cell>
					         	</fo:table-row>	
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;13 . Construction</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_33"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;46 . Medical Malpractice - Plaintiff (7)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_60"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         	
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;14 . Construction Litigation - Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_65"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;47 . Mergers and Acquisitions</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_46"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;15 . Construction Litigation - Plaintiff (7)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_56"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;48 . Natural Resources</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_16"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;16 . Copyright / Trademark (3)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_6"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;49 . Non-Medical Malpractice - Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_70"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;17 . Corporate / Commercial / Business Litigation- Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_66"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;50 . Non-Medical Malpractice - Plaintiff (7)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_61"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;18 . Corporate / Commercial / Business Litigation- Plaintiff (7)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_57"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;51 . Non-Profit / Charities</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_47"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;19 . Corporate / Commercial/Business</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_5"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;52 . Patent</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_48"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;20 . Creditor Debtor Rights</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_34"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;53 . Personal Injury Litigation - Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_71"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;21 . Criminal Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_35"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;54 . Personal Injury Litigation - Plaintiff (7)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_62"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;22 . Criminal Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_7"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;55 . Product Liability Litigation - Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_72"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;23 . Education</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_36"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;56 . Product Liability Litigation - Plaintiff (7)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_63"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;24 . Elder Law</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_9"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;57 . Real Estate Commercial (8)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_20"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;25 . Employee Benefits (ERISA)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_11"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;58 . Real Estate Residential (8)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_27"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;26 . Employment</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_37"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;59 . Securities</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_21"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;27 . Entertainment / Sports</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_38"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;60 . Social Security / Disability</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_39"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;28 . Environmental</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_10"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;61 . Tax (9)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_22"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;29 . Family Law (4)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_8"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;62 . Traffic or DUI/DWI Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_50"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;30 . Financial Institution/Banking/Finance (5)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_12"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;63 . Trusts / Estates / Wills / Probate (10)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_24"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;31 . Government / Municipal / Zoning (6)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_13"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;64 . Utilities</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_51"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;32 . Healthcare</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_39"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;65 . Workers Compensation Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_52"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;33 . Immigration</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_40"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;66 . Workers Compensation Plaintiff</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_53"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;34 . Immigration</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_14"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;67 . Other</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_25"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;35 . Insurance Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_41"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;Other Desc:</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_24"/> </fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;13 . Construction</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_33"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;Z. Other (please describe)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/AOP_PercentageValue_24"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>
					         	
					         	
					         	
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"></fo:block></fo:table-cell>
					         		
					         	<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;<xsl:value-of select="response/AOP_CommentDesc_24"/></fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"></fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         	
					         	
					         	
					         		
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"></fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"></fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-weight="bold" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;Total (must equal 100%)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aop_total"/> %</fo:block></fo:table-cell>
					         	</fo:table-row>							
							</fo:table-body>
						</fo:table>
         
         
         </fo:block>
         </xsl:if>
        -->  
         
         
           <!--  <xsl:if test="(response/isBeforeLitigation='N') and  (response/firm_freeform_01/data/IsAOPChange != 'N') "> -->
        
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <!-- Please complete the following plaintiff litigation on providing the approximate largest case size for the past fiscal year  for each area of the firm's
           		 		plaintiff litigation practice:   -->
         
           			   <fo:table margin-top="1mm">
							<fo:table-column column-width="70mm"/>
							<fo:table-column column-width="25mm"/>
							<fo:table-column column-width="65mm"/>
							<fo:table-column column-width="25mm"/>
							<fo:table-body>
								<fo:table-row>
									<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-weight="bold">AREA OF PRACTICE</fo:block></fo:table-cell>
									<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-weight="bold">% OF REVENUE</fo:block></fo:table-cell>
									<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-weight="bold">AREA OF PRACTICE</fo:block></fo:table-cell>
									<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-weight="bold">% OF REVENUE</fo:block></fo:table-cell>
								</fo:table-row>
								<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;1 . Administrative or Regulatory</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_54"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;36 . International</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_42"/> %</fo:block></fo:table-cell>
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;2 . Admiralty and Maritime</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_28"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;37 . Investment Counseling / Money Management</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_15"/> %</fo:block></fo:table-cell>
					         	</fo:table-row>	
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;3 . Alternate Dispute Resolution</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_2"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;38 . Juvenile or Guardianship</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_43"/> %</fo:block></fo:table-cell>
					         	</fo:table-row>	
					         <fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;4 . Anti-trust</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_1"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;39 . Labor Management</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_44"/> %</fo:block></fo:table-cell>
					         	</fo:table-row>	
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;5 . Appellate Practice </fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_29"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;40 . Labor Union</fo:block></fo:table-cell>
					         		<fo:table-cell border="0	.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_45"/> %</fo:block></fo:table-cell>
					         	</fo:table-row>	
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;6 . Aviation </fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_30"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;41 . Litigation - Other - Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_58"/> %</fo:block></fo:table-cell>
					         	</fo:table-row>	
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;7 . Bankruptcy/Insolvency and Reorganization(1)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_3"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;Desc</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/AOP_CommentDesc_3"/> </fo:block></fo:table-cell>
					         	</fo:table-row>	
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;8 . Civil Litigation - Defense </fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_64"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;42 . Litigation Other - Plaintiff (7)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_67"/> %</fo:block></fo:table-cell>
					         	</fo:table-row>	
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;9 . Civil Litigation - Plaintiff (7)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_55"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;Desc</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/AOP_CommentDesc_55"/> </fo:block></fo:table-cell>
					         	</fo:table-row>	
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;10 . Civil Rights or Discrimination</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_4"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;43 . Mass Tort Litigation / Class Actions -Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_68"/> %</fo:block></fo:table-cell>
					         	</fo:table-row>
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;11 . Collections / Repossession</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_31"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;44 . Mass Tort Litigation / Class Actions -Plaintiff (7)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_59"/> %</fo:block></fo:table-cell>
					         	</fo:table-row>
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;12 . Communications / Media</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_32"/> %</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;45 . Medical Malpractice - Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_69"/> %</fo:block></fo:table-cell>
					         	</fo:table-row>	
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;13 . Construction</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_33"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;46 . Medical Malpractice - Plaintiff (7)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_60"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         	
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;14 . Construction Litigation - Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_65"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;47 . Mergers and Acquisitions</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_46"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;15 . Construction Litigation - Plaintiff (7)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_56"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;48 . Natural Resources</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_16"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;16 . Copyright / Trademark (3)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_6"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;49 . Non-Medical Malpractice - Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_70"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;17 . Corporate / Commercial / Business Litigation- Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_66"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;50 . Non-Medical Malpractice - Plaintiff (7)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_61"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;18 . Corporate / Commercial / Business Litigation- Plaintiff (7)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_57"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;51 . Non-Profit / Charities</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_47"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;19 . Corporate / Commercial/Business</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_5"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;52 . Patent</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_48"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;20 . Creditor Debtor Rights</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_34"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;53 . Personal Injury Litigation - Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_71"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;21 . Criminal Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_35"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;54 . Personal Injury Litigation - Plaintiff (7)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_62"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         	 	<fo:table-row>							
					         		<!--<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;22 . Criminal Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_7"/> %</fo:block></fo:table-cell>
					         		-->
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;23 . Education</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_36"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;55 . Product Liability Litigation - Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_72"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	 
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;24 . Elder Law</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_9"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;56 . Product Liability Litigation - Plaintiff (7)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_63"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;25 . Employee Benefits (ERISA)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_11"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;57 . Real Estate Commercial (8)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_20"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;26 . Employment</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_37"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;58 . Real Estate Residential (8)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_27"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;27 . Entertainment / Sports</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_38"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;59 . Securities and/or Security Litigation</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_21"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;28 . Environmental</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_10"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;60 . Social Security / Disability</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_49"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;29 . Family Law (4)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_8"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;61 . Tax (9)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_22"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;30 . Financial Institution/Banking/Finance (5)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_12"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;62 . Traffic or DUI/DWI Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_50"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;31 . Government / Municipal / Zoning (6)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_13"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;63 . Trusts / Estates / Wills / Probate (10)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_24"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;32 . Healthcare</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_39"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;64 . Utilities</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_51"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;34 . Immigration</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_14"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;65 . Workers Compensation Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_52"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<!-- <fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;33 . Immigration</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_40"/> %</fo:block></fo:table-cell>
					         		 -->
					         		 
					         		 <fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;35 . Insurance Defense</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_41"/> %</fo:block></fo:table-cell>
					         		 
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;66 . Workers Compensation Plaintiff</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_53"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">&#160;&#160;</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;67 . Other</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_25"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	
					         		<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">&#160;&#160;</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;Other Desc:</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/AOP_CommentDesc_25"/> </fo:block></fo:table-cell>
					         		
					         	</fo:table-row>	
					         		<!-- <fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;13 . Construction</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aopPercentage_33"/> %</fo:block></fo:table-cell>
					         		
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;Z. Other (please describe)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/AOP_PercentageValue_24"/> %</fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row> -->
					         	
					         	
					         	
					         	<!-- <fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"></fo:block></fo:table-cell>
					         		
					         	<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;<xsl:value-of select="response/AOP_CommentDesc_24"/></fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"></fo:block></fo:table-cell>
					         		
					         		
					         		
					         	</fo:table-row>	 -->
					         	
					         	
					         	
					         		
					         	<fo:table-row>							
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"></fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"></fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-weight="bold" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">&#160;&#160;Total (must equal 100%)</fo:block></fo:table-cell>
					         		<fo:table-cell border="0.5pt solid black"><fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center"><xsl:value-of select="response/aop_total"/> %</fo:block></fo:table-cell>
					         	</fo:table-row>							
							</fo:table-body>
						</fo:table>
                </fo:block>
             <!--   </xsl:if> -->
         
          <fo:block>
            
			   
			   <fo:table start-indent="10pt">
              <fo:table-column column-width="7.5in" />
             <fo:table-body>
                <fo:table-row>
                
                  <fo:table-cell  padding-top="5pt" >
                    <fo:block  font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      If you practice in any area(s) above with a numerical notation(s), complete the associated Supplement as follows :

                    </fo:block>
                  </fo:table-cell>


                </fo:table-row>
              </fo:table-body>
            </fo:table>

          </fo:block>
          <fo:block   border="0.9pt solid black"  start-indent="16pt" background-color="LightGray">
            <fo:table margin-top="1mm">
              <fo:table-column column-width="2in" />
              <fo:table-column column-width="1.8in"  />
              <fo:table-column column-width="1.3in"  />
              <fo:table-column  column-width="2.1in" />
              <fo:table-body  >
                <fo:table-row>
                  <fo:table-cell  padding-top="5pt" >
                    <fo:block  font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      (1) Bankruptcy
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  padding-top="5pt" >
                    <fo:block  font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      (4) Family Law
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  padding-top="5pt" >
                    <fo:block  font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      (7) Plaintiff Litigation
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  padding-top="5pt" >
                    <fo:block  font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      (10) Trusts, Wills, Estate, Probate
                    </fo:block>
                  </fo:table-cell>

                </fo:table-row>
                <fo:table-row>
                  <fo:table-cell  padding-top="5pt" >
                    <fo:block  font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      (2) Collections / Repossession
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  padding-top="5pt" >
                    <fo:block  font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      (5) Financial Institution
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  padding-top="5pt" >
                    <fo:block  font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      (8) Real Estate
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  padding-top="5pt" >
                    <fo:block  font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
						(11) Corporate/Commercial/Business
                    </fo:block>
                  </fo:table-cell>

                </fo:table-row>
                <fo:table-row>
                  <fo:table-cell  padding-top="5pt"  padding-bottom="5pt">
                    <fo:block  font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      (3) Copyright / Trademark
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  padding-top="5pt"  padding-bottom="5pt">
                    <fo:block  font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      (6) Government
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  padding-top="5pt"   padding-bottom="5pt">
                    <fo:block  font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      (9) Tax
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  padding-top="5pt" padding-bottom="5pt">
                    <fo:block  font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">

                    </fo:block>
                  </fo:table-cell>

                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>
          
          
     <!--   </xsl:if> -->
       <fo:block margin-top="6px">
			<fo:list-block>
				<fo:list-item >
                <fo:list-item-label>
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">3.</fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" >
                             b.&#160;&#160; Does any aspect of your practice or professional services relate to cannabis or the cannabis industry in any way?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="2mm" >
							<xsl:choose>
                            <xsl:when test="response/firm_freeform_01/data/isCannibSuppPage = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/firm_freeform_01/data/isCannibSuppPage = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid" start-indent="0.2in">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" margin-bottom="10px" start-indent="0.25in">
                    If any aspect of your practice or professional services relates to cannabis or the cannabis industry in any way please complete the <fo:inline font-weight="bold">Cannabis Supplement</fo:inline>.
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
			</fo:list-block>
			</fo:block>

          <fo:block break-after="page"/>


          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm" margin-bottom="20px">
            <fo:table border="0.9pt solid black">
              <fo:table-column/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell border="0.9pt solid black" background-color="LightGray">
                    <fo:block margin-top="1mm" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" font-size="10px">
                     CLAIMS
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>

          <fo:block space-after="3mm">
            <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
              <fo:list-item>
                <fo:list-item-label>
                  <fo:block padding-top="-1px">
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">4.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="7mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="3mm">
                    After inquiry of all attorneys and staff of the firm, within the past year have any past or present personnel:
                  </fo:block>
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify">
                              a.&#160; been the subject of any regulatory investigation or inquiry; suspended or disbarred 
                            </fo:block>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="3mm" start-indent="12mm">
                              from practice; orcharged, indicted or been convicted of any criminal charge?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm">
							<xsl:choose>
                            <xsl:when test="response/firm_freeform_01/data/IsPersonnelBeSubOfAnyInvest = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/firm_freeform_01/data/IsPersonnelBeSubOfAnyInvest = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>


                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                  <xsl:if test="response/firm_freeform_01/data/IsPersonnelBeSubOfAnyInvest != 'N' and (response/StatusDesc != 'Issued' or response/firm_freeform_01/data/IsPersonnelBeSubOfAnyInvest = 'Y')">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="7.5in"/>
                      
                      <fo:table-body>
                        <fo:table-row>
                         
                          <fo:table-cell display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" margin-bottom="7px">
                              If <fo:inline font-style="italic" font-weight="bold"> "Yes" </fo:inline>, please provide details and dates:
                            </fo:block>
                          </fo:table-cell>
                          
                        </fo:table-row>
						
						<fo:table-row>
                         <fo:table-cell display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left"	border-bottom-width="0.9pt" border-bottom-style="solid"	border-bottom-color="black" margin-bottom="10px">
                              <xsl:value-of select="response/firm_freeform_01/data/PersonnelBeSubOfAnyInvestDate"></xsl:value-of> &#160; - &#160; <xsl:value-of select="response/firm_freeform_01/data/PersonnelBeSubOfAnyInvestDetails"></xsl:value-of>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        

                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                  </xsl:if>

                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify">
                              b.&#160; know of any professional liability claims made against the firm, its affiliates or its 
                            </fo:block>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="3mm" start-indent="12mm">
                             personnel?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm">
							<xsl:choose>
                            <xsl:when test="response/firm_freeform_01/data/IsLawyerProfLiabClaimAgntAppl = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/firm_freeform_01/data/IsLawyerProfLiabClaimAgntAppl = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>

                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify">
                              c.&#160; become aware of any act, error or omission or fee dispute which might become  
                            </fo:block>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="3mm" start-indent="12mm">
                             the basis of a claim against the firm or its personnel?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
							<xsl:choose>
                            <xsl:when test="response/firm_freeform_01/data/IsAnyActOmmBecomeClaimAgntFirm = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/firm_freeform_01/data/IsAnyActOmmBecomeClaimAgntFirm = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" space-after="3mm">
                    NOTE: THE POLICY FOR WHICH THIS APPLICATION IS BEING MADE SHALL NOT APPLY TO ANY INCIDENTS OR CLAIMS DETAILED OR WHICH SHOULD HAVE BEEN DETAILED IN QUESTION 4 a, b or c ABOVE.
                  </fo:block>
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-style="italic" space-after="3mm">
                    If <fo:inline font-weight="bold"> "Yes" </fo:inline> to 4 b or c above, complete the  <fo:inline font-weight="bold"> CLAIM SUPPLEMENT </fo:inline> for each claim or potential claim.
                  </fo:block>

                </fo:list-item-body>
              </fo:list-item>
            </fo:list-block>
          </fo:block>
              <fo:block page-break-before="always"/>
              
	              <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm" margin-top="30px" margin-bottom="10px">
					<fo:table border="0.2pt solid black">
						<fo:table-column/>
						<fo:table-body>
							<fo:table-row>
								<fo:table-cell border="0.2pt solid black" background-color="LightGray">
									<fo:block margin-top="1mm" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" font-size="10px">
				                              ELECTRONIC SELECTION / REJECTION OPTION
				                            </fo:block>
								</fo:table-cell>
							</fo:table-row>
						</fo:table-body>
					</fo:table>
				</fo:block> 
                  
                  
                <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" margin-top="10px">
					Your insurer may be required by law to obtain consent from insureds prior to engaging in any electronic delivery of insurance policies and/or other supporting documents in connection with the policy. You have the right to:
				</fo:block>
				<fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
					<fo:table border="0.2pt solid white">
						<fo:table-column column-width="0.5in"/>
						<fo:table-column column-width="7.0in"/>
						<fo:table-body>
							<fo:table-row>
								<fo:table-cell><fo:block>&#160;</fo:block></fo:table-cell>
								<fo:table-cell>
									<fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify">
									 •	Select electronic delivery. 
									</fo:block>
								</fo:table-cell>
							</fo:table-row>
							<fo:table-row>
								<fo:table-cell><fo:block>&#160;</fo:block></fo:table-cell>
								<fo:table-cell>
									<fo:block margin-top="8px" font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify">
									 •	Select electronic delivery and paper delivery. 
									</fo:block>
								</fo:table-cell>
							</fo:table-row>
							<fo:table-row>
								<fo:table-cell><fo:block>&#160;</fo:block></fo:table-cell>
								<fo:table-cell>
									<fo:block margin-top="8px" font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify">
									 •	Reject electronic delivery. 
									</fo:block>
								</fo:table-cell>
							</fo:table-row>
							<fo:table-row>
								<fo:table-cell><fo:block>&#160;</fo:block></fo:table-cell>
								<fo:table-cell>
									<fo:block margin-top="8px" font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify">
									 •	Withdraw your consent if you decide you no longer want to receive electronic delivery of your insurance policy and/or other supporting documents in connection with your insurance policy. 
									</fo:block>
								</fo:table-cell>
							</fo:table-row>
						</fo:table-body>
					</fo:table>
				</fo:block>
                  
                  
                  <fo:block>
					<fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
		              	<fo:list-item>
							<fo:list-item-label>
								<fo:block margin-top="8px" padding-top="-1.5px">
									<fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">1.</fo:inline>
								</fo:block>
							</fo:list-item-label>
							<fo:list-item-body start-indent="3mm">
								<fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
									<fo:table border="0.2pt solid white">
										<fo:table-column column-width="6.0in"/>
										<fo:table-column column-width="1.5in"/>
										<fo:table-body>
											<fo:table-row>
												<fo:table-cell>
													<fo:block font-weight="bold" margin-top="8px" font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm">
						                              SELECTION OF ELECTRONIC INSURANCE POLICY DELIVERY OPTION
						                            </fo:block>
												</fo:table-cell>
												<fo:table-cell text-align="right">
													<fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
														<xsl:choose>
															<xsl:when test="response/ElectronicInsurance_list_01/data/isElectronicInsurance = 'Y'">
						                            			Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
															</xsl:when>
															<xsl:when test="response/ElectronicInsurance_list_01/data/isElectronicInsurance = 'N'">
						                            			Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
															</xsl:when>
															<xsl:otherwise>
					                            				Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
															</xsl:otherwise>
														</xsl:choose>
													</fo:block>
												</fo:table-cell>
											</fo:table-row>
										</fo:table-body>
									</fo:table>
								</fo:block>
								<fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"  space-after="4mm">
								I select the option to receive the following documents in connection with my insurance policy electronically, for myself and all those covered under the policy. I acknowledge I may no longer receive paper copies of my insurance policy, unless I advise my insurer to continue to provide paper copies in addition to electronic copies.
								</fo:block>
							</fo:list-item-body>
						</fo:list-item>
						
              			<fo:list-item>
							<fo:list-item-label>
								<fo:block margin-top="8px" padding-top="-1.5px">
									<fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">2.</fo:inline>
								</fo:block>
							</fo:list-item-label>
							<fo:list-item-body start-indent="3mm">
								<fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
									<fo:table border="0.2pt solid white">
										<fo:table-column column-width="6.0in"/>
										<fo:table-column column-width="1.5in"/>
										<fo:table-body>
											<fo:table-row>
												<fo:table-cell>
													<fo:block font-weight="bold" margin-top="8px" font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm">
						                              SELECTION OF ELECTRONIC DELIVERY AND PAPER DELIVERY OPTION
						                            </fo:block>
												</fo:table-cell>
												<fo:table-cell text-align="right">
													<fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
														<xsl:choose>
															<xsl:when test="response/ElectronicInsurance_list_01/data/isElectronicAndPaperDelivery = 'Y'">
						                            			Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
															</xsl:when>
															<xsl:when test="response/ElectronicInsurance_list_01/data/isElectronicAndPaperDelivery = 'N'">
						                            			Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
															</xsl:when>
															<xsl:otherwise>
					                            				Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
															</xsl:otherwise>
														</xsl:choose>
													</fo:block>
												</fo:table-cell>
											</fo:table-row>
										</fo:table-body>
									</fo:table>
								</fo:block>
								<fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"  space-after="4mm">
								I select the option to receive both electronic and paper copies of my insurance policy and/or other supporting documents in connection with my insurance policy, for myself and all those covered under the policy.
								</fo:block>
							</fo:list-item-body>
						</fo:list-item>
						
						<fo:list-item>
							<fo:list-item-label>
								<fo:block margin-top="8px" padding-top="-1.5px">
									<fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">3.</fo:inline>
								</fo:block>
							</fo:list-item-label>
							<fo:list-item-body start-indent="3mm">
								<fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
									<fo:table border="0.2pt solid white">
										<fo:table-column column-width="6.0in"/>
										<fo:table-column column-width="1.5in"/>
										<fo:table-body>
											<fo:table-row>
												<fo:table-cell>
													<fo:block font-weight="bold" margin-top="8px" font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm">
						                              REJECTION OF ELECTRONIC DELIVERY OPTION
						                            </fo:block>
												</fo:table-cell>
												<fo:table-cell text-align="right">
													<fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
														<xsl:choose>
															<xsl:when test="response/ElectronicInsurance_list_01/data/isElectronicDeliveryRejection = 'Y'">
						                            			Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
															</xsl:when>
															<xsl:when test="response/ElectronicInsurance_list_01/data/isElectronicDeliveryRejection = 'N'">
						                            			Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
															</xsl:when>
															<xsl:otherwise>
					                            				Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
															</xsl:otherwise>
														</xsl:choose>
													</fo:block>
												</fo:table-cell>
											</fo:table-row>
										</fo:table-body>
									</fo:table>
								</fo:block>
								<fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"  space-after="4mm">
								I reject the option to receive my insurance policy and/or other supporting documents in connection with my insurance policy electronically, for myself and all those covered under the policy. I will continue to receive paper copies of such documents.
								</fo:block>
							</fo:list-item-body>
						</fo:list-item>
						
						<!-- <fo:list-item>
							<fo:list-item-label>
								<fo:block margin-top="8px" padding-top="-1.5px">
									<fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">4.</fo:inline>
								</fo:block>
							</fo:list-item-label>
							<fo:list-item-body start-indent="3mm">
								<fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
									<fo:table border="0.2pt solid white">
										<fo:table-column column-width="6.0in"/>
										<fo:table-column column-width="1.5in"/>
										<fo:table-body>
											<fo:table-row>
												<fo:table-cell>
													<fo:block font-weight="bold" margin-top="8px" font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm">
						                              WITHDRAWAL OF CONSENT OF ELECTRONIC DELIVERY
						                            </fo:block>
												</fo:table-cell>
												<fo:table-cell text-align="right">
													<fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
														<xsl:choose>
															<xsl:when test="response/ElectronicInsurance_list_01/data/isElectronicDeliveryWithdrawalConsent = 'Y'">
						                            			Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
															</xsl:when>
															<xsl:when test="response/ElectronicInsurance_list_01/data/isElectronicDeliveryWithdrawalConsent = 'N'">
						                            			Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
															</xsl:when>
															<xsl:otherwise>
					                            				Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
															</xsl:otherwise>
														</xsl:choose>
													</fo:block>
												</fo:table-cell>
											</fo:table-row>
										</fo:table-body>
									</fo:table>
								</fo:block>
								<fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"  space-after="4mm">
								I withdraw my previous consent of electronic delivery of my insurance policy and/or other supporting documents in connection with my insurance policy, for myself and all those covered under the policy. I elect to receive paper copies of such documents in the future.
								</fo:block>
							</fo:list-item-body>
						</fo:list-item> -->
						
					</fo:list-block>
				</fo:block>
				<fo:block  font-weight="bold" font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" space-after="4mm" margin-top="10px">
					ELECTRONIC DELIVERY DISCLOSURE
				</fo:block>
				<fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" margin-top="10px">
					The policyholder who elects to allow for insurance policy and/or other supporting documents in connection with the insurance policy to be sent to the electronic mail address provided should be diligent in updating the electronic mail address provided to the insurer in the event that the address should change.
				</fo:block>
              <fo:block page-break-before="always"/>
		  
		<fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm" margin-bottom="20px">
            <fo:table border="0.9pt solid black">
              <fo:table-column/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell border="0.9pt solid black" background-color="LightGray">
                    <fo:block margin-top="1mm" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" font-size="10px">
                     UPDATES TO FIRM INFORMATION
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>
		  
          <fo:block space-after="3mm">
            <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
              <fo:list-item margin-top="8px">
                <fo:list-item-label>
                  <fo:block margin-top="9px">
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">5.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="4mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="3mm" margin-top="10px">
                              What was your estimated revenue for last year (most current completed year)?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm">
                              &#160;
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm" margin-top="10px">
                      <fo:table border="0.9pt solid white">
                        <fo:table-column column-width="2.5in"/>
                        <fo:table-column column-width="2.5in"/>
                        <fo:table-column column-width="2.5in"/>
                        <fo:table-body>
                          <fo:table-row>
                  <fo:table-cell  padding-top="5pt" >
                    <fo:block  font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      
                        <fo:block>
                          
                        <xsl:choose>
                       <xsl:when test="response/firm_freeform_01/data/AnnualRevenueSequence=1">
                        <fo:block>
                          <fo:inline font-family="ZapfDingbats" font-size="8pt"
                            border="1pt black solid">&#x2714;</fo:inline>&#160;  $0-$100,000
                        </fo:block>
                       </xsl:when>
                       <xsl:otherwise>
                       <fo:block>
                          <fo:inline font-family="ZapfDingbats" font-size="8pt"
                            border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>&#160; $0-$100,000
                        </fo:block>
                       </xsl:otherwise>
                       </xsl:choose>
                            
                           
						</fo:block>
                      
                    </fo:block>
                  </fo:table-cell>
                                    <fo:table-cell  padding-top="5pt" >
                    <fo:block  font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      
                        <fo:block>
                        
	                        <xsl:choose>
	                       <xsl:when test="response/firm_freeform_01/data/AnnualRevenueSequence=2">
	                        <fo:block>
	                          <fo:inline font-family="ZapfDingbats" font-size="8pt"
	                            border="1pt black solid">&#x2714;</fo:inline> &#160;  $100,000-$250,000
	                        </fo:block>
	                       </xsl:when>
	                       <xsl:otherwise>
	                       <fo:block>
	                          <fo:inline font-family="ZapfDingbats" font-size="8pt"
	                            border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>&#160; $100,000-$250,000
	                        </fo:block>
	                       </xsl:otherwise>
	                       </xsl:choose>
                        
						</fo:block>
						
						
						
						
						
                      
                    </fo:block>
                  </fo:table-cell>
				                    <fo:table-cell  padding-top="5pt" >
                    <fo:block  font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      
                        <fo:block>
                        
                        <xsl:choose>
	                       <xsl:when test="response/firm_freeform_01/data/AnnualRevenueSequence=3">
	                        <fo:block>
	                          <fo:inline font-family="ZapfDingbats" font-size="8pt"
                            border="1pt black solid">&#x2714;</fo:inline> &#160; $250,000-$500,000
	                        </fo:block>
	                       </xsl:when>
	                       <xsl:otherwise>
	                       <fo:block>
	                          <fo:inline font-family="ZapfDingbats" font-size="8pt"
	                            border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>&#160; $250,000-$500,000
	                        </fo:block>
	                       </xsl:otherwise>
	                       </xsl:choose>
                        
                        
                        
                        
                        
                        
                          
						</fo:block>
                      
                    </fo:block>
                  </fo:table-cell>


                </fo:table-row>

                          <fo:table-row>
                  <fo:table-cell  padding-top="5pt" >
                    <fo:block  font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      
                        <fo:block>
                        
                          <xsl:choose>
	                       <xsl:when test="response/firm_freeform_01/data/AnnualRevenueSequence=4">
	                        <fo:block>
	                         <fo:inline font-family="ZapfDingbats" font-size="8pt"
                            border="1pt black solid">&#x2714;</fo:inline> &#160; $500,000-$750,000
	                        </fo:block>
	                       </xsl:when>
	                       <xsl:otherwise>
	                       <fo:block>
	                          <fo:inline font-family="ZapfDingbats" font-size="8pt"
	                            border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>&#160; $500,000-$750,000
	                        </fo:block>
	                       </xsl:otherwise>
	                       </xsl:choose>
                        
                        
                          
						</fo:block>
                      
                    </fo:block>
                  </fo:table-cell>
                                    <fo:table-cell  padding-top="5pt" >
                    <fo:block  font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      
                        <fo:block>
                        
                         <xsl:choose>
	                       <xsl:when test="response/firm_freeform_01/data/AnnualRevenueSequence=5">
	                        <fo:block>
	                         <fo:inline font-family="ZapfDingbats" font-size="8pt"
                            border="1pt black solid">&#x2714;</fo:inline> &#160;   $750,000-$1,000,000
	                        </fo:block>
	                       </xsl:when>
	                       <xsl:otherwise>
	                       <fo:block>
	                          <fo:inline font-family="ZapfDingbats" font-size="8pt"
	                            border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>&#160; $750,000-$1,000,000
	                        </fo:block>
	                       </xsl:otherwise>
	                       </xsl:choose>
                        
                          
						</fo:block>
                      
                    </fo:block>
                  </fo:table-cell>
				                    <fo:table-cell  padding-top="5pt" >
                    <fo:block  font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      
                        <fo:block>
                        
                        
                          <xsl:choose>
	                       <xsl:when test="response/firm_freeform_01/data/AnnualRevenueSequence=6">
	                        <fo:block>
	                         <fo:inline font-family="ZapfDingbats" font-size="8pt"
                            border="1pt black solid">&#x2714;</fo:inline> &#160;  $1,000,000+
	                        </fo:block>
	                       </xsl:when>
	                       <xsl:otherwise>
	                       <fo:block>
	                          <fo:inline font-family="ZapfDingbats" font-size="8pt"
	                            border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>&#160; $1,000,000+
	                        </fo:block>
	                       </xsl:otherwise>
	                       </xsl:choose>
                          
						</fo:block>
                      
                    </fo:block>
                  </fo:table-cell>


                </fo:table-row>                        
                        </fo:table-body>
                      </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>



              <fo:list-item>
                <fo:list-item-label>
                  <fo:block margin-top="9px">
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">6.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="4mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="3mm" margin-top="10px">
                              In the past year have you acquired or merged with another firm?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm" margin-top="10px">
							<xsl:choose>
                            <xsl:when test="response/firm_freeform_01/data/IsFirmMergedWithOtherFirm = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/firm_freeform_01/data/IsFirmMergedWithOtherFirm = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>


                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
					<xsl:if test="response/firm_freeform_01/data/IsFirmMergedWithOtherFirm != 'N' and (response/StatusDesc != 'Issued' or response/firm_freeform_01/data/IsFirmMergedWithOtherFirm = 'Y')">
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              a. &#160;  &#160; If <fo:inline font-weight="bold" font-style="bold"> "Yes" </fo:inline>, were you the majority successor in interest to the financial assets and liabilities 
                            </fo:block>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="3mm" start-indent="10mm">
                              of the acquired or merged firm?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm">

								<xsl:choose>
	                            <xsl:when test="response/firm_freeform_01/data/IsApplIntToFinanAssests = 'Y'">
	                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
	                            </xsl:when>
	                            <xsl:when test="response/firm_freeform_01/data/IsApplIntToFinanAssests = 'N'">
	                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
	                            </xsl:when>
	                            <xsl:otherwise>
	                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
	                            
	                            </xsl:otherwise>
	                            </xsl:choose> 
                             </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="3mm">
                              b. &#160;  &#160; If <fo:inline font-weight="bold" font-style="bold"> "Yes" </fo:inline>, do you desire coverage for this entity as a predecessor firm?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm" >
								<xsl:choose>
	                            <xsl:when test="response/firm_freeform_01/data/IsFirmCoverageForPreceedorFirms = 'Y'">
	                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
	                            </xsl:when>
	                            <xsl:when test="response/firm_freeform_01/data/IsFirmCoverageForPreceedorFirms = 'N'">
	                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
	                            </xsl:when>
	                            <xsl:otherwise>
	                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
	                            
	                            </xsl:otherwise>
	                            </xsl:choose>



                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="3mm" start-indent="10mm" >
                              If <fo:inline font-weight="bold" font-style="bold"> "Yes" </fo:inline>, to a or b above, complete the <fo:inline font-weight="bold" font-style="bold"> Predecessor Firm Supplement. </fo:inline>,
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border-bottom="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm">

                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        </xsl:if>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item>
                <fo:list-item-label>
                  <fo:block margin-top="10px">
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">7.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="4mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="3mm" margin-top="10px">
                              In the past year have you served as general counsel, CEO, chairman, president, officer, director or member of an internal committee for a publicly traded company or any financial institution?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm" margin-top="10px">
								<xsl:choose>
	                            <xsl:when test="response/firm_freeform_01/data/isServedAsCEOChairmanPresident = 'Y'">
	                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
	                            </xsl:when>
	                            <xsl:when test="response/firm_freeform_01/data/isServedAsCEOChairmanPresident = 'N'">
	                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
	                            </xsl:when>
	                            <xsl:otherwise>
	                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
	                            
	                            </xsl:otherwise>
	                            </xsl:choose>


                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item>
                <fo:list-item-label>
                  <fo:block margin-top="8px">
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">8.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="4mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="3mm" margin-top="10px">
                              At any time during the past year has any client of the firm represented more than 50% of the firm’s annual revenue?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm" margin-top="10px">
								<xsl:choose>
	                            <xsl:when test="response/firm_freeform_01/data/IsFirmHaveClientMoreThan25PercentOfBilling = 'Y'">
	                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
	                            </xsl:when>
	                            <xsl:when test="response/firm_freeform_01/data/IsFirmHaveClientMoreThan25PercentOfBilling = 'N'">
	                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
	                            </xsl:when>
	                            <xsl:otherwise>
	                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
	                            
	                            </xsl:otherwise>
	                            </xsl:choose>

                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                  <xsl:if test="response/firm_freeform_01/data/IsFirmHaveClientMoreThan25PercentOfBilling != 'N' and (response/StatusDesc != 'Issued' or response/firm_freeform_01/data/IsFirmHaveClientMoreThan25PercentOfBilling = 'Y')">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-column column-width="1.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-column column-width="1.0in"/>
                      <fo:table-column column-width="0.1in"/>
                      <fo:table-column column-width="0.4in"/>
                      <fo:table-column column-width="1.0in"/>
                      <fo:table-column column-width="0.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="2mm">
                              Client Name:
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell display-align="after" border-bottom="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="2mm">
								<xsl:value-of select="response/firm_freeform_01/data/ClientNameFirstLargestRevenueClient"/>
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="2mm">
                              Services Provided:
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell display-align="after" border-bottom="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="2mm">
								<xsl:value-of select="response/firm_freeform_01/data/ServicesRenderedFirstLargestRevenueClient"/>
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="2mm">

                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell display-align="after" border-bottom="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="2mm">
						<xsl:value-of select="response/firm_freeform_01/data/PercentFromFirstLargestRevenueClient"/>
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="2mm">
                              % &#160; &#160; Year:
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell display-align="after" border-bottom="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="2mm">
                             <xsl:value-of select="response/firm_freeform_01/data/DateRenderedFirstLargestRevenueClient"/>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        <fo:table-row>
                          <fo:table-cell display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="2mm">
                              Client Name:
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell display-align="after" border-bottom="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="2mm">
							<xsl:value-of select="response/firm_freeform_01/data/ClientNameSecondLargestRevenueClient"/>
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="2mm">
                              Services Provided:
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell display-align="after" border-bottom="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="2mm">
							<xsl:value-of select="response/firm_freeform_01/data/ServicesRenderedSecondLargestRevenueClient"/>
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="2mm">

                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell display-align="after" border-bottom="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="2mm">
							
								<xsl:value-of select="response/firm_freeform_01/data/PercentFromSecondLargestRevenueClient"/>
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="2mm">
                              % &#160; &#160; Year:
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell display-align="after" border-bottom="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="2mm">
								<xsl:value-of select="response/firm_freeform_01/data/DateRenderedSecondLargestRevenueClient"/>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                  </xsl:if>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item margin-top="8px">
                <fo:list-item-label>
                  <fo:block margin-top="9px">
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">9.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="4mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="3mm" margin-top="10px">
                              Do you have care, custody or control over any funds or accounts of any of your clients, including but not limited to escrow or trust accounts?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm" margin-top="10px">
								<xsl:choose>
	                            <xsl:when test="response/firm_freeform_01/data/custodyOrControlFunds = 'Y'">
	                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
	                            </xsl:when>
	                            <xsl:when test="response/firm_freeform_01/data/custodyOrControlFunds = 'N'">
	                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
	                            </xsl:when>
	                            <xsl:otherwise>
	                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
	                            
	                            </xsl:otherwise>
	                            </xsl:choose>


                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                  <xsl:if test="response/firm_freeform_01/data/custodyOrControlFunds != 'N' and (response/StatusDesc != 'Issued' or response/firm_freeform_01/data/custodyOrControlFunds = 'Y')">
					<fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="3mm">
                      If <fo:inline font-weight="bold" font-style="italic"> "Yes": </fo:inline>
                    </fo:block>
                    
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="6in"/>
                      <fo:table-column column-width="1.6in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              a. &#160; In the past year, how many disbursement transactions have you executed from your
                            </fo:block>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="3mm" start-indent="10mm">
                               client funds account?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border-bottom="0.2pt solid black" text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                             <xsl:value-of select="response/firm_freeform_01/data/disbursementTransaction"></xsl:value-of>&#160;
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              b. &#160; How many people at your firm have the authority to disburse funds out of your client
                            </fo:block>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="3mm" start-indent="10mm">
                              accounts, or to change payment instructions, payment accounts or addresses?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border-bottom="0.2pt solid black" text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm">
                             <xsl:value-of select="response/firm_freeform_01/data/peopleToDisburseFunds"></xsl:value-of> &#160;
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              c. &#160; Do you authenticate all changes to payment instructions, account numbers and
                            </fo:block>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="3mm" start-indent="10mm">
                             addresses via outbound phone call to the documented receiving party?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm">
							<xsl:choose>
                            <xsl:when test="response/firm_freeform_01/data/instructionsDocumentedReceivingParty = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/firm_freeform_01/data/instructionsDocumentedReceivingParty = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>

                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              d. &#160; Do you have documented protocols and authority level sign-off for all changes to
                            </fo:block>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="3mm" start-indent="10mm">
                              payment instructions, account numbers and addresses of clients, vendors and third parties?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm">
								<xsl:choose>
	                            <xsl:when test="response/firm_freeform_01/data/doucumentedProtocolsAndAuthority = 'Y'">
	                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
	                            </xsl:when>
	                            <xsl:when test="response/firm_freeform_01/data/doucumentedProtocolsAndAuthority = 'N'">
	                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
	                            </xsl:when>
	                            <xsl:otherwise>
	                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
	                            
	                            </xsl:otherwise>
	                            </xsl:choose>


                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                  </xsl:if>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item margin-top="8px">
                <fo:list-item-label>
                  <fo:block margin-top="9px">
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">10.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="4mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="3mm" margin-top="10px">
                              Do you have a fraud security awareness program that all employees are briefed on?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="3mm" margin-top="10px">
								<xsl:choose>
	                            <xsl:when test="response/firm_freeform_01/data/haveFraudSecurityAwarenessProgram = 'Y'">
	                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
	                            </xsl:when>
	                            <xsl:when test="response/firm_freeform_01/data/haveFraudSecurityAwarenessProgram = 'N'">
	                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
	                            </xsl:when>
	                            <xsl:otherwise>
	                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
	                            
	                            </xsl:otherwise>
	                            </xsl:choose>

                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
              
              
              <fo:list-item margin-top="8px">
                <fo:list-item-label>
                  <fo:block padding-top="-1.5px">
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">11.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" >
                              In the past year have you initiated lawsuits or arbitration procedures to enforce the collection of unpaid fees of any client?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="2mm" >
							<xsl:choose>
                            <xsl:when test="response/firm_freeform_01/data/IsApplInitiatedLawsuitForFirm = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/firm_freeform_01/data/IsApplInitiatedLawsuitForFirm = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid" start-indent="0.2in">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" margin-bottom="10px" start-indent="0.25in">
                    If <fo:inline font-weight="bold" font-style="italic"> "Yes" </fo:inline> please complete the <fo:inline font-weight="bold" font-style="italic"> Fee Suit Supplement. </fo:inline>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
              
              
              
            </fo:list-block>
          </fo:block>
          
 <fo:block break-after="page"/>
  			
         
		  
		  <!-- <fo:block break-after="page"/> -->
		  
          
           
           <xsl:choose>
			
          <xsl:when test="response/policy_freeform_01/data/StateCode= 'CO'">
        
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" margin-top="10px" margin-bottom="10px">
            <fo:inline font-weight="bold">COLORADO FRAUD WARNING: </fo:inline> IT IS UNLAWFUL TO KNOWINGLY PROVIDE FALSE, INCOMPLETE, OR MISLEADING FACTS OR INFORMATION TO AN INSURANCE COMPANY FOR THE PURPOSE OF DEFRAUDING OR ATTEMPTING TO DEFRAUD THE COMPANY.  PENALTIES MAY INCLUDE IMPRISONMENT, FINES, DENIAL OF INSURANCE, AND CIVIL DAMAGES.  ANY INSURANCE COMPANY OR AGENT OF AN INSURANCE COMPANY WHO KNOWINGLY PROVIDES FALSE, INCOMPLETE, OR MISLEADING FACTS OR INFORMATION TO A POLICYHOLDER OR CLAIMANT FOR THE PURPOSE OF DEFRAUDING OR ATTEMPTING TO DEFRAUD THE POLICYHOLDER OR CLAIMANT WITH REGARD TO A SETTLEMENT OR AWARD PAYABLE FROM INSURANCE PROCEEDS SHALL BE REPORTED TO THE COLORADO DIVISION OF INSURANCE WITHIN THE DEPARTMENT OF REGULATORY AGENCIES.
          </fo:block>
            </xsl:when>
          <xsl:when test="response/policy_freeform_01/data/StateCode= 'FL'">
         
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" margin-top="10px" margin-bottom="10px">
            <fo:inline font-weight="bold">FLORIDA FRAUD WARNING: </fo:inline>ANY PERSON WHO KNOWINGLY AND WITH INTENT TO INJURE, DEFRAUD OR DECEIVE ANY INSURER FILES A STATEMENT OF CLAIM OR AN APPLICATION CONTAINING ANY FALSE, INCOMPLETE, OR MISLEADING INFORMATION IS GUILTY OF A FELONY OF THE THIRD DEGREE.
          </fo:block>
            </xsl:when>
          <xsl:when test="response/policy_freeform_01/data/StateCode= 'KS'">
        
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" margin-top="10px" margin-bottom="10px">
            <fo:inline font-weight="bold">KANSAS FRAUD WARNING: </fo:inline>ANY PERSON WHO, KNOWINGLY AND WITH INTENT TO DEFRAUD, PRESENTS, CAUSES TO BE PRESENTED OR PREPARES WITH KNOWLEDGE OR BELIEF THAT IT WILL BE PRESENTED TO OR BY AN INSURER, PURPORTED INSURER, BROKER OR ANY AGENT THEREOF, ANY WRITTEN STATEMENT AS PART OF, OR IN SUPPORT OF, AN APPLICATION FOR THE ISSUANCE OF, OR THE RATING OF AN INSURANCE POLICY FOR PERSONAL OR COMMERCIAL INSURANCE WHICH SUCH PERSON KNOWS TO CONTAIN MATERIALLY FALSE INFORMATION CONCERNING ANY FACT MATERIAL THERETO; OR CONCEALS FOR THE PURPOSE OF MISLEADING, INFORMATION CONCERNING ANY FACT MATERIAL THERETO COMMITS A FRADULENT INSURANCE ACT.
          </fo:block>
       </xsl:when>
          <xsl:when test="response/policy_freeform_01/data/StateCode= 'KY'">
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" margin-top="10px" margin-bottom="10px">
            <fo:inline font-weight="bold">KENTUCKY FRAUD WARNING: </fo:inline>ANY PERSON WHO KNOWINGLY AND WITH INTENT TO DEFRAUD ANY INSURANCE COMPANY OR OTHER PERSON FILES AN APPLICATION FOR INSURANCE CONTAINING ANY MATERIALLY FALSE INFORMATION OR CONCEALS FOR THE PURPOSE OF MISLEADING, INFORMATION CONCERNING ANY FACT MATERIAL THERETO COMMITS A FRAUDULENT ACT, WHICH IS A CRIME.
          </fo:block>
            </xsl:when>
          <xsl:when test="response/policy_freeform_01/data/StateCode= 'ME'">
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" margin-top="10px" margin-bottom="10px">
            <fo:inline font-weight="bold">MAINE FRAUD WARNING: </fo:inline>IT IS A CRIME TO KNOWINGLY PROVIDE FALSE, INCOMPLETE OR MISLEADING INFORMATION TO AN INSURANCE COMPANY FOR THE PURPOSE OF DEFRAUDING THE COMPANY.  PENALTIES MAY INCLUDE IMPRISONMENT, FINES OR A DENIAL OF INSURANCE BENEFITS.
          </fo:block>
            </xsl:when>
          <xsl:when test="response/policy_freeform_01/data/StateCode= 'MD'">
          
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" margin-top="10px" margin-bottom="10px">
            <fo:inline font-weight="bold">MARYLAND FRAUD WARNING: </fo:inline> ANY PERSON WHO KNOWINGLY OR WILLFULLY PRESENTS A FALSE OR FRAUDULENT CLAIM FOR PAYMENT OF A LOSS OR BENEFIT OR WHO KNOWINGLY OR WILLFULLY PRESENTS FALSE INFORMATION IN AN APPLICATON FOR INSURANCE IS GUILTY OF A CRIME AND MAY BE SUBJECT TO FINES AND CONFINEMENT IN PRISON.
          </fo:block>
            </xsl:when>
          <xsl:when test="response/policy_freeform_01/data/StateCode= 'NJ'">
         
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" margin-top="10px" margin-bottom="10px">
            <fo:inline font-weight="bold">NEW JERSEY FRAUD WARNING:  </fo:inline>ANY PERSON WHO INCLUDES ANY FALSE OR MISLEADING INFORMATION ON AN APPLICATION FOR AN INSURANCE POLICY IS SUBJECT TO CRIMINAL AND CIVIL PENALTIES.
          </fo:block>
            </xsl:when>
          <xsl:when test="response/policy_freeform_01/data/StateCode= 'NY'">
         
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" margin-top="10px" margin-bottom="10px">
            <fo:inline font-weight="bold">NEW YORK FRAUD WARNING: </fo:inline> ANY PERSON WHO KNOWINGLY AND WITH INTENT TO DEFRAUD ANY INSURANCE COMPANY OR OTHER PERSON FILES AN APPLICATION FOR INSURANCE OR STATEMENT OF CLAIM CONTAINING ANY MATERIALLY FALSE INFORMATION, OR CONCEALS FOR THE PURPOSE OF MISLEADING, INFORMATION CONCERNING ANY FACT MATERIAL THERETO, COMMITS A FRAUDULENT INSURANCE ACT, WHICH IS A CRIME AND SHALL ALSO BE SUBJECT TO A CIVIL PENALTY NOT TO EXCEED FIVE THOUSAND DOLLARS AND THE STATED VALUE OF THE CLAIM FOR EACH SUCH VIOLATION.
          </fo:block>
           </xsl:when>
          <xsl:when test="response/policy_freeform_01/data/StateCode= 'OH'">
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" margin-top="10px" margin-bottom="10px">
            <fo:inline font-weight="bold">OHIO FRAUD WARNING:  </fo:inline>ANY PERSON WHO, WITH INTENT TO DEFRAUD OR KNOWING THAT HE IS FACILITATING A FRAUD AGAINST AN INSURER, SUBMITS AN APPLICATION OR FILES A CLAIM CONTAINING A FALSE OR DECEPTIVE STATEMENT IS GUILTY OF INSURANCE FRAUD.
          </fo:block>
           </xsl:when>
          <xsl:when test="response/policy_freeform_01/data/StateCode= 'OK'">
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" margin-top="10px" margin-bottom="10px">
            <fo:inline font-weight="bold">OKLAHOMA FRAUD WARNING:</fo:inline> ANY PERSON WHO KNOWINGLY, AND WITH INTENT TO INJURE, DEFRAUD OR DECEIVE ANY INSURER, MAKES ANY CLAIM FOR THE PROCEEDS OF AN INSURANCE POLICY CONTAINING ANY FALSE, INCOMPLETE OR MISLEADING INFORMATION IS GUILTY OF A FELONY.
          </fo:block>
            </xsl:when>
          <xsl:when test="response/policy_freeform_01/data/StateCode= 'OR'">
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" margin-top="10px" margin-bottom="10px">
            <fo:inline font-weight="bold">OREGON FRAUD WARNING: </fo:inline>ANY PERSON WHO KNOWINGLY AND WITH INTENT TO DEFRAUD OR SOLICIT ANOTHER TO DEFRAUD THE INSURER BY SUBMITTING AN APPLICATION CONTAINING A FALSE STATEMENT AS TO ANY MATERIAL FACT MAY BE VIOLATING STATE LAW.
          </fo:block>
            </xsl:when>
          <xsl:when test="response/policy_freeform_01/data/StateCode= 'PA'">
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" margin-top="10px" margin-bottom="10px">
            <fo:inline font-weight="bold">PENNSYLVANIA FRAUD WARNING: </fo:inline>ANY PERSON WHO KNOWINGLY AND WITH INTENT TO DEFRAUD ANY INSURANCE COMPANY OR OTHER PERSON FILES AN APPLICATION FOR INSURANCE OR STATEMENT OF CLAIM CONTAINING ANY MATERIALLY FALSE INFORMATION OR CONCEALS FOR THE PURPOSE OF MISLEADING, INFORMATION CONCERNING ANY FACT MATERIAL THERETO COMMITS A FRAUDULENT INSURANCE ACT, WHICH IS A CRIME AND SUBJECTS SUCH PERSON TO CRIMINAL AND CIVIL PENALTIES.
          </fo:block>
          </xsl:when>
          <xsl:when test="response/policy_freeform_01/data/StateCode= 'TN'">
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" margin-top="10px" margin-bottom="10px">
            <fo:inline font-weight="bold">TENNESSEE FRAUD WARNING: </fo:inline> IT IS A CRIME TO KNOWINGLY PROVIDE FALSE, INCOMPLETE OR MISLEADING INFORMATION TO AN INSURANCE COMPANY FOR THE PURPOSE OF DEFRAUDING THE COMPANY.  PENALTIES INCLUDE IMPRISONMENT, FINES AND DENIAL OF INSURANCE BENEFITS.
          </fo:block>
           </xsl:when>
          <xsl:when test="response/policy_freeform_01/data/StateCode= 'VT'">
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" margin-top="10px" margin-bottom="10px">
            <fo:inline font-weight="bold">VERMONT FRAUD WARNING: </fo:inline>ANY PERSON WHO KNOWINGLY PRESENTS A FALSE STATEMENT IN AN APPLICATION FOR INSURANCE MAY BE GUILTY OF A CRIMINAL OFFENSE AND SUBJECT TO PENALTIES UNDER STATE LAW.
          </fo:block>
            </xsl:when>
          <xsl:when test="response/policy_freeform_01/data/StateCode= 'VA'">
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" margin-top="10px" margin-bottom="10px">
            <fo:inline font-weight="bold">VIRGINIA FRAUD WARNING: </fo:inline> IT IS A CRIME TO KNOWINGLY PROVIDE FALSE, INCOMPLETE OR MISLEADING INFORMATION TO AN INSURANCE COMPANY FOR THE PURPOSE OF DEFRAUDING THE COMPANY.  PENALTIES INCLUDE IMPRISONMENT, FINES, AND DENIAL OF INSURANCE BENEFITS.
          </fo:block>
            </xsl:when>
          <xsl:when test="response/policy_freeform_01/data/StateCode= 'WA'">
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" margin-top="10px" margin-bottom="10px">
            <fo:inline font-weight="bold">WASHINGTON FRAUD WARNING:</fo:inline> IT IS A CRIME TO KNOWINGLY PROVIDE FALSE, INCOMPLETE, OR MISLEADING INFORMATION TO AN INSURANCE COMPANY FOR THE PURPOSE OF DEFRAUDING THE COMPANY.  PENALTIES INCLUDE IMPRISONMENT, FINES, AND DENIAL OF INSURANCE BENEFITS.
          </fo:block>
          </xsl:when>
          <xsl:otherwise>
					<fo:block page-break-before="always"></fo:block>
					<fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm">
            <fo:inline font-weight="bold"></fo:inline>ANY PERSON WHO KNOWINGLY AND WITH INTENT TO DEFRAUD ANY INSURANCE COMPANY OR OTHER PERSON
				FILES AN APPLICATION FOR INSURANCE OR STATEMENT OF CLAIM CONTAINING ANY MATERIALLY FALSE
				INFORMATION OR CONCEALS FOR THE PURPOSE OF MISLEADING, INFORMATION CONCERNING ANY FACT
				MATERIAL THERETO COMMITS A FRAUDULENT INSURANCE ACT, WHICH IS A CRIME AND SUBJECTS SUCH PERSON
				TO CRIMINAL AND CIVIL PENALTIES. (Not applicable in AL, AR, CO, DC, FL, KS, KY, LA, MD, ME, NJ, NM, NY, OH, OK, OR,
				RI, TN, VA, VT, WA or WV – see Additional Fraud Notices for these States below).
          </fo:block>
          
				</xsl:otherwise>
          
          </xsl:choose>
          
         <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm">
            Completion and/or signing of this application does not bind the firm to purchase, nor the <fo:inline font-weight="bold">Insurer</fo:inline> to provide, any insurance policy;
			however, no policy can be issued unless the application is properly completed, signed and dated.
          </fo:block>
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm">
            The signatory declares that (s)he is authorized by the firm to sign this application on behalf of all prospective <fo:inline font-weight="bold">Insureds</fo:inline> and that to
			the best of his/her knowledge the statements herein are true. The signatory agrees that if the information supplied in this
			application and the materials submitted therewith should change between the date this application is signed and the effective date
			of the proposed insurance, the signatory shall immediately notify the <fo:inline font-weight="bold">Insurer</fo:inline> of such and shall provide the <fo:inline font-weight="bold">Insurer</fo:inline> with
			information that would complete, update or correct the application or materials submitted therewith. The <fo:inline font-weight="bold">Insurer</fo:inline> may withdraw or
			modify any of the terms or conditions of coverage accordingly.
          </fo:block>
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="1cm">
            <fo:inline font-weight="bold">ALL WRITTEN STATEMENTS, SUPPLEMENTAL APPLICATION AND MATERIALS FURNISHED TO THE INSURER IN
			CONJUNCTION WITH THIS APPLICATION ARE INCORPORATED BY REFERENCE INTO THIS APPLICATION AND MADE
			A PART THEREOF, AND DEEMED ATTACHED HERETO.</fo:inline>
          </fo:block>
           
           
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm" padding-top="25px">
            <fo:table border="0.9pt solid white">
              <fo:table-column column-width="1.5in"/>
              <fo:table-column column-width="2.5in"/>
              <fo:table-column column-width="1.5in"/>
              <fo:table-column column-width="2.0in"/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      SIGNATURE*
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.2pt solid black" display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      PRINTED NAME*
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.2pt solid black" display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                <fo:table-row>
                  <fo:table-cell display-align="after" number-columns-spanned="4" padding-top="7px" padding-bottom="15px">
                    <fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="4mm">
                      *MUST BE SIGNED BY A DULY AUTHORIZED OFFICER OF THE FIRM ON BEHALF OF ALL INSUREDS
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                <fo:table-row>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      TITLE OF SIGNATORY:
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.2pt solid black" display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      DATE SIGNED:
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.2pt solid black" display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                <fo:table-row>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      MM / DD / YYYY
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>
          <xsl:choose>
          <xsl:when test="response/policy_freeform_01/data/StateCode='FL'">
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
            <fo:table border="0.9pt solid white">
              <fo:table-column column-width="2in"/>
              <fo:table-column column-width="2.4in"/>
              <fo:table-column column-width="0.2in"/>
              <fo:table-column column-width="2.4in"/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      FLORIDA FIRMS ONLY:
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.2pt solid black" display-align="after">
                 	<xsl:choose>
			        	<xsl:when test="response/policy_freeform_01/data/StateCode='FL'">			        
				          	<fo:block text-align="center" font-size="12px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
		                      Kyle Nieman
		                    </fo:block>
            			</xsl:when>
            			<xsl:otherwise>
            				<fo:block>
		                      &#160;
		                    </fo:block>
            			</xsl:otherwise>          
          			</xsl:choose>
                  </fo:table-cell>
                  <fo:table-cell  display-align="after">
                    <fo:block>
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.2pt solid black" display-align="after">
                  	<xsl:choose>
			        	<xsl:when test="response/policy_freeform_01/data/StateCode='FL'">			        
				          	<fo:block text-align="center" font-size="12px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
		                      P227965
		                    </fo:block>
            			</xsl:when>
            			<xsl:otherwise>
            				<fo:block>
		                      &#160;
		                    </fo:block>
            			</xsl:otherwise>          
          			</xsl:choose>                    
                  </fo:table-cell>
                </fo:table-row>
                
                <fo:table-row>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      Producer's Name
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  display-align="after">
                    <fo:block>
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      Producer's Florida License Number
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                
              </fo:table-body>
            </fo:table>
          </fo:block>
</xsl:when>
<xsl:when test="response/policy_freeform_01/data/StateCode='IA'">		
           <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="7mm">
            <fo:table border="0.9pt solid white">
              <fo:table-column column-width="2.0in"/>
              <fo:table-column column-width="4.0in"/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      IOWA FIRMS ONLY:
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  border-bottom="0.2pt solid black" display-align="after">
                  	<xsl:choose>
			        	<xsl:when test="response/policy_freeform_01/data/StateCode='IA'">			        
				          	<fo:block text-align="center" font-size="12px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" border-bottom-width="0.9pt" border-bottom-style="solid" border-bottom-color="black">
		                      Kyle Nieman
		                    </fo:block>
            			</xsl:when>
            			<xsl:otherwise>
            				<fo:block text-align="center" font-size="12px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" border-bottom-width="0.9pt" border-bottom-style="solid" border-bottom-color="black">
		                    </fo:block>
            			</xsl:otherwise>          
          			</xsl:choose>                    
                  </fo:table-cell>
                </fo:table-row>
                <fo:table-row>
                <fo:table-cell>
                	<fo:block>
                      &#160;
                    </fo:block>
                </fo:table-cell>
                <fo:table-cell>
                	<fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      Producer's Name
                    </fo:block>
                </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>
          </xsl:when>
          <xsl:when test="response/policy_freeform_01/data/StateCode='NH'">			 
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
            <fo:table border="0.9pt solid white">
              <fo:table-column column-width="2.4in"/>
              <fo:table-column column-width="2.4in"/>
              <fo:table-column column-width="0.2in"/>
              <fo:table-column column-width="2.4in"/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      NEW HAMPSHIRE FIRMS ONLY:
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.2pt solid black" display-align="after">
                  	<xsl:choose>
			        	<xsl:when test="response/policy_freeform_01/data/StateCode='NH'">			        
				          	<fo:block text-align="center" font-size="12px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
		                      Kyle Nieman
		                    </fo:block>
            			</xsl:when>
            			<xsl:otherwise>
            				<fo:block>
		                      &#160;
		                    </fo:block>
            			</xsl:otherwise>          
          			</xsl:choose> 
                  </fo:table-cell>
                  <fo:table-cell  display-align="after">
                    <fo:block>
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.2pt solid black" display-align="after">
                  	<xsl:choose>
			        	<xsl:when test="response/policy_freeform_01/data/StateCode='NH'">			        
				          	<fo:block text-align="center">
								<fo:external-graphic  height=".60in"  content-width=".80in"  src="../LawyersIns/image/kyle.png" />
							</fo:block>
            			</xsl:when>
            			<xsl:otherwise>
            				<fo:block>
		                      &#160;
		                    </fo:block>
            			</xsl:otherwise>          
          			</xsl:choose>                    					
                  </fo:table-cell>
                </fo:table-row>

                <fo:table-row>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      Producer's Name
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  display-align="after">
                    <fo:block>
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                      Producer's Signature
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>
         </xsl:when>
         
          <xsl:otherwise>
				<fo:block>
	  
	         </fo:block>
			</xsl:otherwise>          
		</xsl:choose>    
       
         
       
          <xsl:if test="response/firm_freeform_01/data/IsFirmMergedWithOtherFirm != 'N' and (response/StatusDesc != 'Issued' or (response/firm_freeform_01/data/IsFirmMergedWithOtherFirm = 'Y' and (response/firm_freeform_01/data/IsApplIntToFinanAssests = 'Y' or response/firm_freeform_01/data/IsFirmCoverageForPreceedorFirms = 'Y')))">
          <fo:block page-break-after="always"/>
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm" padding-top="20px" padding-bottom="10px">
            <fo:table border="0.9pt solid black">
              <fo:table-column/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell border="0.9pt solid black" background-color="LightGray">
                    <fo:block margin-top="1mm" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" font-size="10px">
                      PREDECESSOR FIRM SUPPLEMENT <fo:inline font-style="italic">(as required in Question 6)</fo:inline>
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>
		<fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
            <fo:table border="0.9pt solid white">
              <fo:table-column column-width="1.0in"/>
              <fo:table-column column-width="0.7in"/>
              <fo:table-column column-width="0.7in"/>
              <fo:table-column column-width="1.0in"/>
              <fo:table-column column-width="1.0in"/>
              <fo:table-column column-width="1.0in"/>
              <fo:table-column column-width="1.0in"/>
              <fo:table-column column-width="1.0in"/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell display-align="after" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      Firm Name
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.9pt solid black" display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      Date of Acquisition or Merger
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.9pt solid black" display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      Type of Legal Entity
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  display-align="after" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      # of Attys at Firm at Dissolution
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.9pt solid black" display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      # of Attys for Whom Coverage is Sought
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      Insurer at Dissolution
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  display-align="after" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      Was ERP Purchased
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  display-align="after" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      ERP Expiration Date
                    </fo:block>
                  </fo:table-cell>                  
                </fo:table-row>
				<xsl:for-each select="response/prodecessor_list_1/data">
                <fo:table-row>
                  <fo:table-cell display-align="after" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      <xsl:value-of select="FirmName"/>&#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.9pt solid black" display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      <xsl:value-of select="DateOfAcquisation"/>&#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.9pt solid black" display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                     <xsl:value-of select="TypeOfEntity"/> &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  display-align="after" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                     <xsl:value-of select="NumberOfAttorneyAtDiss"/> &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.9pt solid black" display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      <xsl:value-of select="NumberOfAttorneyAtApplFirm"/>&#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                     <xsl:value-of select="InsurerAtDissolution"/> &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  display-align="after" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      <xsl:choose>
                            <xsl:when test="IsERPPurchased = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="IsERPPurchased = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>&#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  display-align="after" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                     <xsl:value-of select="ERPExpDate"/> &#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                </xsl:for-each>

                
                
              </fo:table-body>
            </fo:table>
          </fo:block>
          </xsl:if>
       
<xsl:if test="(response/StatusDesc != 'Issued' and response/aop_total != 100) or response/isBankruptcyPage='Y'">
         <fo:block page-break-after="always"></fo:block>
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm" padding-top="20px" padding-bottom="10px">
            <fo:table border="0.2pt solid black">
              <fo:table-column/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell border="0.2pt solid black" background-color="LightGray">
                    <fo:block margin-top="1mm" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" font-size="10px">
                      BANKRUPTCY SUPPLEMENT  <fo:inline font-style="italic">(as required in Question 6, Area of Practice Table)</fo:inline>
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>

          <fo:block font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-size="10px" space-after="4mm">
            NOTE: THIS SUPPLEMENT IS ONLY REQUIRED TO BE COMPLETED IF THE PERCENTAGE FOR BANKRUPTCY IN THE AREA OF PRACTICE TABLE IS GREATER THAN 35%.
          </fo:block>

          <fo:block>
            <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
              <fo:list-item>
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">1.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="7mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="2mm" padding-top="2px">
                    Please indicate the percentage of bankruptcy cases which are:
                  </fo:block>
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="2mm">
                      <fo:table border="0.2pt solid white">
                        <fo:table-column column-width="1.7in"/>
                        <fo:table-column column-width="0.8in"/>
                        <fo:table-column column-width="1.7in"/>
                        <fo:table-column column-width="0.8in"/>
                        <fo:table-column column-width="1.7in"/>
                        <fo:table-column column-width="0.8in"/>
                        <fo:table-body>
                          <fo:table-row>
                            <fo:table-cell display-align="after">
                              <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                                Personal Bankruptcies
                              </fo:block>
                            </fo:table-cell>
                            <fo:table-cell  border-bottom="0.2pt solid black"  display-align="after">
                              <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                               <xsl:value-of select="response/Bankruptcy_list_01/data/personalBankrupties"></xsl:value-of> %
                              </fo:block>
                            </fo:table-cell>
                            <fo:table-cell  display-align="after">
                              <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                                Commercial Bankruptcies
                              </fo:block>
                            </fo:table-cell>
                            <fo:table-cell border-bottom="0.2pt solid black" display-align="after">
                              <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                               <xsl:value-of select="response/Bankruptcy_list_01/data/commercialBankruptcies"></xsl:value-of> %
                              </fo:block>
                            </fo:table-cell>
                            <fo:table-cell  display-align="after">
                              <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                                Total (must equal 100%)
                              </fo:block>
                            </fo:table-cell>
                            <fo:table-cell border-bottom="0.2pt solid black" display-align="after">
                              <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              100  %
                              </fo:block>
                            </fo:table-cell>
                          </fo:table-row>
                        </fo:table-body>
                      </fo:table>
                    </fo:block>
                </fo:list-item-body>
              </fo:list-item>
              
               <xsl:if test="response/isAfterbankruptcySupply='N'">
              <fo:list-item padding-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">2.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="7mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm" padding-top="2px">
                    In the past three years how many bankruptcy cases has the firm handled each year in the following categories:
                  </fo:block>
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid black">
                      <fo:table-column column-width="1.8in"/>
                      <fo:table-column column-width="1.8in"/>
                      <fo:table-column column-width="1.8in"/>
                      <fo:table-column column-width="1.8in"/>
                      
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell display-align="after" padding-left="3px">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                              &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  border-bottom="0.2pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                              Debtor
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                              Creditor
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border-bottom="0.2pt solid black" display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                              Trustee
                            </fo:block>
                          </fo:table-cell>                          
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell  border="0.2pt solid black" display-align="after" padding-left="3px">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              Last Completed Year:
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  border="0.2pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                             <xsl:value-of select="response/bankruptcyCasesDetails_list_01/data/Debtor"></xsl:value-of> &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  border="0.2pt solid black" display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                             <xsl:value-of select="response/bankruptcyCasesDetails_list_01/data/Creditor"></xsl:value-of> &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.2pt solid black" display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                              <xsl:value-of select="response/bankruptcyCasesDetails_list_01/data/Trustee"></xsl:value-of>&#160;
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                       <!--  <fo:table-row>
                          <fo:table-cell  border="0.2pt solid black"  display-align="after" padding-left="3px">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              One Year Prior:
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  border="0.2pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                           <xsl:value-of select="response/bankruptcyCasesDetails_list_02/data/Debtor"></xsl:value-of>  &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  border="0.2pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                             <xsl:value-of select="response/bankruptcyCasesDetails_list_02/data/Creditor"></xsl:value-of> &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.2pt solid black" display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                             <xsl:value-of select="response/bankruptcyCasesDetails_list_02/data/Trustee"></xsl:value-of> &#160;
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.2pt solid black"  display-align="after" padding-left="3px">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              Two Years Prior:
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  border="0.2pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                           <xsl:value-of select="response/bankruptcyCasesDetails_list_03/data/Debtor"></xsl:value-of>  &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  border="0.2pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                            <xsl:value-of select="response/bankruptcyCasesDetails_list_03/data/Creditor"></xsl:value-of>  &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.2pt solid black" display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                             <xsl:value-of select="response/bankruptcyCasesDetails_list_03/data/Trustee"></xsl:value-of> &#160;
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row> -->
                        
                        
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
               </xsl:if>
              <xsl:if test="response/isAfterbankruptcySupply='Y'">
              <fo:list-item padding-top="10px">
                <fo:list-item-label>
                  <fo:block >
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">2.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="7mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm" padding-top="2px">
                    How much of your bankruptcy practice involves the following:
                  </fo:block>
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid black">
                      <fo:table-column column-width="3in"/>
                      <fo:table-column column-width="2.1in"/>
                      <fo:table-column column-width="2.1in"/>
                      <!-- <fo:table-column column-width="1.8in"/> -->
                      
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell display-align="after" padding-left="3px">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                              &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  border-bottom="0.2pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                              	Percentage
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  border-bottom="0.2pt solid black" display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                              Average Case Value
                            </fo:block>
                          </fo:table-cell>                        
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell  border="0.2pt solid black" display-align="after" padding-left="3px">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              Bankruptcy representation - Consumer:
							</fo:block>
                          </fo:table-cell>
                          <fo:table-cell  border="0.2pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                             <xsl:value-of select="response/bankruptcyCasesDetails_new_list_01/data/Percentage"></xsl:value-of>% &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  border="0.2pt solid black" display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                             <xsl:value-of select="response/bankruptcyCasesDetails_new_list_01/data/AverageCaseValue"></xsl:value-of> &#160;
                            </fo:block>
                          </fo:table-cell>
                          
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell  border="0.2pt solid black"  display-align="after" padding-left="3px">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              Bankruptcy representation - Commercial:
							</fo:block>
                          </fo:table-cell>
                          <fo:table-cell  border="0.2pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                           <xsl:value-of select="response/bankruptcyCasesDetails_new_list_02/data/Percentage"></xsl:value-of>%  &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  border="0.2pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                             <xsl:value-of select="response/bankruptcyCasesDetails_new_list_02/data/AverageCaseValue"></xsl:value-of> &#160;
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.2pt solid black"  display-align="after" padding-left="3px">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                             Bankruptcy Trustee - Consumer:
							 </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  border="0.2pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                           <xsl:value-of select="response/bankruptcyCasesDetails_new_list_03/data/Percentage"></xsl:value-of>%  &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  border="0.2pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                            <xsl:value-of select="response/bankruptcyCasesDetails_new_list_03/data/AverageCaseValue"></xsl:value-of>  &#160;
                            </fo:block>
                          </fo:table-cell>
                         </fo:table-row>
                         
                         
                         <fo:table-row>
                          <fo:table-cell border="0.2pt solid black"  display-align="after" padding-left="3px">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                            Bankruptcy Trustee - Commercial:
							</fo:block>
                          </fo:table-cell>
                          <fo:table-cell  border="0.2pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                           <xsl:value-of select="response/bankruptcyCasesDetails_new_list_03/data/Percentage"></xsl:value-of>%  &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  border="0.2pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                            <xsl:value-of select="response/bankruptcyCasesDetails_new_list_03/data/AverageCaseValue"></xsl:value-of>  &#160;
                            </fo:block>
                          </fo:table-cell>
                         </fo:table-row>
                        
                        
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
              
              <fo:list-item padding-top="10px" >
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">3.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" padding-top="2px">
                              Do you use any third-party or outside company to finance bankruptcy litigation?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/Bankruptcy_list_01/data/companyFinance = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/Bankruptcy_list_01/data/companyFinance = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>


                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
              </xsl:if>
              
              
              
              
              
              
              

              <fo:list-item padding-top="10px" >
                <fo:list-item-label>
                   <xsl:if test="response/isAfterbankruptcySupply='Y'">
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">4.</fo:inline>
                  </fo:block>
                  </xsl:if>
                  <xsl:if test="response/isAfterbankruptcySupply='N'">
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">3.</fo:inline>
                  </fo:block>
                  </xsl:if>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" padding-top="2px">
                              Have you ever represented debtors in a bankruptcy proceeding where total debt exceeded $10 million?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/Bankruptcy_list_01/data/representedDebtors = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/Bankruptcy_list_01/data/representedDebtors = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>


                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item padding-top="10px">
                <fo:list-item-label>
                  <xsl:if test="response/isAfterbankruptcySupply='Y'">
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">5.</fo:inline>
                  </fo:block>
                  </xsl:if>
                  <xsl:if test="response/isAfterbankruptcySupply='N'">
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">4.</fo:inline>
                  </fo:block>
                  </xsl:if>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                          	 <xsl:if test="response/isAfterbankruptcySupply='Y'">
				                   <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" padding-top="2px">
			                             Do you have any affiliations, or referral arrangements with third party entities or other attorneys that offer any services in the area of debt settlement, debt resolution, debt consolidation, debt relief, credit counseling or attorneys fee financing?
			                           </fo:block>
				                  </xsl:if>
				                  <xsl:if test="response/isAfterbankruptcySupply='N'">
				                   <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" padding-top="2px">
			                              Do you have any affiliations, or referral arrangements with third party entities or other attorneys that offer any pre-bankruptcy services in the area of debt settlement, debt resolution, debt consolidation, or debt relief?
			                           </fo:block>
				                  </xsl:if>
                           
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/Bankruptcy_list_01/data/preBankruptcyServices = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/Bankruptcy_list_01/data/preBankruptcyServices = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item padding-top="10px">
                <fo:list-item-label>
                 <xsl:if test="response/isAfterbankruptcySupply='Y'">
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">6.</fo:inline>
                  </fo:block>
                  </xsl:if>
                  <xsl:if test="response/isAfterbankruptcySupply='N'">
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">5.</fo:inline>
                  </fo:block>
                  </xsl:if>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" padding-top="2px">
                              Do you have a due diligence process for certifying the truthfulness and accuracy of the debtors bankruptcy schedule?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/Bankruptcy_list_01/data/dueDiligenceProcess = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/Bankruptcy_list_01/data/dueDiligenceProcess = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>
                                                        </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item padding-top="10px">
                <fo:list-item-label>
                  <xsl:if test="response/isAfterbankruptcySupply='Y'">
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">7.</fo:inline>
                  </fo:block>
                  </xsl:if>
                  <xsl:if test="response/isAfterbankruptcySupply='N'">
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">6.</fo:inline>
                  </fo:block>
                  </xsl:if>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" padding-top="2px">
                              Do you use a review procedure for certification of the debtor’s ability to pay?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/Bankruptcy_list_01/data/reviewProcedureForCertification = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/Bankruptcy_list_01/data/reviewProcedureForCertification = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item padding-top="10px">
                <fo:list-item-label>
                <xsl:if test="response/isAfterbankruptcySupply='Y'">
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">8.</fo:inline>
                  </fo:block>
                  </xsl:if>
                  <xsl:if test="response/isAfterbankruptcySupply='N'">
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">7.</fo:inline>
                  </fo:block>
                  </xsl:if>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" padding-top="2px">
                              Do you use a uniform disclosure statement explaining the duties of the debtor in bankruptcy which is disseminated to all clients?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/Bankruptcy_list_01/data/disclosureStatementExplaining = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/Bankruptcy_list_01/data/disclosureStatementExplaining = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item padding-top="10px">
                <fo:list-item-label>
                  <xsl:if test="response/isAfterbankruptcySupply='Y'">
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">9.</fo:inline>
                  </fo:block>
                  </xsl:if>
                  <xsl:if test="response/isAfterbankruptcySupply='N'">
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">8.</fo:inline>
                  </fo:block>
                  </xsl:if>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" padding-top="2px">
                              Do you include a conspicuous statement in all advertising stating that the firm is acting as a debt relief agency and containing all required disclosures?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/Bankruptcy_list_01/data/conspicuousStatement = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/Bankruptcy_list_01/data/conspicuousStatement = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
            </fo:list-block>
          </fo:block>
</xsl:if>
		<xsl:if test="(response/StatusDesc != 'Issued' and response/aop_total != 100) or response/isCollectionPage='Y'">
		<fo:block page-break-after="always"></fo:block>
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm" margin-top="20px" margin-bottom="20px">
            <fo:table border="0.9pt solid black">
              <fo:table-column/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell border="0.9pt solid black" background-color="LightGray">
                    <fo:block margin-top="1mm" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" font-size="10px">
                      COLLECTIONS SUPPLEMENT <fo:inline font-style="italic">(as required in Question 3, Area of Practice Table)</fo:inline>
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>

           <fo:block>
            <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
              
              <fo:list-item>
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">1.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                             What is the approximate number of cases the firm has handled in the past year?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  border-bottom="0.2pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                               <xsl:value-of select="response/Collections_list_01/data/averageCases"></xsl:value-of>&#160;
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item margin-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">2.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="7mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    What percentage of your collections practice are:
                  </fo:block>
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="1.7in"/>
                      <fo:table-column column-width="0.8in"/>
                      <fo:table-column column-width="1.7in"/>
                      <fo:table-column column-width="0.8in"/>
                      <fo:table-column column-width="1.7in"/>
                      <fo:table-column column-width="0.8in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              Consumer Collections?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell   display-align="after">
                            <fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left"	border-bottom-width="0.9pt" border-bottom-style="solid"	border-bottom-color="black">
                             <xsl:value-of select="response/Collections_list_01/data/consumerCollections"></xsl:value-of> %
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              Commercial Collections?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell display-align="after">
                           <fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left"	border-bottom-width="0.9pt" border-bottom-style="solid"	border-bottom-color="black">
                             <xsl:value-of select="response/Collections_list_01/data/commercialollections"></xsl:value-of> %
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                              Total (must equal 100%)
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell display-align="after">
                            <fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left"	border-bottom-width="0.9pt" border-bottom-style="solid"	border-bottom-color="black">
                             100 %
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>


              <fo:list-item margin-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">3.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="4mm">
                              What is the average debt amount for individual collections accounts?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/Collections_list_01/data/individualCollections"></xsl:value-of> &#160;
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item margin-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">4.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="4mm">
                              Do you use non-lawyer personnel to collect debts?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/Collections_list_01/data/personnelToCollectDebts = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/Collections_list_01/data/personnelToCollectDebts = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>

                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item margin-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">5.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="4mm">
                              Do you own or provide any services to purchasers of debt or debt consolidators?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/Collections_list_01/data/servicesToPurchasers = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/Collections_list_01/data/servicesToPurchasers = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item margin-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">6.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="4mm">
                              In the past year have you been a party to any claims or suits under the FDCPA?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/Collections_list_01/data/claimsOrSuitsFDCPA = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/Collections_list_01/data/claimsOrSuitsFDCPA = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>

                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
            </fo:list-block>
          </fo:block>
          </xsl:if>
          <xsl:if test="(response/StatusDesc != 'Issued' and response/aop_total != 100) or response/isCopyrightPage='Y'">
          <fo:block page-break-after="always"></fo:block>

          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm" margin-top="20px" margin-bottom="20px">
            <fo:table border="0.9pt solid black">
              <fo:table-column/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell border="0.9pt solid black" background-color="LightGray">
                    <fo:block margin-top="1mm" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" font-size="10px">
                      COPYRIGHT / TRADEMARK SUPPLEMENT  <fo:inline font-style="italic">(as required in Question 3, Area of Practice Table)</fo:inline>
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>

          <fo:block>
            <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
              <fo:list-item>
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">1.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="4mm">
                              Do you provide services other than searches and filings?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/CopyRightTrademark_list_01/data/otherServices = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/CopyRightTrademark_list_01/data/otherServices = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>


                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="6.5in"/>
                      <fo:table-column column-width="1.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" margin-top="10px">
                              If <fo:inline font-style="italic" font-weight="bold"> "Yes" </fo:inline>, please describe:
                            </fo:block>
                          </fo:table-cell>
                          
                        </fo:table-row>
						<fo:table-row>
                         
                          <fo:table-cell  border-bottom="0.2pt solid black">
                            <fo:block font-size="9px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left"	border-bottom-width="0.9pt" border-bottom-style="solid"	border-bottom-color="black">
                            <xsl:value-of select="response/CopyRightTrademark_list_01/data/otherServicesDesc"></xsl:value-of>
                              &#160;
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
            </fo:list-block>
          </fo:block>
          </xsl:if>
         
         <xsl:if test="(response/StatusDesc != 'Issued' and response/aop_total != 100) or response/isCCB='Y'">
          <fo:block page-break-after="always"></fo:block>
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm" padding-top="20px" padding-bottom="10px">
            <fo:table border="0.2pt solid black">
              <fo:table-column/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell border="0.2pt solid black" background-color="LightGray">
                    <fo:block margin-top="1mm" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" font-size="10px">
                      CORPORATE / COMMERCIAL / BUSINESS SUPPLEMENT  <fo:inline font-style="italic">(as required in Question 6, Area of Practice Table)</fo:inline>
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
            
   </fo:block>
   <fo:block>
            <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
              <fo:list-item>
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">1.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" padding-top="2px">
                              Do you provide corporate services other than the following: general counsel/corporate governance, contract drafting and review, legal entity formations, employment contracts, partnership agreements, ERISA and employment benefit consulting?</fo:block>
                            
                            
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/policy_CCB_01/data/OtherLegalCorporateServices = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/policy_CCB_01/data/OtherLegalCorporateServices = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>
                            
                            </fo:block>
                          </fo:table-cell>
                          
                        </fo:table-row>
                        <xsl:choose>
                            <xsl:when test="response/policy_CCB_01/data/OtherLegalCorporateServices != 'N' and (response/StatusDesc != 'Issued' or response/policy_CCB_01/data/OtherLegalCorporateServices = 'Y')">
	                        <fo:table-row>
	                          <fo:table-cell>
	                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" margin-top="4mm">
	                              If <fo:inline font-weight="bold" font-style="bold"> "Yes", </fo:inline>please provide a brief description of those corporate services not named above and, for each service, the percent of total income derived from such services in the past year.
	                            </fo:block>
	                          </fo:table-cell>
	                          <fo:table-cell text-align="right">
	                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
	                              
	                            </fo:block>
	                          </fo:table-cell>
	                        </fo:table-row>
                        	</xsl:when>
	                        <xsl:otherwise>
                        	</xsl:otherwise>
                        </xsl:choose>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                  <xsl:choose>
                       <xsl:when test="response/policy_CCB_01/data/OtherLegalCorporateServices != 'N' and (response/StatusDesc != 'Issued' or response/policy_CCB_01/data/OtherLegalCorporateServices = 'Y')">
	                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
	                    <fo:table border="0.9pt solid black">
	                      <fo:table-column column-width="5.5in"/>
	                      <fo:table-column column-width="2in"/>
	                    
	                      <fo:table-body>
	                        <fo:table-row>
	                         
	                          <fo:table-cell text-align="right" border="0.9pt solid black">
	                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="left">
	                             Description
	                            </fo:block>
	                          </fo:table-cell>
	                          <fo:table-cell  border="0.9pt solid black">
	                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
	                              % of Total Income
	                            </fo:block>
	                          </fo:table-cell>
	                        </fo:table-row>
	                        <fo:table-row>
	                          <fo:table-cell border="0.9pt solid black">
	                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
	                             <xsl:value-of select="response/policy_CCB_01/data/CorporateServiceDesc1"/>
	                            </fo:block>
	                          </fo:table-cell>
	                          <fo:table-cell text-align="right" border="0.9pt solid black" padding-right="5px">
	                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"  start-indent="center">
	                             <xsl:value-of select="response/policy_CCB_01/data/CorporateServicePercentage1"/> %
	                            </fo:block>
	                          </fo:table-cell>
	                         
	                        </fo:table-row>
	                        <fo:table-row>
	                          <fo:table-cell border="0.9pt solid black">
	                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
	                             <xsl:value-of select="response/policy_CCB_01/data/CorporateServiceDesc2"/>
	                            </fo:block>
	                          </fo:table-cell>
	                          <fo:table-cell text-align="right" border="0.9pt solid black" padding-right="5px">
	                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
	                               <xsl:value-of select="response/policy_CCB_01/data/CorporateServicePercentage2"/>%
	                            </fo:block>
	                          </fo:table-cell>
	                          
	                        </fo:table-row>
	
	                        <fo:table-row>
	                          <fo:table-cell border="0.9pt solid black" >
	                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
	                             <xsl:value-of select="response/policy_CCB_01/data/CorporateServiceDesc3"/>
	                            </fo:block>
	                          </fo:table-cell>
	                          <fo:table-cell text-align="right" border="0.9pt solid black" padding-right="5px">
	                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
	                             <xsl:value-of select="response/policy_CCB_01/data/CorporateServicePercentage3"/> %
	                            </fo:block>
	                          </fo:table-cell>
	                        
	                        </fo:table-row>
	                        
	                        
	
	                      </fo:table-body>
	                    </fo:table>
	                  </fo:block>
                  	</xsl:when>
                    <xsl:otherwise>
                   	</xsl:otherwise>
                   </xsl:choose>
                  
                </fo:list-item-body>
              </fo:list-item>
            </fo:list-block>
          </fo:block>
   
   
   <fo:block margin-top="4mm" space-after="4mm">
            <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
              <fo:list-item>
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">2.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="4mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                             <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" padding-top="2px">
                              Does the firm render services to publicly traded clients? (If “Yes”, please explain below)
                            </fo:block>
                            
                            
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/policy_CCB_01/data/PubliclyRenderedServices = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/policy_CCB_01/data/PubliclyRenderedServices = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>
                            
                            </fo:block>
                          </fo:table-cell>
                          
                        </fo:table-row>
                               

                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                  </fo:list-item-body>
                  </fo:list-item>
                  </fo:list-block>
                  </fo:block>
                  <xsl:choose>
                            <xsl:when test="response/policy_CCB_01/data/PubliclyRenderedServices != 'N' and (response/StatusDesc != 'Issued' or response/policy_CCB_01/data/PubliclyRenderedServices = 'Y')">
                  <fo:block start-indent="4mm" space-after="4mm">
	                    <fo:table border="0.2pt solid white">
	                      <fo:table-column column-width="6in"/>
	                    
	                      <fo:table-body>
	                        <fo:table-row>
	                          <fo:table-cell  border-bottom="0.2pt solid black">
	                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
	                            <xsl:value-of select="response/policy_CCB_01/data/PubliclyRenderedServicesDesc"></xsl:value-of>
	                              &#160;
	                            </fo:block>
	                          </fo:table-cell>
	                        </fo:table-row>
	                      </fo:table-body>
	                    </fo:table>
                  </fo:block>
                  </xsl:when>
                   <xsl:otherwise>
                  	</xsl:otherwise>
                  </xsl:choose>
           
          <fo:block>
          <fo:list-block>
          <fo:list-item>
          <fo:list-item-label>
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">3.</fo:block>
          </fo:list-item-label>
          <fo:list-item-body>
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" start-indent="7mm">With regard to corporate clients, does the firm or any member of the firm:</fo:block>
          </fo:list-item-body>
          </fo:list-item>
          </fo:list-block>
          </fo:block>
          
          
             <fo:block margin-top="4mm" start-indent="7mm">
            <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
              <fo:list-item>
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">a.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="4mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" padding-top="2px" start-indent="10mm">
                             Have a business relationship other than the rendering of legal services?</fo:block>
                            
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/policy_CCB_01/data/LegalBusinessRelationshipServices = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/policy_CCB_01/data/LegalBusinessRelationshipServices = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>
                            
                            </fo:block>
                          </fo:table-cell>
                          
                        </fo:table-row>
                               

                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                  </fo:list-item-body>
                  </fo:list-item>
                  </fo:list-block>
                  </fo:block>
                  
                  
                  <fo:block margin-top="4mm" start-indent="7mm">
            <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
              <fo:list-item>
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">b.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="4mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" padding-top="2px" start-indent="10mm">
                             Have authority to disburse funds for any corporate clients?</fo:block>
                            
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/policy_CCB_01/data/AuthorityToDisburseFunds = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/policy_CCB_01/data/AuthorityToDisburseFunds = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>
                            
                            </fo:block>
                          </fo:table-cell>
                          
                        </fo:table-row>
                               

                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                  </fo:list-item-body>
                  </fo:list-item>
                  </fo:list-block>
                  </fo:block>
          <fo:block margin-top="4mm" start-indent="7mm">
            <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
              <fo:list-item>
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">c.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="4mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" padding-top="2px" start-indent="10mm">
                             Accept compensation on a commission basis or based on dollar value of sale?</fo:block>
                            
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/policy_CCB_01/data/AcceptCompensation = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/policy_CCB_01/data/AcceptCompensation = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>
                            
                            </fo:block>
                          </fo:table-cell>
                          
                        </fo:table-row>
                               

                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                  </fo:list-item-body>
                  </fo:list-item>
                  </fo:list-block>
                  </fo:block>

		<fo:block margin-top="4mm" start-indent="7mm">
            <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
              <fo:list-item>
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">d.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="4mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" padding-top="2px" start-indent="10mm">
                             Accept securities in payment for legal services in lieu of legal fees?</fo:block>
                            
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/policy_CCB_01/data/LegalServicesSecuritiesPayment = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/policy_CCB_01/data/LegalServicesSecuritiesPayment = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>
                            
                            </fo:block>
                          </fo:table-cell>
                          
                        </fo:table-row>
                               

                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                  </fo:list-item-body>
                  </fo:list-item>
                  </fo:list-block>
                  </fo:block>
                
          <fo:block margin-top="4mm" start-indent="7mm">
            <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
              <fo:list-item>
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">e.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="4mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" padding-top="2px" start-indent="10mm">
                             Perform due diligence on behalf of a prospective buyer of a business?</fo:block>
                            
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/policy_CCB_01/data/PerformDueDiligence = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/policy_CCB_01/data/PerformDueDiligence = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:otherwise>
                            </xsl:choose>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                     </fo:table-body>
                    </fo:table>
                  </fo:block>
                  </fo:list-item-body>
                  </fo:list-item>
                  </fo:list-block>
                  </fo:block>
                  
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" start-indent="14mm" margin-top="4mm">
                  If “<fo:inline  font-weight="bold">Yes</fo:inline>” to any in a. through e. above, please provide a detailed explanation.
                  </fo:block>
                  
                  
                   <fo:block start-indent="4mm" space-after="4mm" margin-top="4mm">
	                    <fo:table border="0.2pt solid white">
	                      <fo:table-column column-width="6in"/>
	                    
	                      <fo:table-body>
	                        <fo:table-row>
	                          <fo:table-cell  border-bottom="0.2pt solid black">
	                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
	                            <xsl:value-of select="response/policy_CCB_01/data/DetailedDescCorporateServices"></xsl:value-of>
	                              &#160;
	                            </fo:block>
	                          </fo:table-cell>
	                        </fo:table-row>
	                      </fo:table-body>
	                    </fo:table>
                  </fo:block>
                  
                  
          <fo:block margin-top="4mm">
            <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
              <fo:list-item>
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">4.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="4mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" padding-top="2px" start-indent="4mm">
                             Has the firm or any member of the firm provided any kind of legal services or advice to a client who subsequently went insolvent, bankrupt, or into liquidation or receivership during the past two years?
							</fo:block>
                            
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/policy_CCB_01/data/LegalServicesBankruptLiquidation = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/policy_CCB_01/data/LegalServicesBankruptLiquidation = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:otherwise>
                            </xsl:choose>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                     </fo:table-body>
                    </fo:table>
                  </fo:block>
                  </fo:list-item-body>
                  </fo:list-item>
                  </fo:list-block>
                  </fo:block>
          
          
          </xsl:if>
          
          <xsl:if test="(response/StatusDesc != 'Issued' and response/aop_total != 100) or response/isFamilyLawPage='Y'">
          <fo:block page-break-after="always"></fo:block>
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm" margin-top="20px" margin-bottom="20px">
            <fo:table border="0.9pt solid black">
              <fo:table-column/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell border="0.9pt solid black" background-color="LightGray">
                    <fo:block margin-top="1mm" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" font-size="10px">
                      FAMILY LAW SUPPLEMENT <fo:inline font-style="italic">(as required in Question 3, Area of Practice Table)</fo:inline>
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>

         <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="4mm" start-indent="7mm">
            NOTE: THIS SUPPLEMENT IS ONLY REQUIRED TO BE COMPLETED IF THE PERCENTAGE FOR FAMILY LAW IN THE AREA OF PRACTICE TABLE IS GREATER THAN 35%.
          </fo:block>

          <fo:block>
            <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
              <fo:list-item>
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">1.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="7mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="4mm">
                    Please complete the chart below for the past fiscal year for the Family Law services that you provide:
                  </fo:block>
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid black">
                      <fo:table-column column-width="2.50in"/>
                      <fo:table-column column-width="1.25in"/>
                      <fo:table-column column-width="2.50in"/>
                      <fo:table-column column-width="1.25in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"  text-align="center">
                              &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center" margin-left="-4mm" margin-right="2mm">
                              % of Revenue
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center" margin-left="-4mm" margin-right="2mm">
                              % of Revenue
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"  text-align="center">
                              a.	Adoption
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="right">
                             <xsl:value-of select="response/FLAOP_PercentageValue_1"/> %
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              e.	Divorce – assets under $5M
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="right">
                             <xsl:value-of select="response/FLAOP_PercentageValue_4"/> %
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"  text-align="left">
                              b.	Assisted Reproductive Technology
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="right">
                             <xsl:value-of select="response/FLAOP_PercentageValue_2"/> %
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              f.	Divorce – assets over $5M
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="right">
                             <xsl:value-of select="response/FLAOP_PercentageValue_5"/> %
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"  text-align="left">
                              c.	Child Support
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="right">
                              <xsl:value-of select="response/FLAOP_PercentageValue_3"/>%
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              g.	Surrogacy
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="right">
                             <xsl:value-of select="response/FLAOP_PercentageValue_6"/> %
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"  text-align="left">
                              d.	Custody
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="right">
                             <xsl:value-of select="response/FLAOP_PercentageValue_8"/> %
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              h.	Other (please describe):
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="right">
                             <xsl:value-of select="response/FLAOP_PercentageValue_7"/> %
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"  text-align="center">
                              &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                              &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                              <xsl:value-of select="response/FLAO_CommentDesc_7"/>  &#160;
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"  text-align="left">
                              &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="right">
                             &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="left">
                              TOTAL (must equal 100%)
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell border="0.9pt solid black"  display-align="after">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="right">
                            <xsl:value-of select="response/FLAOP_total"/> %  &#160;
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
            </fo:list-block>
          </fo:block>
          </xsl:if>
          <xsl:if test="(response/StatusDesc != 'Issued' and response/aop_total != 100) or response/isFinancialPage='Y'">
          <fo:block page-break-after="always"></fo:block>

          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm" margin-top="20px" margin-bottom="20px">
            <fo:table border="0.9pt solid black">
              <fo:table-column/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell border="0.9pt solid black" background-color="LightGray">
                    <fo:block margin-top="1mm" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" font-size="10px">
                      FINANCIAL INSTITUTION SUPPLEMENT <fo:inline font-style="italic">(as required in Question 3, Area of Practice Table)</fo:inline>
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>

          <fo:block>
            <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
              <fo:list-item>
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">1.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="7mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                  With regard to any financial institution client(s) within the past year, has any current or former attorney of the firm:
                  </fo:block>
                  <fo:block>
                    <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
                      <fo:list-item>
                        <fo:list-item-label start-indent="7mm">
                          <fo:block>
                            <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">a.</fo:inline>
                          </fo:block>
                        </fo:list-item-label>
                        <fo:list-item-body start-indent="7mm">
                          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                            <fo:table border="0.9pt solid white">
                              <fo:table-column column-width="5.8in"/>
                              <fo:table-column column-width="1.5in"/>
                              <fo:table-body>
                                <fo:table-row>
                                  <fo:table-cell>
                                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="4mm">
                                      had any equity interest in or a loan commitment in or from said financial institution other than a mortgage on a personal residence?
                                    </fo:block>
                                  </fo:table-cell>
                                  <fo:table-cell text-align="right">
                                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">


							<xsl:choose>
                            <xsl:when test="response/FinancialInstitution_list_01/data/equityInterest = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/FinancialInstitution_list_01/data/equityInterest = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>                                    
                            </fo:block>
                                  </fo:table-cell>
                                </fo:table-row>
                              </fo:table-body>
                            </fo:table>
                          </fo:block>
                        </fo:list-item-body>
                      </fo:list-item>

                      <fo:list-item>
                        <fo:list-item-label start-indent="7mm">
                          <fo:block>
                            <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">b.</fo:inline>
                          </fo:block>
                        </fo:list-item-label>
                        <fo:list-item-body start-indent="7mm">                          
                          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                            <fo:table border="0.9pt solid white">
                              <fo:table-column column-width="5.8in"/>
                              <fo:table-column column-width="1.5in"/>
                              <fo:table-body>
                                <fo:table-row>
                                  <fo:table-cell>
                                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="4mm">
                                      performed services related to regulatory compliance, opinion letters, preferred loan documentation, foreclosure or loan workout?
                                    </fo:block>
                                  </fo:table-cell>
                                  <fo:table-cell text-align="right">
                                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/FinancialInstitution_list_01/data/servicesRelatedRegulatory = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/FinancialInstitution_list_01/data/servicesRelatedRegulatory = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>  


                                    </fo:block>
                                  </fo:table-cell>
                                </fo:table-row>
                              </fo:table-body>
                            </fo:table>
                          </fo:block>
                          
                        </fo:list-item-body>
                      </fo:list-item>
                      
                    </fo:list-block>                    
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
              
              <fo:list-item margin-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">2.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="4mm">
                              Is any institution which you have represented in the past year currently or been previously under regulatory review by any state or government agency or had action taken against them?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/FinancialInstitution_list_01/data/underRegulatoryReview = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/FinancialInstitution_list_01/data/underRegulatoryReview = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>  


                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item margin-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">3.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="4mm">
                              Has any financial institution for which you have done work in tthe past year become bankrupt or insolvent?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/FinancialInstitution_list_01/data/haveBecomeBankruptInsolvent = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/FinancialInstitution_list_01/data/haveBecomeBankruptInsolvent = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>  


                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
              
              
              
            </fo:list-block>
          </fo:block>
          </xsl:if>
          <xsl:if test="(response/StatusDesc != 'Issued' and response/aop_total != 100) or response/isGovermentPage='Y'">
          <fo:block page-break-after="always"></fo:block>

          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm" margin-top="20px" margin-bottom="20px">
            <fo:table border="0.9pt solid black">
              <fo:table-column/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell border="0.9pt solid black" background-color="LightGray">
                    <fo:block margin-top="1mm" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" font-size="10px">
                      GOVERNMENT SUPPLEMENT  <fo:inline font-style="italic">(as required in Question 3, Area of Practice Table)</fo:inline>
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>

          <fo:block space-after="10mm">
            <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
              <fo:list-item>
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">1.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="7mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    Please complete the information below for each city, town, county or municipality to whom you provide services:
                  </fo:block>
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid black">
                      <fo:table-column column-width="3.5in"/>
                      <fo:table-column column-width="3.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center" space-after="4mm">
                              Name
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.9pt solid black" >
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center" space-after="4mm">
                              Services Provided
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                       
                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" space-after="4mm">
                             <xsl:value-of select="response/governmentServices_list_01/data/ServiceName"></xsl:value-of> &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" space-after="4mm">
                             <xsl:value-of select="response/governmentServices_list_01/data/ServicesProvided"></xsl:value-of> &#160;
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" space-after="4mm">
                             <xsl:value-of select="response/governmentServices_list_02/data/ServiceName"></xsl:value-of> &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" space-after="4mm">
                            <xsl:value-of select="response/governmentServices_list_02/data/ServicesProvided"></xsl:value-of>  &#160;
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" space-after="4mm">
                             <xsl:value-of select="response/governmentServices_list_03/data/ServiceName"></xsl:value-of> &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" space-after="4mm">
                             <xsl:value-of select="response/governmentServices_list_03/data/ServicesProvided"></xsl:value-of> &#160;
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item margin-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">2.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="4mm" margin-top="2px">
                              Are you providing bond work as part of your services?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">



							<xsl:choose>
                            <xsl:when test="response/Government_list_01/data/providingBondWork = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/Government_list_01/data/providingBondWork = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>                            
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item margin-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">3.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="4mm" margin-top="2px">
                              Are you providing services related to eminent domain?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/Government_list_01/data/eminentDomainServices = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/Government_list_01/data/eminentDomainServices = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>  

                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
            </fo:list-block>
          </fo:block>
          </xsl:if>

		<xsl:if test="(response/StatusDesc != 'Issued' and response/aop_total != 100) or response/isLitigationPage='Y'">
		<fo:block page-break-after="always"></fo:block>
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm" margin-top="20px" margin-bottom="20px">
            <fo:table border="0.9pt solid black">
              <fo:table-column/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell border="0.9pt solid black" background-color="LightGray">
                    <fo:block margin-top="1mm" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" font-size="10px">
                      PLAINTIFF LITIGATION SUPPLEMENT <fo:inline font-style="italic">(as required in Question 3, Area of Practice Table)</fo:inline>
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>

          <fo:block space-after="30mm">
            <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
              <fo:list-item>
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">1.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="7mm">
                  <xsl:if test="response/isBeforeLitigation='Y'">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    Please complete the following chart for the past fiscal year, providing a breakdown of the firm’s litigation practice based on case information:
                  </fo:block>
                  </xsl:if>
                  <xsl:if test="response/isBeforeLitigation='N'">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    Please complete the following plaintiff litigation on providing the approximate largest case size for the past fiscal year  for each area of the firm's
           		 		plaintiff litigation practice:
                  </fo:block>
                  </xsl:if>
                    <xsl:if test="response/isBeforeLitigation='Y'">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid black">
                      <fo:table-column column-width="3.5in"/>
                      <fo:table-column column-width="1.0in"/>
                      <fo:table-column column-width="1.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell  border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                              AREA OF LITIGATION
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                              % of Plaintiff Litigation
                            </fo:block>
                          </fo:table-cell>

                          <fo:table-cell border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                              % of Defense Litigation
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                              Largest Case Size
                            </fo:block>
                          </fo:table-cell>

                        </fo:table-row>
                        <fo:table-row>
                          <fo:table-cell border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              a.	Civil
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/aol_plaintiffMap/data/PercentageOfRevenue_14"/> %
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/AOLKey_PercentageValue_14"/> %
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="center" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                              <xsl:value-of select="response/aol_plaintiffMap/data/LargestCaseSize_14"/>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              b.	Construction
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/aol_plaintiffMap/data/PercentageOfRevenue_15"/> %
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOLKey_PercentageValue_15"/> %
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="center" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                             <xsl:value-of select="response/aol_plaintiffMap/data/LargestCaseSize_15"/> 
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              c.	Corporate / Commercial / Business
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/aol_plaintiffMap/data/PercentageOfRevenue_4"/> %
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOLKey_PercentageValue_4"/> %
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="center" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                             <xsl:value-of select="response/aol_plaintiffMap/data/LargestCaseSize_4"/> 
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        
                        
                        <fo:table-row>
                          <fo:table-cell border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              d.	Mass Tort Litigation / Class Action / Toxic Tort
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/aol_plaintiffMap/data/PercentageOfRevenue_11"/> %
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOLKey_PercentageValue_11"/> %

                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="center" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                             <xsl:value-of select="response/aol_plaintiffMap/data/LargestCaseSize_11"/>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        
                        
                        <fo:table-row>
                          <fo:table-cell border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              e.	Medical Malpractice
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/aol_plaintiffMap/data/PercentageOfRevenue_5"/>%
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOLKey_PercentageValue_5"/> %
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="center" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                             <xsl:value-of select="response/aol_plaintiffMap/data/LargestCaseSize_5"/> 
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        
                        <fo:table-row>
                          <fo:table-cell border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              f.	Personal Injury / Property Damage
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/aol_plaintiffMap/data/PercentageOfRevenue_6"/> %
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOLKey_PercentageValue_6"/> %
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="center" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                              <xsl:value-of select="response/aol_plaintiffMap/data/LargestCaseSize_6"/>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        

                        <fo:table-row>
                          <fo:table-cell border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              g.	Products Liability
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/aol_plaintiffMap/data/PercentageOfRevenue_8"/> %
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOLKey_PercentageValue_8"/>%
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="center" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                              <xsl:value-of select="response/aol_plaintiffMap/data/LargestCaseSize_8"/> 
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              h.	Professional Liability (non-medical)
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/aol_plaintiffMap/data/PercentageOfRevenue_9"/> %
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              
 							<xsl:value-of select="response/AOLKey_PercentageValue_9"/> %
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="center" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                             <xsl:value-of select="response/aol_plaintiffMap/data/LargestCaseSize_9"/> 
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        

                        <fo:table-row>
                          <fo:table-cell border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              i.	Other (please describe) :
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/aol_plaintiffMap/data/PercentageOfRevenue_13"/> %
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOLKey_PercentageValue_13"/> %

                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="center" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                              <xsl:value-of select="response/aol_plaintiffMap/data/LargestCaseSize_13"/>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        
                        <fo:table-row>
                          <fo:table-cell border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                             Description :
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/aol_plaintiffMap/data/CommentDesc_13"/> 
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/AOLKey_CommentDesc_13"/> 
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                            
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                              TOTAL (both columns combined must equal 100%)
                            </fo:block>
                          </fo:table-cell>
                         <!--  <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/aol_percentageOfRevenue"/> %

                            </fo:block>
                          </fo:table-cell> -->
                          <fo:table-cell text-align="right" border="0.2pt solid black" number-columns-spanned="2">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/AOLKey_total"/>  %

                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              &#160;
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm">
                    If there is any percentage in the Plaintiff column above please answer the questions below:
                  </fo:block>
                  </xsl:if>
                  <xsl:if test="response/isBeforeLitigation='N'">
                   <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid black">
                      <fo:table-column column-width="3.5in"/>
                    
                      <fo:table-column column-width="2.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell  border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                              AREA OF LITIGATION
                            </fo:block>
                          </fo:table-cell>
                         
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                              Largest Plaintiff Case Size
                            </fo:block>
                          </fo:table-cell>

                        </fo:table-row>
                        <fo:table-row>
                          <fo:table-cell border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              a.	Civil
                            </fo:block>
                          </fo:table-cell>
                        
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                              <xsl:value-of select="response/aol_plaintiffMap/data/LargestCaseSize_14"/>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              b.	Construction
                            </fo:block>
                          </fo:table-cell>
                       
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                             <xsl:value-of select="response/aol_plaintiffMap/data/LargestCaseSize_15"/> 
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              c.	Corporate / Commercial / Business
                            </fo:block>
                          </fo:table-cell>
                        
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                             <xsl:value-of select="response/aol_plaintiffMap/data/LargestCaseSize_4"/> 
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        
                        <fo:table-row>
                          <fo:table-cell border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              d.	Mass Tort Litigation / Class Action / Toxic Tort
                            </fo:block>
                          </fo:table-cell>
                        
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                             <xsl:value-of select="response/aol_plaintiffMap/data/LargestCaseSize_11"/>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        
                          <fo:table-row>
                          <fo:table-cell border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              e.	Medical Malpractice
                            </fo:block>
                          </fo:table-cell>
                     
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                             <xsl:value-of select="response/aol_plaintiffMap/data/LargestCaseSize_5"/> 
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        
                        
                        <fo:table-row>
                          <fo:table-cell border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              f.	Personal Injury / Property Damage
                            </fo:block>
                          </fo:table-cell>
                        
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                              <xsl:value-of select="response/aol_plaintiffMap/data/LargestCaseSize_6"/>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                      

                        <fo:table-row>
                          <fo:table-cell border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              g.	Products Liability
                            </fo:block>
                          </fo:table-cell>
                        
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                              <xsl:value-of select="response/aol_plaintiffMap/data/LargestCaseSize_8"/> 
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              h.	Professional Liability (non-medical)
                            </fo:block>
                          </fo:table-cell>
                          
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                             <xsl:value-of select="response/aol_plaintiffMap/data/LargestCaseSize_9"/> 
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        

                    <fo:table-row>
                          <fo:table-cell border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              i.	Other  :
                            </fo:block>
                          </fo:table-cell>
                        
                          <fo:table-cell text-align="right" border="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                              <xsl:value-of select="response/aol_plaintiffMap/data/LargestCaseSize_13"/>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row> 
                        
                      
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                 
                  </xsl:if>
                  
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item margin-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">2.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="6.5in"/>
                      <fo:table-column column-width="1.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" margin-top="2px">
                              Number of support staff devoted to plaintiff work:
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border-bottom="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                            <xsl:value-of select="response/plaintiff_freeform_01/data/NumberOfSuppotedStaffToPlantiff"></xsl:value-of>
                              &#160;
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item margin-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">3.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="6.5in"/>
                      <fo:table-column column-width="1.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" margin-top="2px">
                              Total number of plaintiff cases during the past 12 months:
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border-bottom="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                            <xsl:value-of select="response/plaintiff_freeform_01/data/NumberOfInjuryCasesIn12Month"></xsl:value-of>
                              &#160;
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item margin-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">4.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="6.5in"/>
                      <fo:table-column column-width="1.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              Of the number of plaintiff cases handled by the firm, in the past five years, what percentage of them were settled prior to trial:
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border-bottom="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                              <xsl:value-of select="response/plaintiff_freeform_01/data/PerOfCasesSettledBeforeTrail"></xsl:value-of>%
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item margin-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">5.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" margin-top="2px">
                              Do you accept referrals from other law firms?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
							<xsl:choose>
                            <xsl:when test="response/plaintiff_freeform_01/data/IsAppAcceptRefersFromOtherFirms = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/plaintiff_freeform_01/data/IsAppAcceptRefersFromOtherFirms = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>                            
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        <xsl:if test="response/plaintiff_freeform_01 = '' or (response/plaintiff_freeform_01/data/IsAppAcceptRefersFromOtherFirms != 'N' and (response/StatusDesc != 'Issued' or response/plaintiff_freeform_01/data/IsAppAcceptRefersFromOtherFirms = 'Y'))">
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              If <fo:inline font-weight="bold" font-style="italic"> "Yes" </fo:inline>, are written referral agreements used?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
							<xsl:choose>
                            <xsl:when test="response/plaintiff_freeform_01/data/IsRefAggrementReferToAppl = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/plaintiff_freeform_01/data/IsRefAggrementReferToAppl = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose> 

                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        </xsl:if>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item margin-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">6.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" margin-top="2px">
                              Do you refer cases to other law firms?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/plaintiff_freeform_01/data/IsAppReferToOtherLawFirms = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/plaintiff_freeform_01/data/IsAppReferToOtherLawFirms = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose> 

                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        <xsl:if test="response/plaintiff_freeform_01 = '' or (response/plaintiff_freeform_01/data/IsAppReferToOtherLawFirms != 'N' and (response/StatusDesc != 'Issued' or response/plaintiff_freeform_01/data/IsAppReferToOtherLawFirms = 'Y'))">
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="4mm">
                              a.&#160;If <fo:inline font-weight="bold" font-style="italic"> "Yes" </fo:inline>, are written referral agreements used?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">

							<xsl:choose>
                            <xsl:when test="response/plaintiff_freeform_01/data/IsRefAggrementReferToApplRefersOut = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/plaintiff_freeform_01/data/IsRefAggrementReferToApplRefersOut = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose> 

                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="4mm">
                              b.&#160;If <fo:inline font-weight="bold" font-style="italic"> "Yes" </fo:inline>, do you confirm that firms to which referrals are made carry professional liability insurance?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">

							<xsl:choose>
                            <xsl:when test="response/plaintiff_freeform_01/data/IsAppConfirmCarryProfLiabIns = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/plaintiff_freeform_01/data/IsAppConfirmCarryProfLiabIns = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose> 

                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        </xsl:if>

                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item margin-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">7.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="4mm" margin-top="2px">
                              Are written authorizations for settlement always obtained from clients when settlements are reached?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
	<xsl:choose>
                            <xsl:when test="response/plaintiff_freeform_01/data/IsSettlementAggrementsUsed = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/plaintiff_freeform_01/data/IsSettlementAggrementsUsed = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose> 


                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item margin-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">8.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="4mm">
                              In the past five years have you been lead counsel or co-lead counsel on any mass tort or class action matter?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
	<xsl:choose>
                            <xsl:when test="response/plaintiff_freeform_01/data/massTortOrClassAction = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/plaintiff_freeform_01/data/massTortOrClassAction = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose> 


                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
            </fo:list-block>
          </fo:block>


	</xsl:if>
	<xsl:if test="(response/StatusDesc != 'Issued' and response/aop_total != 100) or response/isRealestatePage='Y'">
	<fo:block page-break-after="always"></fo:block>
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm" margin-top="10px" margin-bottom="20px">
            <fo:table border="0.9pt solid black">
              <fo:table-column/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell border="0.9pt solid black" background-color="LightGray">
                    <fo:block margin-top="1mm" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" font-size="10px">
                      REAL ESTATE SUPPLEMENT <fo:inline font-style="italic">(as required in Question 3, Area of Practice Table)</fo:inline>
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>


          <fo:block space-after="4mm">
            <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
              <fo:list-item>
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">1.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="7mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    Please complete the following chart, providing a breakdown of the firm’s real estate practice based on revenue for the past fiscal year:
                  </fo:block>
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid black">
                      <fo:table-column column-width="5in"/>
                      <fo:table-column column-width="2.3in"/>
                    
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell  border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                            RESIDENTIAL REAL ESTATE AREA OF SPECIALTY
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                              % of Residential Revenue
                            </fo:block>
                          </fo:table-cell>
                        <!--   <fo:table-cell  border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                              % of Commercial Revenue
                            </fo:block>
                          </fo:table-cell> -->
                        </fo:table-row>
                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              a.	Purchase and Sale
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/AOPRE_PercentageValue_1"/> %
                            </fo:block>
                          </fo:table-cell>
                          <!-- <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/AOPRE_PercentageValueCom_1"/> %
                            </fo:block>
                          </fo:table-cell> -->
                        </fo:table-row>
                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              b.	Title Opinions
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                               <xsl:value-of select="response/AOPRE_PercentageValueRes_22"/>%
                            </fo:block>
                          </fo:table-cell>
                          <!-- <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                               <xsl:value-of select="response/AOPRE_PercentageValueCom_22"/>%
                            </fo:block>
                          </fo:table-cell> -->
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              c.	Foreclosures / Loan Workouts
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/AOPRE_PercentageValue_19"/> %
                            </fo:block>
                          </fo:table-cell>
                          <!-- <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValueCom_19"/> %
                            </fo:block>
                          </fo:table-cell> -->
                        </fo:table-row>
                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              d.	Property Valuation / Real Estate Tax Abatement
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValue_7"/> %
                            </fo:block>
                          </fo:table-cell>
                          <!-- <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/AOPRE_PercentageValueCom_7"/>  %
                            </fo:block>
                          </fo:table-cell> -->
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              e.	Eminent Domain
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValue_12"/> %
                            </fo:block>
                          </fo:table-cell>
                         <!--  <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValueCom_12"/> %
                            </fo:block>
                          </fo:table-cell> -->
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              f.	Landlord Tenant
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValue_6"/>%
                            </fo:block>
                          </fo:table-cell>
                         <!--  <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValueCom_6"/> %
                            </fo:block>
                          </fo:table-cell> -->
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              g.	Condominiums, Cooperatives or Homeowner Associations
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/AOPRE_PercentageValue_4"/> %
                            </fo:block>
                          </fo:table-cell>
                          <!-- <fo:table-cell text-align="right"  border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValueCom_4"/> %
                            </fo:block>
                          </fo:table-cell> -->
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              h.	Leases
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValueRes_23"/> %
                            </fo:block>
                          </fo:table-cell>
                         <!--  <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                               <xsl:value-of select="response/AOPRE_PercentageValueCom_23"/>%
                            </fo:block>
                          </fo:table-cell> -->
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              i.	Land Use / Development
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValue_11"/> %
                            </fo:block>
                          </fo:table-cell>
                          <!-- <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                               <xsl:value-of select="response/AOPRE_PercentageValueCom_11"/>%
                            </fo:block>
                          </fo:table-cell> -->
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              j.	Speculative Real Estate, Limited Partnerships, Real Estate Syndications
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValue_13"/> %
                            </fo:block>
                          </fo:table-cell>
                        <!--   <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValueCom_13"/> %
                            </fo:block>
                          </fo:table-cell> -->
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              k.	Real Estate Trusts
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValueRes_16"/> %
                            </fo:block>
                          </fo:table-cell>
                        <!--   <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValueCom_16"/> %
                            </fo:block>
                          </fo:table-cell> -->
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              l.	Other (please describe):
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                               <xsl:value-of select="response/AOPRE_PercentageValue_20"/>%
                            </fo:block>
                          </fo:table-cell>
                         <!--  <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValueCom_20"/> %
                            </fo:block>
                          </fo:table-cell> -->
                        </fo:table-row>
                        
                         <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              	Other Desc:
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                               <xsl:value-of select="response/AOPRE_CommentDesc_20"/>
                            </fo:block>
                          </fo:table-cell>
                        <!--   <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_CommentDescCom_20"/> 
                            </fo:block>
                          </fo:table-cell> -->
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black" >
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                              TOTAL (if applicable, each column separately must equal 100%)
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                            <xsl:value-of select="response/aopreRes_total"/>  %
                            </fo:block>
                          </fo:table-cell>
                        <!--   <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/aoprecCom_total"/> %
                            </fo:block>
                          </fo:table-cell> -->
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                  
                   <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    Please complete the following chart, providing a breakdown of the firm’s real estate practice based on revenue for the past fiscal year:
                  </fo:block>
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid black">
                      <fo:table-column column-width="5in"/>
                      <fo:table-column column-width="2.3in"/>
                    
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell  border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                           COMMERCIAL REAL ESTATE AREA OF SPECIALTY
                            </fo:block>
                          </fo:table-cell>
                          <!-- <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                              % of Residential Revenue
                            </fo:block>
                          </fo:table-cell> -->
                          <fo:table-cell  border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                              % of Commercial Revenue
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              a.	Purchase and Sale
                            </fo:block>
                          </fo:table-cell>
                         <!--  <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/AOPRE_PercentageValue_1"/> %
                            </fo:block>
                          </fo:table-cell> -->
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/AOPRE_PercentageValueCom_1"/> %
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              b.	Title Opinions
                            </fo:block>
                          </fo:table-cell>
                          <!-- <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                               <xsl:value-of select="response/AOPRE_PercentageValueRes_22"/>%
                            </fo:block>
                          </fo:table-cell> -->
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                               <xsl:value-of select="response/AOPRE_PercentageValueCom_22"/>%
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              c.	Foreclosures / Loan Workouts
                            </fo:block>
                          </fo:table-cell>
                          <!-- <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/AOPRE_PercentageValue_19"/> %
                            </fo:block>
                          </fo:table-cell> -->
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValueCom_19"/> %
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              d.	Property Valuation / Real Estate Tax Abatement
                            </fo:block>
                          </fo:table-cell>
                          <!-- <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValue_7"/> %
                            </fo:block>
                          </fo:table-cell> -->
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/AOPRE_PercentageValueCom_7"/>  %
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              e.	Eminent Domain
                            </fo:block>
                          </fo:table-cell>
                         <!--  <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValue_12"/> %
                            </fo:block>
                          </fo:table-cell> -->
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValueCom_12"/> %
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              f.	Landlord Tenant
                            </fo:block>
                          </fo:table-cell>
                         <!--  <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValue_6"/>%
                            </fo:block>
                          </fo:table-cell> -->
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValueCom_6"/> %
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              g.	Condominiums, Cooperatives or Homeowner Associations
                            </fo:block>
                          </fo:table-cell>
                          <!-- <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/AOPRE_PercentageValue_4"/> %
                            </fo:block>
                          </fo:table-cell> -->
                          <fo:table-cell text-align="right"  border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValueCom_4"/> %
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              h.	Leases
                            </fo:block>
                          </fo:table-cell>
                          <!-- <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValueRes_23"/> %
                            </fo:block>
                          </fo:table-cell> -->
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                               <xsl:value-of select="response/AOPRE_PercentageValueCom_23"/>%
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              i.	Land Use / Development
                            </fo:block>
                          </fo:table-cell>
                         <!--  <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValue_11"/> %
                            </fo:block>
                          </fo:table-cell> -->
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                               <xsl:value-of select="response/AOPRE_PercentageValueCom_11"/>%
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              j.	Speculative Real Estate, Limited Partnerships, Real Estate Syndications
                            </fo:block>
                          </fo:table-cell>
                          <!-- <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValue_13"/> %
                            </fo:block>
                          </fo:table-cell> -->
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValueCom_13"/> %
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              k.	Real Estate Trusts
                            </fo:block>
                          </fo:table-cell>
                         <!--  <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValueRes_16"/> %
                            </fo:block>
                          </fo:table-cell> -->
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValueCom_16"/> %
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              l.	Other (please describe):
                            </fo:block>
                          </fo:table-cell>
                          <!-- <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                               <xsl:value-of select="response/AOPRE_PercentageValue_20"/>%
                            </fo:block>
                          </fo:table-cell> -->
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_PercentageValueCom_20"/> %
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        
                         <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              	Other Desc:
                            </fo:block>
                          </fo:table-cell>
                          <!-- <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                               <xsl:value-of select="response/AOPRE_CommentDesc_20"/>
                            </fo:block>
                          </fo:table-cell> -->
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                              <xsl:value-of select="response/AOPRE_CommentDescCom_20"/> 
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black" >
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                              TOTAL (if applicable, each column separately must equal 100%)
                            </fo:block>
                          </fo:table-cell>
                         <!--  <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                            <xsl:value-of select="response/aopreRes_total"/>  %
                            </fo:block>
                          </fo:table-cell> -->
                          <fo:table-cell text-align="right" border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                             <xsl:value-of select="response/aoprecCom_total"/> %
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                  
                  
                  
                  
                  
                  
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.1in"/>
                      <fo:table-column column-width="1.0in"/>
                      <fo:table-column column-width="0.4in"/>
                      <fo:table-column column-width="1.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                              &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="center" border-bottom="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-decoration="underline">
                              Residential
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                              &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="center" border-bottom="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-decoration="underline">
                              Commercial
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item margin-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">2.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.3in"/>
                      <fo:table-column column-width="1.0in"/>
                      <fo:table-column column-width="0.2in"/>
                      <fo:table-column column-width="1.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" margin-top="2px">
                              What is the approximate number of transactions handled in the past 12 months?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border-bottom="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                               <xsl:value-of select="response/RealEastate_list_01/data/transactionsHandled12MonthsResi"></xsl:value-of>&#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                              &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border-bottom="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                              <xsl:value-of select="response/RealEastate_list_01/data/transactionsHandled12MonthsComm"></xsl:value-of> &#160;
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item margin-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">3.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.3in"/>
                      <fo:table-column column-width="1.0in"/>
                      <fo:table-column column-width="0.2in"/>
                      <fo:table-column column-width="1.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" margin-top="2px">
                              what was the largest real estate transaction in the past 12 months?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border-bottom="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                               <xsl:value-of select="response/amountForRealEstate_list_01/data/largestTransaction12MonthsResi"></xsl:value-of>
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                              &#160;
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right" border-bottom="0.2pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                               <xsl:value-of select="response/amountForRealEstate_list_01/data/largestTransaction12MonthsComm"></xsl:value-of>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item margin-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">4.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="4mm" >
                              Do non-attorney staff members ever attend closings on behalf of the firm in lieu of attorneys?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/RealEastate_list_01/data/attendClosings = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/RealEastate_list_01/data/attendClosings = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>

                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item margin-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">5.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="4mm" margin-top="2px">
                              Does the firm’s practice include securing financing for its clients?
                            </fo:block>
                          </fo:table-cell>
                           <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/RealEastate_list_01/data/includeSecuringFinancing = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/RealEastate_list_01/data/includeSecuringFinancing = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>

                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        <!-- <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="4mm">
                              If <fo:inline font-weight="bold" font-style="italic"> "Yes" </fo:inline>, are written referral agreements used?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">

							<xsl:choose>
                            <xsl:when test="response/plaintiff_freeform_01/data/IsAppConfirmCarryProfLiabIns = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/plaintiff_freeform_01/data/IsAppConfirmCarryProfLiabIns = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>

                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row> -->
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>

              <fo:list-item margin-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">6.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.9pt solid white">
                      <fo:table-column column-width="5.5in"/>
                      <fo:table-column column-width="2.0in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" space-after="4mm">
                              If you act in a dual capacity in the same real estate transaction, do you always use a disclosure form signed by both parties?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/RealEastate_list_01/data/useDisclosureForm = 'Y'">
                            N/A <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/RealEastate_list_01/data/useDisclosureForm = 'N'">
                            N/A <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160;  Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/RealEastate_list_01/data/useDisclosureForm = 'A'">
                            N/A <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                            N/A <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160;    Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:otherwise>
                            </xsl:choose>
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
            </fo:list-block>
          </fo:block>
          </xsl:if>
          <xsl:if test="(response/StatusDesc != 'Issued' and response/aop_total != 100) or response/isTaxPage='Y'">
     <fo:block page-break-after="always"></fo:block>

          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm" margin-top="20px" margin-bottom="20px">
            <fo:table border="0.9pt solid black">
              <fo:table-column/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell border="0.9pt solid black" background-color="LightGray">
                    <fo:block margin-top="1mm" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" font-size="10px">
                      TAX SUPPLEMENT  <fo:inline font-style="italic">(as required in Question 3, Area of Practice Table)</fo:inline>
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>

          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm" start-indent="7mm">
            NOTE: THIS SUPPLEMENT IS ONLY REQUIRED TO BE COMPLETED IF THE PERCENTAGE FOR TAX IN THE AREA OF PRACTICE TABLE IS GREATER THAN 25%.
          </fo:block>

          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
          1. &#160; &#160; Please complete the following chart, providing a breakdown of the firm’s tax practice based on revenue for the past fiscal year:
          </fo:block>

          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
            <fo:table border="0.9pt solid white">
              <fo:table-column column-width="0.3in"/>
              <fo:table-column column-width="2.0in"/>
              <fo:table-column column-width="1.0in"/>
              <fo:table-column column-width="3.1in"/>
              <fo:table-column column-width="0.9in"/>
              <fo:table-body>
                <fo:table-row padding-left="2px">
                  <fo:table-cell  border-right="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">

                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      AREA OF TAX PRACTICE
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      % of Revenue
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      AREA OF TAX PRACTICE
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      % of Revenue
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                <fo:table-row>
                  <fo:table-cell  border-right="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">

                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.9pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      a.	Personal
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                      <xsl:value-of select="response/Tax_PercentageValue_1"/>%
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.9pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      f.	Liquidation of Corporations
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                      <xsl:value-of select="response/Tax_PercentageValue_6"/> %
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                <fo:table-row>
                  <fo:table-cell  border-right="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">

                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.9pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      b.	Corporate
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                      <xsl:value-of select="response/Tax_PercentageValue_2"/> %
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.9pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      g.	Opinions on Tax Shelters
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                      <xsl:value-of select="response/Tax_PercentageValue_7"/> %
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>

                <fo:table-row>
                  <fo:table-cell  border-right="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">

                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.9pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      c.	Estate Tax Returns
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                      <xsl:value-of select="response/Tax_PercentageValue_3"/> %
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.9pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      h.	Opinions Involving Private Placement Memoranda
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                      <xsl:value-of select="response/Tax_PercentageValue_8"/> %
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                <fo:table-row>
                  <fo:table-cell  border-right="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">

                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.9pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      d.	Investment Counselor Services
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                      <xsl:value-of select="response/Tax_PercentageValue_4"/> %
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.9pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      i.	Other (please describe):
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                     <xsl:value-of select="response/Tax_PercentageValue_9"/>  %
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>

                <fo:table-row>
                  <fo:table-cell  border-right="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">

                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.9pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      e.	Subchapter S Elections
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                     <xsl:value-of select="response/Tax_PercentageValue_5"/>  %
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                     <xsl:value-of select="response/Tax_CommentDesc_9"/>  &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>

                <fo:table-row>
                  <fo:table-cell  border-right="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">

                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      TOTAL (must equal 100%)
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                      <xsl:value-of select="response/Tax_total"/> %
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>         
          </xsl:if>
         
        <xsl:if test="(response/StatusDesc != 'Issued' and response/aop_total != 100) or response/isWillsTrustPage='Y'">
          
	<fo:block page-break-after="always"></fo:block>
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm" margin-top="20px" margin-bottom="10px" >
            <fo:table border="0.2pt solid black">
              <fo:table-column/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell border="0.2pt solid black" background-color="LightGray">
                    <fo:block margin-top="1mm" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" font-size="10px">
                      TRUSTS, WILLS, ESTATE, PROBATE SUPPLEMENT <fo:inline font-style="italic">(as required in Question 6, Area of Practice Table)</fo:inline>
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>
          
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" >
          1.&#160;&#160; Please complete the following chart, providing a breakdown of the firm’s trusts, wills, estate and probate practice based
          </fo:block>
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm" start-indent="6mm">
            on revenue for the past fiscal year:
          </fo:block>

          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
            <fo:table border="0.2pt solid white">
              <fo:table-column column-width="0.3in"/>
              <fo:table-column column-width="2.0in"/>
              <fo:table-column column-width="1.0in"/>
              <fo:table-column column-width="3.0in"/>
              <fo:table-column column-width="1.0in"/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell border-right="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      % of Revenue
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      % of Revenue
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                <fo:table-row>
                  <fo:table-cell border-right="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.2pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      a.	Preparation of Wills
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="center" border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                     <xsl:value-of select="response/WESKey_PercentageValue_1"/> %&#160;&#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.2pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      h.	Corporation Formation
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="center" border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                   <xsl:value-of select="response/WESKey_PercentageValue_5"/>   %&#160;&#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                <fo:table-row>
                  <fo:table-cell border-right="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.2pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      b.	Estate Planning
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="center" border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                     <xsl:value-of select="response/WESKey_PercentageValue_2"/> %&#160;&#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.2pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      i.	Taxation
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="center" border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                     <xsl:value-of select="response/WESKey_PercentageValue_7"/> %&#160;&#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>

                <fo:table-row>
                  <fo:table-cell border-right="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.2pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      c.	Probate
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="center" border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                    <xsl:value-of select="response/WESKey_PercentageValue_3"/>  %&#160;&#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.2pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      j.	Tax Opinions
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="center" border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                     <xsl:value-of select="response/WESKey_PercentageValue_6"/> %&#160;&#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                <fo:table-row>
                  <fo:table-cell border-right="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.2pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      d.	Trust Administration
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="center" border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                     <xsl:value-of select="response/WESKey_PercentageValue_4"/> %&#160;&#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.2pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      k.	Asset Protection
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="center" border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                    <xsl:value-of select="response/WESKey_PercentageValue_8"/>  %&#160;&#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>

                <fo:table-row>
                  <fo:table-cell border-right="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.2pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      e.	Guardianship
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="center" border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      <xsl:value-of select="response/WESKey_PercentageValue_9"/>%&#160;&#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.2pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      l.	Litigation
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="center" border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      <xsl:value-of select="response/WESKey_PercentageValue_11"/>%&#160;&#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>

                <fo:table-row>
                  <fo:table-cell border-right="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.2pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      f.	Medical Planning
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="center" border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                     <xsl:value-of select="response/WESKey_PercentageValue_10"/> %&#160;&#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.2pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      m.	Other (please describe):
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="center" border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                     <xsl:value-of select="response/WESKey_PercentageValue_12"/> %&#160;&#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>

                <fo:table-row>
                  <fo:table-cell border-right="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.2pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      g.	Trust Creation
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="center" border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                     <xsl:value-of select="response/WESKey_PercentageValue_13"/> %&#160;&#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      &#160;Description:  <xsl:value-of select="response/WESKey_CommentDesc_12"/>
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                     &#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>

                <fo:table-row>
                  <fo:table-cell border-right="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="right">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      TOTAL (must equal 100%)
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="center" border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                    <xsl:value-of select="response/WESKey_total"/>  %&#160;&#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>

          <fo:block space-after="4mm">
            <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
              <fo:list-item>
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">2.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="3mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" margin-top="2px">
                             Does any attorney currently serve as Personal Representative/Administrator or Trustee?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">

							<xsl:choose>
                            <xsl:when test="response/willsEstate_freeform_01/data/IsAttorneyServeAsExecutorTrustee = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/willsEstate_freeform_01/data/IsAttorneyServeAsExecutorTrustee = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>

                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
  		</fo:list-block>
          </fo:block>
         
        <xsl:if test="response/willsEstate_freeform_01 = '' or (response/willsEstate_freeform_01/data/IsAttorneyServeAsExecutorTrustee != 'N' and (response/StatusDesc != 'Issued' or response/willsEstate_freeform_01/data/IsAttorneyServeAsExecutorTrustee = 'Y'))">
         <fo:block space-after="4mm">
            <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
              <fo:list-item space-after="4mm">
                <fo:list-item-label>
                  <fo:block start-indent="5mm">
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">If <fo:inline font-style="italic" font-weight="bold"> "Yes" </fo:inline>:&#160;&#160; a.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="15mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="5in"/>
                      <fo:table-column column-width="2in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm">
                               If you are acting as a Trustee, do your activities as a trustee include authority to make decisions resulting in the purchase or sale of securities, real estate or other investments?
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/willsEstate_freeform_01/data/ActingAsTrustee = 'Y'">
                            N/A <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/willsEstate_freeform_01/data/ActingAsTrustee = 'N'">
                            N/A <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160;  Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/willsEstate_freeform_01/data/ActingAsTrustee = 'A'">
                            N/A <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                            N/A <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160;    Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>

                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
              <fo:list-item>
                <fo:list-item-label>
                  <fo:block start-indent="2.2cm">
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">b.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="8mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="5.3in"/>
                      <fo:table-column column-width="2in"/>
                      <fo:table-body>
                     
                        
                         <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm" start-indent="20mm">
                            If you make investment decisions, are all investment decisions made in accord with advice from a certified investment professional?
                            </fo:block>
                          </fo:table-cell>
                          
                          
                            <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/willsEstate_freeform_01/data/CertifiedInvestmentDecisions = 'Y'">
                            N/A <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/willsEstate_freeform_01/data/CertifiedInvestmentDecisions = 'N'">
                            N/A <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160;  Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/willsEstate_freeform_01/data/CertifiedInvestmentDecisions = 'A'">
                            N/A <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                            N/A <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160;    Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>

                            </fo:block>
                          </fo:table-cell>
                          
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
  		</fo:list-block>
          </fo:block>
         </xsl:if>
                  
                  
                  
         
          <!-- <xsl:if test="((response/WESKey_PercentageValue_4 > 0) or (response/WESKey_PercentageValue_13 > 0))">
           <fo:block>
           <fo:list-block>
            <fo:list-item margin-top="10px">
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">3.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="7mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" margin-top="2px">
                    Please complete below for the 3 largest trusts for which you provide services:
                  </fo:block>
                  
                </fo:list-item-body>
              </fo:list-item>
           </fo:list-block>
         </fo:block>
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="1mm">
            <fo:table border="0.2pt solid white">
              <fo:table-column column-width="0.3in"/>
              <fo:table-column column-width="3.5in"/>
              <fo:table-column column-width="1.0in"/>
              <fo:table-column column-width="1.5in"/>
              <fo:table-column column-width="1.3in"/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell border-right="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      Name of Trust
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      *Type
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      Value of Assets
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      **Beneficiary Interest
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                <fo:table-row>
                  <fo:table-cell border-right="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                     &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      <xsl:value-of select="response/largestTrust_list_01/data/TrustName"></xsl:value-of>&#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.2pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      <xsl:value-of select="response/largestTrust_list_01/data/TypeofTrustDesc"></xsl:value-of> &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.2pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                     <xsl:value-of select="response/largestTrust_list_01/data/AssetsValue"></xsl:value-of> $
                    </fo:block>
                  </fo:table-cell>                  
                  <fo:table-cell text-align="right" border="0.2pt solid black"  >
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
							<xsl:choose>
                            <xsl:when test="response/largestTrust_list_01/data/BeneficiaryInterest = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/largestTrust_list_01/data/BeneficiaryInterest = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose> 

                    </fo:block>
                  </fo:table-cell>
                </fo:table-row> -->
                
                
                
               <!-- <xsl:if test="((response/largestTrust_list_02/data/TrustName != '') or (response/largestTrust_list_02/data/TypeofTrustDesc != '') or ((response/largestTrust_list_02/data/AssetsValue != '') and (response/largestTrust_list_02/data/AssetsValue != 0)))">
                <fo:table-row>
                  <fo:table-cell border-right="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      <xsl:value-of select="response/largestTrust_list_02/data/TrustName"></xsl:value-of>&#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.2pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                     <xsl:value-of select="response/largestTrust_list_02/data/TypeofTrustDesc"></xsl:value-of> &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.2pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      <xsl:value-of select="response/largestTrust_list_02/data/AssetsValue"></xsl:value-of> $
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
							<xsl:choose>
                            <xsl:when test="response/largestTrust_list_02/data/BeneficiaryInterest = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/largestTrust_list_02/data/BeneficiaryInterest = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose> 

                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
               </xsl:if> -->
               
                <!-- <xsl:if test="((response/largestTrust_list_03/data/TrustName != '') or (response/largestTrust_list_03/data/TypeofTrustDesc != '') or ((response/largestTrust_list_03/data/AssetsValue != '') and (response/largestTrust_list_03/data/AssetsValue != 0)))">
                <fo:table-row>
                  <fo:table-cell border-right="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      <xsl:value-of select="response/largestTrust_list_03/data/TrustName"></xsl:value-of>&#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.2pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                     <xsl:value-of select="response/largestTrust_list_03/data/TypeofTrustDesc"></xsl:value-of>&#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.2pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      <xsl:value-of select="response/largestTrust_list_03/data/AssetsValue"></xsl:value-of> $
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
								<xsl:choose>
                            <xsl:when test="response/largestTrust_list_03/data/BeneficiaryInterest = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/largestTrust_list_03/data/BeneficiaryInterest = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose> 

                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                </xsl:if> -->
              <!-- </fo:table-body>
            </fo:table>
          </fo:block> -->
          
         
          

         <!--  <fo:block font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left" start-indent="7mm">
            *E = Estate, P = Personal/Family, B = Business trusts, F = Foundations, C = Charities, R = Real Estate, I = Irrevocable Life Insurance trust
          </fo:block>
          <fo:block font-size="8px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" start-indent="7mm" space-after="4mm">
            **Beneficiary Interest means any personal interest you or your relatives might have as heir or beneficiary of the trust funds, other than customary fees as trustee, administrator, executor or personal representative to which you are entitled.
          </fo:block> -->
         <!--  </xsl:if> -->
          
          <!-- <xsl:if test="response/WESKey_PercentageValue_4 > 0"> -->
          
          <fo:block space-after="4mm">
          <fo:list-block>
          <fo:list-item>
          <fo:list-item-label>
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" margin-top="2px">3.</fo:block>
          </fo:list-item-label>
          <fo:list-item-body>
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" margin-top="2px" start-indent="6mm">During the course of your professional practice, how many will, trust or estate matters are valued at the following amounts?</fo:block>
          </fo:list-item-body>
          </fo:list-item>
          </fo:list-block>
          </fo:block>
          

           
           
            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm" start-indent="7mm">
                    <fo:table border="0.9pt solid black">
                      <fo:table-column column-width="3.5in"/>
                      <fo:table-column column-width="3in"/>
                    
                      <fo:table-body>
                        
                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                             $1,000,000 - $4,999,999
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="left" border="0.9pt solid black" padding-right="5px">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;"  >
                             <xsl:value-of select="response/Trust_list_01/data/NumberOfMattersValued"/>
                            </fo:block>
                          </fo:table-cell>
                         
                        </fo:table-row>
                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                             $5,000,000 - $9,999,999
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="left" border="0.9pt solid black" padding-right="5px">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                               <xsl:value-of select="response/Trust_list_02/data/NumberOfMattersValued"/>
                            </fo:block>
                          </fo:table-cell>
                          
                        </fo:table-row>

                        <fo:table-row>
                          <fo:table-cell border="0.9pt solid black" >
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                             $10,000,000 and over
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="left" border="0.9pt solid black" padding-right="5px">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                             <xsl:value-of select="response/Trust_list_03/data/NumberOfMattersValued"/>
                            </fo:block>
                          </fo:table-cell>
                        
                        </fo:table-row>
                        
                        

                      </fo:table-body>
                    </fo:table>
                  </fo:block>
          <!-- </xsl:if>  -->
          
          
          
		 <xsl:if test="response/StatusDesc != 'Issued' or ((response/WESKey_PercentageValue_1 > 0) or (response/WESKey_PercentageValue_2 > 0) or (response/WESKey_PercentageValue_3 > 0))">
          <fo:block space-after="4mm">
            <fo:table border="0.2pt solid white">
              <fo:table-column column-width="6.5in"/>
              <fo:table-column column-width="1.3in"/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" margin-top="2px">
                      4. &#160; For how many will, estate, trust or probate matters did you provide professional services in
                    </fo:block>
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" margin-top="2px" start-indent="6mm">
                      the past year?
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after" border-bottom="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                    <xsl:value-of select="response/willsEstate_freeform_01/data/willEstatesHandledPastYear"></xsl:value-of>
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>
          
          
          <fo:block space-after="4mm">
          <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
                      <fo:list-item>
                        <fo:list-item-label >
                          <fo:block>
                            <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">5.</fo:inline>
                          </fo:block>
                        </fo:list-item-label>
                        <fo:list-item-body start-indent="3mm">
                          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                            <fo:table border="0.2pt solid white">
                              <fo:table-column column-width="6.0in"/>
                      		 <fo:table-column column-width="1.5in"/>
                              <fo:table-body>
                                <fo:table-row>
                                  <fo:table-cell>
                                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm">
                                      Do you have a beneficiary interest in any of the wills, trusts, probate and/or estates for which you provide services?
                                    </fo:block>
                                  </fo:table-cell>
                                  <fo:table-cell text-align="right">
                                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">


							<xsl:choose>
                            <xsl:when test="response/willsEstate_freeform_01/data/beneficiaryInterestWillsTrust = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/willsEstate_freeform_01/data/beneficiaryInterestWillsTrust = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>                                    
                            </fo:block>
                                  </fo:table-cell>
                                </fo:table-row>
                              </fo:table-body>
                            </fo:table>
                          </fo:block>
                        </fo:list-item-body>
                      </fo:list-item>
                      </fo:list-block>
                      
				</fo:block>
          
          </xsl:if>
           <fo:block page-break-before="auto"></fo:block> 
           </xsl:if>
          
       
       
       
		  <xsl:if test="response/firm_freeform_01/data/IsApplInitiatedLawsuitForFirm != 'N' and (response/StatusDesc != 'Issued' or response/firm_freeform_01/data/IsApplInitiatedLawsuitForFirm = 'Y')">
		  <fo:block page-break-after="always"></fo:block>
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm" margin-top="20px" margin-bottom="20px">
            <fo:table border="0.9pt solid black">
              <fo:table-column/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell border="0.9pt solid black" background-color="LightGray">
                    <fo:block margin-top="1mm" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" font-size="10px">
                      FEE SUIT SUPPLEMENT <fo:inline font-style="italic">(as required in Question 18)</fo:inline>
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>

          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
            1. &#160; &#160; Please complete the following for each suit the firm has filed within the past year against a client for collection of fees due:
          </fo:block>

          <fo:block space-after="1mm">
            <fo:table border="0.9pt solid white">
              <fo:table-column column-width="0.3in"/>
              <fo:table-column column-width="1.8in"/>
              <fo:table-column column-width="1.8in"/>
              <fo:table-column column-width="1.8in"/>
              <fo:table-column column-width="1.8in"/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell border-right="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      Amount of Fees Sued For
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      Date Fee Suit Filed
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="right" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      Was There a Counter Claim or Allegation of Legal Malpractice?
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell  border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      Disposition of Fee Suit *
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                <xsl:for-each select="response/firmlawsuit_practice_list_01/data">
                <fo:table-row>
                  <fo:table-cell border-right="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      <xsl:value-of select="AmountOfFeesSued"/> &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border="0.9pt solid black" padding="2px">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      <xsl:value-of select="SuitFilesDateFees"/> &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell text-align="center" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
						<xsl:choose>
                            <xsl:when test="IsAllegOfLegalMalPrac = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="IsAllegOfLegalMalPrac = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>


                    </fo:block>
                  </fo:table-cell>                  
                  <fo:table-cell text-align="right" border="0.9pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                     <xsl:value-of select="FeeSuitDesc"/> &#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                </xsl:for-each>
                

                
              </fo:table-body>
            </fo:table>
          </fo:block>
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" start-indent="7mm" space-after="15mm">
            *P = Fees paid in full, NS = Negotiated Settlement, JP = Judgment Plaintiff, JD = Judgment Defense, O = Open
          </fo:block>
</xsl:if>
<xsl:if test="response/firm_freeform_01/data/FlagForClaim != 'N' and (response/StatusDesc != 'Issued' or response/firm_freeform_01/data/FlagForClaim= 'Y')">
<fo:block page-break-after="always"></fo:block>
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
            <fo:table border="0.2pt solid black">
              <fo:table-column/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell border="0.2pt solid black" background-color="LightGray">
                    <fo:block margin-top="1mm" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" font-size="10px">
                      CLAIM SUPPLEMENT <fo:inline font-style="italic">(as required in Question 30)</fo:inline>
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>
          
          <xsl:for-each select="response/claims_list_1/data">
          
         <fo:block space-after="4mm">
            <fo:table border="0.2pt solid white">
              <fo:table-column column-width="2.8in"/>
              <fo:table-column column-width="3.2in"/>
              <fo:table-column column-width="1.5in"/>
              
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell>
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify">
                      1. &#160; &#160; Full name of claimant or potential claimant:
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      <xsl:value-of select="NameOfClaimant"/> &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell>
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                    <xsl:choose>
                            <xsl:when test="IsClient = 'Y'">
                            Client <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; Non-Client <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="IsClient = 'N'">
                            Client <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; Non-Client <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Client <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; Non-Client <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>
<!--                       &#160; &#160; <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> Client &#160; &#160; <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> Non-Client
 -->                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>

          <fo:block space-after="4mm">
            <fo:table border="0.2pt solid white">
              <fo:table-column column-width="6.0in"/>
              <fo:table-column column-width="1.5in"/>

              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell>
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify">
                      2. &#160; &#160; Is the claim in suit?
                    </fo:block>
                  </fo:table-cell>                  
                  <fo:table-cell>
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
                   			 <xsl:choose>
                            <xsl:when test="IsClaimInSuit='X'">
                            NA <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="IsClaimInSuit='Y'">
                            NA <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="IsClaimInSuit='N'">
                            NA <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             NA <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>&#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>
                    
                    
                    
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>

          <fo:block space-after="4mm">
            <fo:table border="0.2pt solid white">
              <fo:table-column column-width="4.2in"/>
              <fo:table-column column-width="1.0in"/>
              <fo:table-column column-width="1.3in"/>
              <fo:table-column column-width="1.0in"/>

              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      3. &#160; &#160; Date you were notified of claim or became aware of error/incident:
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.2pt solid black" display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                      <xsl:value-of select="ClaimNotifiedDate"/>&#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      Date of alleged error:
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.2pt solid black" display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" text-align="center">
                     <xsl:value-of select="DateOfAllegedError"/> &#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                <fo:table-row>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-style="italic">
                      MM / DD / YY
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-style="italic">
                      MM / DD / YY
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>

          <fo:block space-after="4mm">
            <fo:table border="0.2pt solid white">
              <fo:table-column column-width="4.0in"/>
              <fo:table-column column-width="3.5in"/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell>
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      4. &#160; &#160; Names of firm personnel involved in the claim or potential claim:
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                    <xsl:value-of select="NameOfPersonnelINClaim"/>  &#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>

          <fo:block space-after="4mm">
            <fo:table border="0.2pt solid white">
              <fo:table-column column-width="2.5in"/>
              <fo:table-column column-width="5.0in"/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell>
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify">
                      5. &#160; &#160; Description of claim or potential claim:
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                    <xsl:value-of select="DescOfClaim"/>  &#160;
                    </fo:block>
                  </fo:table-cell>                  
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>

          <fo:block space-after="4mm">
            <fo:table border="0.2pt solid white">
              <fo:table-column column-width="7.5in"/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell border-bottom="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>
          

          <fo:block space-after="4mm">
            <fo:table border="0.2pt solid white">
              <fo:table-column column-width="6.0in"/>
              <fo:table-column column-width="1.5in"/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell>
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      6. &#160; &#160; Has this claim or potential claim been reported to the firm’s professional liability insurer?
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell>
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">
 						<xsl:choose>
                            <xsl:when test="IsClaimReportedToInsComp='X'">
                            NA <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="IsClaimReportedToInsComp='Y'">
                            NA <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="IsClaimReportedToInsComp='N'">
                            NA <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             NA <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>&#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>                 
                               </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>

          <fo:block space-after="4mm">
            <fo:table border="0.2pt solid white">
              <fo:table-column column-width="2.0in"/>
              <fo:table-column column-width="2.0in"/>
              <fo:table-column column-width="2.3in"/>
              <fo:table-column column-width="1.2in"/>

              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      7. &#160; &#160; Name of insurance company:
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.2pt solid black" display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      <xsl:value-of select="NameOfInsComp"/>  &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      Date reported to insurance company:
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.2pt solid black" display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                    <xsl:value-of select="DateReportedToInsComp"/>    &#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                <fo:table-row>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-style="italic">
                      MM / DD / YY
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>

          <fo:block space-after="4mm">
            <fo:table border="0.2pt solid white">
              <fo:table-column column-width="3.3in"/>
              <fo:table-column column-width="1.2in"/>
              <fo:table-column column-width="1.8in"/>
              <fo:table-column column-width="1.1in"/>
              <fo:table-column column-width="0.1in"/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      8. &#160; &#160; If claim is now open, provide: Insurer’s loss reserve $
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.2pt solid black" display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      <xsl:value-of select="InsurerLoss"/> &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      Claimant’s last demand $
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.2pt solid black" display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                     <xsl:value-of select="ClaimantLastDemand"/>  &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      ;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>
          
          <fo:block space-after="4mm">
            <fo:table border="0.2pt solid white">
              <fo:table-column column-width="0.9in"/>
              <fo:table-column column-width="6.6in"/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell>
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      Current Status:
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.2pt solid black">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                     <xsl:value-of select="CurrentStatus"/> &#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>

          <fo:block space-after="4mm">
            <fo:table border="0.2pt solid white">
              <fo:table-column column-width="2.0in"/>
              <fo:table-column column-width="1.0in"/>
              <fo:table-column column-width="3.8in"/>
              <fo:table-column column-width="0.7in"/>

              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
                      9. &#160; &#160; If closed, provide: date closed
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.2pt solid black" display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                     <xsl:value-of select="ClaimClosingDate"/> &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      Total amount paid (including damages and defense expenses): $
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell border-bottom="0.2pt solid black" display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      <xsl:value-of select="TotalAmountPaid"/>&#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
                <fo:table-row>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center" font-style="italic">
                      MM / DD / YY
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                  <fo:table-cell display-align="after">
                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="center">
                      &#160;
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>

          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="2mm">
            10. &#160; &#160; What steps have you taken to prevent similar allegations from being made in future claims/incidents?
          </fo:block>
          
         <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" border-bottom-width="0.9pt" border-bottom-style="solid" border-bottom-color="black">
                      <xsl:value-of select="StepsTakenToPreventClaims"/> &#160;
            </fo:block>
          </xsl:for-each>
          </xsl:if>


  <xsl:if test="response/policy_Cannabis_flag/data/isCannibSuppPage != 'N' and (response/StatusDesc != 'Issued' or response/policy_Cannabis_flag/data/isCannibSuppPage = 'Y')">
           <fo:block page-break-after="always"></fo:block>
          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm" padding-top="20px" padding-bottom="10px">
            <fo:table border="0.2pt solid black">
              <fo:table-column/>
              <fo:table-body>
                <fo:table-row>
                  <fo:table-cell border="0.2pt solid black" background-color="LightGray">
                    <fo:block margin-top="1mm" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" font-weight="bold" font-size="10px">
                   	CANNABIS SUPPLEMENT  <fo:inline font-style="italic">(as required in Question 6b)</fo:inline>
                    </fo:block>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
            </fo:table>
          </fo:block>
          <fo:block space-after="4mm">
          <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
                      <fo:list-item>
                        <fo:list-item-label >
                          <fo:block>
                            <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">1.</fo:inline>
                          </fo:block>
                        </fo:list-item-label>
                        <fo:list-item-body start-indent="4mm">
                          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                            <fo:table border="0.2pt solid white">
                              <fo:table-column column-width="6.0in"/>
                      		 <fo:table-column column-width="1.5in"/>
                              <fo:table-body>
                                <fo:table-row>
                                  <fo:table-cell>
                                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm">
                                      Is your firm currently handling, previously handled or intending to handle any cases/files/transactions directly related to the distribution, warehousing, growing, manufacturing or selling of cannabis?
                                    </fo:block>
                                  </fo:table-cell>
                                  <fo:table-cell text-align="right">
                                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">


							<xsl:choose>
                            <xsl:when test="response/policy_Cannabis_01/data/distributionWareinghouseCases = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/policy_Cannabis_01/data/distributionWareinghouseCases = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>                                    
                            </fo:block>
                                  </fo:table-cell>
                                </fo:table-row>
                              </fo:table-body>
                            </fo:table>
                          </fo:block>
                        </fo:list-item-body>
                      </fo:list-item>
                      </fo:list-block>
                      
				</fo:block>
          <fo:block>
            <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
              <fo:list-item>
                <fo:list-item-label>
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">2.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="7mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm" padding-top="2px">
                   Please confirm any involvement in the following:
                  </fo:block>
                  <fo:block>
                    <fo:list-block provisional-distance-between-starts="0.8cm" provisional-label-separation="0.15cm">
                      <fo:list-item>
                        <fo:list-item-label start-indent="7mm">
                          <fo:block>
                            <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">a.</fo:inline>
                          </fo:block>
                        </fo:list-item-label>
                        <fo:list-item-body start-indent="7mm">
                          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                            <fo:table border="0.2pt solid white">
                              <fo:table-column column-width="6.0in"/>
                      		 <fo:table-column column-width="1.5in"/>
                              <fo:table-body>
                                <fo:table-row>
                                  <fo:table-cell>
                                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm">
                                      Licensing
                                    </fo:block>
                                  </fo:table-cell>
                                  <fo:table-cell text-align="right">
                                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">


							<xsl:choose>
                            <xsl:when test="response/policy_Cannabis_01/data/cannibsLicensing = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/policy_Cannabis_01/data/cannibsLicensing = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>                                    
                            </fo:block>
                                  </fo:table-cell>
                                </fo:table-row>
                              </fo:table-body>
                            </fo:table>
                          </fo:block>
                        </fo:list-item-body>
                      </fo:list-item>

                      <fo:list-item margin-top="4mm">
                        <fo:list-item-label start-indent="7mm">
                          <fo:block>
                            <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">b.</fo:inline>
                          </fo:block>
                        </fo:list-item-label>
                        <fo:list-item-body start-indent="7mm">                          
                          <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                            <fo:table border="0.2pt solid white">
                              <fo:table-column column-width="6.0in"/>
                     		  <fo:table-column column-width="1.5in"/>
                              <fo:table-body>
                                <fo:table-row>
                                  <fo:table-cell>
                                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm">
                                      Services related to private offerings, investments, business valuations, or purchase or sale of cannabis enterprises
                                    </fo:block>
                                  </fo:table-cell>
                                  <fo:table-cell text-align="right">
                                    <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/policy_Cannabis_01/data/canniabisInvestmentServices = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/policy_Cannabis_01/data/canniabisInvestmentServices = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>  


                                    </fo:block>
                                  </fo:table-cell>
                                </fo:table-row>
                              </fo:table-body>
                            </fo:table>
                          </fo:block>
                          
                        </fo:list-item-body>
                      </fo:list-item>
                      
                    </fo:list-block>                    
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
              
              <fo:list-item padding-top="10px">
                <fo:list-item-label start-indent="7mm">
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">c.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="7mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm">
                              Federal, state or local compliance
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/policy_Cannabis_01/data/StateOrLocalCompliance = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/policy_Cannabis_01/data/StateOrLocalCompliance = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>  


                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
              
              <fo:list-item padding-top="10px">
                <fo:list-item-label start-indent="7mm">
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">d.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="7mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm">
                             Intellectual property including trademark matters
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/policy_Cannabis_01/data/IntellectualProperty = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/policy_Cannabis_01/data/IntellectualProperty = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>  


                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
              
              

              <fo:list-item padding-top="10px">
                <fo:list-item-label start-indent="7mm">
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">e.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="7mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm">
                              Negotiating real estate purchase contracts for cannabis enterprises
                            </fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/policy_Cannabis_01/data/NegotiatePurchaseContracts = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/policy_Cannabis_01/data/NegotiatePurchaseContracts = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>  


                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
              
              <fo:list-item padding-top="10px">
                <fo:list-item-label start-indent="7mm">
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">f.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="7mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm">
                              Representing clients in litigation matters involving complex issues related to the cannabis industry
							</fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/policy_Cannabis_01/data/RepresentClientLitigation = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/policy_Cannabis_01/data/RepresentClientLitigation = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>  


                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                </fo:list-item-body>
              </fo:list-item>
              
              <fo:list-item padding-top="10px">
                <fo:list-item-label start-indent="7mm">
                  <fo:block>
                    <fo:inline font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;">g.</fo:inline>
                  </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="7mm">
                  <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
                    <fo:table border="0.2pt solid white">
                      <fo:table-column column-width="6.0in"/>
                      <fo:table-column column-width="1.5in"/>
                      <fo:table-body>
                        <fo:table-row>
                          <fo:table-cell>
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="justify" space-after="4mm">
                              Other (If “<fo:inline font-weight="bold">Yes</fo:inline>” please explain below)
							</fo:block>
                          </fo:table-cell>
                          <fo:table-cell text-align="right">
                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" space-after="4mm">
							<xsl:choose>
                            <xsl:when test="response/policy_Cannabis_01/data/CannibsOther = 'Y'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            </xsl:when>
                            <xsl:when test="response/policy_Cannabis_01/data/CannibsOther = 'N'">
                            Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#x2714;</fo:inline>
                            </xsl:when>
                            <xsl:otherwise>
                             Yes <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline> &#160; No <fo:inline font-family="ZapfDingbats" font-size="8pt" border="1pt black solid">&#xA0;&#xA0;&#xA0;</fo:inline>
                            
                            </xsl:otherwise>
                            </xsl:choose>  


                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                      </fo:table-body>
                    </fo:table>
                  </fo:block>
                 
                </fo:list-item-body>
              </fo:list-item>
             </fo:list-block>
          </fo:block>
			<xsl:if test="response/policy_Cannabis_01/data/CannibsOther != 'N' and (response/StatusDesc != 'Issued' or response/policy_Cannabis_01/data/CannibsOther = 'Y')">
          <fo:block start-indent="7mm" space-after="4mm" margin-top="4mm">
	                    <fo:table border="0.2pt solid white">
	                      <fo:table-column column-width="6in"/>
	                    
	                      <fo:table-body>
	                        <fo:table-row>
	                          <fo:table-cell  border-bottom="0.2pt solid black">
	                            <fo:block font-size="10px" font-family="Arial, 'Helvetica Neue', Helvetica, sans-serif;" text-align="left">
	                            <xsl:value-of select="response/policy_Cannabis_01/data/CannibsOtherDesc"></xsl:value-of>
	                              &#160;
	                            </fo:block>
	                          </fo:table-cell>
	                        </fo:table-row>
	                      </fo:table-body>
	                    </fo:table>
                  </fo:block>
        </xsl:if>
</xsl:if>



<fo:block id="TheVeryLastPage"> </fo:block>
        </fo:flow>
      </fo:page-sequence>
    </fo:root>


  </xsl:template>

</xsl:stylesheet>
