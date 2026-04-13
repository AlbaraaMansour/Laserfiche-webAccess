<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ExportFolderWatermarksPickerPage.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Export.ExportFolderWatermarksPickerPage" ValidateRequest="false" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Laserfiche" TagName="Watermark" Src="~/Controls91/WatermarkSelection.ascx" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form id="form1"  runat="server">
        <div id="ErrorMessage" runat="server"></div>
        <div id="propertiesHeaderContainer" style="margin-bottom:20px; vertical-align: middle;" >
            <img id="EntryIcon" runat="server" style="left: 2px; position: relative;" />
            <span runat="server" ID="tbEntryPath" Width="280px" ReadOnly="true" style="border: 0px; vertical-align: middle;"></span>
            <asp:TextBox runat="server" ID="tbEntryPathTextBox" Width="480px" ReadOnly="true" style="border: 0px; vertical-align: middle; margin-bottom:0px;max-width:calc(100% - 30px);text-overflow:ellipsis;"></asp:TextBox>
        </div>        
        <div id="MainForm" runat="server" style="width:480px;height:200px;max-width:100%;">
            <div id="WatermarkPanel" runat="server">
                <h4 style="margin-bottom:5px;" ng-show="watermarks && watermarks.length > 1"><Lf:Localizer runat="server" Key="SELECT_A_WATERMARK_PROMPT" /></h4>
                <Laserfiche:Watermark ID="WatermarksCtrl" runat="server" />
            </div>
            <br />
            <label style="vertical-align: top"><input type="checkbox" ng-model="applySettingsToAll" /><Lf:Localizer runat="server" Key="APPLY_WATERMARKS_TO_ALL_DOCUMENTS" /></label>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">    
    <Lf:LocalizedButton runat="server" ng-click="okClick()" class="btn btn-primary" LabelKey="OK" lf-default/>
    <Lf:LocalizedButton runat="server" ng-click="cancelClick()" class="btn btn-default" ng-disabled="cancelling" LabelKey="CANCEL"/>
</asp:Content>