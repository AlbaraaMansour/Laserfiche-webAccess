<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ScanningMode.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ScanningMode" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <div style="color: #555;"><Lf:Localizer runat="server" Key="CHOOSE_A_LAYOUT_FOR_SCANNING_IMAGES_PROMPT" /></div>

        <div class="table-container">
            <div class="table-row" ng-show="scanningServiceSupported" ng-class="{ 'disabled': disableWebScanningMode }">
                <label class="table-cell">
                    <input id="scanningWebRadio" type="radio" name="Mode" ng-model="mode" value="web" aria-describedby="WebScanDescription" ng-disabled="disableWebScanningMode"/>
                </label>
                <div class="table-cell">
                    <label class="block" for="scanningWebRadio"><Lf:Localizer runat="server" Key="WEB_SCANNING_MODE" /></label>
                    <div ng-if="disableWebScanningMode" class="help-tip" uib-tooltip="{{getDisabledMessage()}}" uib-tooltip-placement="bottom" uib-tooltip-animation="false">
                        <svg style="height: 13px; width: 13px;" class="waicon14" wa-icon="help-grey"></svg>
                    </div>
                    <div id="WebScanDescription"><Lf:Localizer runat="server" Key="WEB_SCANNING_MODE_DESCRIPTION" /></div>
                </div>
            </div>
            <div class="table-row">
                <label class="table-cell">
                    <input id="scanningBasicRadio" type="radio" name="Mode" Checked="true" ng-model="mode" value="basic"  aria-describedby="BasicScanDescription"/>
                </label>
                <div class="table-cell">
                    <label class="block" for="scanningBasicRadio"><Lf:Localizer runat="server" Key="BASIC" /></label>
                    <div style="color: #202020;" id="BasicScanDescription"><Lf:Localizer runat="server" Key="BASIC_SCANNING_MODE_DESCRIPTION" /></div>
                </div>
            </div>
            <div class="table-row">
                <label class="table-cell">
                    <input id="scanningStandardRadio" type="radio" name="Mode" ng-model="mode" value="standard" aria-describedby="StandardScanDescription"/>
                </label>
                <div class="table-cell">
                    <label class="block" for="scanningStandardRadio"><Lf:Localizer runat="server" Key="STANDARD" /></label>
                    <div style="color: #202020;" id="StandardScanDescription"><Lf:Localizer runat="server" Key="STANDARD_SCANNING_MODE_DESCRIPTION" /></div>
                </div>
            </div>
        </div>

        <div class="section" ng-show="!isWebScanning() && scanningUpdateAvailable" style="text-align: center;">
            <label ng-show="scanningInstalled"><Lf:Localizer runat="server" Key="NEW_SCANNING_AVAILABLE" /></label>
            <label ng-show="!scanningInstalled"><Lf:Localizer runat="server" Key="SCANNING_INSTALL_NEEDED" /></label>
            <div>
                <a id="UpgradeDownloadButton" runat="server" target="_blank" class="btn btn-primary"></a>
            </div>
        </div>
        <div class="section" ng-show="isWebScanning() && scanningServiceUpdateAvailable" style="text-align: center;">
            <label ng-show="scanningServiceInstalled"><Lf:Localizer runat="server" Key="NEW_SCANNING_SERVICE_AVAILABLE" /></label>
            <label ng-show="!scanningServiceInstalled"><Lf:Localizer runat="server" Key="SCANNING_SERVICE_INSTALL_NEEDED" /></label>
            <div>
                <a id="UpgradeScanServiceDownloadButton" runat="server" target="_blank" class="btn btn-primary"></a>
            </div>
        </div>

        <asp:Literal ID="uxData" runat="server" Visible="False"></asp:Literal>
        <%--<asp:Literal ID="ErrorLabel" runat="server" Visible="False"></asp:Literal><br />--%>

        <label class="block" ng-show="!hideDoNotShowAgain" ng-class="{ section: metroMode || updateAvailable }">
            <input type="checkbox" ng-model="notAgain" /><Lf:Localizer runat="server" Key="DO_NOT_SHOW_DIALOG_AGAIN" />
        </label>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="okClick()" class="btn btn-primary" LabelKey="OK" lf-default ng-disabled="!allowOk()" />
    <Lf:LocalizedButton runat="server" ng-click="cancelClick()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>