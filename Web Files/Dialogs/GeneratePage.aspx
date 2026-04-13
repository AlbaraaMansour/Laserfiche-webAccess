<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="GeneratePage.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.GeneratePage" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section" ng-show="documentInfos && documentInfos.length"> 
        <label class="block">{{headerLabel}}</label>
        <uib-progressbar value="dynamicObject.value" type="info" class="active progress-striped block"></uib-progressbar>
        <label class="block">{{documentName}}</label>
    </div>
    <div class="section" ng-show="documentInfos && documentInfos.length == 0">
        {{msg1}}
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="closeClick()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>