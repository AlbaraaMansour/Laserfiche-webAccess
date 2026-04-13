<%@ Page Language="C#" AutoEventWireup="false" %>
<% // Laserfiche  - Copyright(c) 2009-2013 Compulink Management Center, Inc. %>
<%
    // This page accepts a post for login credentials, attempts to log in, and redirects to the appropriate page
    string repository = Request.Form["Repository"] ?? "pelusium8";
    string username = Request.Form["Username"] ?? "admin";
    string password = Request.Form["Password"] ?? "a";
    string destURL = Request.Form["Destination"] ?? "browse.aspx";

    if (Request.UrlReferrer != null)
        Session["CustomLoginPage"] = Request.UrlReferrer.AbsoluteUri;

    if (String.IsNullOrEmpty(repository)) Response.Redirect("Login.aspx");

    if (String.IsNullOrEmpty(username)) Response.Redirect("Login.aspx?db=" + Server.UrlEncode(repository));

    try
    {
        Laserfiche.WebAccess.Common.ConnectionManager cm = Laserfiche.WebAccess.Common.ConnectionManager.GetConnectionManager(Session);
        Laserfiche.WebAccess.Common.WARepository repo = cm.GetRepositoryByName(repository, false);

        cm.Disconnect(repository);
        cm.LoginCredentials(repo, username, password, Request, Response);
        var session = cm.GetRepositoryByName(repository, false).Session;

        if (session.PasswordHasExpired)
        {
            // if the connection's expired, they'll have to use the normal login page
            session.LogOut();
        }
    }
    catch (Exception ex)
    {
        string errorMsg = Laserfiche.WebAccess.Common.Util.ErrorHandler.Standardize(ex).Message;
        string destUrlArg = "";
        if (!String.IsNullOrEmpty(destURL))
        {
            destUrlArg = "&" + Server.UrlEncode(destURL);
        }

        Response.Redirect(String.Format("Login.aspx?db={0}&msg={1}{2}", Server.UrlEncode(repository), Server.UrlEncode(errorMsg), destUrlArg));
    }

    if (!String.IsNullOrEmpty(destURL))
    {
        Response.Redirect(destURL);
    }
    else
    {
        Response.Redirect("index.aspx?db=" + Server.UrlEncode(repository));
    }
%>