<% // Laserfiche  - Copyright(c) 2009-2013 Compulink Management Center, Inc. %>
<%@ Page Language="C#" AutoEventWireup="false" ValidateRequest="false" CodeBehind="Login.aspx.cs" Inherits="Laserfiche.WebAccess.Login" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<%= DocTypeOuterHTML %>

<html xmlns="http://www.w3.org/1999/xhtml" ng-app="app" lang="<%= UICultureName %>">
<head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=10" />
    <%= MetaTagOuterHTML %>
    <title id="TitleMessage" runat="server"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("LOGIN_TITLE") %></title>
    <link rel="SHORTCUT ICON" href="./favicon.ico" />
    <Lf:CssIncluder runat="server" CompFile="Login" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="apple-itunes-app" content="app-id=440318265, app-argument=lfmobile://">

    <script type="text/javascript"><%= WalkMeScript %></script>
</head>
<body dir="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>" class="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %> ng-cloak" aria-label="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("_LASERFICHE_WEB_ACCESS") %>" role="main">
    <script>try {var  parts = window.location.hostname.split('.'); if(parts.length > 1) { document.domain = parts.splice(parts.length-2,2).join('.'); } } catch(err) { }</script>
    <script>window.waWindow = window;window.waDocument = document;</script>
    <script type="text/javascript" src="Helper/JavascriptStrings.aspx?lang=<%=UICultureName%>"></script>

    <script>WSDefs = []; relPathToWS = ".";</script>
    <lf:script runat="server" type="text/javascript" useCdn="true" src="js-src/proxy/all.laserfiche.webaccess.proxy.js"></lf:script>

    <%-- jquery/angular are inclued in PreReqs.js for release builds --%>
    <% if (ReleaseMode == "false") { %>
    <script type="text/javascript" src="assets/bootstrap/js/jquery.debug.js"></script>
    <script type="text/javascript" src="js-src/angularjs/angular-1.8.2.js"></script>
    <script type="text/javascript" src="js-src/angularjs/angular-sanitize.js"></script>
    <% } %>

    <Lf:ScriptIncluder runat="server" CompFile="PreReqs" />
    <Lf:ScriptIncluder runat="server" CompFile="Login" />
    
    <div mobile-detection-banner-login></div>    

    <div id="BrowserWarningDiv" <%= BROWSER_WARNING_DISPLAY %> class="BrowserWarning" style="color:#5F9EC2; background-color:#DAEDF7; padding:10px 15px;position:relative">
        <%= Laserfiche.WebAccess.Resources.StringTable.GetString("INDEX_BROWSER_WARNING") %>
        <svg wa-icon="x" onclick="document.getElementById('BrowserWarningDiv').style.display = 'none';" style="fill:#3385B2; height: 18px; width:18px;position: absolute;right: 10px;top: 10px;"></svg>
        
    </div>
    <noscript>
        <div class="BrowserWarning">
            <Lf:Localizer runat="server" Key="JAVASCRIPT_REQUIRED_WARNING" />
        </div>
    </noscript>
    <div id="CompatibilityModeWarningDiv" class="BrowserWarning" style="display:none">
        <a href="javascript:void(0);" onclick="document.getElementById('CompatibilityModeWarningDiv').style.display = 'none';"><img src="assets/images/close.gif" onmouseover="this.src='assets/images/closeover.gif';" onmouseout="this.src='assets/images/close.gif';" alt="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("CLOSE") %>" /></a> <%= Laserfiche.WebAccess.Resources.StringTable.GetString("INDEX_IE_COMPAT_MODE_WARNING") %>
    </div>    

    <div class="logoBar has-bottom-stripe">
        <div class="brand">
            <div style="opacity: 0; user-select: none; font-size: 18px">Laserfiche</div>
        </div>
        <span class="product-name">
            <Lf:Localizer runat="server" Key="_REPOSITORY_WEB_CLIENT_PRODUCT_NAME" />
        </span>
    </div>
    <div style="margin-<%= hDirection %>: 50%; position:absolute;" id="container" class="container">
        <div class="loginFrame" id="LoginController" ng-controller="LoginController" runat="server" ng-class="{ changePassword: expired || willExpired }">
            <div class="header-alert">
                <div ng-show="errorMessage" role="alert" aria-live="assertive" class="alert alert-danger">{{errorMessage}}</div>
                <div ng-show="cookieWarning" role="alert" aria-live="assertive" class="alert alert-danger"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("INDEX_COOKIE_WARNING") %></div>
            </div>
            <div class="logo-pane">
                <div class="laserfiche-logo">
                    <div style="opacity: 0; user-select: none; font-size: 30px; letter-spacing:10px">Laserfiche</div>
                </div>
            </div>
            <div class="loginPane background-secondary">
                <div class="header" ng-hide="expired || willExpired">
                    <div ng-hide="repoList.length == 1 && model.selectedRepo">
                        <Lf:Localizer runat="server" Key="LOGIN" />
                    </div>
                    <div ng-show="repoList.length == 1 && model.selectedRepo" class="repoLogin">
                        <Lf:Localizer runat="server" Key="LOGIN_PROMPT_SHORT" Arguments="{{model.selectedRepo.repository}}" />
                    </div>
                </div>
                <div class="header" ng-show="expired || willExpired"><Lf:Localizer runat="server" Key="CHANGE_PASSWORD" /></div>
                <div class="top-divider"></div>
                <div ng-show="message" role="alert" aria-live="assertive" class="alert alert-info">{{message}}</div>
                <div ng-hide="expired || willExpired" role="form">
                    <form action="about:blank" target="remember" ng-submit="loginClick($event)" method="post">
                    <div ng-show="repoList.length > 1">
                        <span class="labelText" id="RepositoryLabel"><Lf:Localizer runat="server" Key="REPOSITORY" /></span>
                        <select id="SelectedRepo" ng-options="repo.repository for repo in repoList" ng-model="model.selectedRepo" aria-labelledby="RepositoryLabel"></select>
                    </div>
                    <div>
                        <label for="UserNameBox" id="UsernameLabel" class="labelText"><Lf:Localizer runat="server" Key="USERNAME" /></label> <input id="UserNameBox" type=text ng-model="model.username" autofocus="autofocus" aria-labelledby="UsernameLabel" ng-disabled="model.loginOption != 'lfAuth' || processing" name="username">
                    </div>
                    <div>
                        <label for="PasswordBox" id="PasswordLabel" class="labelText"><Lf:Localizer runat="server" Key="PASSWORD" /></label> <input id="PasswordBox" type="password" ng-trim="false" ng-model="model.password" aria-labelledby="PasswordLabel" ng-disabled="model.loginOption != 'lfAuth' || processing" name="password">
                    </div>

                    <div id="loginOptionPane" ng-show="allowWindows">
                        <div ng-show="model.selectedRepo.autoLoginProfile">
                            <label class="block"><input type="checkbox" ng-model="model.loginOption" ng-true-value="'auto'" ng-false-value="'lfAuth'" ng-disabled="loggingIn" style="margin-right: 6px" /> <Lf:Localizer runat="server" Key="AUTO_LOGIN" /></label>
                        </div>
                    </div>

                    <div class="buttonPane">
                        <label class="stay-signed-in block" uib-tooltip="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("STAY_SIGNED_IN_WARNING")%>" uib-tooltip-placement="bottom" uib-tooltip-popup-delay="1000" ng-show="allowCookieAuthentication">
                            <input type="checkbox" class="cookieAuthentication" ng-model="model.staySignedIn" ng-disabled="processing" /> <%= Laserfiche.WebAccess.Resources.StringTable.GetString("REMEMBER_ME")%>
                        </label>
                        <div class="loginButtonDiv">
                            <button id="LoginButton" class="btn btn-primary" ng-disabled="!enableLoginButton()">
                                <span ng-hide="processing">
                                    <Lf:Localizer runat="server" Key="LOGIN" />
                                </span>
                                <span class="spinnerSpan" ng-show="processing">
                                    <div aria-atomic="true" role="status"  style="height: 1px;width: 1px;overflow: hidden;position:absolute;left: -10000px;" aria-relevant="all" aria-live="assertive"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("LOGGING_IN")%></div>
                                    <i class="icon-spinner-small icon-spin"></i>
                                </span>
                            </button>
                        </div>
                    </div>
                    <div class="divider" ng-show="model.allowLFDSAuthentication || allowWindows">
                    </div>
                    <div ng-show="allowWindows" class="linkPane">
                        <button class="btn" type="button" ng-click="loginWithWindows()" ng-disabled="!enableWindowsLoginButton()">
                            <%= Laserfiche.WebAccess.Resources.StringTable.GetString("USE_WINDOWS_AUTH")%>
                        </button>
                    </div>
                    <div ng-show="model.allowLFDSAuthentication" class="linkPane">
                        <button class="btn" type="button" ng-click="loginWithLFDS()">
                            <%= Laserfiche.WebAccess.Resources.StringTable.GetString("USE_LASERFICHE_DIRECTORY_SERVER")%>
                        </button>
                    </div>
                    </form>
                    <iframe style="display: none;" src="about:blank" name="remember"></iframe>
                </div>
                <div ng-show="expired || willExpired">
                    <div>
                        <label class="labelText"><Lf:Localizer runat="server" Key="OLD_PASSWORD" /></label>
                        <input type="password" ng-trim="false" ng-model="model.oldPassword" />
                    </div>
                    <div>
                        <label class="labelText"><Lf:Localizer runat="server" Key="NEW_PASSWORD" /></label>
                        <input type="password" ng-trim="false" ng-model="model.newPassword" />
                    </div>
                    <div>
                        <label class="labelText"><Lf:Localizer runat="server" Key="RETYPE_NEW_PASSWORD" /></label>
                        <input type="password" ng-trim="false" ng-model="model.confirmNewPassword" />
                    </div>
                    <div style="padding-top: 20px;">
                        <button class="btn btn-primary" ng-click="changePasswordClick()" ng-show="expired || willExpired" ng-disabled="!enableChangePasswordButton() || processing"> <Lf:Localizer runat="server" Key="CHANGE_PASSWORD" /></button>
                        <span class="changePasswordSeparator" ng-show="willExpired"><Lf:Localizer runat="server" Key="OR_LOWERCASE" /></span>
                        <button class="btn btn-link" ng-click="changeLaterClick()" ng-show="willExpired" ng-disabled="processing"> <Lf:Localizer runat="server" Key="CHANGE_LATER" /></button>
                    </div>
                </div>
            </div>
            <div class="copyright"><Lf:Localizer runat="server" Key="VERSIONNUMBER" /> <span title="<%= WAProductVersion %>"><%= WAProductFriendlyVersion %></span> | &copy; <%= Laserfiche.WebAccess.Resources.StringTable.GetString("_COPYRIGHT_YEAR")%> <a href="http://laserfiche.com" target="_blank">Laserfiche</a></div>
        </div>
    </div>

    <script type="text/javascript">
        var app = angular.module('app', ['loginApp', 'ui.bootstrap', 'localeApp', 'messageApp']);

        app.config(['LocalMessageServiceProvider', function(LocalMessageServiceProvider) {
            LocalMessageServiceProvider.setGuid('<%= System.Guid.NewGuid() %>');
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

        // Focus on username. For IE/Chrome, autofocus="autofocus" works, but not in Firefox so we have to use this timeout. SCR 121995
        var focusUsername = function() {
            document.getElementById("UserNameBox").focus();
        }

        setTimeout(focusUsername, 500);
        
        waWindow.context = <%= ContextJson %>;
    </script>
</body>
</html>
