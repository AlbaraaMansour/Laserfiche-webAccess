<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ImportDialogProgress.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ImportDialogProgress" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section" ng-if="fileCount > 1">
        <label class="block">{{overallProgressLabel}}</label>
        <uib-progressbar value="progressPercentageOverall.value" type="info" class="active progress-striped block"></uib-progressbar>
    </div>

    <div class="section">
        <label style="overflow-wrap: break-word" class="block">{{currentDocumentProgressLabel}}</label>
        <uib-progressbar value="progressPercentage.value" type="info" class="active progress-striped block"></uib-progressbar>
    </div>

    <div class="section" ng-show="errorMessage.length > 0">
        {{errorMessage}}
    </div>
    <div aria-atomic="true" role="status" class="hiddenDescription" aria-relevant="all" aria-live="polite">{{progressPercentage.value}}%</div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="cancel()" class="btn btn-default" LabelKey="CANCEL"/>
</asp:Content>