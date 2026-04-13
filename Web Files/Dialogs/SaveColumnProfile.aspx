<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="SaveColumnProfile.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.SaveColumnProfile" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <div class="table-container">
            <div class="table-row">
                <div class="table-cell">
                    <input type="radio" id="NewProfile" ng-model="model.replaceExisting" ng-value="false" ng-class="{ 'invisible': !existingProfileNames.length }" />
                </div>
                <div class="table-cell">
                    <label class="block" for="NewProfile"><Lf:Localizer runat="server" Key="SAVE_AS_A_NEW_COLUMN_PROFILE" /></label>
                    <input class="block" id="SaveAsNewInput" l type="text" ng-model="model.newProfileName" ng-disabled="model.replaceExisting" lf-localize-aria-label="NEW_COLUMN_PROFILE_NAME" style="margin-bottom: 5px" />

                    <div class="table-container objectOwnerPicker" ng-show="!model.replaceExisting && loginInfo.ManageRepoConfig" >
                        <div class="table-row">
                            <div class="table-cell">
                                <input type="radio" id="currentUserType" ng-model="model.profileOwnerType" ng-value="ObjectOwnerType.CURRENT_USER"/>
                            </div>
                            <div class="table-cell">
                                <label class="block" for="currentUserType"><Lf:Localizer runat="server" Key="APPLY_TO_MYSELF" /></label>
                            </div>
                        </div>
                        <div class="table-row">
                            <div class="table-cell">
                                <input type="radio" id="groupType" ng-model="model.profileOwnerType" ng-value="ObjectOwnerType.GROUP"/>
                            </div>
                            <div class="table-cell">
                                <label class="block" for="groupType"><Lf:Localizer runat="server" Key="APPLY_TO_GROUP" /></label>
                                <span trustee-picker style="width: 313px; margin-bottom: 5px;" is-disabled="model.profileOwnerType == ObjectOwnerType.CURRENT_USER"
                                      allow-multiple="true" allow-groups="true" allow-user="false" allow-lfds-user="false" allow-domain-user="false" show-arrow="false" skip-everyone-group="false" ng-model="model.profileOwnerGroup" domain="{{curDomain}}"></span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="table-row" ng-class="{ 'hidden': !existingProfileNames.length }">
                <div class="table-cell">
                    <input type="radio" id="ReplaceExisting" ng-disabled="existingProfileNames.length == 0" ng-model="model.replaceExisting" ng-value="true" />
                </div>
                <div class="table-cell">
                    <label class="block" for="ReplaceExisting"><Lf:Localizer runat="server" Key="REPLACE_AN_EXISTING_COLUMN_PROFILE" /></label>
                    <select class="block" ng-model="model.selectedProfileIndex" ng-options="profile.index as profile.displayName for profile in existingProfileNames"
                            ng-disabled="!model.replaceExisting" lf-localize-aria-label="COLUMN_PROFILE"></select>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">    
    <button ng-click="save();" ng-disabled="!allowSave()" class="btn btn-primary" lf-default lf-localize="SAVE"></button>
    <button ng-click="cancel();" class="btn btn-default" lf-localize="CANCEL"></button>
</asp:Content>