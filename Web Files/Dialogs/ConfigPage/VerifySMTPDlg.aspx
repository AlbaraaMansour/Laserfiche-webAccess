<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="VerifySMTPDlg.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ConfigPage.VerifySMTPDlg" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.UtilControls" TagPrefix="Lf" %>

<asp:Content ID="Content3" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <p><%= Laserfiche.WebAccess.Resources.StringTable.GetString("MAIL_SERVER_TEST_DIALOG_DESCRIPTION") %></p>
    <form name="verifySMTPForm" autocomplete="off">
        <div class="form-group">
            <label for="testEmail"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("MAIL_SERVER_TEST_DIALOG_TEST_EMAIL_PROMPT")%></label>
            <input type="email" class="form-control" id="testEmail" ng-model="testEmail" required="true"/>
        </div>
    </form>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="FooterPlaceHolder" runat="server">    
    <Lf:LocalizedButton runat="server" ng-click="ok()" class="btn btn-primary" LabelKey="OK" ng-disabled="verifySMTPForm.$invalid" lf-default/>
    <Lf:LocalizedButton runat="server" ng-click="cancel()" class="btn btn-default" LabelKey="CANCEL"/>
</asp:Content>
