<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ScanningServiceDialog.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Scanning.ScanningServiceDialog" MasterPageFile="~/Dialogs/AngularMasterDialog.Master"  %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <scanning-service-container></scanning-service-container>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button Runat="Server" class="btn btn-link pull-left" ng-click="footerLinkClick()" ng-show="showFooterLink" ng-disabled="disableFooterLink" ng-class="{ 'disabled': disableFooterLink }"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("SCANNING_SERVICE_SCANNER_OPTIONS")%></button>
    <button Runat="Server" class="btn btn-primary" ng-click="okClick()" ng-show="showPrimaryButton" ng-disabled="disablePrimaryButton" lf-default>{{primaryButtonText}}</button>
    <button Runat="Server" class="btn btn-default" ng-click="cancelClick()"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("CANCEL")%></button>
</asp:Content>
