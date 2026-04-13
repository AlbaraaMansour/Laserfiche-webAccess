<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PrintDocument.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Export.PrintDocument" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Laserfiche" TagName="Watermark" Src="~/Controls91/WatermarkSelection.ascx" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="exportDocumentForm">
        <div id="MainForm" runat="server">
            <div class="section">
                <div class="table-container">
                    <div style="margin-bottom: 20px">
                        {{selectionString}}
                    </div>
                    <div class="table-row">
                        <select ng-model="exportType" class="exportTypeDropdown" ng-options="type.value as type.key for type in exportTypesList"></select>
                    </div>      
                </div>         
            </div>

            <div class="section">
                <div class="table-container" ng-show="exportType != 'edoc'">
                    <div class="table-row exportOption" ng-if="!multiselect && (exportType == 'image' || exportType == 'text')"> 
                        <div class="table-cell exportOptionCol1">
                            <label><Lf:Localizer runat="server" Key="SELECT_PAGES_PROMPT" /></label>
                        </div>
                        <div class="table-cell exportOptionCol2">
                            <div page-picker-container></div>
                        </div>
                    </div>
                
                    <div class="table-row exportOption" ng-show="watermarks && watermarks.length > 1 && exportType == 'image'"> 
                        <div class="table-cell exportOptionCol1">
                            <label for="WatermarkDropdown" ng-show="!optionalWatermarks"><Lf:Localizer runat="server" Key="SELECT_A_WATERMARK_PROMPT" /></label>
                            <label for="WatermarkDropdown" ng-show="optionalWatermarks"><Lf:Localizer runat="server" Key="OPTIONAL_WATERMARKS" /></label>
                        </div>
                        <div class="table-cell exportOptionCol2">
                            <Laserfiche:Watermark id="Watermarks" runat="server" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="okClick()" class="btn btn-primary" LabelKey="PRINT" lf-default ng-disabled="exportType == 'image' && pageRangeOption == 'some' && (exportDocumentForm.$error.pageRangeFormat || exportDocumentForm.$error.pageRangeLimit)"/>
    <Lf:LocalizedButton runat="server" ng-click="cancelClick()" class="btn btn-default" LabelKey="CANCEL"/>
</asp:Content>