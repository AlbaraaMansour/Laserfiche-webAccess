<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MigrateEntries.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.MigrateEntries" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">

    <div>
        <span lf-localize="DESTINATION_VOLUME_PROMPT"></span>
        <select tabindex="0" ng-disabled="migrationStarted || migrationComplete" ng-options="vol.name for vol in volumesList" ng-model="selected.volume" style="margin-left: 16px;width: initial">

        </select>
    </div>
    
    
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="migrateClick()" lf-localize="MIGRATE"></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>