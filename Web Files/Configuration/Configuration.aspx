<% // Laserfiche  - Copyright(c) 2009-2024 Compulink Management Center, Inc. %>

<%@ Page Language="C#" AutoEventWireup="false" ValidateRequest="false" CodeBehind="Configuration.aspx.cs" Inherits="Laserfiche.WebAccess.Configuration" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon" %>
<%@ Import Namespace="Laserfiche.WebAccess.Resources" %>
<%@ Import Namespace="Laserfiche.WebAccess.Common" %>

<%= DocTypeOuterHTML %>
<html xmlns="http://www.w3.org/1999/xhtml" ng-app="app" lang="<%= UICultureName %>">
<head runat="server">
    <%= MetaTagOuterHTML %>
    <title><%= StringTable.GetString("CONFIG_PAGE") %></title>
    <link rel="SHORTCUT ICON" href="favicon.ico" />
    <lf:cssincluder runat="server" compfile="ConfPage" basepath="../" />
    <style type="text/css" media="screen">
        [ng\:cloak], [ng-cloak], [data-ng-cloak], [x-ng-cloak], .ng-cloak, .x-ng-cloak {
            display: none !important;
        }
        [ng\:cloak], [ng-cloak], .ng-cloak { display: none; }
        [class*=" icon-"], [class^="icon-"] {
            background-image: url('assets/images/newdoc_sprite.png');
        }
    </style>
</head>
<body dir="<%= StringTable.GetString("_DIRECTION") %>" class="<%= StringTable.GetString("_DIRECTION") %>" ng-controller="configurationController">
    <script>try {var parts = window.location.hostname.split('.'); if(parts.length > 1) { document.domain = parts.splice(parts.length-2,2).join('.'); } } catch(err) { }</script>
    <script>window.waWindow = window;window.waDocument = document;</script>
    <script type="text/javascript" src="../Helper/JavascriptStrings.aspx?lang=<%=UICultureName%>"></script>

    <script>WSDefs = []; relPathToWS = ".";</script>
    <lf:script runat="server" type="text/javascript" useCdn="false" src="js-src/proxy/all.laserfiche.webaccess.proxy.js" basePath="../"></lf:script>

    <!-- jquery/angular are inclued in PreReqs for release builds. The pre-minified angular is included by RunPostBuildStepRelease.vbs -->
    <% if (ReleaseMode == "false") { %>
        <script type="text/javascript" src="../assets/bootstrap/js/jquery.debug.js"></script>
        <script type="text/javascript" src="../js-src/angularjs/angular-1.8.2.js"></script>
        <script type="text/javascript" src="../js-src/angularjs/angular-sanitize.js"></script>
    <% } %>

    <Lf:ScriptIncluder runat="server" CompFile="PreReqs" basepath="../" />
    <lf:scriptincluder runat="server" compfile="ConfPage" basepath="../" />

    <noscript>
        <div style="background-color: #FFBA00; margin: 10px 0; padding: 10px; border: solid 1px #000000; font-weight: bold;">
            <%= StringTable.GetString("JAVASCRIPT_REQUIRED_WARNING") %>
        </div>
    </noscript>

    <div class="navbar navbar-inverse navbar-fixed-top actionBar has-bottom-stripe configuration-header">
        <div class="navbar-inner upperHeader">
            <div class="container mainMenu btn-no-shadow-container">
                <button class="toggle-left-pane-button" ng-click="toggleRespMenu()" ng-if="viewModel.responsiveView">
                    <svg wa-icon="hamburger" class="waicon24 whiteIcon"></svg>
                </button>
                <div lf-brand class="brand">
                    <div style="opacity: 0; user-select: none">Laserfiche</div>
                </div>
                <lf-repo-web-client-product-name></lf-repo-web-client-product-name>
                <ul class="nav navbar-nav pull-right" style="height: 0" ng-if="!viewModel.responsiveView">
                    <li>
                        <a class="nav navbar-nav nav-pills navbar-right ng-cloak" id="gotoFolders" href="{{$root.WAConfig.WABaseUrl || '..'}}/Browse.aspx" target="_self">
                            <svg class="waicon24">
                                <use xmlns:xlink="http://www.w3.org/1999/xlink" xlink:href="../assets/images/svg_icons/waicon_all.svg#go-to-folder"></use>
                            </svg>
                            <span><%= StringTable.GetString("GO_TO_DOCUMENTS")%></span>
                        </a>
                    </li>
                    <li class="dropdown nameDropdown" ng-show="$root.CurUser">
                        <a class="dropdown-toggle" role="button" data-toggle="dropdown" href="javascript:void(0)">
                            <span lf-bind-once="$root.CurUser"></span>
                            <svg class="waicon24" wa-icon="arrow-down"></svg>
                        </a>
                        <ul class="dropdown-menu nameDropdownMenu" role="menu" aria-labelledby="nameDropdown">
                            <li ng-repeat="cmd in userDropdownCommands track by $index" role="presentation" ng-class="{divider: !cmd, disabled: cmd && !cmd.isEnabled()}">
                                <a role="menuitem" href="javascript:void(0)" tabindex="0" ng-click="cmd.invoke();" ng-hide="!cmd" lf-bind-once="cmd.Text"></a>
                            </li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </div>

    <div class="modal-backdrop" style="z-index: 1031;" ng-click="toggleRespMenu()" ng-if="viewModel.responsiveView && viewModel.showRespMenu"></div>

    <div class="configuration-main-content" ng-class="{ 'responsiveView': viewModel.responsiveView }">
        <div class="alertMessageOuterDiv showAlertMessage" ng-if="alertMessage" role="banner">
            <div class="alert alertMessageInnerDiv" ng-class="{ 'alert-success': alertMessageType == 'success', 'alert-warning': alertMessageType == 'warning' }">
                <div class="alertMessageContent" id="alertMessageDiv" wa-alert-embed="alertMessage" role="alert" aria-live="assertive"></div>
                <span class="alertNotificationIcon">
                    <i title="<%= StringTable.GetString("CLOSE") %>" ng-click="closeAlertMessage()" class="icon-close"></i>
                </span>
            </div>
        </div>
        <div class="layout-left-panel ng-cloak" ng-hide="viewModel.responsiveView && !viewModel.showRespMenu" ng-class="{ 'hideDesktopMenu': !viewModel.responsiveView && !viewModel.showDesktopMenu }">
            <%--<div class="page-title"><%= StringTable.GetString("CONFIGURATION") %></div>--%>
            <div class="navbar-header" ng-if="viewModel.responsiveView">
                <span class="navbar-brand" style="color:#202020" lf-bind-once="$root.CurUser"></span>
            </div>
            <hr ng-if="viewModel.responsiveView" style="margin:0" />
            <ul class="nav left-nav">
                 <li class="settings-title">
                    <div class="subhead" lf-overflow-tooltip="<%= StringTable.GetString("CONFIGURATION") %>">
                        <span><%= StringTable.GetString("CONFIGURATION") %></span><br/>
                    </div>
                </li>
                <li ng-class="{'body2 active':selectedSection===0}"><a ng-href="{{'#connectionSection'}}" ng-click="selectTabHandler(0)" tabindex="0"><%= StringTable.GetString("CONFIGURATION_CONNECTION_SETTING_TITLE")%></a></li>
                <li ng-class="{'body2 active':selectedSection===1}"><a ng-href="{{'#settingsSection'}}" ng-click="selectTabHandler(1)" tabindex="0"><%= StringTable.GetString("CONFIGURATION_APPLICATION_SETTING_TITLE")%></a></li>
                <li ng-class="{'body2 active':selectedSection===2}"><a ng-href="{{'#externalSection'}}" ng-click="selectTabHandler(2)" tabindex="0"><%= StringTable.GetString("CONFIGURATION_EXTERNAL_SETTING_TITLE")%></a></li>
                <li ng-class="{'body2 active':selectedSection===3}"><a ng-href="{{'#diagnosticsSection'}}" ng-click="selectTabHandler(3)" tabindex="0"><%= StringTable.GetString("CONFIGURATION_DIAGNOSTICS_SETTING_TITLE")%></a></li>
                <li ng-class="{'body2 active':selectedSection===4}"><a ng-href="{{'#appPickerSection'}}" ng-click="selectTabHandler(4)" tabindex="0"><%= StringTable.GetString("CONFIGURATION_APP_PICKER_SETTING_TITLE")%></a></li>
                <li ng-class="{'body2 active':selectedSection===5}"><a ng-href="{{'#securitySection'}}" ng-click="selectTabHandler(5)" tabindex="0"><%= StringTable.GetString("CONFIGURATION_SECURITY_SETTING_TITLE")%></a></li>
            </ul>

            <span ng-if="viewModel.responsiveView">
                <hr />
                <ul class="nav navbar-nav userCommands">
                    <li ng-repeat="cmd in userDropdownCommands track by $index" role="presentation" ng-class="{divider: !cmd, disabled: cmd && !cmd.isEnabled()}">
                        <a role="menuitem" href="javascript:void(0)" tabindex="0" ng-click="cmd.invoke();" ng-hide="!cmd" lf-bind-once="cmd.Text"></a>
                    </li>
                    <li role="presentation">
                        <hr />
                        <a role="menuitem" href="{{$root.WAConfig.WABaseUrl || '..'}}/Browse.aspx" tabindex="0" target="_self"><%= StringTable.GetString("GO_TO_DOCUMENTS")%></a>
                    </li>
                </ul>
            </span>

            <div id="showHideMenuButton" ng-show="!viewModel.responsiveView" ng-class="{ 'hideDesktopMenu': !viewModel.responsiveView && !viewModel.showDesktopMenu }" tabindex="0"
                 ng-click="toggleDesktopMenu()" ng-keypress="{ 32: $event.which == 32 && toggleDesktopMenu(), 13: $event.which == 13 && toggleDesktopMenu() }">
                <div ng-if="isRTL">
                    <svg ng-show="viewModel.showDesktopMenu" class="waicon20" wa-icon="caret-right-panel" style="margin-top: 9px;"></svg>
                    <svg ng-show="!viewModel.showDesktopMenu" class="waicon20" wa-icon="caret-left-panel" style="margin-top: 9px;"></svg>
                </div>
                <div ng-if="!isRTL">
                    <svg ng-show="viewModel.showDesktopMenu" class="waicon20" wa-icon="caret-left-panel" style="margin-top: 9px;"></svg>
                    <svg ng-show="!viewModel.showDesktopMenu" class="waicon20" wa-icon="caret-right-panel" style="margin-top: 9px;"></svg>
                </div>
            </div>
        </div>

        <div class="layout-main-panel ng-cloak" ng-class="{ 'mediumView': viewModel.mediumView, 'smallView': viewModel.smallView, 'hideDesktopMenu': !viewModel.responsiveView && !viewModel.showDesktopMenu }">
            <section id="connectionSection" ng-controller="connectionController as connCtrl" ng-show="selectedSection===0">
                <div class="section-title"><%= StringTable.GetString("CONFIGURATION_CONNECTION_SETTING_TITLE")%></div>
                <div class="setting-section" id="repositorySetting">
                    <div class="repository-list" id="repository-list">
                        <table class="table">
                            <thead>
                                <tr>
                                    <th class="default-repo-header"><%= StringTable.GetString("DEFAULT") %></th>
                                    <th class="is-visible-header"><%= StringTable.GetString("REPO_DISPLAY")%></th>
                                    <th class="server-name-header"><%= StringTable.GetString("SERVER_NAME") %></th>
                                    <th class="repo-name-header"><%= StringTable.GetString("REPOS_NAME") %></th>
                                    <th class="conn-option-header"><%= StringTable.GetString("CONNECTION_OPTIONS") %></th>
                                    <th class="use-ssl-header"><%= StringTable.GetString("_USE_SSL")%></th>
                                    <th class="repo-operation-header"></th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr ng-repeat="item in $root.WAConfig.RepoList" id="{{$index}}" class="repo-item" ng-class="{'in-editing':item.IsEditing}">
                                    <td>
                                        <input type="radio" name="DefaultRepo" ng-checked="item.Default" ng-click="connCtrl.DefaultRepoChanged(item)">
                                    </td>
                                    <td>
                                        <span class="for-view">{{item.IsVisible | bool2str}}</span>
                                        <div class="for-edit">
                                            <input type="checkbox" ng-model="item.IsVisible">
                                        </div>
                                    </td>
                                    <td>
                                        <span class="for-view">{{item.ServerName}}</span>
                                        <div class="for-edit">
                                            <input class="form-control" type="text" ng-model="item.ServerName">
                                        </div>
                                    </td>
                                    <td>
                                        <span class="for-view">{{item.RepositoryName}}</span>
                                        <div class="for-edit">
                                            <input class="form-control" type="text" ng-model="item.RepositoryName" style="width: 135px">
                                        </div>
                                    </td>
                                    <td>
                                        <span class="for-view" conn-option-ele="item"></span>
                                        <div class="for-edit" style="width: 300px;">
                                            <select class="form-control" id="connOpt" ng-model="item.ConnOpt" ng-options="_conn.value as _conn.title for _conn in $root.CONNOPTIONS"></select>
                                        </div>
                                    </td>
                                    <td>
                                        <span class="for-view">{{item.UseSSL | bool2str}}</span>
                                        <div class="for-edit">
                                            <input type="checkbox" ng-model="item.UseSSL">
                                        </div>
                                    </td>
                                    <td class="operation-cell">
                                        <div class="for-view">
                                            <button class="btn iconography-primary" ng-click="connCtrl.EditRow(item)" uib-tooltip="<%=StringTable.GetString("EDIT")%>" uib-tooltip-placement="bottom" uib-tooltip-animation="false" uib-tooltip-append-to-body="true" style="box-shadow:none; display:inline-block;">
                                                <svg class="waicon24" wa-icon="edit"></svg>
                                            </button>
                                            <button class="btn iconography-primary" ng-click="connCtrl.RemoveRow(item)" uib-tooltip="<%=StringTable.GetString("REMOVE")%>" uib-tooltip-placement="bottom" uib-tooltip-animation="false" uib-tooltip-append-to-body="true" style="box-shadow:none; display:inline-block;">
                                                <svg class="waicon24" wa-icon="delete"></svg>
                                            </button>
                                        </div>
                                        <div class="for-edit" style="width: inherit;">
                                            <a href="" class="btn btn-primary" ng-click="connCtrl.SaveRow(item)"><%=StringTable.GetString("SAVE")%></a>
                                            <a href="" class="btn btn-default" ng-click="connCtrl.Cancel(item)"><%=StringTable.GetString("CANCEL")%></a>
                                        </div>
                                    </td>
                                </tr>
                                <tr id="AddNewTR" class="in-editing" ng-show="connCtrl.showAddNewRow">
                                    <td></td>
                                    <td>
                                        <input type="checkbox" id="newIsVisible" ng-model="connCtrl.NewIsVisible">
                                    </td>
                                    <td>
                                        <input class="form-control" type="text" id="newServerName" ng-model="connCtrl.NewServerName">
                                    </td>
                                    <td>
                                        <input class="form-control" type="text" id="newRepoName" ng-model="connCtrl.NewRepositoryName" style="width: 135px">
                                    </td>
                                    <td ng-init="connCtrl.NewConnOpt = 2">
                                        <div class="for-edit" style="width: 300px;">
                                            <select class="form-control" id="connOpt" id="newConnOpt" ng-model="connCtrl.NewConnOpt" ng-options="_conn.value as _conn.title for _conn in $root.CONNOPTIONS"></select>
                                        </div>
                                    </td>
                                    <td>
                                        <input type="checkbox" id="newUseSSL" ng-model="connCtrl.NewUseSSL">
                                    </td>
                                    <td class="operation-cell">
                                        <a href="" class="btn btn-primary" ng-click="connCtrl.Add()" ng-disabled="!connCtrl.NewRepositoryName || !connCtrl.NewServerName"><%=StringTable.GetString("SAVE")%></a>
                                        <a href="" class="btn btn-default" ng-click="connCtrl.ResetAdd()"><%=StringTable.GetString("CANCEL")%></a>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <div class="add-new-repository">
                        <a href="" ng-click="connCtrl.NewIsVisible = true; connCtrl.showAddNewRow = true" ng-hide="connCtrl.showAddNewRow"><%=StringTable.GetString("CONFIGURATION_ADD_NEW_REPOSITORY")%></a>
                    </div>
                    <div ng-hide="connCtrl.messagesForRepoValidation | isEmpty" class="repository-validation-messages alert alert-danger">
                        <ul >
                            <li><%=StringTable.GetString("WARNING_PROMPT")%></li>
                            <li ng-repeat="(key, msg) in connCtrl.messagesForRepoValidation" ng-bind-html="msg" wa-alert-embed></li>
                        </ul>
                    </div>
                </div>
                    
                <form name="conectionForm" autocomplete="off" role="form" ng-show="$root.CurrentRepo">
                    <input style="display:none" type="text" id="fakeusernameremembered1"/>
                    <input style="display:none" type="password" id="fakepasswordremembered1"/>
                    <div class="setting-section" id="authenticationSetting">
                        <div>
                            <div class="form-group">
                                <div class="checkbox">
                                    <label class="checkbox-inline">
                                        <input type="checkbox" id="RepositoryPickerCheck" ng-model="$root.WAConfig.ShowRepositoryPicker"><%=StringTable.GetString("SHOW_REPOSITORY_PICKER")%>
                                    </label>
                                </div>
                                <div class="checkbox">
                                    <label class="checkbox-inline">
                                        <input type="checkbox" id="CookieAuthCheck" ng-model="$root.WAConfig.CookieAuthenticationMode" ng-true-value="{{connCtrl.CAM.AnyProfile}}" ng-false-value="{{connCtrl.CAM.Disabled}}" ng-checked="$root.WAConfig.CookieAuthenticationMode != connCtrl.CAM.Disabled" ng-change="connCtrl.ChangeCookieMode()"><%=StringTable.GetString("ALLOW_COOKIE_AUTHENTICATION_REMEMBER_ME")%>
                                    </label>
                                </div>
                                <br />
                            </div>
                            <div class="repository form-group">
                                <select id="repoListSelector" ng-options="_repo as _repo.RepositoryName for _repo in $root.WAConfig.RepoList" ng-model="$root.CurrentRepo">
                                </select>
                            </div>
                        </div>
                    </div>
                </form>

                <div style="margin: -24px 0px 24px 0px;">
                    <ul id="customToolUsers" class="waTabs nav nav-tabs tab-border-bottom">
                        <li ng-class="{ 'active body2': connCtrl.currentList == 'Repository' }">
                            <a ng-click="connCtrl.currentList = 'Repository'" href="javascript:void(0)"><%=StringTable.GetString("ACCESS_TO_REPOSITORY")%></a>
                        </li>
                        <!--
                        <li ng-class="{ 'active body2': connCtrl.currentList == 'Management' }">
                            <a ng-click="connCtrl.currentList = 'Management'" href="javascript:void(0)"><%=StringTable.GetString("ACCESS_TO_MANAGEMENT")%></a>
                        </li>
                        -->
                    </ul>
                </div>

                <div class="setting-section" id="allowDenyList" ng-show="connCtrl.currentList == 'Repository'">
                    <div>
                        <div class="form-group">
                            <label class="label-for-control"><%=StringTable.GetString("LF_ACCOUNT_HEADER")%></label>
                            <div class="radio-group">
                                <label class="radio-inline">
                                    <input type="radio" name="lfAuth" id="lfAuth_Allowed" ng-model="$root.CurrentRepo.AllowLaserficheAccounts" ng-value="true" ng-change="connCtrl.SaveTrusteeList()">
                                    <%=StringTable.GetString("ALLOWED")%></label>
                                <label class="radio-inline">
                                    <input type="radio" name="lfAuth" id="lfAuth_Denied" ng-model="$root.CurrentRepo.AllowLaserficheAccounts" ng-value="false" ng-change="connCtrl.SaveTrusteeList()">
                                    <%=StringTable.GetString("DENIED")%></label>
                            </div>
                        </div>
                        <div class="form-group" ng-show="$root.CurrentRepo">
                            <div class="trustee-group">
                                <label for="addLaserficheAccount"><%=StringTable.GetString("EXCEPTIONS_LABEL")%></label>
                                <input type="text" id="addLaserficheAccount" name="addLaserficheAccount" ng-model="connCtrl.newRepositoryLaserficheTrusteeName" ng-enter="connCtrl.AddNewRepositoryLaserficheTrustee()">
                                <button type="button" id="addLfTrusteeBtn" class="btn btn-primary" ng-click="connCtrl.AddNewRepositoryLaserficheTrustee()" ng-disabled="!connCtrl.newRepositoryLaserficheTrusteeName"><%=StringTable.GetString("ADD_USER")%></button>
                                <ul class="trusteeList">
                                    <li ng-repeat="trustee in $root.CurrentRepo.RepositoryTrusteeList | filter:{ TrusteeType: 'LaserficheTrustee' }"><span class="trustee-name">{{trustee.TrusteeName}}</span><span class="icon icon-16 remove-icon" ng-click="connCtrl.RemoveRepositoryTrustee(trustee)"></span></li>
                                </ul>
                            </div>
                        </div>

                        <div class="form-group" style="margin-top: 24px;">
                            <label class="label-for-control"><%=StringTable.GetString("WINDOWS_ACCOUNT_HEADER")%></label>
                            <div class="radio-group">
                                <label class="radio-inline">
                                    <input type="radio" name="winAuth" id="winAuth_Allowed" ng-model="$root.CurrentRepo.AllowWindowsAccounts" ng-value="true" ng-change="connCtrl.SaveTrusteeList()"><%=StringTable.GetString("ALLOWED")%></label>
                                <label class="radio-inline">
                                    <input type="radio" name="winAuth" id="winAuth_Denied" ng-model="$root.CurrentRepo.AllowWindowsAccounts" ng-value="false" ng-change="connCtrl.SaveTrusteeList()"><%=StringTable.GetString("DENIED")%></label>
                            </div>
                        </div>
                        <div class="form-group" ng-show="$root.CurrentRepo">
                            <div class="trustee-group">
                                <label for="addWindowsAccount"><%=StringTable.GetString("EXCEPTIONS_LABEL")%></label>
                                <input type="text" id="addWindowsAccount" name="addWindowsAccount" ng-model="connCtrl.newRepositoryWindowsTrusteeName" ng-enter="connCtrl.AddNewRepositoryWindowsTrustee()">
                                <button type="button" id="addWinTrusteeBtn" class="btn btn-primary" ng-click="connCtrl.AddNewRepositoryWindowsTrustee()" ng-disabled="!connCtrl.newRepositoryWindowsTrusteeName"><%=StringTable.GetString("ADD_USER")%></button>
                                <ul class="trusteeList">
                                    <li ng-repeat="trustee in $root.CurrentRepo.RepositoryTrusteeList | filter:{ TrusteeType: 'WindowsTrustee' }"><span class="trustee-name">{{trustee.TrusteeName}}</span><span class="icon icon-16 remove-icon" ng-click="connCtrl.RemoveRepositoryTrustee(trustee)"></span></li>
                                </ul>
                            </div>
                        </div>
                                
                        <div ng-show="$root.CurrentRepo.RepositoryTrusteeList &amp;&amp; $root.CurrentRepo.RepositoryTrusteeList.length > 0">
                            <a href="javacript:void(0)" id="VerifyRepositoryTrusteeList" ng-click="connCtrl.VerifyRepositoryTrustees()"><%= StringTable.GetString("VERIFY_ACCOUNT_LIST")%></a>
                            <span ng-show="connCtrl.verifyingRepositoryAccounts" class="spin-wrapper" ><b class="icon-spin icon-spinner-small" ></b><%= StringTable.GetString("VERIFYING")%></span>
                            <span class="validation-status verified" ng-show="$root.CurrentRepo.RepositoryTrusteesVerifiedFront">
                                <svg class="waicon24" wa-icon="success"></svg>
                                <%= StringTable.GetString("VERIFIED")%></span>
                        </div>
                        <div class="alert alert-danger embed-alert" ng-show="$root.CurrentRepo.repositoryTrusteesVerifyMessage" ng-bind-html="$root.CurrentRepo.repositoryTrusteesVerifyMessage"></div>
                    </div>
                </div>

                <!--
                <div class="setting-section" id="managementAccessList" ng-show="connCtrl.currentList == 'Management'">
                    <div>
                        <div class="form-group trustee-list-title">
                            <label class="label-for-control">
                                <%=StringTable.GetString("LF_REPO_ACCOUNT_HEADER")%>
                                <span class="note"><%=StringTable.GetString("LF_REPO_USERS_AND_GROUPS")%></span>
                            </label>
                            <div class="radio-group">
                                <label class="radio-inline">
                                    <input type="radio" name="management_lfAuth" id="management_lfAuth_Allowed" ng-model="$root.CurrentRepo.AllowManagementLaserficheAccounts" ng-value="true" ng-change="connCtrl.SaveTrusteeList()">
                                    <%=StringTable.GetString("ALLOWED")%></label>
                                <label class="radio-inline">
                                    <input type="radio" name="management_lfAuth" id="management_lfAuth_Denied" ng-model="$root.CurrentRepo.AllowManagementLaserficheAccounts" ng-value="false" ng-change="connCtrl.SaveTrusteeList()">
                                    <%=StringTable.GetString("DENIED")%></label>
                            </div>
                        </div>
                        <div class="form-group" ng-show="$root.CurrentRepo">
                            <div class="trustee-group">
                                <label for="addLaserficheAccount"><%=StringTable.GetString("EXCEPTIONS_LABEL")%></label>
                                <input type="text" id="addManagementLaserficheAccount" name="addManagementLaserficheAccount" ng-model="connCtrl.newManagementLaserficheTrusteeName" ng-enter="connCtrl.AddNewManagementLaserficheTrustee()">
                                <button type="button" id="addManagementLfTrusteeBtn" class="btn btn-primary" ng-click="connCtrl.AddNewManagementLaserficheTrustee()" ng-disabled="!connCtrl.newManagementLaserficheTrusteeName"><%=StringTable.GetString("ADD_ACCOUNT")%></button>
                                <ul class="trusteeList">
                                    <li ng-repeat="trustee in $root.CurrentRepo.ManagementTrusteeList | filter:{ TrusteeType: 'LaserficheTrustee' }"><span class="trustee-name">{{trustee.TrusteeName}}</span><span class="icon icon-16 remove-icon" ng-click="connCtrl.RemoveManagementTrustee(trustee)"></span></li>
                                </ul>
                            </div>
                        </div>

                        <div class="form-group trustee-list-title" style="margin-top: 24px;">
                            <label class="label-for-control">
                                <%=StringTable.GetString("WINDOWS_ACCOUNT_HEADER")%>
                                <span class="note"><%=StringTable.GetString("USERS_ONLY")%></span>
                            </label>
                            <div class="radio-group">
                                <label class="radio-inline">
                                    <input type="radio" name="management_winAuth" id="management_winAuth_Allowed" ng-model="$root.CurrentRepo.AllowManagementWindowsAccounts" ng-value="true" ng-change="connCtrl.SaveTrusteeList()"><%=StringTable.GetString("ALLOWED")%></label>
                                <label class="radio-inline">
                                    <input type="radio" name="management_winAuth" id="management_winAuth_Denied" ng-model="$root.CurrentRepo.AllowManagementWindowsAccounts" ng-value="false" ng-change="connCtrl.SaveTrusteeList()"><%=StringTable.GetString("DENIED")%></label>
                            </div>
                        </div>
                        <div class="form-group" ng-show="$root.CurrentRepo">
                            <div class="trustee-group">
                                <label for="addWindowsAccount"><%=StringTable.GetString("EXCEPTIONS_LABEL")%></label>
                                <input type="text" id="addManagementWindowsAccount" name="addManagementWindowsAccount" ng-model="connCtrl.newManagementWindowsTrusteeName" ng-enter="connCtrl.AddNewManagementWindowsTrustee()">
                                <button type="button" id="addManagementWinTrusteeBtn" class="btn btn-primary" ng-click="connCtrl.AddNewManagementWindowsTrustee()" ng-disabled="!connCtrl.newManagementWindowsTrusteeName"><%=StringTable.GetString("ADD_USER")%></button>
                                <ul class="trusteeList">
                                    <li ng-repeat="trustee in $root.CurrentRepo.ManagementTrusteeList | filter:{ TrusteeType: 'WindowsTrustee' }"><span class="trustee-name">{{trustee.TrusteeName}}</span><span class="icon icon-16 remove-icon" ng-click="connCtrl.RemoveManagementTrustee(trustee)"></span></li>
                                </ul>
                            </div>
                        </div>
                                
                        <div ng-show="$root.CurrentRepo.ManagementTrusteeList &amp;&amp; $root.CurrentRepo.ManagementTrusteeList.length > 0">
                            <a href="javascript:void(0)" id="VerifyManagementTrusteeList" ng-click="connCtrl.VerifyManagementTrustees()"><%= StringTable.GetString("VERIFY_ACCOUNT_LIST")%></a>
                            <span ng-show="connCtrl.verifyingManagementAccounts" class="spin-wrapper" ><b class="icon-spin icon-spinner-small" ></b><%= StringTable.GetString("VERIFYING")%></span>
                            <span class="validation-status verified" ng-show="$root.CurrentRepo.ManagementTrusteesVerifiedFront">
                                <svg class="waicon24" wa-icon="success"></svg>
                                <%= StringTable.GetString("VERIFIED")%></span>
                        </div>
                        <div class="alert alert-danger embed-alert" ng-show="$root.CurrentRepo.managementTrusteesVerifyMessage" ng-bind-html="$root.CurrentRepo.managementTrusteesVerifyMessage"></div>
                    </div>
                </div>
                -->
                <div class="setting-button-group">
                    <button class="save-button btn btn-primary" ng-disabled="!(conectionForm.$dirty && !conectionForm.$invalid)" ng-click="connCtrl.Save()" lf-default><%= StringTable.GetString("SAVE")%></button>
                    <button class="cancel-button btn" ng-disabled="!(conectionForm.$dirty)" ng-click="connCtrl.CancelClick()"><%= StringTable.GetString("CANCEL")%></button>
                </div>
            </section>

            <section class="settings-section" id="settingsSection" ng-controller="appSettingController as appSettingCtrl" ng-show="selectedSection===1">
                <div class="section-title"><%= StringTable.GetString("CONFIGURATION_APPLICATION_SETTING_TITLE")%></div>
                <form name="appSettingForm" role="form">
                    <input style="display:none" type="text" id="fakeusernameremembered2"/>
                    <input style="display:none" type="password" id="fakepasswordremembered2"/>
                    <!-- Email settings -->
                    <div class="setting-section" ng-init="appSettingCtrl.needPassword = (!!$root.WAConfig.EWSUser)">
                        <div class="setting-title"><%= StringTable.GetString("EMAIL_PROMPT")%></div>
                        <div class="setting-content">
                            <div class="form-group">
                                <label for="hostLocation" class="label-for-control"><%=StringTable.GetString("SMTP_SERVER_HEADER")%></label><input type="text" id="hostLocation" class="form-control" ng-model="$root.WAConfig.SMTPHostLocation">
                                <span class="validation-status" ng-class="{'verified': $root.WAConfig.IsSMTPVerified}" ng-show="appSettingCtrl.ShowSMTPVerified">
                                    <svg class="waicon24" wa-icon="success"></svg>
                                    <%= StringTable.GetString("VERIFIED")%>
                                </span>
                                <!-- <span class="validation-status" ng-class="{'verified': $root.WAConfig.IsSMTPVerified}" ng-show="appSettingCtrl.ShowSMTPVerified"><%= StringTable.GetString("NOT_VERIFIED")%></span> -->
                                <a href="" class='verify' ng-click="appSettingCtrl.VerifySMTPSetting()" ng-hide="appSettingCtrl.verifyingSMTP || !$root.WAConfig.SMTPHostLocation">{{$root.Localize($root.WAConfig.IsSMTPVerified? "RE_VERIFY": "VERIFY")}}</a>
                                <span ng-show="appSettingCtrl.verifyingSMTP" class="spin-wrapper" ><b class="icon-spin icon-spinner-small" ></b><%= StringTable.GetString("VERIFYING")%></span>
                                <div class="note" style="margin-left: 20px; margin-top: 10px;"><%= StringTable.GetString("SMTP_CONFIG_HELPER_TEXT")%></div>
                            </div>
                            <div class="form-group">
                                <label for="replyAddress" class="label-for-control"><%=StringTable.GetString("REPLY_ADDRESS_HEADER")%><span class="icon icon-16 help-icon" uib-tooltip-placement="bottom" uib-tooltip-append-to-body ="true"  uib-tooltip='<%=StringTable.GetString("TOOLTIP_REPLY_ADDRESS")%>'></span></label><input type="email" id="replyAddress" class="form-control" ng-model="$root.WAConfig.ReplyEmail">
                            </div>
                            <div class="form-group">
                                <label for="replyDisplyName" class="label-for-control"><%=StringTable.GetString("REPLY_DISPLAY_NAME_HEADER")%></label><input type="text" id="replyDisplayName" class="form-control" ng-model="$root.WAConfig.ReplyDisplayName">
                            </div>
                            <div class="form-group">
                                <div class="checkbox">
                                    <label class="checkbox-inline">
                                        <input type="checkbox" id="smtpEnableSSL" ng-model="$root.WAConfig.SMTPUseSSL"><%=StringTable.GetString("ENABLE_SSL")%></label>
                                </div>
                            </div>
                            <div class="form-group">
                                <div class="checkbox">
                                    <label class="checkbox-inline">
                                        <input type="checkbox" id="passwordRequired" ng-model="$root.WAConfig.PasswordRequired" ng-true-value="'Yes'" ng-false-value="'No'"><%=StringTable.GetString("SMTP_PASSWORD_REQUIRED_HEADER")%></label>
                                </div>
                                <fieldset id="smtp-account-info" ng-show="$root.WAConfig.PasswordRequired == 'Yes'">
                                    <div class="form-group">
                                    <!-- This dummy input field stops Chrome autocomplete -->
                                    <input style="display:none" type="password" name="whatever" autocomplete="new-password"/> 
                                        <label for="smtpUsername" class="label-for-control"><%=StringTable.GetString("USERNAME_HEADER")%></label><input type="text" id="smtpUsername" ng-required="$root.WAConfig.PasswordRequired == 'Yes'" ng-model="$root.WAConfig.SMTPUser">
                                    </div>
                                    <div class="form-group">
                                        <label for="smtpPassword" class="label-for-control"><%=StringTable.GetString("PASSWORD_HEADER")%></label><input type="password" id="smtpPassword" ng-required="$root.WAConfig.PasswordRequired == 'Yes'" ng-model="$root.WAConfig.SMTPPassword">
                                    </div>
                                </fieldset>
                            </div>
                            <fieldset id="configFileUploadSettingLocation" class="hide">
                                <div class="form-group">
                                    <label for="fileUploadSettingsLocation"><%=StringTable.GetString("UPLOAD_SETTING_LOCATION")%></label><input type="text" id="fileUploadSettingsLocation" class="form-control">
                                </div>
                            </fieldset>
                            <%--<div class="form-group" style="margin-top: 24px;">
                                <label for="ewsLocation" class="label-for-control"><%=StringTable.GetString("EWS_LOCATION_HEADER")%></label><input type="text" id="ewsLocation" class="form-control" ng-model="$root.WAConfig.EWSUrl">
                                <a href="" class="verify-url" ng-click="appSettingCtrl.FindEWSUrl()"><%=StringTable.GetString("FIND_URL")%></a>
                            </div>
                            <div class="form-group">
                                <div class="checkbox">
                                    <label class="checkbox-inline">
                                        <input type="checkbox" id="ewsCredentialsRequired" ng-model="appSettingCtrl.needPassword" ng-click="appSettingCtrl.ChangeCredentials($event)"><%=StringTable.GetString("EXCHANGE_PASSWORD_REQUIRED_HEADER")%></label>
                                </div>
                            </div>
                            <fieldset id="ewsCredentials" ng-show="appSettingCtrl.needPassword">
                                <div class="form-group">
                                    <label for="ewsUsername" class="label-for-control"><%=StringTable.GetString("USERNAME_HEADER")%></label><input type="text" id="ewsUsername" class="form-control" ng-model="$root.WAConfig.EWSUser" ng-required="appSettingCtrl.needPassword">
                                </div>
                                <div class="form-group">
                                    <label for="ewsPassword" class="label-for-control"><%=StringTable.GetString("PASSWORD_HEADER")%></label><input type="password" id="ewsPassword" class="form-control" ng-model="$root.WAConfig.EWSPassword" ng-required="appSettingCtrl.needPassword">
                                </div>
                            </fieldset>--%>
                            <div class="alert alert-danger embed-alert" wa-alert-embed="" ng-show="appSettingCtrl.smtpErrMsg">
                                <span>{{appSettingCtrl.smtpErrMsg}}</span>
                            </div>
                        </div>
                    </div>

                    <div class="setting-section">
                        <div class="setting-title"><%= StringTable.GetString("IDLE_DISCONNECT")%></div>
                        <div class="setting-content">
                            <div class="form-group">
                                <div class="checkbox">
                                    <label class="checkbox-inline">
                                        <input type="checkbox" id="IdleTimeoutCheck" ng-model="$root.WAConfig.UseRepositoryIdleDisconnect"><%=StringTable.GetString("USE_REPOSITORY_IDLE_DISCONNECT")%>
                                    </label>
                                </div>
                                <div class="note" style="margin-left: 20px; margin-top: 10px;"><%= StringTable.GetString("IDLE_DISCONNECT_WARNING")%></div>
                            </div>
                        </div>
                    </div>

                    <!-- Configuration page -->
                    <div class="setting-section">
                        <div class="setting-title"><%= StringTable.GetString("CONFIG_PAGE_ACCESS")%></div>
                        <div class="setting-content">
                            <div class="form-group">
                                <div class="checkbox">
                                    <label class="checkbox-inline">
                                        <input type="checkbox" id="remoteAccess" ng-model="$root.WAConfig.AllowRemoteAccess"><%= StringTable.GetString("ALLOW_REMOTE_ACCESS")%>
                                    </label>
                                </div>
                                <div class="note" style="margin-left: 20px; margin-top: 10px;"><%= StringTable.GetString("REMOTE_ACCESS_WARNING")%></div>

                                <%--<fieldset ng-show="$root.WAConfig.AllowRemoteAccess">
                                    <div class="note"><%= StringTable.GetString("REMOTE_ACCESS_WARNING")%></div>
                                    <div class="form-group" ng-init="appSettingCtrl.usingLocalAdmins = !$root.WAConfig.AdminGroup; appSettingCtrl.specifiedGroup = $root.WAConfig.AdminGroup">
                                        <div class="radio">
                                            <label class="radio-inline">
                                                <input type="radio" id="localAdmins" name="accountType" ng-model="appSettingCtrl.usingLocalAdmins" ng-value="true"><%= StringTable.GetString("LOCAL_ADMINS")%>
                                            </label>
                                        </div>
                                        <div class="radio">
                                            <label class="radio-inline">
                                                <input type="radio" id="specifiedAdmins" name="accountType" ng-model="appSettingCtrl.usingLocalAdmins" ng-value="false"><%= StringTable.GetString("SPECIFIED_WINDOWS_GROUP")%>
                                            </label>
                                            <input type="text" id="specifiedGroupName" ng-model="appSettingCtrl.specifiedGroup" ng-required="!appSettingCtrl.usingLocalAdmins &amp;&amp; $root.WAConfig.AllowRemoteAccess" ng-disabled="appSettingCtrl.usingLocalAdmins">
                                            <div class="note" ng-show="!appSettingCtrl.usingLocalAdmins"><%= StringTable.GetString("ADMIN_GROUP_HINT")%></div>
                                        </div>
                                    </div>
                                </fieldset>--%>
                            </div>
                        </div>
                    </div>
                    <div class="setting-button-group">
                        <button class="save-button btn btn-primary" ng-disabled="!appSettingForm.$dirty || appSettingForm.$invalid" ng-click="appSettingCtrl.Save()" lf-default><%= StringTable.GetString("SAVE")%></button>
                    </div>
                </form>
            </section>

            <ul lf-context-menu="getMetadataTabContextMenuItems()" class="waTabs nav nav-tabs tab-border-bottom" id="externalSection" role="tablist" ng-show="selectedSection===2">
                <li ng-class="{ 'active body': !externalSection }"  role="presentation">
                    <a ng-click="externalSection = 0;" ng-href="{{'#externalSection'}}" style="cursor: pointer" role="tab" aria-selected="true">
                        <div><%= StringTable.GetString("GENERAL_SERVICES")%></div>
                    </a>
                </li>
                <li ng-class="{ 'active body': externalSection == 1 }" role="presentation">
                    <a ng-click="externalSection = 1;" ng-href="{{'#externalSection'}}" style="cursor: pointer" role="tab" aria-selected="true">
                        <div><%= StringTable.GetString("IMPORT_SERVICES")%></div>
                    </a>
                </li>
                <li ng-class="{ 'active body': externalSection == 2 }" role="presentation">
                    <a ng-click="externalSection = 2;" ng-href="{{'#externalSection'}}" style="cursor: pointer" role="tab" aria-selected="true">
                        <div><%= StringTable.GetString("LOCATION_SERVICES")%></div>
                    </a>
                </li>
            </ul>

            <section class="external-section" id="externalSectionInner" ng-show="selectedSection===2 && !externalSection" ng-controller="externalController as extCtrl" ng-init="extCtrl.container = '#externalSectionInner'">
                <form role="form" name="externalForm">
                    <input style="display:none" type="text" id="fakeusernameremembered3"/>
                    <input style="display:none" type="password" id="fakepasswordremembered3"/>
                    <div><%=StringTable.GetString("GENERAL_SERVICES_CONFIG")%> <a class="cloudImportLearnMoreLink" href="<%=ConfigHelpUrlFormatter.Replace("{1}", "content/integrate-web-client-services.htm")%>" target="_blank"><%=StringTable.GetString("LEARN_MORE")%></a></div>

                    <div class="setting-section">
                        <div class="setting-title"><Lf:Localizer runat="server" Key="WEB_ACCESS_BASE_URL" /></div>
                        <div class="setting-content">
                            <div class="form-group">
                                <input type="url" id="waServerUrl" class="form-control" ng-model="$root.WAConfig.WABaseUrl" placeholder="{{getProtocolHint() + '://<%=StringTable.GetString("SERVER_PLACEHOLDER")%>/laserfiche'}}"
                                    ng-required="$root.WAConfig.LFDSEnabled || $root.WAConfig.SocialBPMEnabled || $root.WAConfig.OwaEnabled || $root.WAConfig.MapsEnabled">
                            </div>
                        </div>
                    </div>

                    <div class="setting-section" id="httpsSetting">
                        <div class="setting-title"><Lf:Localizer runat="server" Key="HTTPS_REDIRECTION" /></div>
                        <div class="setting-content">
                            <div class="form-group">
                                <input type="checkbox" ng-model="$root.WAConfig.HttpsRedirect" bootstrap-switch>
                                <span ng-show="$root.WAConfig.HttpsRedirect"><%=StringTable.GetString("HTTPS_REDIRECTION_EXP")%></span>
                            </div>
                        </div>
                    </div>
                    <div class="setting-section">
                        <div class="setting-title"><%= StringTable.GetString("_CONFIG_LFDS")%></div>
                        <div class="setting-content">
                            <div class="form-group">
                                <input type="checkbox" ng-model="$root.WAConfig.LFDSEnabled" bootstrap-switch>
                            </div>
                            <div class="form-group" ng-show="$root.WAConfig.LFDSEnabled">
                                <label for="lfdsIssuerUrl" class="label-for-control"><%=StringTable.GetString("LFDS_ISSUER_URL")%></label>
                                <input type="url" id="lfdsIssuerUrl" class="form-control" ng-model="$root.WAConfig.LFDSIssuerUrl"
                                    placeholder="https://<%=StringTable.GetString("SERVER_PLACEHOLDER")%>/LFDSSTS/"
                                    ng-required="$root.WAConfig.LFDSEnabled" />
                                <span class="validation-status" ng-class="{'verified': extCtrl.LFDSVerified}" ng-show="extCtrl.LFDSVerified">
                                    <svg class="waicon24" wa-icon="success"></svg>
                                    <%= StringTable.GetString("VERIFIED")%>
                                </span>
                                <a href="javascript:void(0);" ng-click="extCtrl.VerifyLFDS()" ng-if="!$root.WAConfig.LFDSExtraEndpoint" ng-hide="extCtrl.verifyingLFDS || !$root.WAConfig.LFDSIssuerUrl"><%=StringTable.GetString("VERIFY")%></a>
                                <span ng-show="extCtrl.verifyingLFDS" ><i class="icon-spinner-small icon-spin" ></i><%= StringTable.GetString("VERIFYING")%></span>
                            </div>
                            <div ng-show="$root.WAConfig.LFDSEnabled" class="checkbox">
                                <label class="checkbox-inline">
                                    <input type="checkbox" id="lfdsUseSSO" ng-model="$root.WAConfig.LFDSUseSSO"><%=StringTable.GetString("LFDS_USE_SSO")%>
                                </label>
                            </div>
                            <div class="alert alert-warning embed-alert" ng-show="extCtrl.lfdsWarnMsg">
                                <span ng-bind-html="extCtrl.lfdsWarnMsg"></span>
                            </div>
                            <div class="alert alert-danger embed-alert" ng-show="extCtrl.lfdsErrMsg">
                                <span ng-bind-html="extCtrl.lfdsErrMsg"></span>
                                <a href="javascript:void(0);" ng-show="extCtrl.lfdsErr" ng-click="OpenErrorDlg(extCtrl.lfdsErr)"><%=StringTable.GetString("MORE_DETAILS")%></a>
                            </div>
                            <div class="alert alert-warning embed-alert" ng-show="!extCtrl.lfdsWarnMsg && !extCtrl.lfdsErrMsg && extCtrl.refreshAppPoolWarning">
                                <span ng-bind-html="extCtrl.refreshAppPoolWarning"></span>
                            </div>
                        </div>
                    </div>
                    <div class="setting-section">
                        <div class="setting-title"><%= StringTable.GetString("CONFIGURATION_FILE_SHARE")%></div>
                        <div class="setting-content">
                            <div class="form-group">
                                <input type="checkbox" ng-model="$root.WAConfig.FileShareEnabled" bootstrap-switch>
                            </div>
                        </div>
                        <div class="setting-content" ng-show="$root.WAConfig.FileShareEnabled">
                            <div class="form-group">
                                <label for="fsApiKey" class="label-for-control"><%=StringTable.GetString("FILE_SHARE_API_KEY")%></label>
                                <input type="password" id="fsApiKey" ng-model="$root.WAConfig.FileShareApiKey" ng-required="$root.WAConfig.FileShareEnabled">
                            </div>
                            <div class="form-group">
                                <label for="fsRegion" class="label-for-control"><%=StringTable.GetString("REGION")%></label>
                                <select ng-model="$root.WAConfig.FileShareRegion" ng-required="$root.WAConfig.FileShareEnabled" ng-options="environment for environment in environments" ng-init="$root.WAConfig.FileShareRegion = $root.WAConfig.FileShareRegion || 'laserfiche.com'"></select>
                                <button type="button" class="btn btn-default" ng-click="extCtrl.VerifyFileShareApiKey()" ng-class="{ 'disabled' : !$root.WAConfig.FileShareRegion || !$root.WAConfig.FileShareApiKey }"><%=StringTable.GetString("VERIFY")%></button>
                                <span ng-show="extCtrl.verifyingFileShareApiKey" ><i class="icon-spinner-small icon-spin" ></i></span>
                                <span class="validation-status" ng-class="{'verified': extCtrl.FileShareApiKeyVerified}" ng-show="extCtrl.FileShareApiKeyVerified">
                                    <svg class="waicon24" wa-icon="success"></svg>
                                    <%= StringTable.GetString("VERIFIED")%>
                                </span>
                                <br />
                            </div>
                            <div class="alert alert-danger embed-alert" ng-show="extCtrl.fileShareApiKeyVerificationError">
                                <span ng-bind-html="extCtrl.fileShareApiKeyVerificationError"></span>
                            </div>
                        </div>
                    </div>
                    <div class="setting-section">
                        <div class="setting-title"><%= StringTable.GetString("_AUDIT_TRAIL_SERVER")%></div>
                        <div class="setting-content">
                            <div class="form-group">
                                <input type="checkbox" ng-model="$root.WAConfig.AuditEnabled" bootstrap-switch>
                            </div>
                            <div class="form-group" ng-show="$root.WAConfig.AuditEnabled">
                                <label for="auditTrailServer" class="label-for-control"><%=StringTable.GetString("AUDIT_TRAIL_SERVER_URL_PROMPT")%></label><input type="url" id="auditTrailServer" ng-model="$root.WAConfig.AuditTrailServer" placeholder="{{getProtocolHint() + '://<%=StringTable.GetString("SERVER_PLACEHOLDER")%>/AuditTrail'}}">
                            </div>
                        </div>
                    </div>
                    <div class="setting-section">
                        <div class="setting-title"><%= StringTable.GetString("MOBILE_SERVER")%></div>
                        <div class="setting-content">
                            <div class="form-group">
                                <input type="checkbox" ng-model="$root.WAConfig.MobileEnabled" bootstrap-switch>
                            </div>
                            <div class="form-group" ng-show="$root.WAConfig.MobileEnabled">
                                <label for="mobileServer" class="label-for-control"><%=StringTable.GetString("MOBILE_SERVER_URL_PROMPT")%></label><input type="url" id="mobileServer" ng-model="$root.WAConfig.MobileServer" placeholder="{{getProtocolHint() + '://<%=StringTable.GetString("SERVER_PLACEHOLDER")%>/Mobile'}}">
                            </div>
                        </div>
                    </div>
                    <div class="setting-section">
                        <div class="setting-title"><%= StringTable.GetString("_CONFIG_DCC")%></div>
                        <div class="setting-content">
                            <div class="form-group">
                                <input type="checkbox" ng-model="$root.WAConfig.DCCEnabled" bootstrap-switch>
                            </div>
                            <div class="form-group" ng-show="$root.WAConfig.DCCEnabled">
                                <label for="schedulerName" class="label-for-control"><%=StringTable.GetString("DCC_SCHEDULER_NAME")%></label>
                                <input type="text" id="schedulerName" class="form-control" ng-model="$root.WAConfig.DCCSchedulerName" placeholder="<%=StringTable.GetString("SERVER_PLACEHOLDER")%>" ng-required="$root.WAConfig.DCCEnabled"/>
                                <span class="validation-status" ng-class="{'verified': extCtrl.DCCVerified}" ng-show="extCtrl.DCCVerified">
                                    <svg class="waicon24" wa-icon="success"></svg>
                                    <%= StringTable.GetString("VERIFIED")%>
                                </span>
                                <a href="" ng-click="extCtrl.VerifyDCC()" ng-hide="extCtrl.verifyingDCC || !$root.WAConfig.DCCSchedulerName"><%=StringTable.GetString("VERIFY")%></a>
                                <span ng-show="extCtrl.verifyingDCC" ><i class="icon-spin icon-spinner-small" ></i><%= StringTable.GetString("VERIFYING")%></span>
                            </div>
                            <div class="form-group" ng-show="$root.WAConfig.DCCEnabled">
                                <label for="schedulerPort" class="label-for-control"><%=StringTable.GetString("DCC_PORT_NUMBER")%></label><input type="number" id="schedulerPort" class="form-control" ng-model="$root.WAConfig.DCCSchedulerPort" ng-required="$root.WAConfig.DCCEnabled">
                            </div>
                            <div class="alert alert-danger embed-alert" ng-show="extCtrl.dccErrMsg">
                                <span ng-bind-html="extCtrl.dccErrMsg"></span>
                                <a href="" ng-show="extCtrl.dccErr" ng-click="OpenErrorDlg(extCtrl.dccErr)"><%=StringTable.GetString("MORE_DETAILS")%></a>
                            </div>
                        </div>
                    </div>
                    <div class="setting-section">
                        <div class="setting-title"><%= StringTable.GetString("DOCUSIGN_CONFIG_LABEL")%></div>
                        <div class="setting-content">
                            <div class="form-group">
                                <input type="checkbox" ng-model="$root.WAConfig.DocusignEnabled" bootstrap-switch>
                            </div>
                        </div>
                        <div class="setting-content" ng-show="$root.WAConfig.DocusignEnabled">
                            <div class="form-group">
                                <label for="dsAccountId" class="label-for-control"><%=StringTable.GetString("DOCUSIGN_ACCOUNT_ID")%></label>
                                <input type="text" id="dsAccountId" ng-model="$root.WAConfig.DSAPIAccountId" ng-required="$root.WAConfig.DocusignEnabled">
                            </div>
                            <div class="form-group">
                                <input style="display:none" type="password" name="whatever" autocomplete="new-password" /> 
                                <label for="dsUserName" class="label-for-control"><%=StringTable.GetString("EMAIL_PROMPT")%></label>
                                <input type="text" id="dsUserName" ng-model="$root.WAConfig.DSAPIUserEmail" ng-required="$root.WAConfig.DocusignEnabled">
                            </div>
                            <div class="form-group">
                                <label for="dsPassword" class="label-for-control"><%=StringTable.GetString("DOCUSIGN_APP_PASSWORD")%></label>
                                <input type="password" id="dsPassword" ng-model="$root.WAConfig.DSPassword" ng-required="$root.WAConfig.DocusignEnabled">
                            </div>
                        </div>
                    </div>
                    <%--div class="setting-section">
                        <div class="setting-title"><%= StringTable.GetString("CONFIG_SOCIAL_BPM")%></div>
                        <div class="setting-content">
                            <div class="form-group">
                                <input type="checkbox" ng-model="$root.WAConfig.SocialBPMEnabled" bootstrap-switch>
                            </div>
                            <div class="form-group" ng-show="$root.WAConfig.SocialBPMEnabled">
                                <label for="socialBpmServerUrl" class="label-for-control"><%=StringTable.GetString("SOCIAL_BPM_BASE_URL")%></label><input type="url" id="socialBpmServerUrl" class="form-control" ng-model="$root.WAConfig.SocialBPMBaseUrl" placeholder="{{getProtocolHint() + '://<%=StringTable.GetString("SERVER_PLACEHOLDER")%>/Discussions'}}">
                            </div>
                            <div class="form-group" ng-show="$root.WAConfig.SocialBPMEnabled">
                                <button type="button" class="btn btn-default" ng-click="extCtrl.VerifySocialBPM()" ng-class="{ 'disabled' : extCtrl.verifyingSocialBPM || !$root.WAConfig.SocialBPMBaseUrl }" ng-disabled="!$root.WAConfig.SocialBPMEnabled"><%=StringTable.GetString("CONNECT")%></button>
                                <span ng-show="extCtrl.verifyingSocialBPM" ><i class="icon-spinner-small icon-spin" ></i></span>
                                <span class="validation-status" ng-class="{'verified': extCtrl.SocialBPMVerified}" ng-show="extCtrl.SocialBPMVerified">
                                    <svg class="waicon24" wa-icon="success"></svg>
                                    <%= StringTable.GetString("CONNECTED")%>
                                </span>
                                <span class="note"><%=StringTable.GetString("SOCIAL_BPM_CONNECT_REMINDER")%></span>
                            </div>
                            <div class="alert alert-danger embed-alert" ng-show="extCtrl.socialBpmErrMsg">
                                <span ng-bind-html="extCtrl.socialBpmErrMsg"></span>
                                <a href="" ng-show="extCtrl.socialBpmErr" ng-click="OpenErrorDlg(extCtrl.socialBpmErr)"><%=StringTable.GetString("MORE_DETAILS")%></a>
                            </div>
                        </div>
                    </%--div>
                    <%--<div class="setting-section">
                        <div class="setting-title"><Lf:Localizer runat="server" Key="_OFFICE_WEB_APPS_SERVER" /></div>
                        <div class="setting-content">
                            <div class="form-group">
                                <input type="checkbox" ng-model="$root.WAConfig.OwaEnabled" bootstrap-switch>
                            </div>
                            <div class="form-group" ng-show="$root.WAConfig.OwaEnabled">
                                <label for="officeUrl" class="label-for-control"><%=StringTable.GetString("_OFFICE_WEB_APPS_URL_PROMPT")%></label>
                                <input type="url" id="officeUrl" class="form-control" ng-model="$root.WAConfig.OfficeUrl"
                                    placeholder="{{getProtocolHint() + '://<%=StringTable.GetString("SERVER_PLACEHOLDER")%>/'}}"
                                    ng-required="$root.WAConfig.OwaEnabled" />
                            </div>
                            <div class="form-group" ng-show="$root.WAConfig.OwaEnabled">
                                <label><input type="checkbox" ng-model="$root.WAConfig.OwaUseInternal" /><%=StringTable.GetString("INTERNAL_ONLY") %></label>--%>
                                <%-- SCR 156809 --%>
                                <%--<br />
                                <label><input type="checkbox" ng-model="$root.WAConfig.OwaRequireBusinessUser" /><%=StringTable.GetString("BUSINESS_USER") %></label>--%>
                            <%--</div>
                        </div>
                    </div>--%>
                    <%--<div class="setting-section">
                        <div class="setting-title"><Lf:Localizer runat="server" Key="LF_WOPI_SERVER" /></div>
                        <div class="setting-content">
                            <div class="form-group">
                                <input type="checkbox" ng-model="$root.WAConfig.LfWopiEnabled" bootstrap-switch>
                            </div>
                            <div class="form-group" ng-show="$root.WAConfig.LfWopiEnabled">
                                <label for="lfWopiUrl" class="label-for-control"><%=StringTable.GetString("_LF_WOPI_SERVER_PROMPT")%></label>
                                <input type="url" id="lfWopiUrl" class="form-control" ng-model="$root.WAConfig.LfWopiUrl"
                                    placeholder="{{getProtocolHint() + '://<%=StringTable.GetString("SERVER_PLACEHOLDER")%>/'}}"
                                    ng-required="$root.WAConfig.LfWopiEnabled" />
                            </div>
                        </div>
                    </div>--%>
                    <div class="setting-section">
                        <div class="setting-title"><Lf:Localizer runat="server" Key="_OFFICE_WEB_APPS_SERVER" /></div>
                        <div class="setting-content">
                            <div class="form-group">
                                <input type="checkbox" ng-model="$root.WAConfig.OwaEnabled" bootstrap-switch>
                            </div>
                            <div class="form-group" ng-show="$root.WAConfig.OwaEnabled && !$root.WAConfig.LfWopiEnabled">
                                <label for="officeUrl" class="label-for-control"><%=StringTable.GetString("_OFFICE_WEB_APPS_URL_PROMPT")%></label>
                                <input type="url" id="officeUrl" class="form-control" ng-model="$root.WAConfig.OfficeUrl"
                                    placeholder="{{getProtocolHint() + '://<%=StringTable.GetString("SERVER_PLACEHOLDER")%>/'}}"
                                    ng-required="$root.WAConfig.OwaEnabled && !$root.WAConfig.LfWopiEnabled" />
                            </div>
                            <div class="form-group" ng-show="$root.WAConfig.OwaEnabled && !$root.WAConfig.LfWopiEnabled">
                                <div class="checkbox">
                                    <label class="checkbox-inline"><input type="checkbox" ng-model="$root.WAConfig.OwaUseInternal" /><%=StringTable.GetString("INTERNAL_ONLY") %></label>
                                </div>
                                <%-- SCR 156809 --%>
                                <%--<br />
                                <label><input type="checkbox" ng-model="$root.WAConfig.OwaRequireBusinessUser" /><%=StringTable.GetString("BUSINESS_USER") %></label>--%>
                            </div>
                            <div class="form-group" ng-show="$root.WAConfig.OwaEnabled">
                                <div class="checkbox">
                                    <label class="checkbox-inline"><input type="checkbox" ng-model="$root.WAConfig.LfWopiEnabled" ng-change="showLfWopiWarning = true;"><%=StringTable.GetString("ENABLE_WOPI_CO_AUTHORING") %></label>
                                </div>
                                <div ng-show="$root.WAConfig.LfWopiEnabled" class="note" style="margin-left: 20px; margin-top: 10px;"><%=StringTable.GetString("ENABLE_WOPI_CO_AUTHORING_WARNING") %></div>
                            </div>
                            <div class="form-group" ng-show="$root.WAConfig.OwaEnabled && $root.WAConfig.LfWopiEnabled">
                                <label for="lfWopiUrl" class="label-for-control"><%=StringTable.GetString("_LF_WOPI_SERVER_PROMPT")%></label>
                                <input type="url" id="lfWopiUrl" class="form-control" ng-model="$root.WAConfig.LfWopiUrl"
                                    placeholder="{{getProtocolHint() + '://<%=StringTable.GetString("SERVER_PLACEHOLDER")%>/' + '<%=StringTable.GetString("_LFWOPIHOST")%>'}}"
                                    ng-required="$root.WAConfig.LfWopiEnabled" />
                            </div>
                        </div>
                    </div>
                    <!-- hide it for 10.4
                    <div class="setting-section">
                        <div class="setting-title"><Lf:Localizer runat="server" Key="OFFICE_ADDINS_WEB_SERVER" /></div>
                        <div class="setting-content">
                            <div class="form-group">
                                <input type="checkbox" ng-model="$root.WAConfig.OfficeAddinsEnabled" bootstrap-switch>
                            </div>
                            <div class="form-group" ng-show="$root.WAConfig.OfficeAddinsEnabled">
                                <label for="officeAddinsUrl" class="label-for-control"><%=StringTable.GetString("OFFICE_ADDINS_WEB_URL_PROMPT")%></label>
                                <input type="url" id="officeAddinsUrl" class="form-control" ng-model="$root.WAConfig.OfficeAddinsUrl"
                                    placeholder="{{getProtocolHint() + '://<%=StringTable.GetString("SERVER_PLACEHOLDER")%>/'}}"
                                    ng-required="$root.WAConfig.OfficeAddinsEnabled" />
                            </div>
                        </div>
                    </div>
                    <-->
                    <div class="setting-button-group">
                        <button class="save-button btn btn-primary" ng-disabled="!externalForm.$dirty" ng-click="extCtrl.Save()" lf-default><%= StringTable.GetString("SAVE")%></button>
                    </div>
                </form>
            </section>

            <section class="external-section" id="importServicesSection" ng-show="selectedSection===2 && externalSection == 1" ng-controller="importServicesController as impSvcsCtrl">
                <form role="form" name="importServicesForm">
                    <input style="display:none" type="text" id="fakeusernameremembered4"/>
                    <input style="display:none" type="password" id="fakepasswordremembered4"/>
                    <div ng-show="!impSvcsCtrl.CSIInstalled()" class="alert alert-warning"><%=StringTable.GetString("CLOUD_IMPORT_SERVICES_NOT_INSTALLED")%></div>
                    <div><%=StringTable.GetString("IMPORT_SERVICES_CONFIG")%> <a class="cloudImportLearnMoreLink" href="<%=ConfigHelpUrlFormatter.Replace("{1}", "content/integrate-web-client-services.htm")%>" target="_blank"><%=StringTable.GetString("LEARN_MORE")%></a></div>
                    <div class="setting-section">
                        <div class="setting-title"><%=StringTable.GetString("GENERAL")%></div>
                        <div class="setting-content">
                            <div class="form-group">
                                <label for="CSIUrl" class="label-for-control"><%=StringTable.GetString("CLOUDSERVICES_URI")%></label><input type="text" id="CSIUrl" ng-model="$root.WAConfig.CSIUrl" ng-disabled="!impSvcsCtrl.CSIInstalled()">
                                <div class="note"><%=StringTable.GetString("CLOUD_IMPORT_SERVICES_FQDN_WARNING")%></div>
                            </div>
                        </div>
                    </div>

                    <div class="setting-section">
                        <div class="setting-title with-image"><img lf-src="assets/images/CloudImport/OneDrive.png" style="margin: 5px;" />OneDrive</div>
                        <div class="setting-content">
                            <div class="form-group">
                                <input type="checkbox" id="OneDriveEnabled" ng-model="$root.WAConfig.OneDriveEnabled" data-size="small" ng-disabled="!impSvcsCtrl.CSIInstalled()" bootstrap-switch />
                            </div>
                            <div class="form-group">
                                <label for="OneDriveClientID" class="label-for-control"><%=StringTable.GetString("APPLICATION_ID")%></label><input type="text" id="OneDriveClientID" ng-model="$root.WAConfig.OneDriveClientID" ng-disabled="!impSvcsCtrl.OneDriveEnabled()">
                            </div>
                            <div class="form-group">
                                <label for="OneDriveAppKey" class="label-for-control"><%=StringTable.GetString("PASSWORD")%></label><input type="text" id="OneDriveAppKey" ng-model="$root.WAConfig.OneDriveAppKey" ng-disabled="!impSvcsCtrl.OneDriveEnabled()">
                            </div>
                            <div class="form-group">
                                <label for="OneDriveRedirectURI" class="label-for-control"><%=StringTable.GetString("REDIRECT_URI")%></label><input type="text" id="OneDriveRedirectURI" ng-model="$root.WAConfig.OneDriveRedirectURI" ng-disabled="!impSvcsCtrl.OneDriveEnabled()">
                            </div>
                        </div>
                    </div>

                    <div class="setting-section">
                        <div class="setting-title with-image"><img lf-src="assets/images/CloudImport/GoogleDrive.png" style="margin: 5px;" />Google Drive</div>
                        <div class="setting-content">
                            <div class="form-group">
                                <input type="checkbox" id="GoogleDriveEnabled" ng-model="$root.WAConfig.GoogleDriveEnabled" data-size="small" ng-disabled="!impSvcsCtrl.CSIInstalled()" bootstrap-switch />
                            </div>
                            <div class="form-group">
                                <label for="GoogleDriveClientID" class="label-for-control"><%=StringTable.GetString("CLIENT_ID")%></label><input type="text" id="GoogleDriveClientID" ng-model="$root.WAConfig.GoogleDriveClientID" ng-disabled="!impSvcsCtrl.GoogleDriveEnabled()">
                            </div>
                            <div class="form-group">
                                <label for="GoogleDriveAppKey" class="label-for-control"><%=StringTable.GetString("APP_KEY")%></label><input type="text" id="GoogleDriveAppKey" ng-model="$root.WAConfig.GoogleDriveAppKey" ng-disabled="!impSvcsCtrl.GoogleDriveEnabled()">
                            </div>
                        </div>
                    </div>

                    <div class="setting-button-group">
                        <button class="save-button btn btn-primary" ng-disabled="!importServicesForm.$dirty || importServicesForm.$invalid" ng-click="impSvcsCtrl.Save()" lf-default><%= StringTable.GetString("SAVE")%></button>
                    </div>
                </form>
            </section>

            <section class="external-section" id="locationServicesSection" ng-show="selectedSection===2 && externalSection == 2" ng-controller="locationServicesController as locSvcsCtrl">
                <form role="form" name="locationServicesForm">
                    <input style="display:none" type="text" id="fakeusernameremembered6"/>
                    <input style="display:none" type="password" id="fakepasswordremembered6"/>
                    <div><%=StringTable.GetString("LOCATION_SERVICES_CONFIG")%> <a class="locationServicesLearnMoreLink" href="<%=ConfigHelpUrlFormatter.Replace("{1}", "content/integrate-web-client-services.htm")%>" target="_blank"><%=StringTable.GetString("LEARN_MORE")%></a></div>
 
                    <div class="setting-section extra-vertical-space">
                        <div class="setting-title"><Lf:Localizer runat="server" Key="ENABLE_LOCATION_SERVICES" /></div>
                        <div class="setting-content">
                            <div class="form-group">
                                <input type="checkbox" id="MapsEnabled" ng-model="$root.WAConfig.MapsEnabled" bootstrap-switch />
                            </div>
                        </div>
                    </div>

                    <div class="setting-section extra-vertical-space" ng-show="$root.WAConfig.MapsEnabled">
                        <div class="setting-title">
                            <input type="radio" name="EnabledMapService" id="GoogleMapsEnabled" ng-checked="locSvcsCtrl.CurrentMapService() == 'google'" ng-click="locSvcsCtrl.SetGoogleMapsEnabled()">
                            <label for="GoogleMapsEnabled">
                                <Lf:Localizer runat="server" Key="GOOGLE_MAPS_TITLE" />
                            </label>
                        </div>
                        <div class="setting-content">
                            <div class="form-group" ng-show="$root.WAConfig.MapsEnabled">
                                <label for="GoogleMapsJavaScriptApiKey" class="label-for-control"><%=StringTable.GetString("GOOGLE_JAVASCRIPT_API_KEY")%></label><input type="text" id="GoogleMapsJavaScriptApiKey" ng-model="$root.WAConfig.GoogleMapsJavaScriptApiKey" ng-disabled="!locSvcsCtrl.IsGoogleMapsEnabled()" ng-required="locSvcsCtrl.IsGoogleMapsEnabled()">
                            </div>
                            <div class="form-group" ng-show="$root.WAConfig.MapsEnabled">
                                <label for="GoogleMapsGeocodingApiKey" class="label-for-control"><%=StringTable.GetString("GOOGLE_GEOCODING_API_KEY")%></label><input type="text" id="GoogleMapsGeocodingApiKey" ng-model="$root.WAConfig.GoogleMapsGeocodingApiKey" ng-disabled="!locSvcsCtrl.IsGoogleMapsEnabled()" ng-required="locSvcsCtrl.IsGoogleMapsEnabled()">
                            </div>
                        </div>
                    </div>

                    <div class="setting-section extra-vertical-space" ng-show="$root.WAConfig.MapsEnabled">
                        <div class="setting-title">
                            <input type="radio" name="EnabledMapService" id="EsriMapsEnabled" ng-checked="locSvcsCtrl.CurrentMapService() == 'esri'" ng-click="locSvcsCtrl.SetEsriMapsEnabled()">
                            <label for="EsriMapsEnabled">
                                <Lf:Localizer runat="server" Key="ESRI_MAPS_TITLE"/>
                            </label>
                        </div>
                        <div class="setting-content" ng-show="$root.WAConfig.MapsEnabled">
                            <div class="form-group" ng-show="$root.WAConfig.MapsEnabled">
                                <label for="EsriPortalUrl" class="label-for-control"><%=StringTable.GetString("ESRI_PORTAL_URL")%></label><input type="text" id="EsriPortalUrl" ng-model="$root.WAConfig.EsriPortalUrl" ng-disabled="!locSvcsCtrl.IsEsriMapsEnabled()" ng-required="locSvcsCtrl.IsEsriMapsEnabled()" ng-change="locSvcsCtrl.ChangePortalUrl()">
                                <button type="button" class="btn btn-default" ng-click="locSvcsCtrl.VerifyEsriPortalURL()" ng-class="{ 'disabled' : locSvcsCtrl.verifyingEsriPortalUrl || !locSvcsCtrl.IsEsriMapsEnabled() || !$root.WAConfig.EsriPortalUrl.length }" ng-disabled="!locSvcsCtrl.IsEsriMapsEnabled() || !$root.WAConfig.EsriPortalUrl.length"><%=StringTable.GetString("VERIFY")%></button>
                                <span ng-show="locSvcsCtrl.verifyingEsriPortalUrl" ><i class="icon-spinner-small icon-spin" ></i></span>
                                <span class="validation-status" ng-class="{'verified': locSvcsCtrl.EsriPortalUrlVerified}" ng-show="locSvcsCtrl.EsriPortalUrlVerified">
                                    <svg class="waicon24" wa-icon="success"></svg>
                                    <%= StringTable.GetString("VERIFIED")%>
                                </span>
                                <br />
                                <span class="note"><%=StringTable.GetString("ESRI_PORTAL_URL_DEFAULT")%></span>
                            </div>
                            <div class="alert alert-danger embed-alert" ng-show="locSvcsCtrl.esriPortalVerificationError">
                                <span ng-bind-html="locSvcsCtrl.esriPortalVerificationError"></span>
                            </div>
                            
                            <div class="form-group" >
                                <br />
                                <%=StringTable.GetString("ARCGIS_ONLINE_GEOCODING")%><br /><br />
                                <label for="EsriGeocodingClientID" class="label-for-control"><%=StringTable.GetString("ESRI_GEOCODING_CLIENT_ID")%></label><input type="text" id="EsriGeocodingClientID" ng-model="$root.WAConfig.EsriGeocodingClientID" ng-disabled="!locSvcsCtrl.IsEsriMapsEnabled()" ng-change="locSvcsCtrl.ChangeClientIdOrSecret()">
                                <label for="EsriGeocodingClientSecret" class="label-for-control"><%=StringTable.GetString("ESRI_GEOCODING_CLIENT_SECRET")%></label><input type="text" id="EsriGeocodingClientSecret" ng-model="$root.WAConfig.EsriGeocodingClientSecret" ng-disabled="!locSvcsCtrl.IsEsriMapsEnabled()" ng-change="locSvcsCtrl.ChangeClientIdOrSecret()">
                                <button type="button" class="btn btn-default" ng-click="locSvcsCtrl.VerifyEsriGeocodingSecret()" ng-class="{ 'disabled' : locSvcsCtrl.verifyingEsriGeocodingSecret || !locSvcsCtrl.IsEsriMapsEnabled() || !$root.WAConfig.EsriGeocodingClientID.length || !$root.WAConfig.EsriGeocodingClientSecret.length || !$root.WAConfig.EsriPortalUrl.length}" ng-disabled="!locSvcsCtrl.IsEsriMapsEnabled() || !$root.WAConfig.EsriGeocodingClientID.length || !$root.WAConfig.EsriGeocodingClientSecret.length || !$root.WAConfig.EsriPortalUrl.length"><%=StringTable.GetString("VERIFY")%></button>
                                <span ng-show="locSvcsCtrl.verifyingEsriGeocodingSecret" ><i class="icon-spinner-small icon-spin" ></i></span>
                                <span class="validation-status" ng-class="{'verified': locSvcsCtrl.EsriGeocodingSecretVerified}" ng-show="locSvcsCtrl.EsriGeocodingSecretVerified">
                                    <svg class="waicon24" wa-icon="success"></svg>
                                    <%= StringTable.GetString("VERIFIED")%>
                                </span>
                            </div>

                            <div class="alert alert-danger embed-alert" ng-show="locSvcsCtrl.esriGeocodingSecretVerificationError">
                                <span ng-bind-html="locSvcsCtrl.esriGeocodingSecretVerificationError"></span>
                            </div>
                        </div>
                    </div>

                    <div class="setting-button-group">
                        <button class="save-button btn btn-primary" ng-disabled="!locationServicesForm.$dirty || locationServicesForm.$invalid" ng-click="locSvcsCtrl.Save()" lf-default><%= StringTable.GetString("SAVE")%></button>
                    </div>
                </form>
            </section>

            <section id="diagnosticsSection" ng-show="selectedSection===3" ng-controller="diagnosticsController as diagnosticsCtrl">
                <div class="section-title"><%= StringTable.GetString("CONFIGURATION_DIAGNOSTICS_SETTING_TITLE")%></div>
                <form role="form" name="diagnosticsForm">
                    <input style="display:none" type="text" id="fakeusernameremembered5"/>
                    <input style="display:none" type="password" id="fakepasswordremembered5"/>
                    <div class="setting-section">
                        <div class="setting-title"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("LOGGING")%></div>
                        <div class="setting-content">
                            <div class="form-group">
                                <label for="logLevel" class="log-level" style="margin-bottom: 10px"><%= StringTable.GetString("CONFIGURATION_LOG_LEVEL")%></label> <a class="cloudImportLearnMoreLink" href="<%=ConfigHelpUrlFormatter.Replace("{1}", "content/support-repository-web-client-logging.htm")%>" target="_blank" style="margin: 0 10px"><%=StringTable.GetString("LEARN_MORE")%></a>
                                <br />
                                <select name="logLevel" id="logLevel" ng-model="$root.WAConfig.LogLevel" ng-options="_level.value as _level.title for _level in $root.LOGLEVELOPTIONS"></select>
                                <div class="note"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("CONFIGURATION_LOG_PATH")%>&nbsp;{{$root.WAConfig.EventLogDirectory}}</div>
                            </div>
                            <%--<div class="form-group">
                                <div class="checkbox">
                                    <label for="enableWATracing" class="checkbox-inline"><%= StringTable.GetString("ENABLE_WA_TRACING")%><input type="checkbox" id="enableWATracing" ng-model="$root.WAConfig.WATracingEnabled"></label>
                                </div>
                                <fieldset ng-show="$root.WAConfig.WATracingEnabled">
                                    <div class="form-group">
                                        <label for="waTracingPath" class="label-for-control"><%=StringTable.GetString("TRACE_FILE_PATH_HEADER")%></label><input type="text" id="waTracingPath" ng-required="$root.WAConfig.WATracingEnabled" ng-model="$root.WAConfig.WATracePath"></div>
                                </fieldset>
                            </div>--%>
                            <div class="form-group">
                                <div class="checkbox">
                                    <label for="enableRATracing" class="checkbox-inline"><%= StringTable.GetString("ENABLE_RA_TRACING")%><input type="checkbox" id="enableRATracing" ng-model="$root.WAConfig.RepositoryAccessTracingEnabled"></label>
                                </div>
                                <fieldset ng-show="$root.WAConfig.RepositoryAccessTracingEnabled">
                                    <div class="form-group">
                                        <label for="raTracingPath" class="label-for-control"><%=StringTable.GetString("TRACE_FILE_PATH_HEADER")%></label><input type="text" id="raTracingPath" ng-required="$root.WAConfig.RepositoryAccessTracingEnabled" ng-model="$root.WAConfig.RepositoryAccessTracePath"></div>
                                </fieldset>
                            </div>
                            <div class="form-group">
                                <div class="checkbox">
                                    <label for="enableLFIMTracingDebug" class="checkbox-inline"><%= StringTable.GetString("ENABLE_LF_IM_TRACING_DEBUG")%><input type="checkbox" id="enableLFIMTracingDebug" ng-model="$root.WAConfig.LFIMTracingDebugEnabled"></label>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="setting-button-group">
                        <button class="save-button btn btn-primary" ng-disabled="!diagnosticsForm.$dirty || diagnosticsForm.$invalid" ng-click="diagnosticsCtrl.Save()" lf-default><%= StringTable.GetString("SAVE")%></button>
                    </div>
                </form>
            </section>

            <section id="appPickerSection" ng-show="selectedSection===4" ng-controller="appPickerController as appPickerCtrl">
                <div class="section-title"><%= StringTable.GetString("CONFIGURATION_APP_PICKER_SETTING_TITLE")%></div>
                <div class="section-subtitle">
                    <%= StringTable.GetString("CONFIGURATION_APP_PICKER_SETTING_DESCRIPTION")%>
                    <a class="cloudImportLearnMoreLink" href="<%=HelpUrlFormatter.Replace("{1}", "content/intro-app-picker.htm")%>" target="_blank" style="margin: 0 10px"><%=StringTable.GetString("LEARN_MORE")%></a>
                </div>
                <div class="section-subtitle" ng-hide="$root.WAConfig.LFDSEnabled">
                    <%= String.Format(StringTable.GetString("REMIND_CONFIGURE_LFDS"),"{{$root.WAConfig.WABaseUrl || '..'}}/configuration/configuration.aspx#externalSection")%>
                </div>
                <form role="form" name="appPickerForm" ng-show="$root.WAConfig.LFDSEnabled">
                    <input style="display:none" type="text" id="fakeusernameremembered7"/>
                    <input style="display:none" type="password" id="fakepasswordremembered7"/>

                    <div class="setting-section">
                        <div class="setting-title bootstrap-switch-title"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("ENABLE_APP_PICKER")%></div>
                        <div class="setting-content">
                            <input type="checkbox" ng-model="appPickerCtrl.appPickerEnabled" bootstrap-switch>
                        </div>
                    </div>
                    
                    <div ng-show="appPickerCtrl.appPickerEnabled" class="setting-section app-picker-setting-group">
                        <div class="setting-title"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("USER")%></div>
                        <div class="setting-content">
                            <div ng-show="appPickerCtrl.userGroupApps.length > 0" class="app-picker-app-config-container">
                                <div app-picker-app-config-directive ng-repeat="item in appPickerCtrl.userGroupApps track by $index" 
                                    group-id="user" app-picker-app-config="item" 
                                    item-index="$index" 
                                    is-first="$first" 
                                    is-last="$last" 
                                    move-up-item-func="appPickerCtrl.MoveUpItem(groupId, itemIndex)" 
                                    move-down-item-func="appPickerCtrl.MoveDownItem(groupId, itemIndex)" 
                                    remove-item-func="appPickerCtrl.RemoveItem(groupId, itemIndex)" 
                                    is-app-item-name-dup-func="appPickerCtrl.IsAppItemNameDup(groupId, itemName)" >
                                </div>
                            </div>
                            <div class="add-app-picker-btn-container">
                                <a href="" class="add-app-picker-btn" ng-click="appPickerCtrl.AddNewAppPickerApp('user')">
                                    +
                                    <span>
                                        <%= Laserfiche.WebAccess.Resources.StringTable.GetString("APP_PICKER_ADD_APP")%>
                                    </span>
                                </a>
                            </div>
                        </div>
                    </div>
                    
                    <div ng-show="appPickerCtrl.appPickerEnabled" class="setting-section app-picker-setting-group">
                        <div class="setting-title"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("WEB_ADMIN")%></div>
                        <div class="setting-content">
                            <div ng-show="appPickerCtrl.adminGroupApps.length > 0" class="app-picker-app-config-container">
                                <div app-picker-app-config-directive ng-repeat="item in appPickerCtrl.adminGroupApps" 
                                    group-id="admin" app-picker-app-config="item"
                                    item-index="$index" 
                                    is-first="$first" 
                                    is-last="$last" 
                                    move-up-item-func="appPickerCtrl.MoveUpItem(groupId, itemIndex)" 
                                    move-down-item-func="appPickerCtrl.MoveDownItem(groupId, itemIndex)" 
                                    remove-item-func="appPickerCtrl.RemoveItem(groupId, itemIndex)" 
                                    is-app-item-name-dup-func="appPickerCtrl.IsAppItemNameDup(groupId, itemName)" >
                                </div>
                            </div>
                            <div class="add-app-picker-btn-container">
                                <a href="" class="add-app-picker-btn" ng-click="appPickerCtrl.AddNewAppPickerApp('admin')">
                                    +
                                    <span>
                                        <%= Laserfiche.WebAccess.Resources.StringTable.GetString("APP_PICKER_ADD_APP")%>
                                    </span>
                                </a>
                            </div>
                        </div>
                    </div>

                    <div class="setting-button-group">
                        <button class="save-button btn btn-primary" ng-disabled="!appPickerForm.$dirty || appPickerForm.$invalid || !appPickerCtrl.IsSettingsValid()" ng-click="appPickerCtrl.Save()" lf-default><%= StringTable.GetString("SAVE")%></button>
                        <button class="cancel-button btn" ng-disabled="!(appPickerForm.$dirty)" ng-click="appPickerCtrl.CancelClick()"><%= StringTable.GetString("CANCEL")%></button>
                    </div>
                </form>
            </section>

            <section id="securitySection" class="security-section" ng-show="selectedSection===5" ng-controller="securityController as securityCtrl">
                <div class="section-title"><%= StringTable.GetString("CONFIGURATION_SECURITY_SETTING_TITLE")%></div>
                <div class="section-subtitle">
                    <%= String.Format(StringTable.GetString("SECURITY_SECTION_MESSAGE"),HelpUrlFormatter.Replace("{1}", "content/admin-sec-web-server-security-options.htm"))%>
                </div>
                <!--CSRF - Prevent Cross-Site Request Forgery with a CSRF token-->
                <form role="form" name="securityForm">
                    <div class="section-subtitle security-title">
                        <%= StringTable.GetString("HTTPSecurityHeaders")%>
                    </div>
                    <div class="checkbox">
                        <input type="checkbox" id="HSTSHeaderEnabled" ng-model="$root.WAConfig.HSTSHeaderEnabled">
                        <label for="HSTSHeaderEnabled" class="checkbox-inline"><%= StringTable.GetString("HSTSHeader")%></label>
                    </div>
                    <div class="form-group">
                        <input type="text" id="HSTSHeaderValue" ng-model="$root.WAConfig.HSTSHeaderValue">
                        <div>
                            <div class="security-setting-option-default"><%=String.Format("{0}:{1}",StringTable.GetString("DEFAULT_VALUE"), "{{$root.DefaultHSTSHeaderString}}")%></div>
                        </div>
                    </div>
                    <div class="checkbox">
                        <input type="checkbox" id="XSSProtectionHeaderEnabled" ng-model="$root.WAConfig.XSSProtectionHeaderEnabled">
                        <label for="XSSProtectionHeaderEnabled" class="checkbox-inline"><%= StringTable.GetString("XSSProtectionHeader")%></label>
                    </div>
                    <div class="form-group">
                        <input type="text" id="XSSProtectionHeaderValue" ng-model="$root.WAConfig.XSSProtectionHeaderValue">
                         <div>
                            <div class="security-setting-option-default"><%=String.Format("{0}:{1}",StringTable.GetString("DEFAULT_VALUE"), "{{$root.DefaultXSSProtectionHeaderString}}")%></div>
                        </div>
                    </div>
                    <div class="checkbox">
                        <input type="checkbox" id="XContentTypeOptionHeaderEnabled" ng-model="$root.WAConfig.XContentTypeOptionHeaderEnabled">
                        <label for="XContentTypeOptionHeaderEnabled" class="checkbox-inline"><%= StringTable.GetString("XContentTypeOptionHeader")%></label>
                    </div>
                    <div class="form-group">
                        <input type="text" id="XContentTypeOptionHeaderValue" ng-model="$root.WAConfig.XContentTypeOptionHeaderValue">
                        <div>
                            <div class="security-setting-option-default"><%=String.Format("{0}:{1}",StringTable.GetString("DEFAULT_VALUE"), "{{$root.DefaultXContentTypeOptionHeaderString}}")%></div>
                        </div>
                    </div>
                    <div class="checkbox">
                        <input type="checkbox" id="XFrameOptionHeaderEnabled" ng-model="$root.WAConfig.XFrameOptionHeaderEnabled">
                        <label for="XFrameOptionHeaderEnabled" class="checkbox-inline"><%= StringTable.GetString("XFrameOptionHeader")%></label>
                    </div>
                    <div class="form-group">
                        <input type="text" id="XFrameOptionHeaderValue" ng-model="$root.WAConfig.XFrameOptionHeaderValue">
                        <div>
                            <div class="security-setting-option-default"><%=String.Format("{0}:{1}",StringTable.GetString("DEFAULT_VALUE"), "{{$root.DefaultXFrameOptionHeaderString}}")%></div>
                        </div>
                    </div>
                    <div class="checkbox">
                        <input type="checkbox" id="CSPHeaderEnabled" ng-model="$root.WAConfig.CSPHeaderEnabled">
                        <label for="CSPHeaderEnabled" class="checkbox-inline"><%= StringTable.GetString("CSPHeader")%></label>
                    </div>
                    <div class="form-group">
                        <textarea style="width: 500px; resize: vertical; height: 150px;" id="CSPHeaderValue" ng-model="$root.WAConfig.CSPHeaderValue"></textarea>
                        <div>
                            <div class="security-setting-option-default"><%=String.Format("{0}:{1}",StringTable.GetString("DEFAULT_VALUE"), "{{$root.DefaultCSPHeaderString}}")%></div>
                        </div>
                    </div>
                    <div class="section-subtitle security-title">
                        <%= StringTable.GetString("CSRFPreventionSection")%>
                    </div>
                    <div class="checkbox">
                        <label for="CSRFPreventionEnabled" class="checkbox-inline"><%= StringTable.GetString("CSRFPrevention")%><input type="checkbox" id="CSRFPreventionEnabled" ng-model="$root.WAConfig.CSRFPreventionEnabled"></label>
                    </div>
                    <div class="checkbox">
                        <label for="SamesiteCookieEnabled" class="checkbox-inline"><%= StringTable.GetString("SetSamesiteCookie")%><input type="checkbox" id="SamesiteCookieEnabled" ng-model="$root.WAConfig.SamesiteCookieEnabled"></label>
                    </div>
                    <div class="setting-button-group">
                        <button class="save-button btn btn-primary" ng-disabled="!securityForm.$dirty || securityForm.$invalid" ng-click="securityCtrl.Save()" lf-default><%= StringTable.GetString("SAVE")%></button>
                    </div>
                </form>
            </section>
        </div>
    </div>

    <script type="text/javascript">
        angular.module('app', ['configurationApp']);
        angular.module('configurationApp').run(['$rootScope', 'EnumObjs', 'localizationService',
            function($rootScope, EnumObjs, localizationService) {
                $rootScope.CONNOPTIONS = [
                    {value: EnumObjs.ConnectChoice.LaserficheLogin, title: "<%=StringTable.GetString("CONFIG_OPTION_PROMPT_FOR_LF_LOGIN")%>"},
                    {value: EnumObjs.ConnectChoice.DomainLogin, title: "<%=StringTable.GetString("CONFIG_OPTION_PROMPT_FOR_DOMAIN_LOGIN")%>"},
                    /*{value: EnumObjs.ConnectChoice.User, title: "<%=StringTable.GetString("CONFIG_OPTION_AUTO_LOGIN_WITH_LF_ACC")%>"},*/
                    {value: EnumObjs.ConnectChoice.WindowsAccount, title: "<%=StringTable.GetString("CONFIG_OPTION_AUTO_LOGIN_WITH_WIN_AUTH")%>"}
                ];
                $rootScope.LOGLEVELOPTIONS = [
                    {value: EnumObjs.LogLevel.None, title: "<%=StringTable.GetString("LL_NONE")%>"},
                    {value: EnumObjs.LogLevel.Critical, title: "<%=StringTable.GetString("LL_CRITICAL")%>"},
                    {value: EnumObjs.LogLevel.Important, title: "<%=StringTable.GetString("LL_IMPORTANT")%>"},
                    {value: EnumObjs.LogLevel.Informational, title: "<%=StringTable.GetString("LL_INFORMATIONAL")%>"},
                    {value: EnumObjs.LogLevel.Debug, title: "<%=StringTable.GetString("LL_DEBUG")%>"}
                ];
                $rootScope.DefaultHSTSHeaderString = "<%= DefaultHSTSHeaderString %>";
                $rootScope.DefaultXSSProtectionHeaderString = "<%= DefaultXSSProtectionHeaderString %>";
                $rootScope.DefaultXContentTypeOptionHeaderString = "<%= DefaultXContentTypeOptionHeaderString %>";
                $rootScope.DefaultXFrameOptionHeaderString = "<%= DefaultXFrameOptionHeaderString %>";
                $rootScope.DefaultCSPHeaderString = "<%= DefaultCSPHeaderString %>";
                $rootScope.DUMMY_WXSHAREDSECRET = "<%= DUMMY_WXSHAREDSECRET %>";
                $rootScope.WAConfig = <%= ConfigurationJson %>;
                $rootScope.AppPickerSettings = <%= AppPickerSettingsJson %>;
                $rootScope.CurUser = "<%= CurrentUser %>";
                $rootScope.CurrentRepo = $rootScope.WAConfig.RepoList[0];
                $rootScope.ConfigHelpUrlFormatter = "<%= ConfigHelpUrlFormatter %>";
                $.each($rootScope.WAConfig.RepoList, function(){
                    if(this.Default){
                        $rootScope.CurrentRepo = this;
                        return false;
                    }
                });
            }
        ]).constant("LocalizeStrings", {
            "CONFIG_OPTION_PROMPT_FOR_LF_LOGIN": "<%=StringTable.GetString("CONFIG_OPTION_PROMPT_FOR_LF_LOGIN")%>",
            //"CONFIG_OPTION_PROMPT_FOR_DOMAIN_LOGIN": "%=StringTable.GetString("CONFIG_OPTION_PROMPT_FOR_DOMAIN_LOGIN")%>",
            "CONFIG_OPTION_AUTO_LOGIN_WITH_WIN_AUTH": "<%=StringTable.GetString("CONFIG_OPTION_AUTO_LOGIN_WITH_WIN_AUTH")%>",
            //"CONFIG_OPTION_AUTO_LOGIN_WITH_LF_ACC": "<%=StringTable.GetString("CONFIG_OPTION_AUTO_LOGIN_WITH_LF_ACC")%>",
            "LOG_IN_AS": "<%=StringTable.GetString("LOG_IN_AS")%>",
            "VERIFY": "<%=StringTable.GetString("VERIFY")%>",
            "PROMPT_FOR_CREDENTIALS_TO_DOMAIN": "<%=StringTable.GetString("PROMPT_FOR_CREDENTIALS_TO_DOMAIN")%>",
            "REMOVED_USERS_FORMATTER": "<%=StringTable.GetString("REMOVED_USERS_FORMATTER")%>",
            //"SHOW_WINAUTH_CHECK": "<%=StringTable.GetString("SHOW_WINAUTH_CHECK")%>",
            "UNKNOWN": "<%=StringTable.GetString("UNKNOWN")%>",
            "RE_VERIFY": "<%=StringTable.GetString("RE_VERIFY")%>",
            "FAIL_SET_DEFAULT_REPO_FROMATTER": "<%=StringTable.GetString("FAIL_SET_DEFAULT_REPO_FROMATTER")%>",
            "VERIFY_ACCOUNT_LIST": "<%=StringTable.GetString("VERIFY_ACCOUNT_LIST")%>",
            //"SETTING_REQUIRES_EMAIL_PLUGIN_NOTE": "<%=StringTable.GetString("SETTING_REQUIRES_EMAIL_PLUGIN_NOTE")%>",
            //"FIND_URL": "<%=StringTable.GetString("FIND_URL")%>",
            "CONFIGURATION_HELPER_DIALOG_TITLE": "<%=StringTable.GetString("CONFIGURATION_HELPER_DIALOG_TITLE")%>",
            "SELECT_A_LOGIN_DOMAIN": "<%=StringTable.GetString("SELECT_A_LOGIN_DOMAIN")%>",
            "WARNING_PROMPT": "<%=StringTable.GetString("WARNING_PROMPT")%>",
            "KBLINK": "<%=StringTable.GetString("KBLINK")%>",
            "CONFIGURATION_DELETE_REPOSITORY": "<%=StringTable.GetString("CONFIGURATION_DELETE_REPOSITORY")%>",
            "SERVER_NAME_IS_NOT_FQDN_WARNING": "<%=StringTable.GetString("SERVER_NAME_IS_NOT_FQDN_WARNING")%>",
            "DEFAULT_REPOSITORY_MUST_BE_DISPLAYED": "<%=StringTable.GetString("DEFAULT_REPOSITORY_MUST_BE_DISPLAYED")%>",
            "WX_TEST_PING_FAIL_FORMATTER": "<%=StringTable.GetString("WX_TEST_PING_FAIL_FORMATTER")%>",
            "WX_REPO_VERIFICATION_ERROR_FORMATTER": "<%=StringTable.GetString("WX_REPO_VERIFICATION_ERROR_FORMATTER")%>",
            "WX_REPO_VERIFICATION_SUCC_FORMATTER": "<%=StringTable.GetString("WX_REPO_VERIFICATION_SUCC_FORMATTER")%>",
            "WX_TEST_TILING_FAIL_FORMATTER": "<%=StringTable.GetString("WX_TEST_TILING_FAIL_FORMATTER")%>",
            "WX_TEST_PASSWORD_FAIL_FORMATTER": "<%=StringTable.GetString("WX_TEST_PASSWORD_FAIL_FORMATTER")%>",
            "MORE_DETAILS": "<%=StringTable.GetString("MORE_DETAILS")%>",
            "DCC_TEST_SUCCESSFUL": "<%=StringTable.GetString("DCC_TEST_SUCCESSFUL")%>",
            "ALL_USERS_VERIFIED": "<%=StringTable.GetString("ALL_USERS_VERIFIED")%>",
            "LOADING": "<%=StringTable.GetString("LOADING")%>",
            "VERIFYING": "<%=StringTable.GetString("VERIFYING")%>",
            "YES": "<%=StringTable.GetString("YES")%>",
            "NO": "<%=StringTable.GetString("NO")%>",
            "AUTODISCOVERY_FAILED": "<%=StringTable.GetString("AUTODISCOVERY_FAILED")%>",
            "SETTINGS_SAVED": "<%=StringTable.GetString("SETTINGS_SAVED")%>",
            "LEAVE_AND_LOSE_ALL_CHANGES": "<%=StringTable.GetString("LEAVE_AND_LOSE_ALL_CHANGES")%>",
            "SOCIAL_BPM_VERIFY_ALERT": "<%=StringTable.GetString("SOCIAL_BPM_VERIFY_ALERT")%>",
            "WX_SSL_ALERT": "<%=StringTable.GetString("WX_SSL_ALERT")%>",
            "LFDS_SSL_ALERT": "<%=StringTable.GetString("LFDS_SSL_ALERT")%>",
            "RECYCLE_APP_POOL_ALERT": "<%=StringTable.GetString("RECYCLE_APP_POOL_ALERT")%>",
            "LFDS_SSL_REFRESH_CONFIRM": "<%=StringTable.GetString("LFDS_SSL_REFRESH_CONFIRM").Replace("\"", "\\\"")%>",
            "ON_UPPERCASE": "<%=StringTable.GetString("ON_UPPERCASE")%>",
            "OFF_UPPERCASE": "<%=StringTable.GetString("OFF_UPPERCASE")%>",
            "REQUIRED_FIELD_EMPTY": "<%=StringTable.GetString("REQUIRED_FIELD_EMPTY")%>",
            "CONNECT": "<%=StringTable.GetString("CONNECT")%>",
            "ABOUT": "<%=StringTable.GetString("ABOUT")%>",
            "HELP": "<%=StringTable.GetString("HELP")%>",
            "APP_PICKER_APPLICATION_DISPLAY_NAME": "<%=StringTable.GetString("APP_PICKER_APPLICATION_DISPLAY_NAME")%>",
            "_WEB_ADMIN_URL": "<%=StringTable.GetString("_WEB_ADMIN_URL")%>",
            "EXAMPLE_WITH_COLON": "<%=StringTable.GetString("EXAMPLE_WITH_COLON")%>",
            "MOVE_UP": "<%=StringTable.GetString("MOVE_UP")%>",
            "MOVE_DOWN": "<%=StringTable.GetString("MOVE_DOWN")%>",
            "REMOVE": "<%=StringTable.GetString("REMOVE")%>",
            "APP_PICKER_APPLICATION_TYPE": "<%=StringTable.GetString("APP_PICKER_APPLICATION_TYPE")%>",
            "_APP_PICKER_APPLICATION_TYPE_WEB_CLIENT": "<%=StringTable.GetString("_APP_PICKER_APPLICATION_TYPE_WEB_CLIENT")%>",
            "_APP_PICKER_APPLICATION_TYPE_FORMS_INBOX": "<%=StringTable.GetString("_APP_PICKER_APPLICATION_TYPE_FORMS_INBOX")%>",
            "APP_PICKER_APPLICATION_TYPE_WEB_CLIENT_MANAGEMENT": "<%=StringTable.GetString("APP_PICKER_APPLICATION_TYPE_WEB_CLIENT_MANAGEMENT")%>",
            "APP_PICKER_APPLICATION_TYPE_FORMS_CONFIGURATION": "<%=StringTable.GetString("APP_PICKER_APPLICATION_TYPE_FORMS_CONFIGURATION")%>",
            "APP_PICKER_APPLICATION_TYPE_CUSTOM": "<%=StringTable.GetString("APP_PICKER_APPLICATION_TYPE_CUSTOM")%>",
        }).config(['versionPathServiceProvider', function(versionPathServiceProvider){
            versionPathServiceProvider.setVersionAndCDN('<%= JavaScriptVersion %>', '<%= CDNPath %>');
        }]).config(['localizationServiceProvider', function(localizationServiceProvider) {
                localizationServiceProvider.initialize("<%= CultureName %>", "<%= UICultureName %>");
        }]);

        $(function () {
            $(document.body).prepend($('<div style="display: none">').load('v<%= JavaScriptVersion %>/assets/images/svg_icons/waicon_all.svg'));
        });
    </script>
</body>
</html>