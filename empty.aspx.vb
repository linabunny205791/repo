' =======================================================================================================
Imports Oracle.DataAccess.Client
Imports System.IO
Imports System.Collections.Generic
Imports System.Diagnostics
Imports System.Reflection
Imports System.Drawing
Imports System.Drawing.Color
Imports System.Drawing.Text
Imports System.Data
Imports System.Math
Imports System.Net
Imports System.Net.Mail
Imports System.Threading
Imports System.Web
Imports System.Web.Security
Imports System.Web.UI
Imports System.Web.SessionState
Imports System.Web.SessionState.HttpSessionState
Imports System.Xml
Imports System.Xml.XPath
' =======================================================================================================
Partial Class cpp_v2_template
	Inherits System.Web.UI.Page
	' =====================================================================================================
	' -- Define GLOBALs
	' -----------------------------------------------------------------------------------------------------
	Dim MC	 as new Master_Code
	Dim LDAP as new LDAP
	Dim IO	 as new Master_IO
	
	' =====================================================================================================
	' =====================================================================================================
	' =====================================================================================================
	Public Shared noScriptTag as String = String.Empty
	'Public Shared LeftMenu_LastClicked as String = String.Empty
	' =====================================================================================================
	Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs)
		' ---------------------------------------------------------------------------------------------------
	
	End Sub
	' =====================================================================================================
	
	Sub Page_LoadComplete(ByVal sender As Object, ByVal e As System.EventArgs)
		'LBL_ACAT.Text = A_CAT.InnerText
		''MC.Debugger(String.Format("A_CAT:[{0}]", A_CAT.InnerText) )
	End Sub
End Class
' =======================================================================================================
