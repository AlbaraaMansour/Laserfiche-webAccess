<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddCertificate.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.AddCertificate"  MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div>
        <label><Lf:Localizer runat="server" Key="MANAGEMENT_IMPORT_FILE" /></label>
    </div>
    <div id="ImportFileInput">
        <input type="text" ng-model="fileName" ng-disabled="true"/>
        <div role="button" style="display: inline;" upload url="uploadUrl" max-chunk-size="{{maxChunkSize}}" replace="true" accept=".cer,.pfx" aria-label="BROWSE" button-title="BROWSE"></div>
    </div>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="!allowImport()" lf-localize="OK"></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>

