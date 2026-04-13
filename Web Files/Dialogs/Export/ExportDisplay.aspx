<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ExportDisplay.aspx.cs" Inherits="Laserfiche.WebAccess.ExportDisplay" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <label>{{statusMsg}}</label><br />
    <label>{{completionMessage}}</label><br />
    <label>{{currentEntryMessage}}</label><br />
    <uib-progressbar value="dynamicObject.value" type="{{dynamicObject.type}}" ng-class="{active: !failed}" class="progress-striped"></uib-progressbar>
    <asp:Label ID="lblMsg" runat="server"></asp:Label>
    <div aria-atomic="true" role="status" class="hiddenDescription" aria-relevant="all" aria-live="polite">{{dynamicObject.value}}%</div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="cancelClick()" class="btn btn-default" ng-disabled="cancelling" LabelKey="CANCEL" />
</asp:Content>