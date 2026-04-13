<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ImportBriefcasePasswordDialog.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ImportBriefcasePasswordDialog" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">

    <div class="section">
        <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("BRIEFCASE_PASSWORD_PROTECTED")) %>
        <br /><br />
        <input type="password" ng-model="briefcasePassword" /> <span class="error" ng-show="passwordAttempts > 0"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("PASSWORD_ENTERED_NOT_VALID")) %></span>
    </div>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="ok()" ng-disabled="briefcasePassword.length == 0"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("OK") %></button>
    <button class="btn btn-default" ng-click="cancel()"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("CANCEL") %></button>
</asp:Content>