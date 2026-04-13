<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="EntryListingPicker.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.EntryListingPicker" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <div class="entryListingPicker">
            <div entry-listing-picker class="use-background-color" repository="{{repository}}" selected-breadcrumb="selectedBreadcrumb" selected-entry="selectedEntry" entry-id="{{startId}}"></div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="okClick()" ng-disabled="!selectedEntry" class="btn btn-primary" LabelKey="OK" lf-default/>
    <Lf:LocalizedButton runat="server" ng-click="cancelClick()" class="btn btn-default" LabelKey="CANCEL"/>
</asp:Content>