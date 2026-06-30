<%-- ================================================================================================ --%>
<%@ Page	Language="VB" 
					MaintainScrollPositionOnPostback="true"
					EnableEventValidation="false"
					Debug="True" 
					CodeFile="empty.aspx.vb"
					Inherits="cpp_v2a_master"
					MasterPageFile="cpp_new.master" %>
<%@ MasterType virtualPath="cpp_new.master" %>
<%-- ================================================================================================ --%>
<%@ Import Namespace="Oracle.DataAccess.Client" %>
<%@ Import Namespace="System.IO" %>
<%@ Import Namespace="System.Collections.Generic" %>
<%@ Import Namespace="System.Drawing" %>
<%@ Import Namespace="System.Drawing.Color" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Diagnostics" %>
<%@ Import Namespace="System.Reflection" %>
<%@ Import Namespace="System.Math" %>
<%@ Import Namespace="System.Net" %>
<%@ Import Namespace="System.Net.Mail" %>
<%@ Import Namespace="System.Web.Security" %>
<%@ Import Namespace="System.Web.UI" %>
<%@ Import Namespace="System.Web.SessionState" %>
<%@ Import Namespace="System.Web.SessionState.HttpSessionState" %>
<%-- ================================================================================================ --%>
<script RunAt="server">
	protected Sub Page_Load(ByVal sender as Object, ByVal e as System.EventArgs)
		Page.Title = "New Template Design"
	End Sub ' ==================================================== End Page_Load ===
</script>
<%-- =============================================================================================== --%>
	<asp:Content ID="PageTitleContent" ContentPlaceHolderID="PageTitleContent" runat="server">
		Additional Employment for Faculty
	</asp:Content>
	<asp:Content ID="PageIntroContent" ContentPlaceHolderID="PageIntroContent" runat="server">
		Overview
	</asp:Content>
	<asp:Content ID="C_Page" ContentPlaceHolderID="PageContent" RunAt="Server">		
		<p style ="font-size:small;">
			<span>
				Additional employment refers to any employment compensated by the CSU, funded by general or non-general funds including CSU auxiliaries, including Cal Poly Pomona Foundation , 
				that is in addition to the primary or normal employment of a faculty unit employee. Additional employment limitations are based on time base, not salary. 
				A maximum of 125% time base is allowed under certain circumstances. 
				See CSU Coded Memorandum HR 2002-05 and CSU Coded Memorandum HR/Salary 2015-22 
				( CSU Coded Memorandum HR/Salary 2015-22 ) 
				(<a href="https://idp.cpp.edu/idp/profile/SAML2/Redirect/SSO?SAMLRequest=fZLNbsIwEIRfJfKd2ITQEosgpXAoEi0RoT30UjnJ0lgytut12vL2DX8tXLhZ8szs7Kcdo9gqy7PWN3oFny2gD362SiM%2FfKSkdZobgRK5FltA7iteZE8LHoWMW2e8qYwiQYYIzkujp0ZjuwVXgPuSFbysFilpvLfIKa1wZ9qwEgq98BBC3dKikWVpFPgmRDR0nxzRfFmsSTDrqkgt9qH%2FEbK2YWXtwdu9addgIxWcjCuopYPK06JYkmA%2BS8l7vEli1mcx3JeCDSOW1HdRmQCD0TCqRZl0MsQW5rrrpH1KItZPeizuRf01G%2FB4xAfJGwny06IPUtdSf9ymUh5FyB%2FX67x3XOYVHB4W6QRkMt6z5YfB7oL27VhxRkwmZxrYCAfWSO3R4jVY%2FAM7phfTjqMtf%2B7i57PcKFntgkwp8z110HlT0id0crRcX8XkFw%3D%3D&RelayState=ss%3Amem%3Afddcc25879fb4de4fab55137c8d469b7b4b6082c778435ee1f0fcbfa023c1c58"> CSU Coded Memorandum HR/Salary 2015-22 </a> ) 
				for additional information.<br/><br/>
				<a href ="https://www2.calstate.edu/csu-system/faculty-staff/labor-and-employee-relations/Documents/unit3-cfa/article36.pdf" > Article 36.5</a> of the Unit 3 Collective Bargaining Agreement (CBA) provides the limits:<br />
				A faculty unit employee shall be limited in CSU employment to the equivalent of one 
				<ol style ="font-size:small;">
					<li> 
						full-time position in his/her primary or normal employment. An overage of up to twenty five percent (25%) of a full-time position shall be allowed if the overage employment:
						<ul>
							<li>
								consists of employment of a substantially different nature from his/her primary or normal employment; 
							</li>
							<li>
								is funded from non-general fund sources;
							</li>
							<li>
								is the result of the accrual of part-time employment on more than one (1) campus; 
							</li>
							or 
							<li>
								is necessary to meet a temporary faculty employee's entitlement to full- time work, or to offer work to a part-time temporary faculty employee up to full time under provision 12.29 (a) (8) or (b) (9). However, in no case shall a faculty unit employee's entitlement to subsequent employment at a campus exceed full-time in any academic term. 
							</li>
						</ul> 
					</li>
				</ol>
				<br /><br />
				<p style ="font-size:small;">
					Consistent with this language, faculty may be eligible for additional employment as follows: <br />
					<b>Academic Year Faculty:</b> Academic Year (Fall & Spring semesters) primary appointment = full-time 1.0 time base, 25% additional time base is possible. Non-work periods (summer break for example); 125% time base possible.
				</p>
				<p style ="color:blue; font-size:small;">
						During the academic year, the faculty may carry an overload up to 125%, which would account for 170 hours per semester or 340 hours per AY<br />
						15 (FT WTUs) x .25 = 3.75 WTUs per semester<br />
						40 hours / 15 = 2.666 hours x 17 weeks = 45.333 hours per WTU<br />
						3.75 WTUs x 45.333 hours = 170 hours per semester x two semesters = 340 hours per AY or 7.50 WTUs per AY<br />
				
				</p>
				<p style ="font-size:small;">
					<b>12-Month Faculty:</b> If on a full-time 1.0 time base appointment for 12 months, 25% additional time base is possible. <br/>

					<b>Faculty on sabbatical or difference in pay leaves: </b>are still considered to be in a full-time 1.0 time base appointment and may not accept 
					additional and/or outside employment without prior approval by the Provost, see University Policies #1375 and #1377.<br />

					<b>Part-time Faculty: </b>May not exceed full-time 1.0 time base appointment at one campus (with exception of 36.5(d) above), 
					but additional time base up to 25% is permitted if it is the result of the accrual of part-time employment on more than one campus.<br/>

					<b>FERP Faculty: </b>Additional employment is not allowed, total employment is limited to a maximum of 90 days or 50% of the employee's regular time base in the year preceding retirement.  
					FERP faculty are not eligible for other CSU appointments while on FERP. <br/>

					<b>Retired Annuitants:  </b>Additional employment is not allowed, a retiree must have a minimum separation of service of 180 calendar days prior to returning to 
					any CalPERS-covered employment without reinstatement and cannot work in excess of 960 hours or 50% of the hours worked in the prior fiscal year of service prior 
					to retirement, whichever is less.<br />
				</p>
				
			</span>
		</p>			
	</asp:Content>
<%-- ================================================================================================ --%>
<%-- ================================================================================================ --%>
