<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ModifySeveralSecurities.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.ModifySeveralSecurities" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="ModifySecurityForm" style="height: 370px; position: relative;">
        <div class="management-command-bar">
            <label class="rightsRow" lf-localize="MODIFY_RIGHTS_AS_A_GROUP"></label>
        </div>
        <div class="management-grid" ui-grid="templateAssignedRightsGridOptions" ui-grid-auto-resize ui-grid-resize-columns ui-grid-edit role="grid">
        </div>
    </form>  
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="!modified" lf-localize="OK" id="okButton" lf-default></button> 
    <button class="btn" ng-click="cancelClick()" id="cancelButton" lf-localize="CANCEL"></button>
</asp:Content>