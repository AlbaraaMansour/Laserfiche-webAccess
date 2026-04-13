<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="Management.aspx.cs" Inherits="Laserfiche.WebAccess.Management" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<!DOCTYPE html>

<html ng-app="app" xmlns="http://www.w3.org/1999/xhtml" lang="<%= UICultureName %>">
<head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=11" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=no, maximum-scale=1">

    <title><%= Laserfiche.WebAccess.Resources.StringTable.GetString("MANAGEMENT") %></title>

    <Lf:CssIncluder id="CssIncluder" runat="server" CompFile="Management" />
    <Lf:FontCss id="FontCss" runat="server" />
    <Lf:CursorCss id="CursorCss" runat="server" ViewMode="Browse"/>

    <script>window.waWindow = window;window.waDocument = document;</script>

    <% if (ReleaseMode == "false") { %>
    <%-- jquery/angular are inclued in PreReqs.js for release builds (See RunPostBuildRelease.vbs)--%>
    <Lf:Script runat="server" type="text/javascript" src="assets/bootstrap/js/jquery.debug.js"></Lf:Script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/angularjs/angular-1.8.2.js"></Lf:Script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/angularjs/angular-sanitize.js"></Lf:Script>
    <% } %>
    
    <Lf:ScriptIncluder id="ScriptIncluder" runat="server" CompFile="PreReqs" />

    <% if (ReleaseMode == "false") { %>
    <%-- These scripts are included in PreReqs.js for release builds (See RunPostBuildRelease.vbs)--%>
    <Lf:Script runat="server" type="text/javascript" src="js-src/hammerjs/hammer.js"></Lf:Script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/angular-hammer/angular-hammer.js"></Lf:Script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/angularjs/angular-resource.js"></Lf:Script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/angularjs/angular-cookies/cookies.js"></Lf:Script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/angularjs/angular-cookies/cookieStore.js"></Lf:Script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/angularjs/angular-cookies/cookieWriter.js"></Lf:Script>
    <%--<script type="text/javascript" src="js-src/angular-touch/angular-touch.js"></script>--%>
    <% } %>

    <script>WSDefs = []; relPathToWS = ".";</script>
    <lf:script runat="server" type="text/javascript" useCdn="true" src="js-src/proxy/all.laserfiche.webaccess.proxy.js"></lf:script>

    <script type="text/javascript" src="<%=JavaScriptStringsUrl%>"></script>
    <%=AppPickerScriptDeclaration%>

    <% if (CloudMode) { %>
    <script src='https://lfxstatic.com/npm/-/zone.js@0.11.4/bundles/zone.umd.min.js'></script>
    <!-- Laserfiche UI Components -->
    <script src="https://lfxstatic.com/npm/@laserfiche/lf-ui-components@14/cdn/lf-ui-components.js" defer></script>

    <!-- A default Angular Material theme (required for Laserfiche UI Components components) -->
    <link href="https://lfxstatic.com/npm/@laserfiche/lf-ui-components@14/cdn/indigo-pink.css" rel="stylesheet" />

    <!-- Laserfiche-themed styles -->
    <link href="https://lfxstatic.com/npm/@laserfiche/lf-ui-components@14/cdn/lf-laserfiche-lite.css" rel="stylesheet" />
    <% } %>
    
    <style type="text/css">
        [ng\:cloak], [ng-cloak], .ng-cloak { display: none; }
        [class*=" icon-"], [class^="icon-"] {
            background-image: url('<%= GetStaticResourceUrl("/assets/images/newdoc_sprite.png") %>');
        }
    </style>
    <Lf:Script runat="server" type="text/javascript" src="js-src/modernTemplateRenderer/renderer.umd.js"></Lf:Script>
    <Lf:ScriptIncluder id="ScriptIncluderManagement" runat="server" CompFile="Management" />
    <link rel="SHORTCUT ICON" href="<%= "./favicon-manage.ico" + RepositoryParam %>" />
    <% if (!CloudMode) { %>
    <link rel="stylesheet" href="assets/custom/management-custom.css" />
    <% } %>

    <script type="text/javascript"><%= WalkMeScript %></script>
</head>
<body class="ng-cloak background-secondary <%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>" dir="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>">
    <div style="width: 100%; height: 100%;" ng-controller="MainController">
        <div class="navbar navbar-inverse navbar-fixed-top actionBar has-bottom-stripe">
            <div class="navbar-inner upperHeader">
                <div class="container mainMenu btn-no-shadow-container">
                    <button ng-click="toggleRespMenu()" class="toggle-left-pane-button" ng-if="viewModel.responsiveView">
                        <svg wa-icon="hamburger" class="waicon24 whiteIcon"></svg>
                    </button>
                    <div lf-brand class="brand">
                        <div style="opacity: 0; user-select: none">Laserfiche</div>
                    </div>
                    <lf-repo-web-client-product-name></lf-repo-web-client-product-name>
                    <div class="rightHeader">
                        <ul class="nav navbar-nav nameMenu" ng-if="!viewModel.responsiveView">
                            <li class="backToDocumentsLink" ng-if="!loginInfo.CloudMode">
                                <a class="nav navbar-nav nav-pills navbar-right ng-cloak" id="gotoDocuments" ng-href="{{getFolderLink()}}">
                                    <span lf-localize="GO_TO_DOCUMENTS"></span>
                                    <svg class="waicon24" wa-icon="go-to-folder"></svg>
                                </a>
                            </li>
                            <li id="systemManagerBlock" ng-if="!loginInfo.CloudMode && !loginInfo.IsTeamUnitedLic" class="ng-cloak">
                                <div id="systemManagerIcon">
                                    <svg class="waicon24" wa-icon="admin" ng-class="{ 'admin-signed-in': adminAccess }"></svg>
                                </div>
                                <div id="systemManagerText">
                                    <div id="systemManagerSignIn" ng-show="!adminAccess">
                                        <a ng-show="!viewModel.mediumView" class="btn-link" href="javascript:void(0);" ng-click="signInSystemManager()" lf-localize="MANAGEMENT_SIGNIN_SYSMANAGER_LINK"></a>
                                        <a ng-show="viewModel.mediumView" class="btn-link" href="javascript:void(0);" ng-click="signInSystemManager()" lf-localize="LOGIN"></a>
                                    </div>
                                    <div id="systemManagerUser" ng-show="!mediumView">
                                        <span ng-show="adminAccess">{{adminUser}}</span>
                                    </div>
                                    <div id="systemManagerSignOut" ng-show="adminAccess" ng-class="{ 'mediumView' : viewModel.mediumView }">
                                        <a class="btn-link" href="javascript:void(0);" ng-click="signOutSystemManager()" lf-localize="SIGN_OUT"></a>
                                    </div>
                                </div>
                            </li>
                            <div id="placeForAppPicker"></div>
                            <li class="dropdown">
                                <a id="nameDropdown" class="dropdown-toggle" role="button" data-toggle="dropdown" href="javascript:void(0)">
                                    <span lf-bind-once="loginInfo.DisplayUser" ng-show="!viewModel.mediumView"></span>
                                    <span ng-show="viewModel.mediumView"><svg class="waicon24" wa-icon="avatar"></svg></span>
                                    <svg class="waicon24" wa-icon="arrow-down"></svg>
                                </a>
                                <ul id="Ul2" class="dropdown-menu" role="menu" aria-labelledby="drop5">
                                    <li ng-repeat="cmd in TopCommands track by $index" role="presentation" ng-class="{divider: !cmd, disabled: cmd && !cmd.isEnabled()}" ng-if="!cmd || (cmd && cmd.isEnabled())">
                                        <a role="menuitem" ng-if="cmd.url && cmd.key!='CMD_FEEDBACK'" ng-href="{{cmd.url}}" tabindex="0" ng-click="cmd.invoke($event);" ng-hide="!cmd || (cmd.hide && cmd.hide())" lf-bind-once="cmd.Text"></a>
                                        <a role="menuitem" ng-if="!cmd.url && cmd.key!='CMD_FEEDBACK'" href="javascript:void(0)" tabindex="0" ng-click="cmd.invoke($event);" ng-hide="!cmd || (cmd.hide && cmd.hide())" lf-bind-once="cmd.Text"></a>
                                        <lf-user-feedback ng-if="cmd.key=='CMD_FEEDBACK' && (!cmd || (cmd && cmd.isEnabled()))" hosting_module="WebClient" hosting_context="" user_id="{{loginInfo.CloudUserID}}" account_id="{{loginInfo.CloudAccountID}}" email="{{loginInfo.EmailAddress}}" ></lf-user-feedback>
                                    </li>
                                </ul>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>

        <div class="alertMessageOuterDiv showAlertMessage" ng-if="alertMessage" role="banner">
            <div class="alert alertMessageInnerDiv alert-{{alertMessageType}} {{innerAlertClass}}">
                <div class="alertMessageContent" role="alert" aria-live="assertive">{{alertMessage}}</div>
                <span class="alertNotificationIcon">
                    <svg title="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("CLOSE") %>" ng-click="closeAlertMessage()" wa-icon="close" class="waicon24"></svg>
                </span>
            </div>
        </div>
        <div class="modal-backdrop" style="z-index:1031" ng-click="toggleRespMenu()" ng-if="viewModel.showRespMenu"></div>
        <div class="main-contents" ng-class="{ 'responsiveView': viewModel.responsiveView }">
            <div style="position: relative; width: 100%; height: 100%;">
                <div class="tabs-header ng-cloak" ng-hide="viewModel.responsiveView && !viewModel.showRespMenu" 
                     ng-class="{ 'hideDesktopMenu': !viewModel.responsiveView && !viewModel.showDesktopMenu }"> <!-- required for floating -->
                    <!-- Nav tabs -->
                    <div class="navbar-header" ng-if="viewModel.responsiveView">
                        <span class="navbar-brand" style="color:#202020" >{{loginInfo.User}}</span>
                    </div>
                    <hr ng-if="viewModel.responsiveView && !loginInfo.CloudMode && !loginInfo.IsTeamUnitedLic" style="margin:0" />
                    <div class="navbar-header" ng-if="viewModel.responsiveView && !loginInfo.CloudMode && !loginInfo.IsTeamUnitedLic">
                        <div class="navbar-subBrand" ng-show="adminAccess">
                            <div style="font-size: 12px;" lf-localize="SYSTEM_MANAGER"></div>
                            <div style="color:#202020" >{{adminUser}}</div>
                            <div>
                                <a class="btn-link" href="javascript:void(0);" ng-click="signOutSystemManager()" lf-localize="SIGN_OUT"></a>
                            </div>
                        </div>
                        <div class="navbar-subBrand" ng-show="!adminAccess">
                            <a class="btn-link" href="javascript:void(0);" ng-click="signInSystemManager()" lf-localize="MANAGEMENT_SIGNIN_SYSMANAGER_LINK"></a>
                        </div>
                    </div>
                    <hr ng-if="viewModel.responsiveView" style="margin:0" />
                    <ul class="nav nav-tabs tabs-left" ng-class="{ 'hideDesktopMenu': !viewModel.responsiveView && !viewModel.showDesktopMenu }">
                        <li class="settings-title">
                            <div class="subhead" lf-overflow-tooltip="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("MANAGEMENT") %> <%= Server.HtmlEncode(RepositoryName) %>">
                                <span><%= Laserfiche.WebAccess.Resources.StringTable.GetString("MANAGEMENT") %></span><br/>
                                <span><%= Server.HtmlEncode(RepositoryDisplayName) %></span>
                            </div>
                        </li>
                        <li ng-class="{ 'body2': selectedTab == 'overview', 'active': selectedTab == 'overview' }" ><a href="javascript:void(0);" ng-click="selectTabHandler('overview');" ng-class="{ 'wa-selectable': selectedTab != 'overview' }"><Lf:Localizer runat="server" Key="MANAGEMENT_TITLE_OVERVIEW" /></a></li>
                        <li ng-class="{ 'body2': selectedTab == 'general', 'active': selectedTab == 'general' }"><a href="javascript:void(0);" ng-click="selectTabHandler('general', 'generalSettingsTab')" ng-class="{ 'wa-selectable': selectedTab != 'general' }"><Lf:Localizer runat="server" Key="MANAGEMENT_TITLE_GENERAL" /></a></li>
                        <li ng-class="{ 'body2': selectedTab == 'users', 'active': selectedTab == 'users' }"><a href="javascript:void(0);" ng-click="selectTabHandler('users', 'uUserTab')" ng-class="{ 'wa-selectable': selectedTab != 'users' }"><Lf:Localizer runat="server" Key="MANAGEMENT_TITLE_USERS" /></a></li>
                        <li ng-class="{ 'body2': selectedTab == 'everyone', 'active': selectedTab == 'everyone' }" ng-show="allowShowEveryone"><a href="javascript:void(0);" ng-click="selectTabHandler('everyone', 'eGeneralTab')" ng-class="{ 'wa-selectable': selectedTab != 'everyone' }"><Lf:Localizer runat="server" Key="EVERYONE" /></a></li>
                        <li ng-class="{ 'body2': selectedTab == 'activities', 'active': selectedTab == 'activities' }"><a href="javascript:void(0);" ng-click="selectTabHandler('activities', 'atSessionsTab')" ng-class="{ 'wa-selectable': selectedTab != 'activities' }"><Lf:Localizer runat="server" Key="MANAGEMENT_TITLE_ACTIVITIES" /></a></li>
                        <li ng-class="{ 'body2': selectedTab == 'metadata', 'active': selectedTab == 'metadata' }"><a href="javascript:void(0);" ng-click="selectTabHandler('metadata', 'mdFieldsTab')" ng-class="{ 'wa-selectable': selectedTab != 'metadata' }"><Lf:Localizer runat="server" Key="MANAGEMENT_TITLE_METADATA" /></a></li>
                        <li ng-class="{ 'body2': selectedTab == 'records', 'active': selectedTab == 'records' }" ng-if="loginInfo.HasRM"><a href="javascript:void(0);" ng-click="selectTabHandler('records', 'rdPropertiesTab')" ng-class="{ 'wa-selectable': selectedTab != 'records' }"><Lf:Localizer runat="server" Key="MANAGEMENT_TITLE_RECORDS" /></a></li>
                        <li ng-class="{ 'body2': selectedTab == 'integrations', 'active': selectedTab == 'integrations' }" ng-if="allowIntegrationTab"><a href="javascript:void(0);" ng-click="selectTabHandler('integrations')" ng-class="{ 'wa-selectable': selectedTab != 'integrations' }"><Lf:Localizer runat="server" Key="MANAGEMENT_TITLE_INTEGRATIONS" /></a></li>
                        <li ng-if="!loginInfo.HiddenFeatures.HideManagementVolumes" ng-class="{ 'body2': selectedTab == 'volumes', 'active': selectedTab == 'volumes' }"><a href="javascript:void(0);" ng-click="selectTabHandler('volumes', 'volumesListingTab')" ng-class="{ 'wa-selectable': selectedTab != 'volumes' }"><Lf:Localizer runat="server" Key="MANAGEMENT_TITLE_VOLUMES" /></a></li>
                    </ul>
                    
                    <div id="showHideMenuButton" ng-show="!viewModel.responsiveView" ng-class="{ 'hideDesktopMenu': !viewModel.responsiveView && !viewModel.showDesktopMenu }" tabindex="0"
                         ng-click="toggleDesktopMenu()" ng-keypress="{ 32: $event.which == 32 && toggleDesktopMenu(), 13: $event.which == 13 && toggleDesktopMenu() }">
                        <div ng-if="isRTL">
                            <div class="hiddenManagementTogglePaneIcon" ng-show="!viewModel.showDesktopMenu" lf-localize-aria-label="EXPAND_PANE">
                                <svg class="waicon20 managementPaneToggleIcon" wa-icon="caret-left-panel"></svg>
                            </div>
                            <div class="managementPaneCloseIcon" lf-localize-aria-label="COLLAPSE_PANE" ng-show="viewModel.showDesktopMenu">
                                <svg class="waicon20 managementPaneToggleIcon" wa-icon="caret-right-panel"></svg>
                            </div>
                            <span ng-show="!viewModel.showDesktopMenu" class="managementPaneToggleText" lf-localize="ADMINISTRATION_ALLCAPS"></span>
                        </div>
                        <div ng-if="!isRTL">
                            <div class="managementPaneCloseIcon" lf-localize-aria-label="COLLAPSE_PANE" ng-show="viewModel.showDesktopMenu">
                                <svg class="waicon20 managementPaneToggleIcon" wa-icon="caret-left-panel"></svg>
                            </div>
                            <div class="hiddenManagementTogglePaneIcon" lf-localize-aria-label="EXPAND_PANE" ng-show="!viewModel.showDesktopMenu">
                                <svg  class="waicon20 managementPaneToggleIcon" wa-icon="caret-right-panel"></svg>
                            </div>
                            <span ng-show="!viewModel.showDesktopMenu" class="managementPaneToggleText" lf-localize="ADMINISTRATION_ALLCAPS"></span>
                        </div>
                    </div>

                    <span ng-if="viewModel.responsiveView">
                        <ul class="nav navbar-nav userCommands">
                            <hr ng-if="::!loginInfo.HiddenFeatures.HideACS" />
                            <li ng-repeat="cmd in TopCommands track by $index" role="presentation" ng-class="{divider: !cmd, disabled: cmd && !cmd.isEnabled()}">
                                <hr ng-if="$last" />
                                <a ng-if="$last" role="menuitem" ng-href="{{getFolderLink()}}" tabindex="0" target="_self"><span lf-localize="GO_TO_DOCUMENTS"></span></a>
                                <a role="menuitem" href="javascript:void(0)" tabindex="0" ng-click="cmd.invoke();" ng-hide="!cmd || (cmd.hide && cmd.hide())" lf-bind-once="cmd.Text"></a>
                            </li>
                        </ul>
                    </span>
                </div>
                 
                <!-- Tab panes -->
                <div class="tab-content" ng-class="{ 'mediumView': viewModel.mediumView, 'smallView': viewModel.smallView, 'hideDesktopMenu': !viewModel.responsiveView && !viewModel.showDesktopMenu }">
                    <overview class="tab-pane" ng-class="{ 'active': selectedTab == 'overview' }" id="overview" allow-show-everyone="allowShowEveryone"></overview>
                    <general class="tab-pane" ng-class="{ 'active': selectedTab == 'general' }" id="general" allow-save-general="allowModel.allowSaveGeneral"></general>
                    <users class="tab-pane" ng-class="{ 'active': selectedTab == 'users' }" id="users" allow-save-users="allowModel.allowSaveUsers"></users>
                    <everyone class="tab-pane" ng-class="{ 'active': selectedTab == 'everyone' }" id="everyone" ng-show="allowShowEveryone" allow-save-everyone="allowModel.allowSaveEveryone" allow-show-everyone="allowShowEveryone"></everyone>
                    <activities class="tab-pane" ng-class="{ 'active': selectedTab == 'activities' }" id="activities"></activities>
                    <div class="tab-pane" ng-class="{ 'active': selectedTab == 'metadata' }" id="metadata" metadata allow-save-metadata="allowModel.allowSaveMetadata"></div>
                    <records class="tab-pane" ng-class="{ 'active': selectedTab == 'records' }" id="records" ng-show="loginInfo.HasRM" allow-save-records="allowModel.allowSaveRecords"></records>
                    <integrations class="tab-pane" ng-class="{ 'active': selectedTab == 'integrations' }" id="integrations" ng-show="allowIntegrationTab" allow-save-integration="allowModel.allowSaveIntegration"></integrations>
                    <div ng-if="!loginInfo.HiddenFeatures.HideManagementVolumes" class="tab-pane" ng-class="{ 'active': selectedTab == 'volumes' }" id="volumes" volumes></div>
                    <div class="tab-pane" ng-class="{ 'active': selectedTab == 'audit' }" id="audit" audit ng-show="allowAuditTab" allow-save-audit="allowModel.allowSaveAudit"></div>
                </div>
            </div>
        </div>
    </div>

    <iframe id="renewSessionIframe" src="javascript:false" style="height: 1px; width: 1px; visibility: hidden; position: absolute;"></iframe>
    

    <% if (ReleaseMode == "false") { %>
    <!-- In debug builds, include all dialog code to make it possible to set breakpoints -->
    <Lf:ScriptIncluder id="ScriptIncluderDialogs" runat="server" ScriptDirectory="Dialogs" />
    <% } %>

    <% if (!String.IsNullOrEmpty(DatePickerLanguage)) { %> 
        <Lf:Script ID="JQueryCalendarJS" runat="server" type="text/javascript" useCdn="true"></Lf:Script>
        <Lf:Script ID="JQueryCalendarPickerJS" runat="server" type="text/javascript" useCdn="true"></Lf:Script>    
    <% } %>

    <script type="text/javascript">
        if (!window.waWindow)
            window.waWindow = window;
    </script>

     <script type="text/javascript">

         var app = angular.module('app', 
             ['managementApp', 'localization', 'userDropdownApp', 'dialogs', 'iconApp', 'metadataDirectiveApp', 'toolbarApp', 'ui.bootstrap', 'ui.grid', 'ui.grid.edit', 'ui.grid.resizeColumns', 'ui.grid.cellNav', 'util']).config(['contextServiceProvider', function(contextServiceProvider) {
                 contextServiceProvider.initialize(<%= ContextJson %>);

                 <% if (ReleaseMode == "false" || debugLevel > 0) { %>
                 contextServiceProvider.turnOnDebugMode();
                 <% } %>

             }]).config(['LocalMessageServiceProvider', function(LocalMessageServiceProvider) {
                 LocalMessageServiceProvider.setGuid('<%= System.Guid.NewGuid() %>');
             }]).config(['localUserSettingsServiceProvider', function(localUserSettingsServiceProvider) {
                 localUserSettingsServiceProvider.initialize(<%= UserSettingsJson %>, <%= ReleaseMode %>);
             }]).config(['versionPathServiceProvider', function(versionPathServiceProvider){
                 versionPathServiceProvider.setVersionAndCDN('<%= JavaScriptVersion %>', '<%= CDNPath %>');
             }]).config(['modalDialogServiceProvider', function(modalDialogServiceProvider) {
                 modalDialogServiceProvider.initialize("<%= RepositoryName %>", <%= ReleaseMode %>);
             }]).config(['localizationServiceProvider', function(localizationServiceProvider) {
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

    <script>        
        $(window).on('load', function () {
            var targetWindow = window.opener;
            if (targetWindow && window.name == "ACS Login") {
                // Opened in a popup for login, need to close this window after sending the message
                targetWindow.postMessage({ type: "ACSLogin", succeed: "true", loginInfos: <%= LoginInfosJson %> }, "*");
                window.close();
            }
        });
    </script>
    </body>
</html>
