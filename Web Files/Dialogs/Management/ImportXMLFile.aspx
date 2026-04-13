<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ImportXMLFile.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.ImportXMLFile" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div>
        <label><Lf:Localizer runat="server" Key="MANAGEMENT_IMPORT_FILE" /></label>
    </div>
    <div id="ImportFileInput">
        <input type="text" ng-model="fileName" ng-disabled="true"/>
        <div style="display: inline;" upload url="uploadUrl" max-chunk-size="{{maxChunkSize}}" replace="true" accept=".xml" button-title="BROWSE"></div>
    </div>
    <div>
        <label><Lf:Localizer runat="server" Key="MANAGEMENT_IMPORT_OPTIONS" /></label>
    </div>
    <select ng-model="importOption" style="width: 100%;" ng-show="type != XmlType.Attribute">
        <option value="0"><Lf:Localizer runat="server" Key="MANAGEMENT_CREATE_NEW_OBJECT_ONLY_IF_MATCHING_OBJECTS_DO_NOT_EXIST" /></option>
        <option value="1"><Lf:Localizer runat="server" Key="MANAGEMENT_ALWAYS_CREATE_NEW_OBJECT" /></option>
        <option value="2"><Lf:Localizer runat="server" Key="MANAGEMENT_ONLY_UPDATE_EXISTING_OBJECTSDO_NOT_CREATE_NEW_OBJECTS" /></option>
        <option value="3"><Lf:Localizer runat="server" Key="MANAGEMENT_UPDATE_EXISTING_OBJECTS_OR_CREATE_NEW_OBJECTS" /></option>
    </select>

     <select ng-model="importOption" style="width: 100%;" ng-show="type == XmlType.Attribute">
        <option value="0"><Lf:Localizer runat="server" Key="MANAGEMENT_ATTRIBUTE_IMPORT_REPLACE" /></option>
        <option value="1"><Lf:Localizer runat="server" Key="MANAGEMENT_ATTRIBUTE_IMPORT_RETAIN" /></option>
        <option value="2"><Lf:Localizer runat="server" Key="MANAGEMENT_ATTRIBUTE_IMPORT_STOP" /></option>
        <option value="3"><Lf:Localizer runat="server" Key="MANAGEMENT_ATTRIBUTE_IMPORT_CONTINUE" /></option>
    </select>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="!allowImport()" lf-localize="OK"></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
