<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ConfirmPluginInstalled.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ConfirmPluginInstalled" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <div id="ErrorMessage" class="alert alert-danger" runat="server"></div>
        <div id="Description" runat="server"></div>
        <a id="DownloadLink" class="btn btn-default DownloadLink" target="_blank" runat="server"></a>
        <div id="ConfirmMessage" runat="server"></div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <a id="HelpLink" runat="server" class="btn btn-link helpButton" role="link" target="_blank"/></a>
    <Lf:LocalizedButton runat="server" ng-click="close(true)" class="btn btn-primary" LabelKey="CONTINUE" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>