<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="VolumePicker.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Pickers.VolumePicker" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="StylePlaceHolder" runat="server">
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyHeaderPlaceHolder" runat="server">
    <div ng-show="model.volumes.length > 0" style="display:inline-block;" class="pickerFilter">
        <input type="text" ng-model="model.filterString.name" class="searchBox" lf-localize-placeholder="SEARCH_VOLUMES" />
        <div class="icon-search"></div> 
        <div class="icon-clear" ng-click="model.filterString.name=''" ng-show="model.filterString.name && model.filterString.name.length > 0"></div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" runat="server">

    <div ng-show="model.volumes.length <= 0">
        <div class="font-color-empty empty">
            <Lf:Localizer runat="server" Key="NO_VOLUMES_AVAILABLE" />
        </div>
    </div>

    <div ng-show="model.volumes.length > 0" style="width:100%;">
        <div class="optionsDiv" tabindex="0">
            <div ng-show="model.volumes.length > 0 && (model.volumes | filter:model.filterString.name).length == 0" class="emptyPicker font-color-secondary" lf-localize="NO_VOLUME_AVAILABLE_WITH_FILTER">
            </div>

            <div ng-hide="model.volumes.length > 0 && (model.volumes | filter:model.filterString.name).length == 0" class="PickerOptionsTable">
                <div ng-repeat="volume in model.volumes | filter:model.filterString.name">
                    <input type="checkbox" ng-model="volume.selected" id="vol_{{$index}}" class="pickerItemCheckBox" />
                    <label for="vol_{{$index}}" class="pickerItemName" title="volume.name">{{volume.name}}</label>
                </div>
            </div>
        </div>
    </div>

</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <Lf:LocalizedButton runat="server" ng-click="ok()" class="btn btn-primary" LabelKey="OK" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>
