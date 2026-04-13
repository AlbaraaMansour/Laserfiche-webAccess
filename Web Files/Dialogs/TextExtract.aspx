<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="TextExtract.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.TextExtract" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div ng-show="documentInfos && documentInfos.length" class="section">
        <label class="block">{{headerLabel}}</label>
        <uib-progressbar value="dynamicObject.value" type="info" class="active progress-striped block"></uib-progressbar>
        <div>
            <label>{{documentName}}</label>
            <label class="textExtractStatus">{{statusMessage}}</label>
        </div>
    </div>
    <div ng-show="documentInfos && documentInfos.length == 0" class="section">
        <div>{{msg1}}</div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="closeClick()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>