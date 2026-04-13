<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="FieldToken.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.FieldToken" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content3" ContentPlaceHolderID="BodyHeaderPlaceHolder" Runat="Server">
    <div ng-hide="loading" class="fieldTokenSearchBox" wa-search-box="search.displayName"></div>
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div ng-show="loading" loading-indicator></div>
    <div ng-hide="loading">
        <div ng-hide="hasFields">
            <div class="font-color-empty empty">
                <Lf:Localizer runat="server" Key="NO_FIELD_AVAILABLE" />
            </div>
        </div>
        <div ng-show="hasFields">
            <div role="grid" class="fieldTokenContainer" ng-hide="filteredList.length == 0" tabindex="{{ filteredList.length == 0? '-1' : '0' }}" key-press-search="keyPressOptions">
                <div role="row" class="wa-selectable fieldTokenRow" ng-class="::{ template: item.isTemplate }" ng-repeat="item in filteredList" ng-click="select(item, $index);" tabindex="-1">
                    {{::item.displayName}}
                </div>
            </div>
            <div ng-show="!filteredList.length" class="emptyPicker font-color-secondary">
                <Lf:Localizer runat="server" Key="NO_FIELD_AVAILABLE_WITH_FILTER" />
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button ng-click="ok();" class="btn btn-primary" lf-default lf-localize="OK" ng-disabled="!selectedField"></button>
    <button ng-click="cancel();" class="btn btn-default" lf-localize="CANCEL"></button>
</asp:Content>