<% // Copyright (c) Laserfiche. %>
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ModernTemplateDesigner.aspx.cs" Inherits="Laserfiche.WebAccess.ModernTemplateDesigner" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<!DOCTYPE html>

<html ng-app="app" xmlns="http://www.w3.org/1999/xhtml" lang="<%= UICultureName %>">
<head>
    <title>Metadata Template Layout | Management</title>
    
    <Lf:CssIncluder id="CssIncluder" runat="server" CompFile="ModernTemplateDesigner" />
    <Lf:FontCss id="FontCss" runat="server" />
    <Lf:CursorCss id="CursorCss" runat="server" ViewMode="Browse"/>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
    
    <% if (ReleaseMode == "false") { %>
    <%-- jquery/angular are inclued in PreReqs.js for release builds (See RunPostBuildRelease.vbs)--%>
    <Lf:Script runat="server" type="text/javascript" src="assets/bootstrap/js/jquery.debug.js"></Lf:Script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/angularjs/angular-1.8.2.js"></Lf:Script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/angularjs/angular-sanitize.js"></Lf:Script>
    <% } %>
    
    <Lf:ScriptIncluder id="ScriptIncluder" runat="server" CompFile="PreReqs" />
    <link rel="SHORTCUT ICON" href="<%= "./favicon.ico" + RepositoryParam %>" />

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

    <style type="text/css">
        [ng\:cloak], [ng-cloak], .ng-cloak { display: none; }
        [class*=" icon-"], [class^="icon-"] {
            background-image: url('<%= GetStaticResourceUrl("/assets/images/newdoc_sprite.png") %>');
        }
    </style>
    <Lf:ScriptIncluder id="ScriptIncluderModernTemplateDesigner" runat="server" CompFile="ModernTemplateDesigner" />
</head>
<body class="ng-cloak <%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>" dir="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>">
    <div style="display: none" class="resource-loader">
        <!--#include file="assets/images/modernTemplateDesigner/designer.svg" -->
        <!--#include file="assets/images/modernTemplateDesigner/icons.svg" -->
        <!--#include file="assets/images/svg_icons/waicon_all.svg" -->
    </div>
    <div class="navbar navbar-inverse navbar-fixed-top actionBar has-bottom-stripe" ng-controller="ModernTemplateDesignerController">
        <div class="navbar-inner upperHeader">
            <div class="container mainMenu btn-no-shadow-container">
                <a class="back-button toggle-left-pane-button" href="#" ng-click="backAway()" role="button">
                    <svg class="waicon24" wa-icon="back-arrow"></svg>
                    <span><%= Laserfiche.WebAccess.Resources.StringTable.GetString("GO_BACK") %></span>
                </a>
                <div class="rightHeader">
                    <ul class="nav navbar-nav nameMenu">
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
                            </ul>
                        </li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
    <div id="designerContainer"></div>
    
    <template id="errorTemplate">
        <div id="errorContainer" class="mainContent">
            <div id="errorMessage" role="alert"></div>
            <div class="copyright"><Lf:Localizer runat="server" Key="VERSIONNUMBER" /> <span title="<%= WAProductVersion %>"><%= WAProductFriendlyVersion %></span> | &copy; <%= Laserfiche.WebAccess.Resources.StringTable.GetString("_COPYRIGHT_YEAR")%> <a href="https://www.laserfiche.com" target="_blank">Laserfiche</a></div>
        </div>
    </template>
    
  <dialog id="confirmDialog" aria-modal="true">
    <div class="dialog-header">
      <div class="dialog-title"></div>
      <button type="button" class="btn btn-icon" aria-label="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("CLOSE") %>" onclick="closeDialog(event, 'CANCEL')" autofocus="autofocus">
        <svg width="12" height="12" viewBox="0 0 14 14">
          <use href="#wa-clear_text"></use>
        </svg>
      </button>
    </div>
    <div class="dialog-body"></div>
    <div class="dialog-footer">
      <button type="button" class="btn btn-primary" id="dialog_ok" onclick="closeDialog(event, 'OK')"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("OK") %></button>
      <button type="button" class="btn btn-default" id="dialog_close" onclick="closeDialog(event, 'CANCEL')"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("CANCEL") %></button>
    </div>
  </dialog>

    <script>window.waWindow = window; window.waDocument = document;</script>
    <script type="text/javascript" src="<%=JavaScriptStringsUrl%>"></script>
    <script>
        globalThis.repositoryName = "<%= RepositoryName %>";
        globalThis.templateId = "<%= TemplateId %>";;
        globalThis.i18nStrings = waWindow.stringCollection;
        globalThis.versionString = "<%= JavaScriptVersion %>";
    </script>
    <script type="text/javascript">
        var app = angular.module('modernTemplateDesignerApp', ['util', 'userDropdownApp', 'dialogs', 'userSettingsApp', 'localization', 'contextApp', 'localeApp', 'messageApp', 'localStorageCacheApp', 'webServices'])
        .config(['versionPathServiceProvider', function (versionPathServiceProvider) {
            versionPathServiceProvider.setVersionAndCDN('<%= JavaScriptVersion %>', '<%= CDNPath %>');
        }]).config(['localUserSettingsServiceProvider', function (localUserSettingsServiceProvider) {
            localUserSettingsServiceProvider.initialize(<%= UserSettingsJson %>, <%= ReleaseMode %>);
        }]).config(['LocalMessageServiceProvider', function (LocalMessageServiceProvider) {
            LocalMessageServiceProvider.setGuid('<%= System.Guid.NewGuid() %>');
        }]).config(['localizationServiceProvider', function (localizationServiceProvider) {
            localizationServiceProvider.initialize("<%= CultureName %>", "<%= UICultureName %>");
        }]).config(['modalDialogServiceProvider', function (modalDialogServiceProvider) {
            modalDialogServiceProvider.initialize("<%= RepositoryName %>", <%= ReleaseMode %>);
        }]).provider("contextForDesigner", function () {

            this.initialize = function (context) {
                waWindow.context = context
            };

            // trun off debug mode by default
            window && window.console && window.console.enableConsole && window.console.enableConsole(false);

            this.turnOnDebugMode = function () {
                window && window.console && window.console.enableConsole && window.console.enableConsole(true);
            };

            this.$get = [, function () {
                return {};
            }];

        });
        app.controller('ModernTemplateDesignerController', ['$scope', '$window', 'userDropdownService', 'contextService', 'browserLocaleService', 'rwsRequestProxyService', 'localUserSettingsService', 'autoReconnectService', 'dialogService',
            function ($scope, $window, userDropdownService, contextService, browserLocaleService, rwsRequestProxyService, localUserSettingsService, autoReconnectService, dialogService) {
                $scope.loginInfo = contextService.getCurrentLoginInfo();
                globalThis.getUserSetting = localUserSettingsService.getUserSetting;
                globalThis.notificationTimeLimit = localUserSettingsService.getUserSetting("NotificationTimeLimit");
                globalThis.decimalSeparator = $scope.loginInfo.UseBrowserLocale ? browserLocaleService.GetDecimalSeparator() : $scope.loginInfo.UserLocaleInfo.decimalSeparator;

                userDropdownService.setMode(userDropdownService.METADATADESIGNER);
                $scope.TopCommands = userDropdownService.getUserDropdownKeys(userDropdownService.METADATADESIGNER);
                userDropdownService.localizeAndBind($scope.TopCommands);

                $scope.backAway = function() {
                    const searchParams = new URLSearchParams();
                    searchParams.set('repo', contextService.getRepository());
                    searchParams.set('tab', 'metadata');
                    searchParams.set('subtab', 'mdTemplateTab');
                    window.location.href = `management.aspx?${searchParams.toString()}#?tab=metadata&subtab=mdTemplateTab`;
                }

                document.addEventListener('lfwa.invalidConnection', (e) => {
                    globalThis.isDisconnected = true;
                    autoReconnectService.reconnect(e.detail.failedResponse).finally(() => {
                        globalThis.isDisconnected = false;
                    });
                });

                document.addEventListener('wa.confirm-dialog.show', (e) => {
                    dialogService.openOkCancelPreformatted(e.detail.description, e.detail.title, e.detail.confirmType, contextService.getRepository(), e.detail.okKey, e.detail.cancelKey).then(function (args) {
                        if (args && args.result) {
                            e.detail.confirmCallback && e.detail.confirmCallback();
                        } else {
                            e.detail.cancelCallback && e.detail.cancelCallback();
                        }
                    });
                });
            }]);

        angular.module('app', ['modernTemplateDesignerApp']).config(['contextForDesignerProvider', function (contextForDesignerProvider) {
            contextForDesignerProvider.initialize(<%= ContextJson %>);

            <% if (ReleaseMode == "false" || debugLevel > 0) { %>
            contextForDesignerProvider.turnOnDebugMode();
            <% } %>
        }]);

        function closeDialog(ev, result) {
            const dialog = ev.target.closest('dialog');
                if (dialog) {
                    dialog.close(result);
            }
        }
    </script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/modernTemplateDesigner/main.min.js"></Lf:Script>
    <% if (ReleaseMode == "false") { %>
    <!-- In debug builds, include all dialog code to make it possible to set breakpoints -->
    <Lf:ScriptIncluder id="ScriptIncluderDialogs" runat="server" ScriptDirectory="Dialogs" />
    <% } %>
    <iframe id="renewSessionIframe" src="javascript:false" style="height: 1px; width: 1px; visibility: hidden; position: absolute;"></iframe>
</body>
</html>
