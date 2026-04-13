<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="AddWindowsAccount.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.AddWindowsAccount" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="addWindowsAccountForm">
        <div class="section" role="document">
            <div>
                <label id="accountNameLabel"><%=AccountName%></label>
                <span class="requiredStar">*</span>
            </div>
            <div id="windowsAccoutName">
                <div style="display:inline-block; width: calc(100% - 42px);">
                    <input aria-labelledby="accountNameLabel" type="text" ng-model="Account.Name" required ng-class="{ 'selecting-trustee': selectingTrustee }" on-blur-validator override-default="false" />
                </div>
                <button aria-labelledby="accountNameLabel" class="btn iconography-primary" type="button" ng-click="openTrusteePicker();"  style="box-shadow: none; margin-inline-start: 4px;"
                        uib-tooltip="{{::getString('SEARCH')}}" uib-tooltip-animation="false" uib-tooltip-placement="bottom" uib-tooltip-append-to-body="true">
                    <svg wa-icon="search" class="waicon24"></svg>
                </button>
            </div>

            <div>
                <label id="windowsGroupsLabel"><Lf:Localizer runat="server" Key="GROUPS" /></label>
            </div>
            <div class="input-group">

                <input aria-labelledby="windowsGroupsLabel" type="text" class="form-control picker-input" ng-model="assignedGroups"/>

                <span class="input-group-btn">
                    <button aria-labelledby="windowsGroupsLabel" type="button" class="btn btn-default picker-toggle" data-toggle="dropdown" >
                        <svg wa-icon="arrow-down-solid" class="waicon24"></svg>
                    </button>
                    <ul class="dropdown-menu" uib-dropdown-menu role="menu" aria-labelledby="split-button">
                        <li role="menuitem" ng-repeat="group in Groups">
                            <a href="javascript:void(0)" ng-click="toggleSelectGroup(group, $event)">
                                <svg ng-if="groupSelected(group)" class="waicon22" wa-icon="checkbox-checked"></svg>
                                <svg ng-if="!groupSelected(group)" class="waicon22" wa-icon="checkbox"></svg>
                                {{group}}
                            </a>
                        </li>
                    </ul>
                </span>
            </div>

            <div style="margin-top: 16px;">
                <label id="managementTypeLabel"><Lf:Localizer runat="server" Key="MANAGEMENT_TYPE" /></label>
            </div>
            <div class="user-info-radio-group">
               <label class="noselect">
                    <input type="checkbox" ng-model="Account.ReadOnlyAccess" aria-labelledby="managementTypeLabel mangementOnlyReadOnlyAccess" aria-checked="{{Account.ReadOnlyAccess}}" />
                    <span id="mangementOnlyReadOnlyAccess" lf-localize="MANAGEMENT_TYPE_ONLY_READ_ONLY"></span>
                </label>
            </div>

            <div style="margin-top: 16px;" ng-if="!loginInfo.IsTeamUnitedLic && serverType == ServerType.Avante && isUserAccount()">
                <label id="managementDirectoryNamedUserLabel"><Lf:Localizer runat="server" Key="MANAGEMENT_DIRECTORY_NAMED_USER" /></label>
            </div>
            <div ng-if="!loginInfo.IsTeamUnitedLic && serverType == ServerType.Avante && isUserAccount()">
               <div ng-show="!adminAccess">
                    <label>
                        <span lf-localize="MANAGEMENT_SYSTEM_MANAGER_PROMPT"></span>
                    </label>
                </div>
                <div ng-show="!adminAccess">
                    <a class="btn-link" href="javascript:void(0)" tabindex="0" role="button" lf-localize-aria-label="SIGN_IN" ng-click="signInSystemManager();" lf-localize="SIGN_IN"></a>
                </div>
                <div ng-show="adminAccess" class="user-info-radio-group">
                    <label class="noselect">
                        <input aria-labelledby="managementDirectoryNamedUserLabel trueNamedUserLabel" type="radio" ng-model="Account.NamedUserStatus" ng-value="2" />
                        <span id="trueNamedUserLabel" lf-localize="TRUE_UPPERCASE"></span>
                    </label>
                    <label class="noselect">
                        <input aria-labelledby="managementDirectoryNamedUserLabel falseNamedUserLabel" type="radio" ng-model="Account.NamedUserStatus" ng-value="0" />
                        <span id="falseNamedUserLabel" lf-localize="FALSE_UPPERCASE"></span>
                    </label>
                </div>
            </div>

            <div style="margin-top: 16px;">
                <label id="managementAuthTypeLabel"><Lf:Localizer runat="server" Key="MANAGEMENT_AUTHENTICATION_TYPE" /></label>
            </div>
            <div>
                <div ng-repeat="(key, value) in authTypes" class="user-info-radio-group" style="margin-bottom: 4px;">
                    <label id="{{'managementAuthTypeOptionLabel_'+key}}" class="noselect">
                        <input aria-labelledby="managementAuthTypeLabel {{'managementAuthTypeOptionLabel_'+key}}" type="radio" ng-model="Account.AuthenticationType" ng-value="key" />
                        {{value}}
                    </label>
                </div>
            </div>
           
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="addWindowsAccountForm.$invalid" lf-localize="OK" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
