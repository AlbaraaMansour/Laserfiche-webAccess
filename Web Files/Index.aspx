<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Index.aspx.cs" Inherits="Laserfiche.WebAccess.Index" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<!DOCTYPE html>

<html ng-app="app" xmlns="http://www.w3.org/1999/xhtml" lang="<%= UICultureName %>">
<head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=11" />
    <title></title>    
</head>
<body class="ng-cloak" ng-controller="LegacyRedirectController">
</body>
    <% if (ReleaseMode == "false") { %>
    <!-- jquery/angular are inclued in PreReqs.js for release builds (See RunPostBuildRelease.vbs)-->
    <script type="text/javascript" src="assets/bootstrap/js/jquery.debug.js"></script>
    <script type="text/javascript" src="js-src/angularjs/angular-1.8.2.js"></script>
    <script type="text/javascript" src="js-src/angularjs/angular-sanitize.js"></script>
    <% } %>

    <Lf:ScriptIncluder id="ScriptIncluder" runat="server" CompFile="PreReqs" />

    <script>WSDefs = []; relPathToWS = ".";</script>
    <lf:script runat="server" type="text/javascript" useCdn="true" src="js-src/proxy/all.laserfiche.webaccess.proxy.js"></lf:script>

    <script type="text/javascript">
        if (!window.waWindow)
            window.waWindow = window;
        window.repository ='<%= RepositoryName %>';
    </script>

    <Lf:ScriptIncluder id="ScriptIncluderIndex" runat="server" CompFile="Index" />

    <script type="text/javascript">
        angular.module('app', ['legacyRedirectApp']).config(['$locationProvider', function ($locationProvider) {
            $locationProvider.hashPrefix('');
        }]);
    </script>
    
    <script type="text/javascript"><%= WalkMeScript %></script>
</html>
