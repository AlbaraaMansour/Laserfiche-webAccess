<%@ Page Language="C#" AutoEventWireup="false" %>
<% // Laserfiche  - Copyright(c) 2009-2013 Compulink Management Center, Inc. %>
<%
if (Request.ServerVariables["SERVER_PORT"] == "80")
{
	// Get server variables
	string strQUERY_STRING = Server.UrlDecode(Request.QueryString.ToString());

	// Fix the query string:
	string temp = strQUERY_STRING.Replace("http","https");
	temp = temp.Replace("403;","");
	temp = temp.Replace(":80", "");

	// Now, set the new, secure URL:
	string secureURL = temp;
    Response.StatusCode = 302;
	Response.Redirect(secureURL);
}
%>