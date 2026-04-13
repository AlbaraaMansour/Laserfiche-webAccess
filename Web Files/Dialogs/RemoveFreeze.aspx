<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="RemoveFreeze.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.RemoveFreeze" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="description">
        <span ng-show="hasMultipleEntries" lf-localize="SELECT_FREEZES_TO_REMOVE_MULTIPLE_ENTRIES"></span>
        <span ng-show="!hasMultipleEntries" lf-localize="SELECT_FREEZES_TO_REMOVE_SINGLE_ENTRY"></span>
    </div>
    <div class="checkboxContainer">
        <div ng-show="!directFreezesExist && !inheritedFreezesExist">
            <div class="font-color-empty empty emptyFreezePicker">
                <label lf-localize="NO_FREEZES_AVAILABLE"></label>
            </div>
        </div>
        <div class="populatedCheckboxes" ng-show="directFreezesExist || inheritedFreezesExist">        
            <div class="freezePicker selectAll">
                <label class="checkboxLabel" ng-class="{deactivatedFreezePicker: (!directFreezesExist)}">
                    <input type="checkbox" ng-checked="allSelected" ng-click="toggleAllSelected()"  ng-disabled="!directFreezesExist"/>
                    {{::getString("SELECT_ALL")}}
                </label>
            </div>
            <div ng-repeat="directFreeze in directFreezes"  class="freezePicker">
                <label class="checkboxLabel">
                    <input type="checkbox" ng-checked="freezeSelection.indexOf(directFreeze.id) > -1" ng-click="toggleFreezeSelection(directFreeze.id)">
                    {{directFreeze.reason}}
                </label>
            </div>

            <div ng-repeat="inheritedFreeze in inheritedFreezes" class="deactivatedFreezePicker freezePicker">
                <label class="checkboxLabel">
                    <input type="checkbox" ng-disabled="inheritedCheckboxesDisabled">
                    {{getStringForInheritedFreeze(inheritedFreeze.reason)}}
                </label>
            </div>
        </div>
    </div>

</asp:Content>


<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <Lf:LocalizedButton runat="server" ng-click="saveClicked()" class="btn btn-primary" LabelKey="SAVE" lf-default ng-disabled="noFreezesSelected()"/>
    <Lf:LocalizedButton runat="server" ng-click="cancel()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>
