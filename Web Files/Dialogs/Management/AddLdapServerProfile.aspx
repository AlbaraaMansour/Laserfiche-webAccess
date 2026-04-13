<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="AddLdapServerProfile.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.AddLdapServerProfile" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="addServerProfileForm">
        <div class="section" role="document">
            <label ng-show="false" lf-localize="REQUIRED" id="required"></label>
            <div>
                <label id="nameLabel" lf-localize="NAME"></label>
                <span class="requiredStar">*</span>
            </div>
            <div>
                <input aria-labelledby="nameLabel required"  type="text" ng-model="ServerProfile.Name" style="width: 100%;" required on-blur-validator override-default="false" />
            </div>

            <div>
                <label id="ldapServerLabel" lf-localize="MANAGEMENT_LDAP_SERVER"></label>
                <span class="requiredStar">*</span>
            </div>
            <div>
                <input aria-labelledby="ldapServerLabel required" type="text" ng-model="ServerProfile.ServerName" style="width: 100%;" required on-blur-validator override-default="false" />
            </div>

            <div>
                <label id="distinguishNameLabel" lf-localize="MANAGEMENT_BASE_DISTINGUISHED_NAME"></label>
                <span class="requiredStar">*</span>
            </div>
            <div>
                <input aria-labelledby="distinguishNameLabel required" type="text" ng-model="ServerProfile.DistinguishedNameBase" style="width: 100%;" required on-blur-validator override-default="false" />
            </div>

            <div>
                <label for="uniqueAttribute" lf-localize="MANAGEMENT_UNIQUE_NAME_ATTRIBUTE"></label>
            </div>
            <div>
                <input id="uniqueAttribute" type="text" ng-model="ServerProfile.UniqueAttribute" style="width: 100%;"/>
            </div>

            <div style="margin-top: 16px;">
                <label id="schemaType" lf-localize="MANAGEMENT_SCHEMA_TYPE"></label>
            </div>
            <div class="user-info-radio-group">
               <label class="noselect">
                    <input aria-labelledby="schemaType activeDirectory" type="radio" ng-model="ServerProfile.SchemaType" ng-value="1" />
                    <span id="activeDirectory" lf-localize="_ACTIVE_DIRECTORY"></span>
                </label>
                <label class="noselect">
                    <input aria-labelledby="schemaType novelDirectory" type="radio" ng-model="ServerProfile.SchemaType" ng-value="2"/>
                    <span id="novelDirectory" lf-localize="_NOVEL_E_DIRECTORY"></span>
                </label>
            </div>
            <div>
                <label class="noselect">
                    <input type="checkbox" ng-model="ServerProfile.IsUsingTls" />
                    <span><Lf:Localizer runat="server" Key="ENABLE_SSL" /></span>
                </label>
            </div>

            <div style="margin-top: 16px;">
                <label style="font-size: 12px;">
                    <Lf:Localizer runat="server" Key="MANAGEMENT_LDAP_ACCOUNT_PROMPT" />
                </label>
            </div>
            <div>
                <label id="ldapAccount"><Lf:Localizer runat="server" Key="MANAGEMENT_LDAP_ACCOUNT" /></label>
                <span class="requiredStar">*</span>
            </div>
            <div>
                <input aria-labelledby="ldapAccount required" type="text" ng-model="ServerProfile.LfsUsername" style="width: 100%;" required on-blur-validator override-default="false" />
            </div>

            <div>
                <label id="password" lf-localize="PASSWORD"></label>
            </div>
            <div>
                <input aria-labelledby="password" type="password" ng-model="ServerProfile.Password" style="width: 100%;"/>
            </div>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="addServerProfileForm.$invalid" lf-localize="OK" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
