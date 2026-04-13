<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="BusinessProcessPicker.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Pickers.BusinessProcessPicker" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyHeaderPlaceHolder" runat="server">
    <div ng-show="businessProcessNames.length > 0" class="pickerFilter">
        <input type="text" ng-model="model.filterString.name" class="searchBox" lf-localize-placeholder="SEARCH_BPS" />
        <div class="icon-search"></div> 
        <div class="icon-clear" ng-click="model.filterString.name=''" ng-show="model.filterString.name && model.filterString.name.length > 0"></div>
    </div>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <div ng-show="businessProcessNames.length <= 0">
        <div class="font-color-empty empty">
            <Lf:Localizer runat="server" Key="NO_BP_AVAILABLE" />
        </div>
    </div>
    <div ng-show="businessProcessNames.length > 0" style="width:100%;">
        <div class="optionsDiv" tabindex="0">
            <div ng-show="!filteredBps.length" class="emptyPicker font-color-secondary">
                <Lf:Localizer runat="server" Key="NO_BP_AVAILABLE_WITH_FILTER" />
            </div>
            <div ng-show="filteredBps.length" class="PickerOptionsTable">
                <div ng-repeat="bp in filteredBps = (model.bps | filter:model.filterString)">
                    <input type="checkbox" id="checkBox_{{ $index }}" ng-model="bp.selected" class="pickerItemCheckBox"/>
                    <label for="checkBox_{{ $index }}" class="pickerItemName" title="{{bp.name}}">{{ bp.name }}</label>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <Lf:LocalizedButton runat="server" ng-click="ok()" class="btn btn-primary" LabelKey="OK" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>
