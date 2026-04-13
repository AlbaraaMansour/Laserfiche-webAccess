<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ImageExportPickerPage.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Export.ImageExportPickerPage" ValidateRequest="false" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Laserfiche" TagName="Watermark" Src="~/Controls91/WatermarkSelection.ascx" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form id="form1" runat="server">
        <div id="ErrorMessage" runat="server"></div>
        <div id="MainForm" runat="server" style="width:320px;min-height:250px">
        
            <div id="WatermarkPanel" runat="server">
                <h4 style="margin-bottom:5px;" ng-show="watermarks && watermarks.length > 1"><Lf:Localizer runat="server" Key="SELECT_A_WATERMARK_PROMPT" /></h4>
                <Laserfiche:Watermark id="Watermarks" runat="server" />
            </div>

            <div>
                <h4 style="margin-bottom:5px;"><Lf:Localizer runat="server" Key="SELECT_PAGES_TO_EXPORT_PROMPT" /></h4>
                <div page-picker-container></div>
            </div>

            <div style="margin-top: 20px;">
                <h4 style="margin-bottom:5px;"><Lf:Localizer runat="server" Key="IMAGE_FORMAT_PROMPT" /></h4>
                <select style="vertical-align:middle; width: 240px" ng-model="exportFormat" ng-options="f.Key for f in exportOptions"></select>
                <div id="PasswordSection" runat="server" ng-show="exportFormat.Value == 3 && !isPdfA" style="display:none;">
                    <h4 style="margin-bottom:5px;"><Lf:Localizer runat="server" Key="DOCUMENT_SECURITY_OPTIONAL_PROMPT" /></h4>
                    <label for="exportImagePasswordBox"><Lf:Localizer runat="server" Key="PASSWORD_PROMPT" /></label>
                    <input type="password" ng-trim="false" ng-model="pdfPassword" id="exportImagePasswordBox" />
                </div>
                <div>
                    <a style="position:relative;top:5px" href="javascript:void(0);" onclick="showSettings();return false;"><Lf:Localizer runat="server" Key="MORE_EXPORT_PROMPT" /></a>
                </div>
            </div>
            <asp:HiddenField id="PageCount" runat="server"/>

        </div>
    </form>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">    
    <Lf:LocalizedButton runat="server" ng-click="okClick()" class="btn btn-primary" LabelKey="OK" lf-default/>
    <Lf:LocalizedButton runat="server" ng-click="close(null)" class="btn btn-default" LabelKey="CANCEL"/>
</asp:Content>