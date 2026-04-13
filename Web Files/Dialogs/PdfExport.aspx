<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="PdfExport.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.PdfExport" ValidateRequest="false" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>
<%@ Register TagPrefix="Laserfiche" TagName="Watermark" Src="~/Controls91/WatermarkSelection.ascx" %>

<asp:Content ID="Content3" ContentPlaceHolderID="StylePlaceHolder" Runat="Server">
    <style type="text/css">
        .ControlGroup
        {
            margin: 3px;
            border: 1px solid black;
            padding: 2px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form id="form1" runat="server">
        <div id="ErrorMessage" runat="server"></div>
        <div id="MainForm" runat="server" style="width:320px;height:200px;">
            <div id="WatermarkPanel" runat="server">
                <h4 style="margin-bottom:5px;" ng-show="watermarks && watermarks.length > 1"><Lf:Localizer runat="server" Key="SELECT_A_WATERMARK_PROMPT" /></h4>
                <Laserfiche:Watermark ID="WatermarksCtrl" runat="server" />
            </div>
            <asp:Panel runat="server" ID="SelectPagesPanel">
                <h4 style="margin-bottom:5px;"><Lf:Localizer runat="server" Key="SELECT_PAGES_TO_EXPORT_PROMPT" /></h4>
                <div page-picker-container></div>
            </asp:Panel>
            <asp:Panel runat="server" ID="DocumentSecurityPanel">
                <h4 style="margin-top:20px; margin-bottom:5px;"><Lf:Localizer runat="server" Key="DOCUMENT_SECURITY_OPTIONAL_PROMPT" /></h4>
                <label for="PdfPassword"><Lf:Localizer runat="server" Key="PASSWORD_PROMPT" /></label> <input type="password" ng-trim="false" id="PdfPassword" style="vertical-align:middle; width: 200px;" />
            </asp:Panel>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="okClick()" class="btn btn-primary" LabelKey="DOWNLOAD" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="close(null)" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>