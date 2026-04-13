<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Options.aspx.cs" Inherits="Laserfiche.WebAccess.Options" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<!DOCTYPE html>

<html ng-app="app" xmlns="http://www.w3.org/1999/xhtml" lang="<%= UICultureName %>">
<head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=11" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=no, maximum-scale=1">

    <title><%= Laserfiche.WebAccess.Resources.StringTable.GetString("OPTIONS") %></title>

    <Lf:CssIncluder id="CssIncluder" runat="server" CompFile="Options" />

    <!-- This inlucdes the font css directly -->
    <Lf:FontCss id="FontCss" runat="server" />

    <style type="text/css">
        [ng\:cloak], [ng-cloak], .ng-cloak { display: none; }
        [class*=" icon-"], [class^="icon-"] {
            background-image: url('<%= GetStaticResourceUrl("/assets/images/newdoc_sprite.png") %>');
        }
    </style>

    <script>window.waWindow = window;window.waDocument = document;</script>
    <script type="text/javascript" src="<%=JavaScriptStringsUrl%>"></script>

    <!-- jquery/angular are inclued in PreReqs for release builds. The pre-minified angular is included by RunPostBuildStepRelease.vbs -->
    <% if (ReleaseMode == "false") { %>
    <Lf:Script runat="server" type="text/javascript" src="assets/bootstrap/js/jquery.debug.js"></Lf:Script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/angularjs/angular-1.8.2.js"></Lf:Script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/angularjs/angular-sanitize.js"></Lf:Script>
    <% } %>    

    <Lf:ScriptIncluder id="ScriptIncluderPreReqs" runat="server" CompFile="PreReqs" />

    <script>WSDefs = []; relPathToWS = ".";</script>
    <lf:script runat="server" type="text/javascript" useCdn="true" src="js-src/proxy/all.laserfiche.webaccess.proxy.js"></lf:script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/modernTemplateRenderer/renderer.umd.js"></Lf:Script>
    <Lf:ScriptIncluder id="ScriptIncluderOptions" runat="server" CompFile="Options" />
    <link rel="SHORTCUT ICON" href="<%= "./favicon.ico" + RepositoryParam %>" />

    <script type="text/javascript"><%= WalkMeScript %></script>

    <% if (CloudMode) { %>
    <script src='https://lfxstatic.com/npm/-/zone.js@0.11.4/bundles/zone.umd.min.js'></script>
    <!-- Laserfiche UI Components -->
    <script src="https://lfxstatic.com/npm/@laserfiche/lf-ui-components@14/cdn/lf-ui-components.js" defer></script>

    <!-- A default Angular Material theme (required for Laserfiche UI Components components) -->
    <link href="https://lfxstatic.com/npm/@laserfiche/lf-ui-components@14/cdn/indigo-pink.css" rel="stylesheet" />

    <!-- Laserfiche-themed styles -->
    <link href="https://lfxstatic.com/npm/@laserfiche/lf-ui-components@14/cdn/lf-laserfiche-lite.css" rel="stylesheet" />
    <% } %>
</head>
<body class="ng-cloak background-secondary <%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>" dir="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>">
    <div style="width: 100%; height: 100%;" ng-controller="MainController">
        <div class="navbar navbar-inverse navbar-fixed-top actionBar has-bottom-stripe">
            <div class="navbar-inner upperHeader">
                <div class="container mainMenu btn-no-shadow-container">
                    <button class="toggle-left-pane-button" ng-click="toggleRespMenu()" ng-if="viewModel.responsiveView">
                        <svg wa-icon="hamburger" class="waicon24 whiteIcon"></svg>
                    </button>
                    <div lf-brand class="brand">
                        <div style="opacity: 0; user-select: none">Laserfiche</div>
                    </div>
                    <lf-repo-web-client-product-name></lf-repo-web-client-product-name>
                    <div class="rightHeader">
                        <ul class="nav navbar-nav nameMenu" ng-if="!viewModel.responsiveView">
                            <li class="backToDocumentsLink">
                                <a class="nav navbar-nav nav-pills navbar-right ng-cloak" id="gotoDocuments" ng-href="{{getFolderLink()}}">
                                    <span lf-localize="GO_TO_DOCUMENTS"></span>
                                    <svg class="waicon24" wa-icon="go-to-folder"></svg>
                                </a>
                            </li>
                            <li class="dropdown">
                                <a id="nameDropdown" class="dropdown-toggle" role="button" data-toggle="dropdown" href="javascript:void(0)">
                                    <span ng-bind="loginInfo.DisplayUser"></span>
                                    <svg class="waicon24" wa-icon="arrow-down"></svg>
                                </a>
                                <ul id="Ul2" class="dropdown-menu" role="menu" aria-labelledby="drop5">
                                    <li ng-repeat="cmd in TopCommands track by $index" role="presentation" ng-class="{divider: !cmd, disabled: cmd && !cmd.isEnabled()}" ng-if="!cmd || (cmd && cmd.isEnabled())">
                                        <a role="menuitem" ng-if="cmd.url && cmd.key!='CMD_FEEDBACK'" ng-href="{{cmd.url}}" tabindex="0" ng-click="cmd.invoke($event);" ng-hide="!cmd || (cmd.hide && cmd.hide())" lf-bind-once="cmd.Text"></a>
                                        <a role="menuitem" ng-if="!cmd.url && cmd.key!='CMD_FEEDBACK'" href="javascript:void(0)" tabindex="0" ng-click="cmd.invoke($event);" ng-hide="!cmd || (cmd.hide && cmd.hide())" lf-bind-once="cmd.Text"></a>
                                        <lf-user-feedback ng-if="cmd.key=='CMD_FEEDBACK'" hosting_module="WebClient" hosting_context="" user_id="{{loginInfo.CloudUserID}}" account_id="{{loginInfo.CloudAccountID}}" email="{{loginInfo.EmailAddress}}" ></lf-user-feedback>
                                    </li>
                                    </li>
                                </ul>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>

        <!-- The "Your changes have been saved" section -->
        <div class="alertMessageOuterDiv showAlertMessage" ng-if="alertMessage" role="banner">
            <div class="alert alertMessageInnerDiv alert-{{alertMessageType}} {{innerAlertClass}}">
                <div class="alertMessageContent" role="alert" aria-live="assertive">{{alertMessage}}</div>
                <span class="alertNotificationIcon">
                    <i title="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("CLOSE") %>" ng-click="closeAlertMessage()" class="icon-close"></i>
                </span>
            </div>
        </div>
        <div class="modal-backdrop" style="z-index:1031" ng-click="toggleRespMenu()" ng-if="viewModel.responsiveView && viewModel.showRespMenu"></div>
        <div class="main-contents" ng-class="{ 'responsiveView': viewModel.responsiveView }">
            <div style="position: relative; width: 100%; height: 100%;">
                <div class="tabs-header ng-cloak" ng-hide="viewModel.responsiveView && !viewModel.showRespMenu" ng-class="{ 'hideDesktopMenu': !viewModel.responsiveView && !viewModel.showDesktopMenu }"> <!-- required for floating -->
                    <!-- Nav tabs -->
                    <div class="navbar-header" ng-if="viewModel.responsiveView">
                        <span class="navbar-brand" style="color:#202020" ng-bind="loginInfo.DisplayUser"></span>
                    </div>
                    <hr ng-if="viewModel.responsiveView" style="margin:0" />
                    <ul class="nav nav-tabs tabs-left">
                        <li class="settings-title">
                            <div class="subhead" lf-overflow-tooltip="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("OPTIONS") %> <%= Server.HtmlEncode(RepositoryDisplayName) %>">
                                <span><%= Laserfiche.WebAccess.Resources.StringTable.GetString("OPTIONS") %></span><br/>
                                <span><%= Server.HtmlEncode(RepositoryDisplayName) %></span>
                            </div>
                        </li>
                        <li ng-class="{ 'body2': selectedTab == 'general', 'wa-selectable': selectedTab != 'general' }"><a href="#generalpane" data-toggle="tab" ng-click="selectedTab = 'general'; closeMenu();" ng-class="{ 'wa-selectable': selectedTab != 'general' }"><Lf:Localizer runat="server" Key="GENERAL" /></a></li>

                        <li ng-class="{ 'body2': selectedTab == 'display' }"><a href="#displaypane" data-toggle="tab" ng-click="selectedTab = 'display'; closeMenu();" ng-class="{ 'wa-selectable': selectedTab != 'display' }"><Lf:Localizer runat="server" Key="DISPLAY" /></a></li>

                        <% if (LoginInfo.Export) { %>
                        <li ng-class="{ 'body2': selectedTab == 'download' }"><a href="#downloadpane" data-toggle="tab" ng-click="selectedTab = 'download'; closeMenu();" ng-class="{ 'wa-selectable': selectedTab != 'download' }"><Lf:Localizer runat="server" Key="DOWNLOAD" /></a></li>
                        <% } %>

                        <% if (LoginInfo.Import) { %>
                        <li ng-class="{ 'body2': selectedTab == 'newdocument' }"><a href="#newdocumentpane" data-toggle="tab" ng-click="selectedTab = 'newdocument'; closeMenu();" ng-class="{ 'wa-selectable': selectedTab != 'newdocument' }"><Lf:Localizer runat="server" Key="CMD_SAVE_NEW_DOCUMENT" /></a></li>
                        <% } %>

                        <% if (LoginInfo.Search) { %>
                        <li ng-class="{ 'body2': selectedTab == 'search' }"><a href="#searchpane" data-toggle="tab" ng-click="selectedTab = 'search'; closeMenu();" ng-class="{ 'wa-selectable': selectedTab != 'search' }"><Lf:Localizer runat="server" Key="SEARCH" /></a></li>
                        <% } %>

                        <li ng-class="{ 'body2': selectedTab == 'tools', 'wa-selectable': selectedTab != 'tools' }" ng-show="viewModel.desktopView"><a href="#toolspane" data-toggle="tab" ng-click="selectedTab = 'tools'; closeMenu();" ng-class="{ 'wa-selectable': selectedTab != 'tools' }"><Lf:Localizer runat="server" Key="TOOLS" /></a></li>

                        <li ng-class="{ 'body2': selectedTab == 'reset', 'wa-selectable': selectedTab != 'reset' }"><a href="#resetpane" data-toggle="tab" ng-click="selectedTab = 'reset'; closeMenu();" ng-class="{ 'wa-selectable': selectedTab != 'reset' }"><Lf:Localizer runat="server" Key="RESET" /></a></li>
                        
                        <li ng-class="{ 'body2': selectedTab == 'advanced', 'wa-selectable': selectedTab != 'advanced' }"><a href="#advancedpane" data-toggle="tab" ng-click="selectedTab = 'advanced'; closeMenu();" ng-class="{ 'wa-selectable': selectedTab != 'advanced' }"><Lf:Localizer runat="server" Key="ADVANCED" /></a></li>

                    </ul>

                    <div id="showHideMenuButton" ng-show="!viewModel.responsiveView" ng-class="{ 'hideDesktopMenu': !viewModel.responsiveView && !viewModel.showDesktopMenu }" tabindex="0"
                         ng-click="toggleDesktopMenu()" ng-keypress="{ 32: $event.which == 32 && toggleDesktopMenu(), 13: $event.which == 13 && toggleDesktopMenu() }">
                        <div ng-if="isRTL">
                            <div class="optionsPaneCloseIcon" ng-show="viewModel.showDesktopMenu">
                                <svg class="waicon20 optionsPaneToggleIcon" wa-icon="caret-right-panel"></svg>
                            </div>
                            <div class="hiddenOptionsTogglePaneIcon" ng-show="!viewModel.showDesktopMenu">
                                <svg class="waicon20 optionsPaneToggleIcon" wa-icon="caret-left-panel"></svg>
                            </div>
                                <span ng-show="!viewModel.showDesktopMenu" class="optionsPaneToggleText" lf-localize="OPTIONS_ALLCAPS"></span>
                        </div>
                        <div ng-if="!isRTL">
                            <div class="optionsPaneCloseIcon" ng-show="viewModel.showDesktopMenu">
                                <svg class="waicon20 optionsPaneToggleIcon" wa-icon="caret-left-panel"></svg>
                            </div>
                            <div class="hiddenOptionsTogglePaneIcon" ng-show="!viewModel.showDesktopMenu">
                                <svg class="waicon20 optionsPaneToggleIcon" wa-icon="caret-right-panel"></svg>
                            </div>
                                <span ng-show="!viewModel.showDesktopMenu" class="optionsPaneToggleText" lf-localize="OPTIONS_ALLCAPS"></span>
                        </div>
                    </div>

                    <span ng-if="viewModel.responsiveView">
                        <hr />
                        <ul class="nav navbar-nav userCommands">
                            <li ng-repeat="cmd in TopCommands track by $index" role="presentation" ng-class="{divider: !cmd, disabled: cmd && !cmd.isEnabled()}">
                                <hr ng-if="$last" />
                                <a ng-if="$last" role="menuitem" ng-href="{{getFolderLink()}}" tabindex="0" target="_self"><span lf-localize="GO_TO_DOCUMENTS"></span></a>
                                <a role="menuitem" href="javascript:void(0)" tabindex="0" ng-click="cmd.invoke(); closeMenu();" ng-hide="!cmd || (cmd.hide && cmd.hide())" lf-bind-once="cmd.Text"></a>
                            </li>
                        </ul>
                    </span>
                </div>
                 
                <!-- Tab panes -->
                <div class="tab-content" ng-class="{ 'mediumView': mediumView, 'smallView': smallView, 'hideDesktopMenu': !viewModel.responsiveView && !viewModel.showDesktopMenu }">
                    <div class="options-header">
                        <div class="options-header-title" ng-switch on="selectedTab" ng-cloak>
                            <span ng-switch-when="general">
                                <Lf:Localizer runat="server" Key="GENERAL" />
                            </span>
                            <span ng-switch-when="display">
                                <Lf:Localizer runat="server" Key="DISPLAY" />
                            </span>
                            <span ng-switch-when="download">
                                <Lf:Localizer runat="server" Key="DOWNLOAD" />
                            </span>
                            <span ng-switch-when="newdocument">
                                <Lf:Localizer runat="server" Key="CMD_SAVE_NEW_DOCUMENT" />
                            </span>
                            <span ng-switch-when="search">
                                <Lf:Localizer runat="server" Key="SEARCH" />
                            </span>
                            <span ng-switch-when="tools">
                                <Lf:Localizer runat="server" Key="TOOLS" />
                            </span>
                            <span ng-switch-when="reset">
                                <Lf:Localizer runat="server" Key="RESET" />
                            </span>
                            <span ng-switch-when="advanced">
                                <Lf:Localizer runat="server" Key="ADVANCED" />
                            </span>
                        </div>
                    </div>
                    <div class="tab-pane" id="generalpane" ng-class="{ 'showSave': allowModel.allowSaveGeneral }" general allow-save-general="allowModel.allowSaveGeneral" has-unsaved-setting="hasUnsavedSettings"></div>

                    <% if (LoginInfo.Import) { %>
                    <div class="tab-pane" id="newdocumentpane" ng-class="{ 'showSave': allowModel.allowSaveImport }" import allow-save-import="allowModel.allowSaveImport"></div>
                    <% } %>

                    <% if (LoginInfo.Export) { %>
                    <div class="tab-pane" id="downloadpane" ng-class="{ 'showSave': allowModel.allowSaveDownload }" download allow-save-download="allowModel.allowSaveDownload"></div>
                    <% } %>

                    <div class="tab-pane" id="displaypane" ng-class="{ 'showSave': allowModel.allowSaveDisplay }" display allow-save-display="allowModel.allowSaveDisplay" user-tabs='<%= UserTabsJson %>'></div>

                    <% if (LoginInfo.Search) { %>
                    <div class="tab-pane" id="searchpane" ng-class="{ 'showSave': allowModel.allowSaveSearch }" search allow-save-search="allowModel.allowSaveSearch"></div>
                    <% } %>

                    <div class="tab-pane" id="resetpane" reset></div>
                    <div class="tab-pane" id="toolspane" tools toolset-settings='<%= ToolsetSettingsJson %>' allow-lockdown-toolsets='<%= AllowLockdownToolsets %>'
                        custom-actions='<%= CustomActionsJson %>' custom-toolsets='<%= Laserfiche.WebAccess.Common.WACustomActions.GetCustomToolsetsJson(RepositoryName) %>' allow-save-tools="allowModel.allowSaveTools"></div>
                    <div class="tab-pane" id="advancedpane" ng-class="{ 'showSave': allowModel.allowSaveAdvanced }" advanced allow-save-advanced="allowModel.allowSaveAdvanced"></div>
                </div>
            </div>
        </div>

        <div class="tabs-header-background"></div>
    </div>

    <iframe id="renewSessionIframe" src="javascript:false" style="height: 1px; width: 1px; visibility: hidden; position: absolute;"></iframe>

    <% if (ReleaseMode == "false") { %>
    <!-- In debug builds, include all dialog code to make it possible to set breakpoints -->
    <Lf:ScriptIncluder id="ScriptIncluderDialogs" runat="server" ScriptDirectory="Dialogs" />
    <% } %>

    <script type="text/javascript">

        var app = angular.module('app', ['optionsApp', 'localization', 'userDropdownApp', 'dialogs', 'paneOptionApp', 'metadataApp', 'security', 'iconApp', 'folderTreeApp', 'contextApp', 'util', 'localStorageCacheApp', 'encryptionApp', 'dynamicFieldsCacheApp']).config(['contextServiceProvider', function(contextServiceProvider) {
            contextServiceProvider.initialize("<%= RepositoryName %>", <%= LoginInfoJson %>, <%= OcrLanguagesJson %>, <%= OcrPrioritesJson %>, <%= DccEnabled %>, <%= OutlookSettingsJson %>, <%= VolumeListJson %>, <%= AllowChangePassword? "true" : "false" %>, "<%= CustomLanguage %>", <%= TemplateListJson %>, <%= DomainListJson %>, <%= LocalizedNameOptionJson %>, <%= WebtoolsSettingsJson %>);

            <% if (ReleaseMode == "false" || debugLevel > 0) { %>
            contextServiceProvider.turnOnDebugMode();
            <% } %>

        }]).config(['SecurityServiceProvider', function(SecurityServiceProvider) {
            SecurityServiceProvider.setMode(<%= ReleaseMode %>);
        }]).config(['modalDialogServiceProvider', function(modalDialogServiceProvider) {
            modalDialogServiceProvider.initialize("<%= RepositoryName %>", <%= ReleaseMode %>);
        }]).config(['LocalMessageServiceProvider', function(LocalMessageServiceProvider) {
            LocalMessageServiceProvider.setGuid('<%= System.Guid.NewGuid() %>');
        }]).config(['localUserSettingsServiceProvider', function(localUserSettingsServiceProvider) {
            localUserSettingsServiceProvider.initialize(<%= UserSettingsJson %>, <%= ReleaseMode %>);
        }]).config(['versionPathServiceProvider', function(versionPathServiceProvider){
            versionPathServiceProvider.setVersionAndCDN('<%= JavaScriptVersion %>', '<%= CDNPath %>');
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
        $(window).on('load', function() {
            if (window.location.hash && /^#\/\w+$/.test(window.location.hash)) {
                var tabs = $(".main-contents .tabs-header a[href='#" + lf.core.lowercase(window.location.hash.substring(2)) + "']");
                if (tabs.length) {
                    $(tabs[0]).click();
                    return;
                }                
            }
            
            // click the first tab then
            $($(".main-contents .tabs-header a")[0]).click();
        });
    </script>

    <script type="text/javascript">
        waWindow.context = <%= ContextJson %>;
        $(function () {
            $(document.body).prepend($('<div style="display: none">').load('v<%= JavaScriptVersion %>/assets/images/svg_icons/waicon_all.svg<%= RepositoryParam %>'));
        });
    </script>

    <script>
        $(window).on('load', function () {
            var targetWindow = window.opener;
            if (targetWindow && window.name == "ACS Login") {
                // Opened in a popup for login, need to close this window after sending the message
                targetWindow.postMessage({ type: "ACSLogin", succeed: "true", loginInfos: <%= LoginInfoJson %> }, "*");
                window.close();
            }
        });
    </script>
</body>
</html>
