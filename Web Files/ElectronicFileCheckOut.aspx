<% // Laserfiche  - Copyright(c) 2009-2015 Compulink Management Center, Inc. %>
<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ElectronicFileCheckOut.aspx.cs" Inherits="Laserfiche.WebAccess.ElectricalFileCheckOut" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<%= DocTypeOuterHTML %>

<html xmlns="http://www.w3.org/1999/xhtml" ng-app="app" lang="<%= UICultureName %>">
    <head runat="server">
        <meta http-equiv="X-UA-Compatible" content="IE=10" />
        <%= MetaTagOuterHTML %>
        <link rel="SHORTCUT ICON" href="favicon.ico" />
        <Lf:CssIncluder runat="server" CompFile="ElectronicFile" />
        <title></title>
        
        <script type="text/javascript">WSDefs = []; relPathToWS = ".";</script>
        <lf:script runat="server" type="text/javascript" useCdn="true" src="js-src/proxy/all.laserfiche.webaccess.proxy.js"></lf:script>
        
        <!-- jquery/angular are inclued in PreReqs.js for release builds -->
        <% if (ReleaseMode == "false") { %>
        <script type="text/javascript" src="assets/bootstrap/js/jquery.debug.js"></script>
        <script type="text/javascript" src="js-src/angularjs/angular-1.8.2.js"></script>
        <script type="text/javascript" src="js-src/angularjs/angular-sanitize.js"></script>
        <% } %>

        <Lf:ScriptIncluder runat="server" CompFile="PreReqs" />
        <Lf:ScriptIncluder runat="server" CompFile="ElectronicFile" />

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
            <a href="javascript:void(0);" onclick="document.getElementById('CookieWarningDiv').style.display = 'none';"><img src="assets/images/close.gif" onmouseover="this.src='assets/images/closeover.gif';" onmouseout="this.src='assets/images/close.gif';" alt="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("CLOSE") %>" /></a> <%= Laserfiche.WebAccess.Resources.StringTable.GetString("INDEX_COOKIE_WARNING") %>
        </div>    
        <div id="CompatibilityModeWarningDiv" class="BrowserWarning" style="display:none">
            <a href="javascript:void(0);" onclick="document.getElementById('CompatibilityModeWarningDiv').style.display = 'none';"><img src="assets/images/close.gif" onmouseover="this.src='assets/images/closeover.gif';" onmouseout="this.src='assets/images/close.gif';" alt="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("CLOSE") %>" /></a> <%= Laserfiche.WebAccess.Resources.StringTable.GetString("INDEX_IE_COMPAT_MODE_WARNING") %>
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
            <div class="mainContent" id="ElectronicFileCheckOutController" ng-controller="ElectronicFileCheckOutController" runat="server" ng-show="dialogDataInjected">

                <div class="alert alert-warning" runat="server" id="MsgOpWarning">
                    <Lf:Localizer runat="server" Key="MSG_OP_WARNING" />
                </div>

                <div title="{{entryPath}}">
                    <img ng-src="{{iconPath}}" /><span class="entryName">{{entryName}}</span>
                </div>

                <div ng-if="checkOutRight && !checkedOut" style="margin-top:10px">
                    <label for="commentsTB"><Lf:Localizer runat="server" Key="COMMENTS_PROMPT" /></label>
                    <br />
                    <textarea id="commentsTB" ng-model="comment"></textarea>
                    <br /><br />
                    <div>
                        <div><Lf:Localizer runat="server" Key="COMPLETE_CHECKOUT_PROCESS_PROMPT" /></div>
                        <ul style="margin: 5px 20px;">
                            <li><Lf:Localizer runat="server" Key="CLICK" />&nbsp;<span style="font-weight:bold"><Lf:Localizer runat="server" Key="CHECK_OUT" /></span></li>
                            <li><Lf:Localizer runat="server" Key="SAVE_DOCUMENT_TO_HARD_DRIVE" /></li>
                        </ul>
                    </div>
                </div>

                <div ng-if="checkOutRight && checkedOut">
                    <p><Lf:Localizer runat="server" Key="HAS_CHECKED_OUT" /></p>
                </div>

                <div ng-if="!checkOutRight">
                    <p><Lf:Localizer runat="server" Key="CANNOT_CHECKED_OUT" /></p>
                </div>

                <div ng-if="checkOutRight">
                    <Lf:LocalizedButton runat="server" ng-click="exportClick();" class="btn btn-primary" LabelKey="DOWNLOAD" ng-if="checkedOut" />
                    <Lf:LocalizedButton runat="server" ng-click="checkOutClick();" ng-disabled="checkingout" class="btn btn-primary" LabelKey="CHECK_OUT" ng-if="!checkedOut" />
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
    </body>
</html>
