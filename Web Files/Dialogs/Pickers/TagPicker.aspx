<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="TagPicker.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Pickers.TagPicker" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyHeaderPlaceHolder" runat="server">
    <div ng-show="TagsInfo.length > 0" style="display:inline-block;" class="pickerFilter">
        <input type="text" ng-model="model.filterString.displayName" class="searchBox" lf-localize-placeholder="SEARCH_TAGS" />
        <div class="icon-search"></div> 
        <div class="icon-clear" ng-click="model.filterString.displayName=''" ng-show="model.filterString.displayName && model.filterString.displayName.length > 0"></div>
    </div>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <div ng-show="TagsInfo.length <= 0">
        <div class="font-color-empty empty">
            <Lf:Localizer runat="server" Key="NO_TAG_AVAILABLE" />
        </div>
    </div>
    <div ng-show="TagsInfo.length > 0" style="width:100%;">
        <div class="optionsDiv" tabindex="0">
            <div ng-show="!filteredTags.length" class="emptyPicker font-color-secondary">
                <Lf:Localizer runat="server" Key="NO_TAG_AVAILABLE_WITH_FILTER" />
            </div>

            <div ng-show="filteredTags.length" class="PickerOptionsTable">
                <div ng-repeat="tag in filteredTags = (model.tags | filter:model.filterString)">
                    <input type="checkbox" id="checkBox_{{ $index }}" ng-model="tag.selected" class="pickerItemCheckBox"/>
                    <label for="checkBox_{{ $index }}" class="pickerItemName" title="{{tag.displayName}}">{{ tag.displayName }}</label>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <Lf:LocalizedButton runat="server" ng-click="ok()" class="btn btn-primary" LabelKey="OK" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>
