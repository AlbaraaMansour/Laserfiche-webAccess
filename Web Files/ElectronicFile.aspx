<% // Laserfiche  - Copyright(c) 2009-2013 Compulink Management Center, Inc. %>
<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ElectronicFile.aspx.cs" Inherits="Laserfiche.WebAccess.ElectronicFile" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<%= DocTypeOuterHTML %>

<html xmlns="http://www.w3.org/1999/xhtml" ng-app="app" lang="<%= UICultureName %>">
    <head id="Head1" runat="server">
        <meta http-equiv="X-UA-Compatible" content="IE=10" />
        <%= MetaTagOuterHTML %>
        <link rel="SHORTCUT ICON" href="favicon.ico" />
        <Lf:CssIncluder id="CssIncluder" runat="server" CompFile="ElectronicFile" />

        <!-- This inlucdes the font css directly -->
        <Lf:FontCss id="FontCss" runat="server" />

        <title></title>

        <script type="text/javascript">WSDefs = [];relPathToWS = ".";</script>
        <lf:script runat="server" type="text/javascript" useCdn="true" src="js-src/proxy/all.laserfiche.webaccess.proxy.js"></lf:script>

        <!-- jquery/angular are inclued in PreReqs.js for release builds -->
        <% if (ReleaseMode == "false") { %>
        <script type="text/javascript" src="assets/bootstrap/js/jquery.debug.js"></script>
        <script type="text/javascript" src="js-src/angularjs/angular-1.8.2.js"></script>
        <script type="text/javascript" src="js-src/angularjs/angular-sanitize.js"></script>
        <% } %>

        <Lf:ScriptIncluder id="ScriptIncluderPreReqs" runat="server" CompFile="PreReqs" />
        <Lf:Script runat="server" type="text/javascript" src="js-src/modernTemplateRenderer/renderer.umd.js"></Lf:Script>
        <Lf:ScriptIncluder id="ScriptIncluderElectronicFile" runat="server" CompFile="ElectronicFile" />

        <% if (ReleaseMode == "false") { %>
        <script type="text/javascript">
            window && window.console && window.console.enableConsole && window.console.enableConsole(true);
        </script>
        <% } %>
    
        <script type="text/javascript"><%= WalkMeScript %></script>
    </head>
    <body dir="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>" class="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %> ng-cloak">
        <noscript>
            <div class="BrowserWarning">
                <Lf:Localizer runat="server" Key="JAVASCRIPT_REQUIRED_WARNING" />
            </div>
        </noscript>
        <script type="text/javascript">window.waWindow = window; window.waDocument = document;</script>
        <script type="text/javascript" src="<%=JavaScriptStringsUrl%>"></script>

        <div id="CookieWarningDiv" class="BrowserWarning" style="display:none">
            <a href="javascript:void(0);" onclick="document.getElementById('CookieWarningDiv').style.display = 'none';"><img lf-src="assets/images/close.gif" onmouseover="this.src='assets/images/closeover.gif';" onmouseout="this.src='assets/images/close.gif';" alt="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("CLOSE") %>" /></a> <%= Laserfiche.WebAccess.Resources.StringTable.GetString("INDEX_COOKIE_WARNING") %>
        </div>    
        <div id="CompatibilityModeWarningDiv" class="BrowserWarning" style="display:none">
            <a href="javascript:void(0);" onclick="document.getElementById('CompatibilityModeWarningDiv').style.display = 'none';"><img lf-src="assets/images/close.gif" onmouseover="this.src='assets/images/closeover.gif';" onmouseout="this.src='assets/images/close.gif';" alt="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("CLOSE") %>" /></a> <%= Laserfiche.WebAccess.Resources.StringTable.GetString("INDEX_IE_COMPAT_MODE_WARNING") %>
        </div>

        <div class="actionBar has-bottom-stripe navbar navbar-fixed-top">
            <div class="brand">
                <div style="opacity: 0; user-select: none; font-size: 18px">Laserfiche</div>
            </div>
            <span class="product-name">
                <Lf:Localizer runat="server" Key="_REPOSITORY_WEB_CLIENT_PRODUCT_NAME" />
            </span>
        </div>

        <div class="mainContentFrame">
            <div class="mainContent" id="ElectronicFileController" ng-controller="ElectronicFileController" runat="server" ng-show="dialogDataInjected">

                <div class="alert alert-warning" runat="server" id="MsgOpWarning">
                    <Lf:Localizer runat="server" Key="MSG_OP_WARNING" />
                </div>

                <Lf:Localizer runat="server" Key="DOWNLOADING_DOCUMENT_PROMPT" />&nbsp;<%= EntryName %> <br /> <br />

                <%-- TODO --%>
                <div ng-show="auditReasons">
                    <label for="reasonDD"><Lf:Localizer runat="server" Key="REASON_FOR_EXPORT_HEADING" /></label>
                    <br />
                    <select id="reasonDD" ng-model="auditReason" ng-options="item.id as item.text for item in auditReasons" ></select>        
                    <br /> <br />
                    <label for="commentTB"><Lf:Localizer runat="server" Key="COMMENT_HEADING" /></label>
                    <br />
                    <textarea id="commentTB" Rows="5" ng-model="auditComment"></textarea>
                    <br />
                </div>

                <div ng-hide="auditReasons">
                    <label>{{status}}</label>
                    <%-- TODO: show progress bar? --%>
                </div>    
    
                <a runat="server" id="ReturnLink" href="Browse.aspx?db={{repoName}}" class="RMmiddleCloseBtn btn-link">
                    <Lf:Localizer runat="server" Key="RETURN_TO_WEB_ACCESS" />
                </a>

                <div class="buttonPanel" ng-show="auditReasons">
                    <Lf:LocalizedButton runat="server" ng-click="okClick();" ng-disabled="!auditReason || settingAuditReason" class="btn btn-primary" LabelKey="OK" />
                </div>

            </div>
    
            <div class="copyright"><Lf:Localizer runat="server" Key="VERSIONNUMBER" /> <span title="<%= WAProductVersion %>"><%= WAProductFriendlyVersion %></span> | &copy; <%= Laserfiche.WebAccess.Resources.StringTable.GetString("_COPYRIGHT_YEAR")%> <a href="http://laserfiche.com" target="_blank">Laserfiche</a></div>

        </div>

        <script type="text/javascript">
            var app = angular.module('app', ['efileApp']);

            app.config(['localizationServiceProvider', function(localizationServiceProvider) {
                localizationServiceProvider.initialize("<%= CultureName %>", "<%= UICultureName %>");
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