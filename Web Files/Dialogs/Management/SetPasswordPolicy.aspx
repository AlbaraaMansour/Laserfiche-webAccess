<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="SetPasswordPolicy.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.SetPasswordPolicy" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section" role="document">
        <div class="section-title">
            <label><Lf:Localizer runat="server" Key="MANAGEMENT_PASSWORD_EXPIRATION" /></label>
        </div>
        <div>
            <div class="setting-entry">
                <label class="noselect management-line">
                    <input type="checkbox" ng-model="HasPasswordAge"/>
                    <Lf:Localizer runat="server" Key="MANAGEMENT_REQUIRE_PASSWORD_CHANGE" />
                </label>
            </div>
            
            <div class="sub-section">
	            <div class="setting-entry">
		            <label class="noselect">
                        <Lf:Localizer runat="server" Key="MANAGEMENT_MAXIMUM_PASSWORD_AGE" />
			            <input type="number" ng-model="PasswordPolicy.MaximumPasswordAgeDays" ng-disabled="!HasPasswordAge" style="width: 54px;"/>
		            </label>
	            </div>
                <div class="setting-entry">
		            <label class="noselect management-line">
			            <input type="checkbox" ng-model="HasPasswordWarning" ng-disabled="!HasPasswordAge"/>
                        <Lf:Localizer runat="server" Key="MANAGEMENT_PASSWORD_WARNING" />
		            </label>
	            </div>
                <div class="sub-section">
	                <div class="setting-entry">
		                <label class="noselect">
                            <Lf:Localizer runat="server" Key="MANAGEMENT_PASSWORD_EXPIRATION_WARNING_DAYS" />
			                <input type="number" ng-model="PasswordPolicy.PasswordExpirationWarningDays" ng-disabled="!HasPasswordWarning || !HasPasswordAge" style="width: 54px;"/>
		                </label>
	                </div>
                </div>
            </div>
        </div>

        <div  class="section-title" style="margin-top: 16px;">
            <label><Lf:Localizer runat="server" Key="MANAGEMENT_PASSWORD_HISTORY" /></label>
        </div>
        <div>
            <div class="setting-entry">
                <label class="noselect management-line">
                    <input type="checkbox" ng-model="HasPasswordHistory"/>
                    <Lf:Localizer runat="server" Key="MANAGEMENT_ENFORCE_PASSWORD_HISTORY" />
                </label>
            </div>
            
            <div class="sub-section">
	            <div class="setting-entry">
		            <label class="noselect">
                        <Lf:Localizer runat="server" Key="MANAGEMENT_PASSWORD_REUSE_CHECK_DAYS" />
			            <input type="number" ng-model="PasswordPolicy.PasswordReuseCheckDays" ng-disabled="!HasPasswordHistory"/>
		            </label>
	            </div>
            </div>
        </div>

        <div class="section-title" style="margin-top: 16px;">
            <label><Lf:Localizer runat="server" Key="MANAGEMENT_COMPLEXITY_REQUIREMENTS" /></label>
        </div>
        <div>
            <div class="setting-entry">
                 <label>
                    <Lf:Localizer runat="server" Key="MANAGEMENT_CURRTENT_SECURITY_LEVEL" />
                    <select id="securityLevelOptions" ng-model="securityLevel" ng-options="option.value as option.name for option in securityLevelOptions"></select>
                </label>
            </div>

            <div ng-show="securityLevel == 0">
                <div class="setting-entry">
                    <label>
                        <Lf:Localizer runat="server" Key="MANAGEMENT_NO_SECURITY_LEVEL" />
                    </label>
                </div>
            </div>

            <div ng-show="securityLevel == 1" class="sub-section">
                <div>
                    <label><Lf:Localizer runat="server" Key="MANAGEMENT_PWD_REQUIREMENTS" /></label>
                </div>
                <div class="sub-section">
                    <div><label><Lf:Localizer runat="server" Key="MANAGEMENT_NO_CANTAIN_ACCOUNT" /></label></div>
                    <div><label><%=ModerateLeastLength%></label></div>
                    <div><label><Lf:Localizer runat="server" Key="MANAGEMENT_CONTAIN_CHARACTERS_THREE" /></label></div>
                    <div class="sub-section">
                        <div><label><Lf:Localizer runat="server" Key="MANAGEMENT_UPPERCASE_CHARACTERS" /></label></div>
                        <div><label><Lf:Localizer runat="server" Key="MANAGEMENT_LOWERCASE_CHARACTERS" /></label></div>
                        <div><label><Lf:Localizer runat="server" Key="MANAGEMENT_TEN_DIGITS" /></label></div>
                        <div><label><Lf:Localizer runat="server" Key="MANAGEMENT_NONALPHANUMERIC_CHARACTERS" /></label></div>
                    </div>
                </div>
            </div>

            <div ng-show="securityLevel == 2" class="sub-section">
                <label><Lf:Localizer runat="server" Key="MANAGEMENT_PWD_REQUIREMENTS" /></label>
                <div class="sub-section">
                    <div><label><Lf:Localizer runat="server" Key="MANAGEMENT_NO_CANTAIN_ACCOUNT" /></label></div>
                    <div><label><%=HighLeastLength%></label></div>
                    <div><label><Lf:Localizer runat="server" Key="MANAGEMENT_CONTAIN_CHARACTERS_FOUR" /></label></div>
                    <div class="sub-section">
                        <div><label><Lf:Localizer runat="server" Key="MANAGEMENT_UPPERCASE_CHARACTERS" /></label></div>
                        <div><label><Lf:Localizer runat="server" Key="MANAGEMENT_LOWERCASE_CHARACTERS" /></label></div>
                        <div><label><Lf:Localizer runat="server" Key="MANAGEMENT_TEN_DIGITS" /></label></div>
                        <div><label><Lf:Localizer runat="server" Key="MANAGEMENT_NONALPHANUMERIC_CHARACTERS" /></label></div>
                    </div>
                </div>
            </div>

            <div ng-show="securityLevel == 3">
                <div class="setting-entry">
                    <label>
                        <Lf:Localizer runat="server" Key="MANAGEMENT_MININUM_CHARACTER_SETS" />
                        <select id="characterSetNumber" ng-model="PasswordPolicy.PasswordMinimumCharacterSets" ng-options="option.value as option.name for option in characterSetNumberOptions"></select>
                    </label>
                </div>
                <div class="setting-entry">
                    <label class="noselect management-line">
			            <input type="checkbox" ng-model="HasMinimumPasswordLength"/>
                        <Lf:Localizer runat="server" Key="MANAGEMENT_SET_MINIMUM_PASSWORD_LENGTH" />
		            </label>
                </div>
                <div class="sub-section">
                    <div class="setting-entry">
                        <label>
                            <Lf:Localizer runat="server" Key="MANAGEMENT_MINIMUM_PASSWORD_LENGTH" />
			                <input type="number" ng-model="PasswordPolicy.MinimumPasswordLength" ng-disabled="!HasMinimumPasswordLength"/>
		                </label>
                    </div>
                </div>
                <div class="setting-entry">
                    <label class="noselect management-line">
			            <input type="checkbox" ng-model="PasswordPolicy.CheckForNameInPassword"/>
                        <Lf:Localizer runat="server" Key="MANAGEMENT_REJECT_NAME_IN_PASSWORD" />
		            </label>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" lf-localize="OK" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>

