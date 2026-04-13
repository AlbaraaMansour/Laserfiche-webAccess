<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="Running.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Scanning.Running" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <Lf:Localizer runat="server" Key="SCANNING_RUNNING_BODY" />
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="close(0)" class="btn btn-primary" LabelKey="OK" />
</asp:Content>