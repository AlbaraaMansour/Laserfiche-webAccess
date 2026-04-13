<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="Progress.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Progress" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <label style="overflow-wrap: break-word" class="block" ng-show="status">{{status}}</label>
        <uib-progressbar value="dynamicObject.value" type="info" class="active progress-striped block"></uib-progressbar>
    </div>    
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="cancelling = true; cancelClick();" class="btn btn-default" ng-disabled="cancelling" LabelKey="CANCEL" />
</asp:Content>