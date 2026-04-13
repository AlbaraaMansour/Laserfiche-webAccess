<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StartBP.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.StartBP" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyHeaderPlaceHolder" Runat="Server">
    <svg wa-icon="search" class="waicon22 bpSearchIcon"></svg>
    <div style="padding:10px;border-bottom:1px solid #cccccc">
        <input class="bpFilter" type="text" id="bpFilter" ng-keydown="handleInputKeydown($event)" placeholder="{{searchPlaceholder}}" ng-model="search.filter" ng-disabled="!bpList || bpList.length == 0"/>
    </div>
    <span ng-click="clearFilter()" ng-if="search.filter" class="icon-clear input-icon-end bpSearchClear" style="cursor: pointer;"></span>
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="bpListing" ng-keydown="handleKeydown($event)">
        <div ng-repeat="bp in results = (bpList | filter : searchBP)" class="bpListingRow" tabindex="0" uib-tooltip="{{bp.CanStart ? '' : getString(bp.DisableReason)}}" id="bp{{bp.Id}}" ng-click="focusRow(bp)" ng-focus="focusRow(bp)" ng-class="{disabled:!bp.CanStart, focus: bp.Id == focusBp.Id, hasDetails: bp.Instructions.length}">
            <div class="bpStarCell" ng-click="toggleStar(bp)" tabindex="0" ng-click="focusRow(bp)" ng-focus="focusRow(bp)" ng-keydown="handleKeydown($event, true)">
                <span ng-if="!bp.IsFavorite"><svg wa-icon="starred-not" class="waicon22"></svg></span>
                <span ng-if="bp.IsFavorite" class="starred"><svg wa-icon="starred" class="waicon22"></svg></span>
            </div>
            <div class="bpIconCell">
                <div class="bpName" ng-class="{bpDisabled:!bp.CanStart}" >
                    <div class="bpNameIcon">
                        <svg wa-icon="bp" ng-class="{bpIconDisabled:!bp.CanStart}" class="waicon22 bpIcon{{bp.IconIndex}}"></svg>
                    </div>
                </div>
            </div>
            <div class="bpDetailsCell">
                <div class="bpName" ng-class="{bpDisabled:!bp.CanStart}" >
                    <div class="bpNameTitle">{{bp.Name}}</div>
                </div>
                <div ng-if="bp.Instructions.length" ng-class="{bpDisabled:!bp.CanStart}" class="bpDetails">{{bp.Instructions}}</div>
            </div>
            <div class="bpStartButtonCell">
                <button class="btn btn-primary" ng-hide="startingBP == bp.Id" ng-click="startBP(bp)" tabindex="0" ng-disabled="!bp.CanStart" ng-class="{ 'disabled': !bp.CanStart }" ng-click="focusRow(bp)" ng-focus="focusRow(bp)"><span lf:localize="START"></span></button>
                <i class="icon-spinner icon-spin" ng-show="startingBP == bp.Id" ></i>
            </div>
        </div>
        <div class="bpListingRow bpListNoResults" ng-if="!bpList || bpList.length == 0">
            <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("NO_BP_AVAILABLE")) %>
        </div>
        <div class="bpListingRow bpListNoResults" ng-if="bpList && bpList.length != 0 && results && results.length == 0">
            <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("NO_BP_AVAILABLE_WITH_FILTER")) %>
        </div>
    </div>
</asp:Content>

