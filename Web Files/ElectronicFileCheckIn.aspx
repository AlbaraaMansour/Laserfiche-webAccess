<% // Laserfiche  - Copyright(c) 2009-2015 Compulink Management Center, Inc. %>
<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ElectronicFileCheckIn.aspx.cs" Inherits="Laserfiche.WebAccess.ElectronicFileCheckIn" %>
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

        <Lf:ScriptIncluder id="ScriptIncluderPreReqs" runat="server" CompFile="PreReqs" />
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
            <div class="mainContent" id="ElectronicFileCheckInController" ng-controller="ElectronicFileCheckInController" runat="server" ng-show="dialogDataInjected">

                <div class="alert alert-warning" runat="server" id="MsgOpWarning">
                    <Lf:Localizer runat="server" Key="MSG_OP_WARNING" />
                </div>

                <div title="{{entryPath}}">
                    <img ng-src="{{iconPath}}" />
                    <span class="entryName">{{entryName}}</span>
                </div>

                <div ng-if="!canCheckIn">
                    <div class="error">
                        {{errorMessage}}
                    </div>
                </div>

                <div ng-if="canCheckIn && !checkinComplete">
                    <div class="table-cell" id="CheckinUploader">
                        <div upload class="fileUploader" url="uploadUrl" use-s3="true" data-auto-upload="true" max-chunk-size="{{maxChunkSize}}" role="form" aria-labelledby="UploadDirectionsDiv" button-title="{{getString('CHOOSE_FILE')}}"></div>
                        <div style="color: #555; margin: 10px 0 20px 0;" ng-style="completed && {'margin-top':0}">
                            <span ng-hide="!completed">
                                <%--<img ng-src="{{iconUrl}}" ng-show="iconUrl.length > 0" />--%>
                                <span aria-live="polite" aria-relevant="text" aria-atomic="true">{{uploadedFileString}}</span>
                            </span>

                            <span ng-hide="completed" class="explanation">
                                <%= Laserfiche.WebAccess.Resources.StringTable.GetString("NO_FILE_CHOSEN") %>
                            </span>

                            <div class="ErrorMessage block" ng-show="errorMessage">{{errorMessage}}</div>
                        </div>
                    </div>
                
                    <div ng-if="!isVersionControlled" aria-labelledby="CheckinOptionsLabel">
                        <label class="block" id="CheckinOptionsLabel"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("WHAT_TO_DO_WITH_CHANGES_QUESTION")%></label>
                        <label class="block" ng-repeat="checkinOption in checkinTypes"><input type="radio" name="radioCheckinType" ng-disabled="!checkinOption.enabled" ng-model="data.checkinType" value="{{checkinOption.value}}" /> {{checkinOption.name}}</label>
                    </div>

                    <div ng-if="data.checkinType == 0">
                        <div>
                            <label class="block" ng-show="isVersionControlled"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("VERSION_COMMENTS")%></label>
                            <label class="block" ng-show="!isVersionControlled"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("COMMENTS_PROMPT")%></label>                
                            <textarea class="block" name="versionComment" ng-model="versionComment" ng-maxlength="800" style="width: 100%; height: 80px;" maxlength="800" placeholder="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("VERSION_COMMENTS_PLACEHOLDER_TEXT") %>">

                            </textarea>
                            <div class="block error" ng-show="cicoForm.versionComment.$error.maxlength" class="error"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("INVALID_VERSION_COMMENT_LENGTH_ERROR")%></div>
                        </div>
                        <div ng-model="versionCommentError" ng-show="versionCommentError.length" class="ErrorMessage">
                            {{versionCommentError}}
                        </div>
                        <div ng-if="!hiddenFeatures.HideVersionLabels">
                            <div>
                                <label class="block"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("VERSION_LABELS")%></label>
                                <input class="block" type="text" name="versionLabels" version-label-validation onsubmit="doNothing();" ng-model="versionLabels" Style="width: 100%;" href="javascript:void(0)" placeholder="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("VERSION_LABELS_PLACEHOLDER_TEXT") %>" />
                                <div class="block error" ng-show="cicoForm.versionLabels.$error.versionLabelPattern" class="error"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("INVALID_VERSION_LABEL_LENGTH_ERROR")%></div>
                            </div>
                            <div>
                                <div ng-model="versionLabelsError" ng-show="versionLabelsError.length" class="ErrorMessage">
                                    {{versionLabelsError}}
                                </div>
                            </div>
                        </div>
                    </div>
                    <div ng-if="data.checkinType == 3">
                        <label class="block"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("COMMENTS_PROMPT")%></label>                
                        <textarea class="block" name="linkGroupComment" ng-model="linkGroupComment" ng-maxlength="800" style="width: 100%; height: 80px;" maxlength="800" placeholder="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("LINK_GROUP_COMMENTS_PLACEHOLDER_TEXT") %>">

                        </textarea>
                        <div class="block error" ng-show="cicoForm.linkGroupComment.$error.maxlength" class="error"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("INVALID_LINK_GROUP_COMMENT_LENGTH_ERROR")%></div>
                    </div>
                
                    <Lf:LocalizedButton id="submitButton" runat="server" ng-click="checkinClick()" ng-disabled="!completed || cicoForm.$invalid" class="btn btn-primary" LabelKey="CHECK_IN" lf-default />

                </div>  
                <div ng-if="canCheckIn && checkinComplete">
                    <div ng-if="checkinSuccess" class="success">
                        {{checkinSuccessMessage}}
                    </div>
                    <div ng-if="!checkinSuccess" class="error">
                        {{checkinErrorMessage}}
                    </div>
                </div>
            </div>             
            <div class="copyright"><Lf:Localizer runat="server" Key="VERSIONNUMBER" /> <span title="<%= WAProductVersion %>"><%= WAProductFriendlyVersion %></span> | &copy; <%= Laserfiche.WebAccess.Resources.StringTable.GetString("_COPYRIGHT_YEAR")%> <a href="http://laserfiche.com" target="_blank">Laserfiche</a></div>
        </div>

        <script type="text/javascript">
            var app = angular.module('app', ['efileApp'])
                .config(['modalDialogServiceProvider', function(modalDialogServiceProvider) {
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
        
        <script type="text/javascript">
            waWindow.context = <%= ContextJson %>;
        </script>      
    </body>
</html>
