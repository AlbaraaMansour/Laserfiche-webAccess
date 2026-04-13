<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="GenerateSearchableText.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.OCR.GenerateSearchableText" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>

<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content4" ContentPlaceHolderID="StylePlaceHolder" Runat="Server">
<style type="text/css">
    .explanation
    {
        margin-top: -10px;
        margin-left:16px;
    }
    .radioSet
    {
        padding-left:20px;
    }
</style>
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="generateSearchableTextForm">
        <div class ="section">
            <span style="padding:5px"> {{ getString("IMAGE_PAGE_RANGE_PICKER_DESCRIPTION") }}: </span>
            <div class = "radioSet">
                <div class="contentRow" ng-repeat="option in ImagePageRangeOptions">
                    <label style="display:inline-block">
                        <input type="radio" name="PageRangeOptions" ng-model="$parent.pageOption" ng-value="option.val" />
                        <span>{{ option.des }}</span> 
                    </label>
                    <div page-range page-count="{{ pageCount }}" page-selection="$parent.pageSelection" ng-show="option.range" ng-disabled="$parent.pageOption != option.val"></div>
                </div>
                <div ng-show="pageCount > 0" style="margin: 5px 20px; font-size: 13px; font-weight: normal;" lf-localize="PAGE_RANGE_EXAMPLE"></div>
            </div>
        </div>
        <%--<div class="section" style="padding-bottom:0px" ng-show="hasBoth && !autoHandleImagedEdocs">
            <span style="padding:5px">{{ getString("FILE_WITH_IMAGE_AND_EDOC_CHOICE_DESCRIPTION_ROW") }}.</span>
            <div class="radioSet">
                <div class="contentRow" ng-repeat="option in FileWithBothOptions">
                    <label style="display:inline-block">
                        <input type="radio" name="WithBothOptions" ng-model="$parent.fileWithBothDecision" ng-value="option.val" />
                        <span>{{ option.des }}</span>
                    </label>
                </div>
            </div>
        </div>--%>
    </form>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="startOcr()" class="btn btn-primary" lf-default ng-disabled="startOcrImages || (pageOption === ImagePageRangeValues.PageRange && (generateSearchableTextForm.$error.pageRangeFormat || generateSearchableTextForm.$error.pageRangeLimit))" LabelKey="OK"/>
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL"/>
</asp:Content>
