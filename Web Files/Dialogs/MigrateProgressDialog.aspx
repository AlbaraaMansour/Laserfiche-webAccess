<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="MigrateProgressDialog.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.MigrateProgressDialog" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">

    <div lf-bind-once="migrationString"></div>
    <uib-progressbar value="dynamicObject.value" type="info" style="margin-bottom: 0; margin-top: 10px" class="progress-striped" ng-class="{'active': dynamicObject.value != 100}"></uib-progressbar>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="cancelMigration()" class="btn btn-default" LabelKey="CANCEL"/>
</asp:Content>