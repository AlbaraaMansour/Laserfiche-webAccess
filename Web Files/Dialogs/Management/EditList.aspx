<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EditList.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.EditList" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section" role="document">
        <!-- Textbox for inserting new items -->
        <div style="margin-bottom: 5px;">
            <textarea ng-model="newItems" title="{{::getString('INSERT_TO_LIST')}}" class="newItemsBox" lf-localize-placeholder="NEW_ITEMS_PLACEHOLDER"></textarea>
          
        </div>

        <div style="height: 163px; position: relative;">
            <!-- Actions -->
            <div class="management-command-bar">
                <div management-toolbar tools="editListTools"></div>
            </div>
            <!-- Grid -->
            <div class="management-grid" ui-grid="editListItemGridOptions" ui-grid-selection role="grid"></div>
        </div>
    </div>
    <div class="section" role="document">
        <div class="table-container">
            <div class="table-row">
                <div class="table-cell sortOptionsPrompt">
                     <label><span lf-localize="LIST_ITEMS_SORT_OPTIONS_PROMPT"></span></label>
                </div>
                <div class="table-cell sortOptionsDiv">
                   <select ng-model="sortType" ng-change="updateSorting()"ng-options="item.value as item.name for item in sortOptions"></select>
                </div>
            </div>
        </div>
    </div>
    <div class="section" role="document">
        <label class="block"><input type="checkbox" ng-model="addBlank" /><span lf-localize="ADD_BLANK_TO_THE_LIST"></span></label>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="items.length == 0 && !addBlank" lf-localize="OK" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
