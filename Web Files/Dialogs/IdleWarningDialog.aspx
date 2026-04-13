<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="IdleWarningDialog.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.IdleWarningDialog" MasterPageFile="~/Dialogs/AngularMasterDialog.Master"%>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section noFocusOutline" tabindex="0" role="document">
        {{idleMessage}}
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton id="OkButton" runat="server" ng-click="staySignedIn()" class="btn btn-primary"/>
</asp:Content>