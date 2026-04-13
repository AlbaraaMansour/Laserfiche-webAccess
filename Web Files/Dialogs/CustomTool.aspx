<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="CustomTool.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.CustomTool" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form novalidate name="customToolForm">
        <div class="section" role="presentation">
            <div class="table-container" role="grid">
                <div role="rowgroup">
                    <div class="table-row" role="row">
                        <div class="table-cell" role="gridcell">
                            <label for="CustomToolTitle"><Lf:Localizer runat="server" Key="NAME" /></label>
                        </div>
                        <div class="table-cell" role="gridcell">
                            <input id="CustomToolTitle" type="text" ng-model="title" ng-required="true" on-blur-validator />
                        </div>
                    </div>
                    <div class="table-row" role="row">
                        <div class="table-cell" role="gridcell">
                            <label><Lf:Localizer runat="server" Key="LOCATION" /></label>
                        </div>
                        <div class="table-cell" role="gridcell">
                            <div ng-repeat="location in locations"><label><input type="checkbox" ng-model="location.selected" />{{::location.name}}</label></div>
                        </div>
                    </div>
                    <div class="table-row" role="row">
                        <div class="table-cell" role="gridcell">
                            <Lf:Localizer runat="server" Key="COLOR" />
                        </div>
                        <div class="table-cell" role="gridcell">
                            <div color-selector params="fillColorsParam" read-only="false"></div>
                        </div>
                    </div>
                    <div class="table-row" role="row">
                        <div class="table-cell" role="gridcell">
                            <label for="CustomToolCommand"><Lf:Localizer runat="server" Key="COMMAND" /></label>
                        </div>
                        <div class="table-cell" role="gridcell">
                            <div>
                                <textarea textarea-resize id="CustomToolCommand" ng-required="true" ng-model="actionScript" ng-change="actionScriptVerified = false" rows="5" on-blur-validator="additionalErrors"></textarea>
                                <button class="btn btn-default" ng-disabled="!actionScript" ng-hide="actionScriptVerified" ng-click="testActionScript();" lf-localize="VALIDATE"></button>
                                <span ng-show="actionScriptVerified">
                                    <svg class="waicon24" wa-icon="success"></svg>
                                    <Lf:Localizer runat="server" Key="VERIFIED" />
                                </span>
                            </div>
                        </div>
                    </div>
                    <div class="table-row" role="row">
                        <div class="table-cell" role="gridcell">
                            <label for="CustomToolEnableScript"><Lf:Localizer runat="server" Key="ENABLE_SCRIPT" /></label>
                        </div>
                        <div class="table-cell" role="gridcell">
                            <div>
                                <textarea textarea-resize id="CustomToolEnableScript" ng-model="enableScript" ng-change="enableScriptVerified = false" rows="5" on-blur-validator="additionalErrors"></textarea>
                                <button class="btn btn-default" ng-disabled="!enableScript" ng-hide="enableScriptVerified" ng-click="testEnableScript();" lf-localize="VALIDATE"></button>
                                <span ng-show="enableScriptVerified">
                                    <svg class="waicon24" wa-icon="success"></svg>
                                    <Lf:Localizer runat="server" Key="VERIFIED" />
                                </span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="section" role="presentation">
            <div class="alert alert-warning" ng-show="showWarning();"><Lf:Localizer runat="server" Key="CUSTOM_ACTION_WARNING" /></div>
        </div>
        <div class="section" role="presentation">
            <label><input type="checkbox" ng-model="publish" /><Lf:Localizer runat="server" Key="SHOW_TO_ALL_USERS" /></label>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button ng-click="ok();" class="btn btn-primary" lf-default lf-localize="OK" ng-disabled="customToolForm.$invalid || customToolForm.$pristine"></button>
    <button ng-click="cancel();" class="btn btn-default" lf-localize="CANCEL"></button>
</asp:Content>