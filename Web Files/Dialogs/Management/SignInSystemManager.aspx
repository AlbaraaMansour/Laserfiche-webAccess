<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="SignInSystemManager.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.SignInSystemManager" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="signInForm">
        <div class="section" role="document">
            <div>
                <label><Lf:Localizer runat="server" Key="USERNAME" /></label>
                <span class="requiredStar">*</span>
            </div>
            <div>
                <input type="text" ng-model="userName" style="width: 100%;" required on-blur-validator override-default="false" />
            </div>

            <div>
                <label><Lf:Localizer runat="server" Key="PASSWORD" /></label>
            </div>
            <div>
                <input type="password" ng-model="password" style="width: 100%;" />
            </div>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="signInForm.$invalid || signingIn" lf-localize="OK" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
