<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="AddRepositoryUser.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.AddRepositoryUser" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="AddRepositoryUserForm">
        <label ng-show="false" lf-localize="REQUIRED" id="required"></label>
        <div class="section" role="document">
            <div>
                <label id="repoAccount"><Lf:Localizer runat="server" Key="NAME" /></label>
                <span class="requiredStar">*</span>
            </div>
            <div>
                <input aria-labelledby="repoAccount required" type="text" ng-model="Account.Name" style="width:100%" required on-blur-validator override-default="false" />
            </div>

            <div>
                <label for="assignedGroups"><Lf:Localizer runat="server" Key="GROUPS" /></label>
            </div>
            <div class="input-group">

                <input id="assignedGroups" type="text" class="form-control picker-input" ng-model="assignedGroups"/>

                <span class="input-group-btn">
                    <button lf-localize-aria-label="GROUPS_DROPDOWN" type="button" class="btn btn-default picker-toggle" data-toggle="dropdown" >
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
                <label id="type"><Lf:Localizer runat="server" Key="MANAGEMENT_TYPE" /></label>
            </div>
            <div class="user-info-radio-group">
                <label class="noselect">
                    <input type="checkbox" ng-model="Account.ReadOnlyAccess" aria-labelledby="type mangementOnlyReadOnlyAccess" aria-checked="{{Account.ReadOnlyAccess}}" />
                    <span id="mangementOnlyReadOnlyAccess" lf-localize="MANAGEMENT_TYPE_ONLY_READ_ONLY"></span>
                </label>
            </div>

            <div style="margin-top: 16px;" ng-if="!loginInfo.IsTeamUnitedLic">
                <label id="repoNamedUserTitle"><Lf:Localizer runat="server" Key="MANAGEMENT_REPOSITORY_NAMED_USER" /></label>
            </div>
            <div ng-if="!loginInfo.IsTeamUnitedLic">
               <div ng-show="!adminAccess">
                    <label>
                        <span id="systemManagerPrompt" lf-localize="MANAGEMENT_SYSTEM_MANAGER_PROMPT"></span>
                    </label>
                </div>
                <div ng-show="!adminAccess">
                    <a aria-labelledby="repoNamedUserTitle systemManagerPrompt" class="btn-link" href="javascript:void(0)" tabindex="0" role="button" lf-localize-aria-label="SIGN_IN" ng-click="signInSystemManager();" lf-localize="SIGN_IN"></a>
                </div>
                <div ng-show="adminAccess">
                    <select aria-labelledby="repoNamedUserTitle" ng-model="Account.NamedUserStatus" ng-options="convertToInt(key) as value for (key, value) in namedUserStatus" style="width: 120px; vertical-align: top;"></select>
                </div>
            </div>

            <div style="margin-top: 16px;">
                <label id="authenticationType"><Lf:Localizer runat="server" Key="MANAGEMENT_AUTHENTICATION_TYPE" /></label>
            </div>
            <div>
                <label class="noselect management-line" style="margin-bottom: 5px;">
	                <input type="checkbox" ng-model="Account.CanUsePassword"/>
	                <span lf-localize="MANAGEMENT_ALLOW_PASSWORD"></span>
                </label>
                <div class="sub-section" style="margin-bottom: 8px; display: flex; flex-direction: column; gap: 5px;">
                    <label class="noselect">
                        <span id="password" lf-localize="PASSWORD"></span>
                    </label>
                    <span class="user-info-button-group management-line noselect">
                        <input aria-labelledby="password" type="password" ng-model="Account.Password" ng-disabled="!Account.CanUsePassword" maxlength="32"/>
                        <button class="btn btn-default" ng-click="generatePassword();" lf-localize="GENERATE"></button>
                    </span>


                    <label class="noselect">
                        <span class="management-line" id="verifyPassword" lf-localize="VERIFY_PASSWORD"></span>
                        
                    </label>
                    <span class="management-line noselect">
                        <input aria-labelledby="verifyPassword" type="password" ng-model="Account.verifyPassword" ng-disabled="!Account.CanUsePassword" maxlength="32"/>
                    </span>

	                <div>
		                <label class="noselect management-line">
			                <input type="checkbox" ng-model="Account.PasswordNeverExpires" ng-disabled="!Account.CanUsePassword"/>
			                <span lf-localize="MANAGEMENT_IGNORE_PASSWORD_AGE"></span>
		                </label>
	                </div>
	
	                <div>
		                <label class="noselect management-line">
			                <input type="checkbox" ng-model="Account.CanChangePassword" ng-true-value="false" ng-false-value="true" ng-disabled="!Account.CanUsePassword || Account.MustChangePassword"/>
			                <span lf-localize="MANAGEMENT_CANT_CHANGE_PASSWORD"></span>
		                </label>
	                </div>

	                <div>
		                <label class="noselect management-line">
			                <input type="checkbox" ng-model="Account.MustChangePassword" ng-disabled="!Account.CanUsePassword || !Account.CanChangePassword"/>
			                <span lf-localize="MANAGEMENT_MUST_CHANGE_PASSWORD"></span>
		                </label>
	                </div>
   
	                <div class="sub-section">
		                <label class="noselect management-line">
			                <input type="checkbox" ng-model="Account.HasPasswordAgeLimit" ng-disabled="!(Account.CanUsePassword && Account.MustChangePassword && Account.CanChangePassword)" style="vertical-align: text-top;"/>
			                <span lf-localize="MANAGEMENT_TEMPORARY_PASSWORD_AGE"></span>
			                <input type="number" ng-model="Account.TemporaryPasswordAgeLimit" style="width: 54px;"
				                   ng-disabled="!(Account.CanUsePassword && Account.MustChangePassword && Account.HasPasswordAgeLimit)"/>
			                <span lf-localize="HOUR_PLURAL"></span>
		                </label>
	                </div>
                </div>
            </div>

        </div>
    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="AddRepositoryUserForm.$invalid" lf-localize="OK" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>

