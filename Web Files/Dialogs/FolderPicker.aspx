<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="FolderPicker.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.EntryPicker" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <div class="entryListingPicker">
            <div entry-listing-picker class="use-background-color" repository="{{repository}}" selected-entry="selection" selected-breadcrumb="selectedBreadcrumb" entry-id="{{root.id}}" allow-create-folder="true" entry-type-filter="5" allow-select-opened-folder="true"></div>
        </div>
        <div id="CurrentSelectionDiv"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("CURRENT_SELECTION_PROMPT")) %> {{selection.Name}}</div>
    </div>
</asp:Content>
    

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="okClick()" ng-disabled="!selection" class="btn btn-primary" LabelKey="OK" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="cancelClick()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>