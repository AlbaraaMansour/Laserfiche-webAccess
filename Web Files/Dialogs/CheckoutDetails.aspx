<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="CheckoutDetails.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.CheckoutDetails" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <div class="table-container">
            <div class="table-row">
                <div class="table-cell"><label><Lf:Localizer runat="server" Key="DOCUMENT_PROMPT" /></label></div>
                <div class="table-cell"><label><nobr>{{documentName}}</nobr></label></div>
            </div>
            <div class="table-row">
                <div class="table-cell"><label><Lf:Localizer runat="server" Key="PATH_PROMPT" /></label></div>
                <div class="table-cell"><label>{{path}}</label></div>
            </div>
            <div class="table-row">
                <div class="table-cell"><label><Lf:Localizer runat="server" Key="DATE_CHECKED_OUT_PROMPT" /></label></div>
                <div class="table-cell"><label>{{checkoutDate}}</label></div>
            </div>
            <div class="table-row">
                <div class="table-cell"><label><Lf:Localizer runat="server" Key="CHECKED_OUT_BY_PROMPT" /></label></div>
                <div class="table-cell"><label>{{checkoutOwner}}</label></div>
            </div>
        </div>
        <label class="block" for="CommentContent"><Lf:Localizer runat="server" Key="COMMENTS_PROMPT" /></label>
        <textarea class="block" id="CommentContent" style="width: 100%; max-width: 360px;" cols="25" rows="6" ng-model="versionComment" ng-disabled="readOnly"></textarea>
    </div>
</asp:Content>
    
<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="okClick()" class="btn btn-primary" LabelKey="OK" />
</asp:Content>
