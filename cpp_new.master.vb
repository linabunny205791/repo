' =======================================================================================================
Imports Microsoft.VisualBasic
Imports System.Web
Imports System.IO
Imports System.Text
Imports System.Data.Services.Client
Imports System.Data.OleDb
Imports System.Data
Imports System.Net.Mail
Imports System.Drawing
Imports System.Drawing.Imaging
Imports System.Drawing.Drawing2D
Imports System.Web.UI.WebControls
Imports System.Collections
Imports System.Web.Security
Imports System.DirectoryServices
Imports System.Configuration
Imports Oracle.ManagedDataAccess.Client
Imports System
Imports System.Web.UI
Imports System.Collections.Generic
Imports System.Drawing.Color
Imports System.Diagnostics
Imports System.Reflection
Imports System.Math
Imports System.Web.SessionState
Imports System.Web.SessionState.HttpSessionState
' -------------------------------------------------------------------------------------------------------
Partial Class cpp_v2a_master
	Inherits System.Web.UI.MasterPage
	' =====================================================================================================
	' =====================================================================================================
	Sub Page_Init(ByVal sender as Object, ByVal e as System.EventArgs)
		' ---------------------------------------------------------------------------------------------------
		if Page.isPostback
			'MC.Debugger("clear**logfile")
		else 
			'CheckAccess()
		
		end if
		' ---------------------------------------------------------------------------------------------------
		Dim DateMod = ctype(Me.FindControl("PNL_FormFooter"), Panel)
		' ---------------------------------------------------------------------------------------------------
		'DateMod.Tooltip = String.Format("Page Last Modified:{0} [{1}]", _
				'MC.LastModifiedDate(Page.Request.PhysicalPath), _
				'Server.Machinename.Substring(Server.Machinename.Length - 2, 2))
		Dim uname = ctype(Me.FindControl("LBL_Username"), Label)
		Dim UserID as String =  MC.GetUserName().Trim.ToLower()
		if UserID = "rmleonard" or UserId = "lnabujaradeh" or UserId = "nrichards" or UserId="abgodoy" or UserID = "jvthai" or UserID = "egrodriguez" or UserId="atatco"
			'UserId = "zmgarcia"
			UserID = "lmrotunni"
			'UserID = "bjeffries"
			'UserID = "etsampson"
			'UserID = "cmtetreault"
		End If
		Dim sqlSelect As String
		Dim OurString As String
		sqlSelect = "SELECT TITLE, POLICY, EMPL_ID FROM ACUC_AdditionalEmplyment.DEPT_ANALYST WHERE EMPL_ID = :EMPL_ID "
		OurString = ConfigurationManager.ConnectionStrings("AddEmpDEV_RO").ConnectionString
		Using OurConnection As New OracleConnection(OurString)
			Using OurCommand As New OracleCommand(sqlSelect, OurConnection)
			OurConnection.Open()	
			OurCommand.Parameters.Add("EMPL_ID", OracleDBType.Varchar2).Value = LDAP.ReturnBroncoNumber(UserId)
			Dim myReader As OracleDataReader = OurCommand.ExecuteReader()
				If myReader.HasRows Then
					While myReader.Read()
						Session("COLLEGE_CODE") = Mc.ReturnDeptList(myReader("EMPL_ID"))
						Session("TITLE") = myReader("TITLE")
						Session("POLICY") = myReader("POLICY")
						Session("EMPL_ID") = LDAP.ReturnBroncoName(myReader("EMPL_ID"))
						Session("tabVal") = "1"
						Session("HTML") = String.Empty
					end while
				Else
					'MC.Debugger("Access check there is no access")
					'Response.Redirect("https://academic.cpp.edu/Additional_Employment/error1.html")
				End If
				myReader.Close()
			End Using
		End Using
		if UserID <> "no login"
			Uname.Text = "You are logged in as <strong>" 
			Uname.Text &= LDAP.ReturnDisplayName(UserID)
			Uname.Text &= "</strong>"
		else
			UName.Text = "There is <strong>NO Authentication</strong> on this page."
		end if
		'MC.Debugger(String.Format(PrintSub, IO.WhoCalledMe(), BufferString, "End"))
	End Sub ' ==================================================== End Page_Init ===
	' =====================================================================================================
	' == Please limit all Page/application specific coding to Page_Load and other 
	' == sub routines/functions and leave Page_Init for setting up the environment 
	' =====================================================================================================
	Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs)	
		'CheckAccess()
		
		'MC.Debugger(String.Format(PrintSub, IO.WhoCalledMe(), BufferString, "Begin"))			
	End Sub
	' =====================================================================================================
	
End Class
' =======================================================================================================

' =======================================================================================================
