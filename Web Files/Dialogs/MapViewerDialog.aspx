<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="MapViewerDialog.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.MapViewer" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>

<asp:Content ID="Content3" ContentPlaceHolderID="BodyHeaderPlaceHolder" Runat="Server">
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
       
    <div embedded-map-viewer enabled="true" map-container="updateLocationDialog" class="MapViewerDialog" readonly="{{readonly}}"></div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <span ng-show="savingLocations" lf-localize="SAVING"></span>
    <button class="btn btn-defaul btn-primary" ng-click="close(1)" ng-show="!readonly" ng-disabled="!enableSave()" lf-localize="SAVE"></button>
    <button class="btn btn" ng-click="close(0, $event)" lf-default><%= Laserfiche.WebAccess.Resources.StringTable.GetString(ReadOnly ? "CLOSE" : "CANCEL") %></button>
</asp:Content>