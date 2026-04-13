<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="FreezeEntries.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.FreezeEntries" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceholderID="BodyPlaceHolder" Runat="Server">
    <form novalidate name="freezeForm" role="document" class="section">
              
        <div><span lf-localize="FREEZE_REASON"></span></div>
        <div element-or-child-has-focus has-focus="reasonHasFocus" id="searchFreezeDropdown">
            <a id="reasonDropdownToggle">
                <input role="listitem" style="width: 100%; margin-bottom: 0" class="addNew" id="addNew" ng-model="freezeReason" type="text"
                       ng-enter="newFreezeSelected()" tabindex="0" maxlength="400" autocomplete="off" placeholder="{{::getString('CREATE_NEW_HOLD_OR_ADD_TO_EXISTING_HOLD')}}" />
            </a>
            <ul class="suggestionList" tabindex="0" role="list" id="suggestionList" ng-hide="hideReasonDropdown">
                <li class="freezeReason" ng-click="newFreezeSelected()" ng-enter="newFreezeSelected()" ng-if="freezeDoesNotExist()" id="suggestedDiv0" role="listitem" tabindex="0" focus-next-on-arrow-keys>
                    <span lf-localize="CREATE"></span>
                    <span>"{{freezeReason}}"</span>
                </li>
                <li ng-repeat="def in filtered = (freezes | filter:freezeReason)" ng-enter="existingFreezeSelectedFromDropdown(def);" class="freezeDefinition" tabindex="0" id="suggestedDiv{{$index + (freezeDoesNotExist() ? 1 : 0)}}" focus-next-on-arrow-keys>
                    <span ng-click="existingFreezeSelectedFromDropdown(def);" id="suggestedSpan{{$index}}" role="listitem">
                        <div class="freezeReason">
                            <div uib-tooltip="{{getTooltip(def)}}" uib-tooltip-placement="{{desktopSmall ? 'left' : 'top'}}" uib-tooltip-animation="false" uib-tooltip-append-to-body="true" class="freezeReason"
                                 style="max-width: calc(100% - 30px);max-width: -webkit-calc(100% - 30px); max-width: -moz-calc(100% - 30px);max-width: -ms-calc(100% - 30px);overflow: hidden;text-overflow: ellipsis;">
                                {{def.Reason}}
                            </div>
                        </div>
                    </span>
                </li>
                <li class="freezeReason" ng-if="freezes.length == 0 && (!freezeReason)" id="noFreezesAvailable" role="listitem" tabindex="0" style="padding:4px; cursor:not-allowed">
                    <div class="noResults" lf-localize="NO_FREEZES_AVAILABLE"></div>
                </li>
            </ul>
        </div>

        <div><span lf-localize="DUE_DATE_OPTIONAL"></span></div>
        <div id="dueDateWrapper">
            <input type="text" id="dueDateEmpty" ng-disabled="true" placeholder="{{::getString('NO_DUE_DATE_ASSIGNED')}}" ng-hide="!existingFreezeWithNoDate()"/>
            <input type="text" id="dueDatePicker" datetime-picker date="true" time="false" lower-bound="dueDateLowerBound" ng-model="freezeDueDate" ng-model-options="{ updateOn: 'keydown' }" ng-disabled="isExistingFreeze()" ng-hide="existingFreezeWithNoDate()" on-blur-validator />
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <!-- To get "Save" to click on enter press, add lf-default to the save button. -->
    <Lf:LocalizedButton runat="server" ng-click="save()" class="btn btn-primary" LabelKey="SAVE" ng-disabled="freezeForm.$invalid || !canSave()" id="saveButton"/>
    <Lf:LocalizedButton runat="server" ng-click="cancel()" class="btn btn-default" LabelKey="CANCEL"/>
</asp:Content>
