<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="AssignNamedUser.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.AssignNamedUser" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section" role="document" style="min-height: 450px;">
        <div id="rootGroupBlock">
            <label class="group-trustee-entry">
                <input class="group-trustee-input" type="checkbox" ng-model="selectAll" ng-change="toggleSelectAll()"/>
                <span class="group-trustee-icon">
                    <svg class="waicon24" wa-icon="{{getIconClass(Group)}}"></svg>
                </span>
                <div class="group-trustee-name-entry ellipsis">
                    <div class="ellipsis" lf-overflow-tooltip="{{Group.Name}}">{{Group.Name}}</div>
                    <div class="grey">{{getTrusteeType(Group.Type)}}</div>
                </div>
            </label>
        </div>
        <div ng-repeat="member in GroupMembers.MemberList | filter:validAccount" class="group-trustee-div">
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
        <div ng-repeat="trustee in GroupMembers.AvailableList | filter:validAccount" ng-show="isTrusteeAvailable(trustee)" class="group-trustee-div">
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
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" lf-localize="OK" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
