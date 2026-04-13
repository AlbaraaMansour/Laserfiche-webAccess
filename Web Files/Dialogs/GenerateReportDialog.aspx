<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="GenerateReportDialog.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.GenerateReportDialog" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <label>{{statusMsg}}</label>
    <uib-progressbar value="dynamicObject.value" type="info" class="active progress-striped"></uib-progressbar>
    <asp:Label ID="lblMsg" runat="server"></asp:Label>
    <div aria-atomic="true" role="status" class="hiddenDescription" aria-relevant="all" aria-live="polite">{{dynamicObject.value}}%</div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="cancelClick()" class="btn btn-default" ng-disabled="cancelling" LabelKey="CANCEL" />
</asp:Content>