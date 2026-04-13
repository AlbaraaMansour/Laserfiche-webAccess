<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="RelationshipPicker.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Pickers.RelationshipPicker" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="StylePlaceHolder" runat="server">
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyHeaderPlaceHolder" runat="server">
    <div ng-show="model.relationshipInfo.length > 0" style="display:inline-block;" class="pickerFilter">
        <input type="text" ng-model="model.filterString.name" class="searchBox" lf-localize-placeholder="SEARCH_RELATIONSHIPS" />
        <div class="icon-search"></div> 
        <div class="icon-clear" ng-click="model.filterString.name=''" ng-show="model.filterString.name && model.filterString.name.length > 0"></div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <div ng-show="model.relationshipInfo.length > 0" style="width:100%;">
        <div class="optionsDiv" tabindex="0">
            <div ng-show="model.relationshipInfo.length > 0 && (model.relationshipInfo | filter:model.filterString).length == 0" class="emptyPicker font-color-secondary">
                <span lf-localize="NO_RELATIONSHIPS_MATCH_CRITERIA"></span>
            </div>
            <div ng-hide="model.relationshipInfo.length > 0 && (model.relationshipInfo | filter:model.filterString).length == 0" class="PickerOptionsTable">
                <div ng-repeat="relationship in model.relationshipInfo | filter:model.filterString">
                    <input type="checkbox" ng-model="relationship.selected" id="rel_{{relationship.id}}" class="pickerItemCheckBox" />
                    <label for="rel_{{relationship.id}}" class="pickerItemName" title="{{relationship.name}}">{{relationship.name}}</label>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <Lf:LocalizedButton runat="server" ng-click="ok()" class="btn btn-primary" LabelKey="OK" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>
