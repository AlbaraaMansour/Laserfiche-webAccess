<% // Copyright (c) Laserfiche. %>
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ModernTemplatePreview.aspx.cs" Inherits="Laserfiche.WebAccess.ModernTemplatePreview" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<!DOCTYPE html>

<html ng-app="app" xmlns="http://www.w3.org/1999/xhtml" lang="<%= UICultureName %>">
<head runat="server">
    <title><%= Laserfiche.WebAccess.Resources.StringTable.GetString("PREVIEW_TEMPLATE") %></title>
    <Lf:CssIncluder id="CssIncluder" runat="server" CompFile="ModernTemplatePreview" />
    <Lf:FontCss id="FontCss" runat="server" />
    <script>window.waWindow = window;</script>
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

    <script type="text/javascript" src="<%=JavaScriptStringsUrl%>"></script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/modernTemplateRenderer/renderer.umd.js"></Lf:Script>
    <Lf:ScriptIncluder id="ScriptIncluderModernTemplatePreview" runat="server" CompFile="ModernTemplatePreview" />
    <style>
        body {
            min-width: fit-content;
        }
    </style>
</head>
<body class="ng-cloak <%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>" dir="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>">
    <div>
        <div class="preview-toolbar">
            <div class="preview-text">
                <a class="preview-banner-icon">
                    <svg class="lf-icon preview-icon" wa-icon="circle-info"></svg>
                </a>
            </div>
            <div class="form-top-notice"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("PREVIEW_NOTICE") %></div>
        </div>
    </div>
    <modern-template-preview-wrapper></modern-template-preview-wrapper>
    <script type="text/javascript">
        angular.module('app', ['modernTemplatePreviewApp']);
        var app = angular.module('modernTemplatePreviewApp', ['localization', 'webServices', 'contextApp', 'localeApp', 'userSettingsApp', 'messageApp', 'dynamicFieldsCacheApp', 'localStorageCacheApp', 'encryptionApp', 'modernTemplateRenderApp']).config(['versionPathServiceProvider', function (versionPathServiceProvider) {
            versionPathServiceProvider.setVersionAndCDN('<%= JavaScriptVersion %>', '<%= CDNPath %>');
        }]).config(['localUserSettingsServiceProvider', function (localUserSettingsServiceProvider) {
            localUserSettingsServiceProvider.initialize(<%= UserSettingsJson %>, <%= ReleaseMode %>);
        }]).config(['localizationServiceProvider', function (localizationServiceProvider) {
            localizationServiceProvider.initialize("<%= CultureName %>", "<%= UICultureName %>");
        }]).directive('modernTemplatePreviewWrapper', ['$rootScope', '$window', '$timeout', 'modernTemplateRendererService', 'localUserSettingsService', 'rwsRequestProxyService', 'listFieldsCacheService', 'localStorageCacheService', 'contextService', 'browserLocaleService', 'versionPathService',
            function ($rootScope, $window, $timeout, modernTemplateRendererService, localUserSettingsService, rwsRequestProxyService, listFieldsCacheService, localStorageCacheService, contextService, browserLocaleService, versionPathService) {
                return {
                    restrict: 'E',
                    replace: true,
                    template: `
                        <div class="templatePreviewContainer">
                            <div class="templatePreviewPane management-grid" id="templatePreviewGrid">
                                <div class="templateRenderDiv">
                                    <lf-modern-renderer></lf-modern-renderer>
                                </div>
                            </div>
                        </div>
                        `,
                    scope: {
                    },
                    link: (scope, elem, attrs) => {

                        const renderer = angular.element(elem.find('lf-modern-renderer'))[0];

                        scope.template = JSON.parse(waWindow.context.template);
                        scope.fields = scope.template.fields;
                        // update list field options to fields
                        const listFieldOptions = scope.template.listFieldOptions;
                        if (scope.fields && listFieldOptions) {
                            scope.fields.forEach((field) => {
                                const listItems = listFieldOptions[field.id];
                                if (listItems !== undefined) {
                                    field.listItems = listItems;
                                }
                            });
                        }

                        // handle default value
                        const values = Object.entries(scope.fields.reduce((acc, cur) => {
                            if (cur.defaultValue instanceof Array) {
                                if (cur.groupId) {
                                    let rowIdx = 1;
                                    let maxRowIdx = Math.max(...(cur.rowNumbers ?? []));
                                    acc[cur.id] = [];
                                    for (let i = rowIdx; i <= maxRowIdx; i++) {
                                        const idxInRowNumbers = cur.rowNumbers.indexOf(i);
                                        if (idxInRowNumbers === -1) {
                                            acc[cur.id].push({ value: '', strValue: '', isConflicted: false });
                                        } else {
                                            acc[cur.id].push({ value: cur.defaultValue[idxInRowNumbers], strValue: cur.defaultStrValue[idxInRowNumbers], isConflicted: false });
                                        }
                                    }
                                } else {

                                }
                                return acc;
                            }
                            acc[cur.id] = [{ value: cur.defaultValue, strValue: cur.defaultStrValue instanceof Array ? cur.defaultStrValue[0] : cur.defaultStrValue, isConflicted: false }];
                            return acc;
                        }, {})).map((entry) => ({ fieldId: entry[0], values: entry[1] }));
                        scope.templateLayout = modernTemplateRendererService.initializeModernLayout(scope.template.layout, scope.template.layout.tableLayouts?.reduce((acc, cur) => {
                            if (!cur.groupId) {
                                return acc;
                            }
                            acc[cur.groupId] = scope.template.groupNames[cur.groupId];
                            return acc;
                        }, {}));


                        renderer.initialize(scope.fields, values, scope.templateLayout, getRendererContext());

                        function getRepoUrlParameter() {
                            if (typeof (waWindow) == 'undefined')
                                return '';

                            var repo = waWindow.context ? waWindow.context.repository : '';
                            var repoParam = repo && repo.length > 0 ? "?repo=" + repo : '';
                            if (waWindow.context && waWindow.context.onPremisesMode)
                                repoParam = '';

                            return repoParam;
                        };
                        function getRendererContext() {
                            var loginInfo = contextService.getCurrentLoginInfo();
                            return {
                                showTokenPicker: localUserSettingsService.getUserSetting("MetadataShowTokenPicker", true),
                                baseSvgURL: versionPathService.getPath() + 'assets/images/svg_icons/waicon_all.svg' + getRepoUrlParameter(),
                                baseImageURL: versionPathService.getPath() + 'assets/images',
                                repo: waWindow.context ? waWindow.context.repository : '',
                                userSid: contextService.getUserSid(),
                                useCacheFieldValues: localUserSettingsService.getUserSetting("CacheFieldValues", false) && LocalStorageService.isSupported(),
                                getFieldList: rwsRequestProxyService.GetRwsServiceProxy().MetadataService.GetFieldList,
                                batchGetFieldList: rwsRequestProxyService.GetRwsServiceProxy().MetadataService.BatchGetFieldList,
                                isFieldListChanged: rwsRequestProxyService.GetRwsServiceProxy().MetadataService.IsFieldListChanged,
                                getCacheKey: listFieldsCacheService.getCacheKey,
                                getCacheValue: localStorageCacheService.get,
                                setCacheValue: localStorageCacheService.set,
                                rendererConfig: {
                                    mode: 'preview',
                                    reducePadding: false, // no compress field display on preview page 
                                    maxDropDownLength: localUserSettingsService.getUserSetting("MaxDropDownLength"),
                                    decimalSeparator: loginInfo.UseBrowserLocale ? browserLocaleService.GetDecimalSeparator() : loginInfo.UserLocaleInfo.decimalSeparator,
                                    showLocalizedNameOnly: localUserSettingsService.getUserSetting("showLocalizedNameOnly", true),
                                },
                                formatDateTimeByLocaleService: rwsRequestProxyService.GetRwsServiceProxy().LocaleService.FormatDateTime,
                                formatNumberByLocaleService: rwsRequestProxyService.GetRwsServiceProxy().LocaleService.FormatNumber,
                                loginInfo: loginInfo,
                                templateId: scope.template.layout.templateId,
                                getDynamicFieldList: rwsRequestProxyService.GetRwsServiceProxy().MetadataService.GetUpdatedFieldFormVals2,
                                fieldIdList: scope.template.fieldOrders,
                                maxDynamicFieldResults: localUserSettingsService.getUserSetting("MaxDynamicFieldResults", 100000),
                                creatingDocument: false,
                                isPreview: false,
                                    addWarning: (err) => { scope.$emit("ShowWarningAlertMessage", err); }
                            };
                        }
                    },
                };
            }]);
    </script>
    <script type="text/javascript">
        waWindow.context = <%= ContextJson %>;
    </script>
    <% if (!String.IsNullOrEmpty(DatePickerLanguage)) { %> 
        <Lf:Script ID="JQueryCalendarJS" runat="server" type="text/javascript" useCdn="true"></Lf:Script>
        <Lf:Script ID="JQueryCalendarPickerJS" runat="server" type="text/javascript" useCdn="true"></Lf:Script>
    <% } %>
</body>
</html>
