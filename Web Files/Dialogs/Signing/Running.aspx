<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Running.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Signing.Running" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <Lf:Localizer ID="Localizer1" runat="server" Key="SIGNING_RUNNING_BODY" />
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="close(0)" class="btn btn-primary" LabelKey="OK" />
</asp:Content>
