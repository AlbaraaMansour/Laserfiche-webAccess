<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="CheckOutDocPage.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.CheckOutDocPage" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div id="IconAndName" runat="server"></div>
    <div>
    <span style="vertical-align: top;"><Lf:Localizer runat="server" Key="COMMENTS_PROMPT" /></span>
    <textarea ng-model="commentText" style="width: 280px; height: 80px; margin-left: 20px; margin-right: 20px; resize:none;"></textarea>
    <br />
    <label id="EditingPrompt" runat="server">
        <input type="checkbox" checked="checked" />
        <Lf:Localizer runat="server" Key="OPEN_DOC_FOR_EDITING_PROMPT" />
    </label>
    <br />
    <div runat="server" id="CheckoutInstructions" style="color: #999;">
        <div><Lf:Localizer runat="server" Key="COMPLETE_CHECKOUT_PROCESS_PROMPT" /></div>
        <ul style="margin: 5px 20px;">
            <li><Lf:Localizer runat="server" Key="CLICK" /> <span style="font-weight:bold"><Lf:Localizer runat="server" Key="CHECK_OUT" /></span></li>
            <li><Lf:Localizer runat="server" Key="SAVE_DOCUMENT_TO_HARD_DRIVE" /></li>
        </ul>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">    
    <Lf:LocalizedButton runat="server" ng-click="checkOut()" class="btn btn-primary" LabelKey="CHECK_OUT" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="close(null)" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>