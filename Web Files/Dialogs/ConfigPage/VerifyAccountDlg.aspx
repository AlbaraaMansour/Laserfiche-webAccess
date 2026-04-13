<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="VerifyAccountDlg.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ConfigPage.VerifyAccountDlg" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.UtilControls" TagPrefix="Lf" %>

<asp:Content ID="Content3" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <p><%= Laserfiche.WebAccess.Resources.StringTable.GetString("VERIFY_ACCOUNTS_DIALOG_DESCRIPTION")%></p>
    <form name="verifyTrusteeForm" autocomplete="off">
        <div class="form-group">
            <div class="radio">
                <label class="radio-inline"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("WINDOWS_AUTH")%> <%if (!Request.IsLocal) { %> <%= Laserfiche.WebAccess.Resources.StringTable.GetString("KERBEROS_WARNING") %> <% } %><input type="radio" name="logintype" id="loginWinAccount" ng-model="loginWinAcc" ng-value="{{true}}"></label>
            </div>
            <div class="radio">
                <label class="radio-inline"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("PASSWORD_AUTH")%><input type="radio" name="logintype" id="loginLfAccount" ng-model="loginWinAcc" ng-value="{{false}}"></label>
            </div>
        </div>
        <fieldset ng-show="!loginWinAcc">
            <div class="form-group">
                <label class="label-for-control "><%= Laserfiche.WebAccess.Resources.StringTable.GetString("USERNAME_HEADER")%></label>
                <input type="text" class="form-control" id="username-for-test" ng-model="username" ng-required="!loginWinAcc"/>
            </div>
            <div class="form-group">
                <label class="label-for-control "><%= Laserfiche.WebAccess.Resources.StringTable.GetString("PASSWORD_HEADER")%></label>
                <input type="password" class="form-control" id="password-for-test" ng-model="password" ng-required="!loginWinAcc"/>
            </div>
        </fieldset>
    </form>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="FooterPlaceHolder" runat="server">    
    <Lf:LocalizedButton runat="server" ng-click="ok()" class="btn btn-primary" LabelKey="OK" ng-disabled="verifyTrusteeForm.$invalid" lf-default/>
    <Lf:LocalizedButton runat="server" ng-click="cancel()" class="btn btn-default" LabelKey="CANCEL"/>
</asp:Content>
