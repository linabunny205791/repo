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
		<asp:Panel ID = "PNL_Content"
			RunAt="server">			
					<div class="row">
						<div class="body2 text-start col-12 col-sm-8">
							
						</div>
					</div>
		</asp:Panel>
	</asp:Content>
<%-- ================================================================================================ --%>
<%-- ================================================================================================ --%>
