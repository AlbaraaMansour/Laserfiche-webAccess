<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="GeneratePassword.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.GeneratePassword" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section" role="document">
        <div>
            <label><Lf:Localizer runat="server" Key="NEW_PASSWORD" /></label>
        </div>
        <div class="user-info-button-group">
            <input type="text" ng-model="newPassword" style="width: 100%;"/>
            <button class="btn btn-default" ng-click="regeneratePassword();"><Lf:Localizer runat="server" Key="REGENERATE" /></button>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" lf-localize="OK" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
