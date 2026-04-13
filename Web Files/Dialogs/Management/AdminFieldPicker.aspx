<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="AdminFieldPicker.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.AdminFieldPicker" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyHeaderPlaceHolder" runat="server">
    <div ng-show="model.fields.length > 0" class="pickerFilter">
        <input type="text" ng-model="model.filterString.name" class="searchBox" lf-localize-placeholder="SEARCH_FIELDS" />
        <div class="icon-search"></div> 
        <div class="icon-clear" ng-click="model.filterString.name=''" ng-show="model.filterString.name && model.filterString.name.length > 0"></div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <div ng-show="!retrievedFields"><center><i class="icon-spinner icon-spin"></i></center></div>
    <span ng-show="retrievedFields" picker-dialog model="model" options="model.fields" no-available-key="NO_FIELD_AVAILABLE" placeholder-key="SEARCH_FIELDS" 
        no-filtered-available-key="NO_FIELD_AVAILABLE_WITH_FILTER"></span>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <Lf:LocalizedButton runat="server" ng-click="ok()" class="btn btn-primary" LabelKey="ADD" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>