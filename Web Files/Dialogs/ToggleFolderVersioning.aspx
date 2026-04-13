<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ToggleFolderVersioning.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ToggleFolderVersioning" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section" role="document" aria-describedby="DescriptionDiv">
        <div id="DescriptionDiv" style="margin-bottom: 24px">
            <span ng-if="startTracking" lf-localize="START_TRACKING_VERSIONS_DESC"></span>
            <span ng-if="!startTracking" lf-localize="STOP_TRACKING_VERSIONS_DESC"></span>
            <span ng-if="!startTracking" lf-localize="STOP_TRACKING_WARNING" style="display:block; margin-top: 10px;"></span>
        </div>
        <label class="block">
            <input type="checkbox" ng-model="applyToSubfolders" /><Lf:Localizer runat="server" Key="APPLY_TO_ALL_SUBFOLDERS" />
        </label>
        <label ng-show="startTracking" class="block">
            <input type="checkbox" ng-model="applyToDocuments" /><Lf:Localizer runat="server" Key="APPLY_TO_EXISTING_DOCUMENTS" />
        </label>
    </div>    
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="okClick()" class="btn btn-primary" LabelKey="OK" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>