<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ImportBriefcaseAddTemplateDialog.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ImportBriefcaseAddTemplateDialog" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("NEW_TEMPLATE_NAME_PROMPT")) %>
    <input type="text" ng-model="templateName" />
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">    
    <button class="btn btn-primary" ng-click="ok()" ng-disabled="templateName.length == 0"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("OK") %></button>
    <button class="btn btn-default" ng-click="cancel()"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("CANCEL") %></button>
</asp:Content>