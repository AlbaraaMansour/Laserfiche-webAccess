<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="PluginDisabled.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Scanning.PluginDisabled" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">

    <div><%= Laserfiche.WebAccess.Resources.StringTable.GetString("PLUGIN_DISABLED_DESC") %></div>
    
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>
