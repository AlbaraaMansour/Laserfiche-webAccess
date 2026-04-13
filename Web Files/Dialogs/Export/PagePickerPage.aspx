<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="PagePickerPage.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.PagePickerPage" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Laserfiche" TagName="Watermark" Src="~/Controls91/WatermarkSelection.ascx" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="pageRangeForm">
        <div>
            <div class="section">
                <div class="table-container">
                    <div class="table-row exportOption"> 
                        <div class="table-cell exportOptionCol1">
                            <label><Lf:Localizer runat="server" Key="SELECT_PAGES_PROMPT" /></label>
                        </div>
                        <div class="table-cell exportOptionCol2">
                            <div page-picker-container></div>
                        </div>
                    </div>
                    <div class="table-row exportOption" ng-show="watermarks && watermarks.length > 1">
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
        <div class="section" ng-show="showApplyAll">
            <label class="block"> 
                <input type="checkbox" ng-model="applyPageRangeToAll" ng-disabled="pageRangeOption != 'all'" id="applyToAllCheckbox"/>
                <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("APPLY_TO_ALL_DOCUMENTS")) %>
            </label>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">    
    <Lf:LocalizedButton runat="server" ng-click="okClick()" class="btn btn-primary" LabelKey="OK" lf-default ng-disabled="pageRangeOption == 'some' && (pageRangeForm.$error.pageRangeFormat || pageRangeForm.$error.pageRangeLimit)"/>
    <Lf:LocalizedButton runat="server" ng-click="close({ canceled: true })" class="btn btn-default" LabelKey="CANCEL"/>
</asp:Content>