<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DeleteTemplate.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.DeleteTemplate" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="DeleteTemplateForm">
        <p>{{warning}}</p>
        <div class="retain-field-option">            
            <input id="retainField" type="checkbox" ng-model="isRetainFields"  ng-change="retainFields(isRetainFields)" />
            <label for="retainField"  lf-localize="RETAIN_FIELD_DEFINITIONS"></label>
        </div>
        <p lf-localize="CURRENT_FIELD_ASSOCIATION"></p>
        <div class="templateDeletePane management-grid" ui-grid="deleteTemplateGridOption" ui-grid-selection ui-grid-auto-resize ui-grid-edit role="grid"></div>
    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-danger" ng-click="okClick()" lf-localize="OK"></button> 
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>