<% // Laserfiche  - Copyright(c) 2009-2015 Compulink Management Center, Inc. %>
<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ElectronicFileOfficePlugin.aspx.cs" Inherits="Laserfiche.WebAccess.ElectronicFileOfficePlugin" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<%= DocTypeOuterHTML %>

<html xmlns="http://www.w3.org/1999/xhtml" ng-app="app" <%= UICultureName %>">
    <head runat="server">
        <meta http-equiv="X-UA-Compatible" content="IE=10" />
        <%= MetaTagOuterHTML %>
        <link rel="SHORTCUT ICON" href="favicon.ico" />
        <Lf:CssIncluder runat="server" CompFile="ElectronicFileOfficePlugin" />
        <title></title>

        <script type="text/javascript">window.waWindow = window; window.waDocument = document;</script>
        <script type="text/javascript" src="<%=JavaScriptStringsUrl%>"></script>

        <script type="text/javascript">WSDefs = []; relPathToWS = ".";</script>
        <lf:script runat="server" type="text/javascript" useCdn="true" src="js-src/proxy/all.laserfiche.webaccess.proxy.js"></lf:script>

        <!-- jquery/angular are inclued in PreReqs.js for release builds -->
        <% if (ReleaseMode == "false") { %>
        <script type="text/javascript" src="assets/bootstrap/js/jquery.debug.js"></script>
        <script type="text/javascript" src="js-src/angularjs/angular-1.8.2.js"></script>
        <script type="text/javascript" src="js-src/angularjs/angular-sanitize.js"></script>
        <% } %>

        <Lf:ScriptIncluder id="ScriptIncluderPreReqs" runat="server" CompFile="PreReqs" />
        <Lf:ScriptIncluder id="ScriptIncluderElectronicFile" runat="server" CompFile="ElectronicFileOfficePlugin" />

        <% if (ReleaseMode == "false") { %>
        <!-- In debug builds, include all dialog code to make it possible to set breakpoints -->
        <Lf:ScriptIncluder id="ScriptIncluder1" runat="server" ScriptDirectory="Dialogs" />

        <script type="text/javascript">            
            window && window.console && window.console.enableConsole && window.console.enableConsole(true);
        </script>
        <% } %>

        <script type="text/javascript"><%= WalkMeScript %></script>
    </head>
    <body dir="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>" class="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %> ng-cloak">
        <div id="ElectronicFileOfficePluginController" ng-controller="ElectronicFileOfficePluginController" runat="server">
        </div>
        <script type="text/javascript">
            var app = angular.module('app', ['efileOfficePluginApp']).config(['LocalMessageServiceProvider', function(LocalMessageServiceProvider) {
                LocalMessageServiceProvider.setGuid('<%= System.Guid.NewGuid() %>');
            }]).config(['modalDialogServiceProvider', function(modalDialogServiceProvider) {
                modalDialogServiceProvider.initialize("<%= RepositoryName %>", <%= ReleaseMode %>);
            }]).config(['localizationServiceProvider', function(localizationServiceProvider) {
                localizationServiceProvider.initialize("<%= CultureName %>", "<%= UICultureName %>");
            }]).config(['versionPathServiceProvider', function(versionPathServiceProvider){
                versionPathServiceProvider.setVersionAndCDN('<%= JavaScriptVersion %>', '<%= CDNPath %>');
            }]).config(['$locationProvider', function ($locationProvider) {
                $locationProvider.hashPrefix('');
            }]);

            <% if (!EnableAngularDebugging()) { %>
            app.config(['$compileProvider', function ($compileProvider) {
                $compileProvider.debugInfoEnabled(false);
            }]);
            <% } %>
        </script>
        <script type="text/javascript">
            waWindow.context = <%= ContextJson %>;
        </script>
    </body>
</html>
