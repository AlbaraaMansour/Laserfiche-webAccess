<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="DocuSignNoAccount.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.DocuSignNoAccount" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>

<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon" %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" runat="Server">
    <div class="section">
        <div lf-localize="DOCUSIGN_NO_ACCOUNT" style="font-weight: 600"></div>
        <div ng-bind-html="goToOptionsHtml"></div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" runat="Server">
    <button ng-click="close()" class="btn btn-primary" lf-localize="OK"></button>
</asp:Content>
