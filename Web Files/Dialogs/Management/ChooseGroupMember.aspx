<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="ChooseGroupMember.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.ChooseGroupMember" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section" role="document" style="min-height: 450px;">
        <div id="chooseGroupMemberFilter" class="management-filter">
            <input type="text" ng-model="nameFilter" ng-change="updateFilter()" class="noSubmit" lf-localize-placeholder="SEARCH" ng-model-options="{ updateOn: 'default blur', debounce: { 'default': 250, 'blur': 0 } }"/>
            <svg wa-icon="search" class="waicon24 searchIcon" ng-show="!smallView"></svg>
            <svg wa-icon="cancel-bleach" class="waicon24 searchCancelIcon" ng-click="nameFilter = ''; updateFilter()" style="cursor: pointer;" ng-show="nameFilter"></svg>
        </div>
        <div ng-show="!loading">
            <div ng-repeat="member in filteredGroupMembers = (GroupMembers.MemberList | filter: nameFilter)">
                <label class="group-trustee-entry">
                    <input class="group-trustee-input" type="checkbox" ng-model="member.selected" />
                    <span class="group-trustee-icon">
                        <svg class="waicon24" wa-icon="{{getIconClass(member)}}"></svg>
                    </span>
                    <div class="group-trustee-name-entry ellipsis">
                        <div class="ellipsis" lf-overflow-tooltip="{{member.Name}}">{{member.Name}}</div>
                        <div class="grey">{{getTrusteeType(member.Type)}}</div>
                    </div>
                </label>
            </div>
            <div ng-repeat="trustee in GroupMembers.AvailableList" ng-show="isTrusteeAvailable(trustee)">
                <label class="group-trustee-entry">
                    <input class="group-trustee-input" type="checkbox" ng-model="trustee.selected" />
                    <span class="group-trustee-icon">
                        <svg class="waicon24" wa-icon="{{getIconClass(trustee)}}"></svg>
                    </span>
                    <div class="group-trustee-name-entry ellipsis">
                        <div class="ellipsis" lf-overflow-tooltip="{{trustee.Name}}">{{trustee.Name}}</div>
                        <div class="grey">{{getTrusteeType(trustee.Type)}}</div>
                    </div>
                </label>
            </div>
        </div>
        
        <div ng-show="filteredGroupMembers.length == 0 && GroupMembers.AvailableList.length == 0 && !loading">
            {{::getString("NO_MATCHES_FOUND")}}
        </div>
        <div ng-show="(GroupMembers.MemberList.length > 0 || GroupMembers.AvailableList.length > 0) && truncated && !loading">
            {{::getString("RESULTS_TRUNCATED")}}
        </div>

        <div class="users-tab-loading-state" ng-show="loading">
            <span class="users-tab-loading-state-spinner">
                <i class="icon-spinner icon-spin"></i>
            </span>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" lf-localize="OK" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
