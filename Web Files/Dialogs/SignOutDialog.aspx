<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="SignOutDialog.aspx.cs" Inherits="Laserfiche.WebAccess.SignOutDialog" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        {{message}}
    </div>
    <div class="section">
        <div class="table-container">
            <div class="table-row">
                <div class="table-cell"><input type="radio" name="signOutCurrent" id="signOutCurrent" ng-model="signOutAll" value="false" checked="checked" /></div>
                <div class="table-cell"><label for="signOutCurrent">{{currentRepoOptionMessage}}</label></div>
            </div>
            <div class="table-row">
                <div class="table-cell"><input type="radio" name="signOutAll" id="signOutAll" ng-model="signOutAll" value="true" /></div>
                <div class="table-cell"><label for="signOutAll"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("SIGN_OUT_ALL_REPOSITORIES")) %></label></div>
            </div>
        </div>
        <br />
        <div class="table-row">
            <div class="table-cell"><input type="checkbox" id="dontAskAgain" ng-model="dontAsk" /></div>
            <div class="table-cell"><label for="dontAskAgain"><Lf:Localizer runat="server" Key="DO_NOT_SHOW_DIALOG_AGAIN" /></label></div>
        </div>
        
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button ng-click="okClick()" class="btn btn-primary" lf-default><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("OK")) %></button>
    <button ng-click="close()" class="btn btn-default"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("CANCEL")) %></button>
</asp:Content>