<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CopyTextDialog.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.CopyTextDialog" MasterPageFile="~/Dialogs/AngularMasterDialog.Master"%>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="alert alert-warning" ng-show="copyToClipboardFailed"><Lf:Localizer runat="server" Key="COPY_TO_CLIPBOARD_FAILED" /></div>
    <div class="scroll-x scroll-y">
        <textarea id="copyTextInput" ng-model="model.copyText" style="width: 100%; resize: none; height: 8em" maxlength="800" ng-maxlength="800"></textarea>
    </div>
    <div class="section" ng-show="promptInstallPlugin" style="text-align: center;">
        <label ng-show="oldPluginInstalled"><Lf:Localizer runat="server" Key="NEWER_LFWA_PLUGIN_AVAILABLE" /></label>
        <label><Lf:Localizer runat="server" Key="INSTALL_LFWA_PLUGIN_TO_COPY_TEXT" /></label>
        <div>
            <a id="UpgradeDownloadButton" runat="server" target="_blank" class="btn btn-primary"></a>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton id="OkButton" runat="server" ng-click="copyToClipboardAndClose()" class="btn btn-primary"/>
</asp:Content>