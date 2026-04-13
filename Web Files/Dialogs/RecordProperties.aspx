<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="RecordProperties.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.RecordProperties" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div ng-show="errorMessage">{{errorMessage}}</div>
    <div ng-hide="errorMessage" update-record-properties repository="repository" entry-id="{{entryId}}" properties="properties" save-callback="saveCallback();" error-callback="errorCallback(error);"></div>
</asp:Content>    

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="okClick()" ng-disabled="errorMessage || !canSave()" class="btn btn-primary" LabelKey="OK" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="cancelClick()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>