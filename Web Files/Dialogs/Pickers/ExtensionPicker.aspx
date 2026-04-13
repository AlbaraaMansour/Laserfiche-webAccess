<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="ExtensionPicker.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Pickers.ExtensionPicker" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="StylePlaceHolder" runat="server">
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyHeaderPlaceHolder" runat="server">
    <div ng-show="model.extensions.length > 0" style="display:inline-block;" class="pickerFilter">
        <input type="text" ng-model="model.extFilter.display" class="searchBox" lf-localize-placeholder="SEARCH_EXTENSIONS" />
        <div class="icon-search"></div> 
        <div class="icon-clear" ng-click="model.extFilter.display=''" ng-show="model.extFilter.display && model.extFilter.display.length > 0"></div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" runat="server">

    <div ng-show="model.extensions.length <= 0">
        <div class="font-color-empty empty">
            <Lf:Localizer runat="server" Key="NO_EXT_AVAILABLE" />
        </div>
    </div>

    <div ng-show="model.extensions.length > 0" style="width:100%;">
        <div class="optionsDiv" tabindex="0">
            <div ng-show="model.extensions.length > 0 && (model.extensions | filter:model.extFilter.display).length == 0" class="emptyPicker font-color-secondary" lf-localize="NO_EXTENSIONS_MATCH_CRITERIA">
            </div>
            <div ng-hide="model.extensions.length > 0 && (model.extensions | filter:model.extFilter.display).length == 0" class="PickerOptionsTable">
                <div ng-repeat="extension in model.extensions | filter:model.extFilter">
                    <input type="checkbox" ng-model="extension.selected" id="ext_{{$index}}" class="pickerItemCheckBox" />
                    <label for="ext_{{$index}}" class="pickerItemName" title="extension.display">{{extension.display}}</label>
                </div>
            </div>
        </div>
    </div>


</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <Lf:LocalizedButton runat="server" ng-click="ok()" class="btn btn-primary" LabelKey="OK" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>
