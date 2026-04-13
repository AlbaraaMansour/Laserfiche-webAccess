<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="PrintableListingTypePicker.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Pickers.PrintableListingTypePicker" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="StylePlaceHolder" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <div class="section">
        <label class="block"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("OUTPUT_FORMAT_QUESTION") %></label>
        <label class="block"><input type="radio" ng-model="listingType" value="table"><Lf:Localizer ID="Localizer1" runat="server" Key="TABLE_STYLE" /></label>
        <label class="block"><input type="radio" ng-model="listingType" value="list"><Lf:Localizer ID="Localizer2" runat="server" Key="LIST_STYLE" /></label>
    </div>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <Lf:LocalizedButton runat="server" ng-click="ok()" class="btn btn-primary" LabelKey="OK" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>
