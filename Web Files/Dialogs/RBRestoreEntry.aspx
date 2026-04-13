<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="RBRestoreEntry.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.RBRestoreEntry" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <div><Lf:Localizer runat="server" Key="RESTORE_TO_ENTRYS_ORIGINAL_LOCATION_NOT_ACCESSIBLE" /></div>

        <%--<div><label><input type="radio" name="restoreEntryRadio" value="oldPath" ng-model="location" /> <Lf:Localizer runat="server" Key="RESTORE_TO_ENTRYS_ORIGINAL_LOCATION" /></label></div>
        <div><label><input type="radio" name="restoreEntryRadio" value="newPath" ng-model="location" ng-disabled="!allEntries" /> <Lf:Localizer runat="server" Key="RESTORE_TO_THE_SPECIFIED_FOLDER" /></label></div>--%>
        <div>
            <input type="text" ng-disabled="location != 'newPath'" on-blur-validator="additionalErrors" ng-pattern="regex" ng-required="true" ng-model="specifiedPath" />
            <Lf:LocalizedButton runat="server" ng-click="browseClick();" class="btn btn-default" LabelKey="BROWSE" ng-disabled="location != 'newPath'" />
        </div>
    </div>    
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="okClick();" class="btn btn-primary" LabelKey="OK" ng-disabled="invalid()" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="cancelClick();" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>