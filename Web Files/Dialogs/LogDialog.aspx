<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="LogDialog.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.LogDialog" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <pre id="LogData" runat="server"></pre>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="close(null)" class="btn btn-default" LabelKey="OK" />
</asp:Content>