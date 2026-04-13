<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ClipboardWaitPage.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ClipboardWaitPage" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div ng-show="errorMessage" class="section">
        <label class="block error">{{errorMessage}}</label>
    </div>
    <div class="section" ng-hide="errorMessage">
        <label class="block <%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>">{{((srcType == pagesType) && "<%= Laserfiche.WebAccess.Resources.StringTable.GetString("OPERATION_IN_PROGRESS") %>") || status}}</label>
        <uib-progressbar value="dynamicObject.value" type="info" class="active progress-striped block"></uib-progressbar>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server" ng-show="cancellable || errorMessage">    
    <Lf:LocalizedButton runat="server" ng-click="close();" class="btn btn-default" LabelKey="OK" lf-default ng-disabled="!errorMessage" ng-show="errorMessage" />
    <Lf:LocalizedButton runat="server" ng-click="cancel();" class="btn btn-default" LabelKey="CANCEL" ng-disabled="aborted || !cancellable || errorMessage" ng-show="cancellable && !errorMessage" />
</asp:Content>