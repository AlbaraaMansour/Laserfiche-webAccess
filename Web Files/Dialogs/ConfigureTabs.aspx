<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ConfigureTabs.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ConfigureTabs" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">

    <style type="text/css">
        
    </style>
    <div ng-if="resFlag" style="width:100%; border:1px solid #BDDEED; border-radius:3px; background-color:#DAEDF7; color: #3385B2; padding:10px; margin-bottom:10px"  >
        <%= Laserfiche.WebAccess.Resources.StringTable.GetString("RESPONSIVE_COLUMN_PICKER_NOTE")%>
    </div>
    <div ng-show="showTrusteePicker">
        <!-- we may want to add phone-access-rights back in for phone view? -->
        <select ng-model="curDomain" ng-show="showDomainPicker()" role="combobox" aria-label="{{::getString('DOMAIN')}}" ng-options="value as key for (key, value) in domainList"></select>
        <span trustee-picker allow-multiple="{{multipleTrustees}}" allow-groups="true" show-arrow="false" ng-model="trustee" domain="{{curDomain}}" skip-everyone-group="true"></span>
    </div>
    <div class="pickerDiv availableColumns" ng-class="{ 'verticalSpacing' : showTrusteePicker }">
        <div class="section" lf-localize-aria-label="AVAILABLE_COLUMNS" role="document">
            <div class="pickerDivHeader">
                <span lf-localize="AVAILABLE"></span>
                <button ng-if="showAddAll()" class="btn-link pull-right" tabindex="0" ng-click="addAll()" lf-localize="ADD_ALL_COLUMNS"></button>
            </div>
            <div class="block" >
                <div style="position: relative;">
                    <input type="text" ng-model="nameFilter" ng-change="updateFilter(nameFilter)" class="noSubmit" lf-localize-placeholder="SEARCH" ng-model-options="{ updateOn: 'default blur', debounce: { 'default': 250, 'blur': 0 } }" />
                    <div class="icon-search input-icon" style="cursor: pointer;"></div>
                    <div class="icon-clear input-icon-end" ng-click="nameFilter = ''; updateFilter('')" style="cursor: pointer;" ng-show="nameFilter"></div>
                </div>
                <div class="columnPickerList" ng-if="desktopView" ng-style="resFlag && {height: '305px'}" tabindex="0" column-picker-list-left role="listbox" 
                    id="ColPickerLeftList" ng-focus="focusLeft()" lf-localize-aria-label="AVAILABLE_COLUMS">
                    <ul ng-repeat="group in groups" role="presentation" lf-bind-aria-label-once="group.displayName" ng-show="group.isInFilter && hasAddableChildren(group)">
                        <li class="groupName" ng-dblclick="addWholeGroup(group)" column-picker-list-left-group="group"
                            role="option" tabindex="-1" ng-keypress="{32: $event.which == 32 && addWholeGroup(group) }" lf-bind-aria-label-once="getAddWholeGroupLabel(group)">{{::group.displayName}}</li>
                        <li class="draggableColumn" ng-repeat="field in group.fields" ng-dblclick="addField(field)" ng-show="field.isInFilter && !isSelected(field) && isViewSupported(field.Key)" 
                            column-picker-list-left-item="field"
                            role="option" tabindex="-1" ng-keypress="{32: $event.which == 32 && addField(field)}"  >{{::field.DisplayName}}</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>

    <div class="pickerDiv selectedColumns" ng-class="{ 'verticalSpacing' : showTrusteePicker }">
        <div class="section" lf-localize-aria-label="SELECTED_COLUMNS" role="document" id="SelectedColumnsSection">
            <div class="pickerDivHeader">
                <span lf-localize="SELECTED"></span>
                <button class="btn-link pull-right" tabindex="0" ng-click="reset()"><Lf:Localizer runat="server" Key="RESET" /></button>
            </div>
            <div ng-if="desktopView" class="columnPickerList block" ng-style="resFlag && {height: '353px'}" tabindex="0" column-picker-list-right role="listbox" 
                id="ColPickerRightList" ng-focus="focusRight()" lf-localize-aria-label="SELECTED_COLUMNS">
                <ul id="columnPickerSelectedFields" role="presentation">
                    <li ng-dblclick="removeField($index)" ng-repeat="field in selectedFields track by field.Key" column-picker-list-right-item="field" ng-hide="!isViewSupported(field.Key)"
                        role="option" tabindex="-1" ng-keypress="{32: $event.which == 32 && removeField($index)}" ng-class="field.dragClass">
                        <div class="placeHolderTop"></div>
                        {{field.DisplayName}} <button ng-show="showAggregates && field.IsAggregatable && reportOption != 1" class="btn aggBtn" ng-click="toggleAggregate(field);"><svg wa-icon="calc" class="waicon24"></svg></button>
                        <div class="placeHolderBottom"></div>
                        <div ng-show="field.aggregate && reportOption != 1" class="aggRow">
                            <button class="btn" ng-class="{'selected': field.aggregate.sum}" ng-click="field.aggregate.sum = !field.aggregate.sum"><Lf:Localizer runat="server" Key="AGG_SUM" /></button>
                            <button class="btn" ng-class="{'selected': field.aggregate.avg}" ng-click="field.aggregate.avg = !field.aggregate.avg"><Lf:Localizer runat="server" Key="AGG_AVG" /></button>
                            <button class="btn" ng-class="{'selected': field.aggregate.min}" ng-click="field.aggregate.min = !field.aggregate.min"><Lf:Localizer runat="server" Key="AGG_MIN" /></button>
                            <button class="btn" ng-class="{'selected': field.aggregate.max}" ng-click="field.aggregate.max = !field.aggregate.max"><Lf:Localizer runat="server" Key="AGG_MAX" /></button>
                        </div>
                    </li>
                </ul>
            </div>
        </div>
    </div>
    <div style="clear:both;"></div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button ng-click="applyAndClose();" class="btn btn-primary" lf-default lf-localize="{{forExport ? 'OK' : 'APPLY'}}"
        ng-disabled="disableOkButton()"></button>
    <button ng-click="cancel();" class="btn btn-default" lf-localize="CANCEL"></button>    
</asp:Content>