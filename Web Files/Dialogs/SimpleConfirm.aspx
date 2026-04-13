<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="SimpleConfirm.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.SimpleConfirm" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <div><%= Description %></div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="close(true);" class="btn btn-primary" lf-default LabelKey="YES" />
    <Lf:LocalizedButton runat="server" ng-click="close();" class="btn" lf-default LabelKey="NO" />
</asp:Content>