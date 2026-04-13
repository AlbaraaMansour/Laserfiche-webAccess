<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UploadDialogPage.aspx.cs" Inherits="Laserfiche.WebAccess.IntegrationPoints.UploadDialogPage" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<!DOCTYPE html>

<html ng-app="app" lang="<%= UICultureName %>">
    <head runat="server" ng-controller="responsiveController">
        <meta http-equiv="X-UA-Compatible" content="IE=11" />
        <meta ng-if="!desktopView" name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=no, maximum-scale=1">

        <Lf:CssIncluder id="CssIncluder" runat="server" CompFile="Browse" />
        <Lf:CssIncluder id="CssIncluder2" runat="server" CompFile="Browse2" />
        <Lf:FontCss id="FontCss" runat="server" />
        <Lf:CursorCss id="CursorCss" runat="server" ViewMode="Browse"/>

        <link rel="stylesheet" ng-if="!desktopView" ng-href="<%= GetStaticResourceUrl("/assets/browse_responsive.css") %>" />

        <style type="text/css">
        [ng\:cloak], [ng-cloak], .ng-cloak { display: none; }
        [class*=" icon-"], [class^="icon-"] {
            background-image: url('<%= GetStaticResourceUrl("/assets/images/newdoc_sprite.png") %>');
        }

        .upload-dialog-page .modal-backdrop {
            background-color: white;
        }
        </style>
        <link rel="SHORTCUT ICON" href="<%= "./favicon.ico" + RepositoryParam %>" />


        <% if (!CloudMode) { %>
        <link rel="stylesheet" href="../assets/custom/browse-custom.css" />
        <% } %>
        <script type="text/javascript"><%= WalkMeScript %></script>
    </head>
    </head>
    <body ng-controller="UploadDialogPageController" class="<%= BrowserType %> <%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %> upload-dialog-page" dir="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>" style="overflow: hidden;" role="application">

    </body>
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
    <script><!-- #include FILE="../js-src/CustomActionsProxy/Laserfiche.WebAccess.CustomActionsWebService.proxy.js" --></script>
    <lf:script runat="server" type="text/javascript" useCdn="true" src="js-src/proxy/all.laserfiche.webaccess.proxy.js"></lf:script>

    <script type="text/javascript">
        if (!window.waWindow)
            window.waWindow = window;
    </script>
        
    <script type="text/javascript" src="<%=JavaScriptStringsUrl%>"></script>

    <Lf:ScriptIncluder id="ScriptIncluderBrowse" runat="server" CompFile="Browse" />

    <% if (ReleaseMode == "false") { %>
    <!-- In debug builds, include all dialog code to make it possible to set breakpoints -->
    <Lf:ScriptIncluder id="ScriptIncluderDialogs" runat="server" ScriptDirectory="Dialogs" />
    <% } %>

    <script type="text/javascript">

        var app = angular.module('app',
            ['browseApp', 'localization', 'scroll', 'dialogs', 'ngGrid', 'util', 'userSettingsApp', 'contextApp', 'metadataApp', 'metadataDirectiveApp',
                'storageApp', 'clipboardApp', 'messageApp', 'security', 'toolbarApp', 'folderTreeApp', 'lfsearchui', 'actionApp',
                'bpApp', 'implicitCICOApp', 'thumbnailViewerApp', 'encryptionApp', 'dynamicFieldsCacheApp', 'localStorageCacheApp', 'listFieldsCacheApp', 'iconApp',
                'importApp', 'userDropdownApp', 'localeApp', 'zoomApp', <%-- zoomApp is needed because ActionService needs it (for the doc viewer). Angular dependencies can't be done dynamically. --%>
                'openDocumentApp', 'mediaApp', 'layoutApp', 'customApp', 'webAccessApiApp', 'urlApp', 'keepaliveApp', 'filtersApp', 'textApp', 'edocViewerApp', 'mapViewerApp', 'scanningServiceApp'
            ]).config(['SecurityServiceProvider', function (SecurityServiceProvider) {
                SecurityServiceProvider.setMode(<%= ReleaseMode %>);
            }]).config(['LocalMessageServiceProvider', function (LocalMessageServiceProvider) {
                LocalMessageServiceProvider.setGuid('<%= System.Guid.NewGuid() %>');
            }]).config(['modalDialogServiceProvider', function (modalDialogServiceProvider) {
                modalDialogServiceProvider.initialize("<%= RepositoryName %>", <%= ReleaseMode %>);
            }]).config(['localUserSettingsServiceProvider', function (localUserSettingsServiceProvider) {
                localUserSettingsServiceProvider.initialize(<%= SettingsJson %>, <%= ReleaseMode %>);
            }]).config(['officePluginServiceProvider', function(officePluginServiceProvider) {
                officePluginServiceProvider.setAvailableVersion("<%= AvailableOfficePluginVersion %>");
            }]).config(['mediaStreamingInfoServiceProvider', function (mediaStreamingInfoServiceProvider) {
                mediaStreamingInfoServiceProvider.initialize('<%= BaseUrl  %>', <%= Laserfiche.WebAccess.Common.Media.MediaHelper.GetSupportMediaMapJson() %>);
            }]).config(['versionPathServiceProvider', function (versionPathServiceProvider) {
                versionPathServiceProvider.setVersionAndCDN('<%= JavaScriptVersion %>', '<%= CDNPath %>');
            }]).filter('noHTML', function () {
                return function (text) {
                    return text && text
                        .replace(/&/g, '&amp;')
                        .replace(/>/g, '&gt;')
                        .replace(/</g, '&lt;');
                }
            }).config(['actionServiceProvider', function (actionServiceProvider) {
                actionServiceProvider.loadCustomActions(<%= CustomActionsJson %>);
            }]).config(['customActionServiceProvider', function (customActionService) {
                customActionService.loadCustomTools(<%= Laserfiche.WebAccess.Common.WACustomActions.GetCustomToolsetsJson(RepositoryName) %>);
            }]).config(['customTabServiceProvider', function (customTabServiceProvider) {
                customTabServiceProvider.loadCustomTabs(<%= CustomTabsJson %>);
            }]).config(['userTabServiceProvider', function (userTabServiceProvider) {
                userTabServiceProvider.loadUserTabs(<%= UserTabsJson %>);
            }]).config(['toolbarServiceProvider', function (toolbarServiceProvider) {
                toolbarServiceProvider.loadTools(<%= FolderBrowserToolsetJson %>);
            }]).config(['localizationServiceProvider', function (localizationServiceProvider) {
                localizationServiceProvider.initialize("<%= CultureName %>", "<%= UICultureName %>");
            }]).config(['$httpProvider', function ($httpProvider) {
                $httpProvider.useApplyAsync(true);
            }]).config(['metisTypeServiceProvider', function (metisTypeServiceProvider) {
                <% if (Laserfiche.WebAccess.Common.WAConfigHelper.IsMetisSupported) { %>
                metisTypeServiceProvider.initialize(true, <%= Laserfiche.WebAccess.Common.Util.MetisUtil.SupportedExtensions() %>, <%= Laserfiche.WebAccess.Common.Util.MetisUtil.GetMaxPageCount() %>);
                <% } else { %>
        metisTypeServiceProvider.initialize(false, <%= Laserfiche.WebAccess.Common.Util.MetisUtil.SupportedExtensions() %>, <%= Laserfiche.WebAccess.Common.Util.MetisUtil.GetMaxPageCount() %>);
                <% } %>
            }]).config(['$locationProvider', function ($locationProvider) {
                $locationProvider.hashPrefix('');
            }]).config(['uploadFilterServiceProvider', function (uploadFilterServiceProvider) {
                uploadFilterServiceProvider.initialize(<%= EnforceBriefcaseUploadLimit ? "true" : "false" %>, <%= BriefcaseUploadLimit %>);
            }]);

        

        <% if (Laserfiche.WebAccess.Common.Wopi.WopiHelper.IsEnabled()) { %>
        (function () {
            // try to use LF WOPI server first
            var lfWopiServerBaseUrl = "<%= Laserfiche.WebAccess.Common.LfWopi.LfWopiHelper.GetLfWopiServerBaseUrl() %>";
                var lfWopiInfos = <%= Laserfiche.WebAccess.Common.LfWopi.LfWopiHelper.GetWopiInfosJson() %>;

                if (lfWopiServerBaseUrl && lfWopiInfos && !angular.equals(lfWopiInfos, {})) {
                    app.config(['lfWopiOfficeServiceProvider', function (lfWopiOfficeServiceProvider) {
                        lfWopiOfficeServiceProvider.initialize("<%= Laserfiche.WebAccess.Common.LfWopi.LfWopiHelper.GetLfWopiServerBaseUrl() %>", <%= Laserfiche.WebAccess.Common.LfWopi.LfWopiHelper.GetWopiInfosJson() %>);
                    }]);
                }
                else {
                    app.config(['officeOnlineServiceProvider', function (officeOnlineServiceProvider) {
                        officeOnlineServiceProvider.initialize("<%= Laserfiche.WebAccess.Common.Wopi.WopiHelper.GetWopiClientBaseUrl() %>", <%= Laserfiche.WebAccess.Common.Wopi.WopiHelper.GetWopiInfosJson() %>);
                    }]);
            }
        })();
        <% } %>

        <% if (!EnableAngularDebugging()) { %>
        app.config(['$compileProvider', function ($compileProvider) {
            $compileProvider.debugInfoEnabled(false);
        }]);
        <% } %>

        if (!window.waWindow)
            window.waWindow = window;

        (function () {
            var l = waWindow.location;
            var parts = (l.protocol + "//" + l.host + l.pathname).split('/');
            parts.splice(parts.length - 1, 1);
            waWindow.waBaseDir = parts.join('/');
        })();

        waWindow.rootUrl = waWindow.waBaseDir + "/";

    </script>
    
    <script type="text/javascript">
        waWindow.context = <%= ContextJson %>;

        app.controller('UploadDialogPageController', ['$scope', 'contextService', 'dialogService', 'importService', 'localUserSettingsService', 'MetadataService', 'metadataDefinitionService',
            function UploadDialogPageController($scope, contextService, dialogService, importService, $lus, MetadataService, metadataDefinitionService) {
                $scope.repo = contextService.getRepository();
                $scope.referrerId = "<%= ReferrerID %>";
                $scope.fieldIds = JSON.parse('<%= FieldIds %>');
                
                $scope.$on('UploadedFile', function (context, data) {
                    MetadataService.GetEntryProperties($scope.repo, data.id, 0, true, $scope.fieldIds)
                        .success(function (result) {
                            $scope.postMessage({ id: data.id, uploadComplete: data.uploadComplete, referrerId: $scope.referrerId, data: result });
                        })
                        .error(function () {
                            $scope.postMessage({ id: data.id, uploadComplete: data.uploadComplete, referrerId: $scope.referrerId }); // unable to retrieve properties
                        });
                });

                $scope.$on('CanceledDialog', function () {
                    $scope.postMessage({ uploadCanceled: true, referrerId: $scope.referrerId });
                });

                $scope.postMessage = function (data) {
                    if (window.opener && typeof window.opener.postMessage === 'function') { // popup
                        window.opener.postMessage(data, "*");
                    } else if (window.parent && typeof window.parent.postMessage === 'function') { // iframe
                        window.parent.postMessage(data, "*");
                    }
                };

                $scope.initialize = function () {
                    var settingsObj = {};
                    settingsObj['FullscreenImportDialog'] = true;
                    $lus.setUserSettings(settingsObj);

                    var folderId = "<%= CurrentFolderID %>";

                    metadataDefinitionService.loadTemplates($scope.repo).then(function (data) {
                        dialogService.openImportDialogUploadForm($scope.repo, folderId).then(function (uploadResult) {
                            if (uploadResult && uploadResult.files) {
                                importService.BeginImportLoop(uploadResult.files, folderId);
                            }
                        });
                    });
                };

                $scope.initialize();
        }]);
    </script>
</html>