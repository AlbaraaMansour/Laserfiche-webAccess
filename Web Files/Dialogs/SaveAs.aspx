<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SaveAs.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.SaveAs" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div entry-listing-picker class="entryPicker use-background-color" repository="{{repository}}" selected-entry="selection" selected-breadcrumb="selectedBreadcrumb" exclude-selection="-2" entry-id="{{parentId}}" allow-select-opened-folder="true" entry-type-filter="NotDocuments"></div>

    <div class="section">
        <div class="table-container">
            <div class="table-row">
                <div class="table-cell"><label><Lf:Localizer runat="server" Key="FILE_NAME_PROMPT" /></label></div>
                <div class="table-cell"><input type="text" id="nameInput" ng-model="newName" /></div>
            </div>
        </div>
    </div>
</asp:Content>
    

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="okClick()" ng-disabled="!isValid() || working" class="btn btn-primary" LabelKey="OK" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="close(null)" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>
