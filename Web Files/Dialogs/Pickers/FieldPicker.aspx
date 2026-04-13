<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="FieldPicker.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Pickers.FieldPicker" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyHeaderPlaceHolder" runat="server">
    <div ng-show="FieldsInfo.length > 0" style="display:inline-block;" class="pickerFilter">
        <input type="text" ng-model="model.filterString.displayName" class="searchBox" lf-localize-placeholder="SEARCH_FIELDS" />
        <div class="icon-search"></div> 
        <div class="icon-clear" ng-click="model.filterString.displayName=''" ng-show="model.filterString.displayName && model.filterString.displayName.length > 0"></div>
    </div>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <div ng-show="FieldsInfo.length <= 0">
        <div class="font-color-empty empty">
            <Lf:Localizer runat="server" Key="NO_FIELD_AVAILABLE" />
        </div>
    </div>
    <div ng-show="FieldsInfo.length > 0" style="width:100%;">        
        <div class="optionsDiv" tabindex="0">
            <div ng-show="!filteredFields.length" class="emptyPicker font-color-secondary">
                <Lf:Localizer runat="server" Key="NO_FIELD_AVAILABLE_WITH_FILTER" />
            </div>

            <div ng-show="filteredFields.length" class="PickerOptionsTable">
                <div ng-repeat="field in filteredFields = (model.fields | filter:model.filterString)" ng-hide="field.fieldtype==66">
                    <label class="pickerItemName">
                        <input type="checkbox" ng-model="field.selected" class="pickerItemCheckBox"/>
                        <span lf-bind-once="field.displayName"></span>&nbsp;(<span class="fieldType" lf-bind-once="fieldTypeStrings[field.fieldtype]"></span>)
                    </label>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <Lf:LocalizedButton runat="server" ng-click="ok()" class="btn btn-primary" LabelKey="OK" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>
