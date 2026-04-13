<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="RmSchedulePicker.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Pickers.RmSchedulePicker" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="StylePlaceHolder" runat="server">
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyHeaderPlaceHolder" runat="server">
    <%-- TODO: This was taken out from picker-dialog, we should have a master picker dialog in 11 since all the pickers are basically doing the same thing --%>
    <div ng-show="model.schedules.length > 0" class="pickerFilter">
        <input type="text" ng-model="model.filterString.name" class="searchBox" lf-localize-placeholder="SEARCH_RETENTION_SCHEDULES" />
        <div class="icon-search"></div>
        <div class="icon-clear" ng-click="model.filterString.name=\'\'" ng-show="model.filterString.name && model.filterString.name.length > 0"></div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <span picker-dialog model="model" options="model.schedules" no-available-key="NO_RETENTION_SCHEDULES_AVAILABLE" 
        no-filtered-available-key="NO_RETENTION_SCHEDULES_AVAILABLE_WITH_FILTER"></span>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <Lf:LocalizedButton runat="server" ng-click="ok()" class="btn btn-primary" LabelKey="OK" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>