<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="RepoConnLoginDlg.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ConfigPage.RepoConnLoginDlg" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.UtilControls" TagPrefix="Lf" %>

<asp:Content ID="Content3" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <form id="form1" autocomplete="off">
        <div class="lfaccount-login" ng-hide="!ShowWinDomain">
            <div class="info"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("SPECIFY_WINDOWS_LOGIN_DOMAIN")%></div>
            <div class="form-group" style="margin-bottom: 0; margin-top: 16px;">
                <input id="domainName" type="text" ng-model="WinDomain"/>
            </div>
        </div>
        <div class="lfaccount-login" ng-hide="ShowWinDomain">
            <div class="info"></div>
            <div class="form-group">
                <label for="username"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("USERNAME_PROMPT") %></label>
                <input type="email" class="form-control" id="username" ng-model="LFUsername" ng-required="!ShowWinDomain" ng-enter="ok()">
            </div>
            <div class="form-group">
                <label for="password"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("PASSWORD_PROMPT") %></label>
                <input type="password" class="form-control" id="password" ng-model="LFPassword" ng-required="!ShowWinDomain" ng-enter="ok()">
            </div>

        </div>
        <span id="ErrorMessage" class="error-message" ng-show="ErrorMessage">{{ErrorMessage}}</span>
    </form>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <Lf:LocalizedButton runat="server" ng-click="ok()" class="btn btn-primary" LabelKey="OK" lf-default/>
    <Lf:LocalizedButton runat="server" ng-click="cancel()" class="btn btn-default" LabelKey="CANCEL"/>
</asp:Content>
