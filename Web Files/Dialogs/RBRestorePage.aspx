<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="RBRestorePage.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.RBRestorePage" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <div ng-show="errorMessage">{{ errorMessage }}</div>
        <div ng-show="!errorMessage"><div insert-page-picker selection="selection" support-original="true" page-count="<%= PageCount %>"></div></div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="okClick();" class="btn btn-primary" LabelKey="OK" ng-disabled="invalid() || errorMessage" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="cancelClick();" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>