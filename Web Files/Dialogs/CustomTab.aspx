<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="CustomTab.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.CustomTab" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form novalidate name="customTabForm">
        <div class="section" role="presentation">
            <div class="table-container" role="grid">
                <div role="rowgroup">
                    <div class="table-row" role="row">
                        <div class="table-cell" role="gridcell">
                            <label for="tabNameBox"><Lf:Localizer runat="server" Key="TAB_NAME" /></label>
                        </div>
                        <div class="table-cell" role="gridcell">
                            <input id="tabNameBox" type="text" ng-model="name" ng-required="true" on-blur-validator />
                        </div>
                    </div>
                    <div class="table-row" role="row">
                        <div class="table-cell" role="gridcell">
                            <label for="urlBox"><Lf:Localizer runat="server" Key="WEBSITE_URL" /></label>
                        </div>
                        <div class="table-cell" role="gridcell">
                            <input id="urlBox" type="url" ng-model="url" ng-required="true" custom-url-validator general-token-picker="tokenPickerOptions" on-blur-validator="additionalErrors" style="width: 400px;"/>
                        </div>
                    </div>
                    <%--<div class="table-row" role="row">
                        <div class="table-cell" role="gridcell">
                            <label><Lf:Localizer runat="server" Key="TYPE" /></label>
                        </div>
                        <div class="table-cell" role="gridcell">
                            <label class="floating" ng-repeat="type in types"><input type="checkbox" ng-model="type.selected" />{{::type.name}}</label>
                        </div>
                    </div>--%>
                    <div class="table-row" role="row">
                        <div class="table-cell" role="gridcell">
                            <label><Lf:Localizer runat="server" Key="LOCATION" /></label>
                        </div>
                        <div class="table-cell" role="gridcell">
                            <div>
                                <label class="floating" ng-repeat="location in locations"><input type="checkbox" ng-model="location.selected" />{{::location.name}}</label>
                            </div>
                        </div>
                    </div>
                    <div class="table-row" role="row">
                        <div class="table-cell" role="gridcell">
                            <label><Lf:Localizer runat="server" Key="DISPLAY" /></label>
                        </div>
                        <div class="table-cell" role="gridcell">
                            <label class="block"><input type="checkbox" ng-model="limitToFolders" /><Lf:Localizer runat="server" Key="SHOW_CUSTOM_TAB_BASED_ON_FOLDER" /></label>
                            <div ng-show="limitToFolders" ng-repeat="tabPath in paths">
                                <div class="folderBrowsePickerContainer">
                                    <input id="pathBox{{$index}}" type="text" ng-model="paths[$index].Path" class="picker-input" style="width:400px;" />
                                    <div class="browsePickerButton">
                                        <button class="btn btn-default picker-toggle" ng-click="browseForFolder($index)" lf-localize-aria-label="BROWSE_FOLDERS">&hellip;</button>
                                    </div>
                                    <span tabindex="0" class="removePath" ng-click="removePath($index)" role="button" lf-localize-aria-label="REMOVE_FOLDER" ng-keypress="{32: $event.which == 32 && removePath($index)}">
                                        <svg class="waicon22 remove-circle" wa-icon="cancel-bleach" lf-localize-title="REMOVE_FOLDER"></svg>
                                    </span>
                                </div>
                                <div class="includeSubfoldersOption">
                                        <label><input id="subfolders{{$index}}" type="checkbox" ng-model="paths[$index].IncludeSubfolders" /><Lf:Localizer runat="server" Key="SUBFOLDERS" /></label>
                                </div>
                            </div>
                            <div ng-show="limitToFolders">
                                <button style="padding-left:0px;" class="btn btn-link" ng-click="addPath()" lf-localize="ADD_FOLDER"></button>
                            </div>
                        </div>
                    </div>
                    <div class="table-row" role="row">
                        <div class="table-cell" role="gridcell">
                        </div>
                        <div class="table-cell" role="gridcell">
                            <label class="block"><input type="checkbox" ng-model="limitToTemplates" /><Lf:Localizer runat="server" Key="SHOW_CUSTOM_TAB_BASED_ON_METADATA" /></label>
                            <div ng-show="limitToTemplates" style="margin-top: 10px; min-height: 40px;">
                                <div assign-templates-directive template-dict="templateDict" template-definitions="templateDefinitions" assigned-templates="assignedTemplates" 
                                    style="width: 433px;" ng-style="getAssignTemplatesStyle()"></div>
                            </div>
                        </div>
                    </div>
                    <div class="table-row" role="row">
                        <div class="table-cell" role="gridcell">
                        </div>
                        <div class="table-cell" role="gridcell">
                            <label class="block"><input type="checkbox" ng-model="limitToTrustees" /><Lf:Localizer runat="server" Key="SHOW_CUSTOM_TAB_BASED_ON_USER" /></label>
                            <div ng-show="limitToTrustees" style="margin-top: 10px; min-height: 60px; width: 433px;">
                                <div class="domainPickerDropDown btn-no-shadow-container" ng-show="showDomainPicker()"
                                    style="padding-bottom:5px">
                                    <select ng-model="curDomain" ng-options="domain for domain in domainList">
                                    </select>
                                </div>
                                <span id="trusteePicker" trustee-picker ng-model="selectedTrustees" domain="{{curDomain}}" allow-multiple="true" allow-groups="true" skip-account-cache-update="true"></span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="alert alert-warning" ng-show="showWarning();"><Lf:Localizer runat="server" Key="CUSTOM_TAB_WARNING" /></div>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button ng-click="ok();" class="btn btn-primary" lf-default lf-localize="OK" ng-disabled="customTabForm.$invalid || customTabForm.$pristine"></button>
    <button ng-click="cancel();" class="btn btn-default" lf-localize="CANCEL"></button>
</asp:Content>