<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="MoveCopyTo.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.MoveCopyTo" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section" role="document">
        <div>{{message}}</div>
        <div ng-if="!security.allPages">
            <%--<label><Lf:Localizer runat="server" Key="OPTION_PROMPT" /></label>--%>
            <label style="padding-right: 16px"><input type="radio" name="pasteOptionRadio" value="move" ng-model="option.pasteType" ng-disabled="!security.allowCut" /><Lf:Localizer runat="server" Key="MOVE" /></label>
            <label style="padding-right: 16px"><input type="radio" name="pasteOptionRadio" value="paste" ng-model="option.pasteType" ng-disabled="effectiveSelectedEntry.LinkType == -2 || !security.allowCopy" /><Lf:Localizer runat="server" Key="COPY" /></label>
            <label style="padding-right: 16px"><input type="radio" name="pasteOptionRadio" value="pasteShortcut" ng-model="option.pasteType" ng-disabled="effectiveSelectedEntry.LinkType == -2" /><Lf:Localizer runat="server" Key="COPY_SHORTCUT" /></label>
            <label ng-if="security.allFolders && !security.someShortcuts"><input type="radio" name="pasteOptionRadio" value="pasteFoldersOnly" ng-model="option.pasteType" /><Lf:Localizer runat="server" Key="COPY_FOLDERS_ONLY" /></label>
        </div>
        <div class="entryListingPicker">
            <div entry-listing-picker class="use-background-color" repository="{{repository}}" selected-entry="selectedEntry" selected-breadcrumb="selectedBreadcrumb" entry-id="{{parentId}}" allow-create-folder="true" exclude-selection="{{excludeSelection}}" entry-type-filter="{{entryTypeFilter}}" allow-select-opened-folder="true"></div>
        </div>
    </div>
</asp:Content>    

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton ng-if="option.pasteType != 'move'" runat="server" ng-click="okClick()" ng-disabled="!effectiveSelectedEntry" class="btn btn-primary" LabelKey="PASTE" lf-default />
    <Lf:LocalizedButton ng-if="option.pasteType == 'move'" runat="server" ng-click="okClick()" ng-disabled="!effectiveSelectedEntry" class="btn btn-primary" LabelKey="MOVE" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="cancelClick()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>