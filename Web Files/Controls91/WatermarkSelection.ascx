<%@ Control Language="C#" AutoEventWireup="false" CodeBehind="WatermarkSelection.ascx.cs" Inherits="Laserfiche.WebAccess.Controls91.WatermarkSelection" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<div runat="server" id="container" dialog-data="'inserted server-side'" ng-show="watermarks && watermarks.length > 1">
    <select id="WatermarkDropdown" ng-options="wm as wm.text for wm in watermarks" ng-model="watermark" ng-change="watermarkText = watermark.text"></select>
</div>
