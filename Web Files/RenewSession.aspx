<% // Laserfiche  - Copyright(c) 2009-2014 Compulink Management Center, Inc. %>
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RenewSession.aspx.cs" Inherits="Laserfiche.WebAccess.App_Services.RenewSession" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<!DOCTYPE html>

<html ng-app="app" xmlns="http://www.w3.org/1999/xhtml" lang="<%= UICultureName %>">
<head id="Head1" runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=11" />

    <title><%= Laserfiche.WebAccess.Resources.StringTable.GetString("RENEW_CONNECTION_TITLE") %></title>

    <style type="text/css">
        [ng\:cloak], [ng-cloak], .ng-cloak { display: none; }
    </style>

    <% if (ReleaseMode == "false") { %>
        <script type="text/javascript" src="assets/bootstrap/js/jquery.debug.js"></script>
    <% } else { %>
        <Lf:Script runat="server" type="text/javascript" useCdn="true" src="assets/bootstrap/js/jquery.js"></Lf:Script>
    <% } %>    

    <script>WSDefs = []; relPathToWS = ".";</script>

    <script type="text/javascript"><%= WalkMeScript %></script>
</head>
<body>
    <div style="width: 100%; height: 100%;">
    </div>

    <script>        
        $(window).on('load', function () {
            var targetWindow;
            var closeWindow;

            if (window.opener) {
                // Opened in a new tab using window.open(), need to close this window after sending the message
                targetWindow = window.opener;
                closeWindow = true;
            } else if (window.parent) {
                // Opened in an iframe, just send the message
                targetWindow = window.parent;
                closeWindow = false;
            }

            if (targetWindow) {
                targetWindow.postMessage({ type: "LFDSReconnect", succeed: <%= Succeed? "true" : "false" %>, loginInfos: <%= LoginInfosJson %> }, "*");

                if (closeWindow)
                    window.close();
            }
            else // redirect to whatever is default then
                window.location = ".";
        });
    </script>
</body>
</html>
