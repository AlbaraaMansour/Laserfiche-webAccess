<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="AddRepositoryGroup.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.AddRepositoryGroup" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="addRepositoryGroupForm">
        <label ng-show="false" lf-localize="REQUIRED" id="required"></label>
        <div class="section" role="document">
            <div>
                <label id="repoAccount"><Lf:Localizer runat="server" Key="NAME" /></label>
                <span class="requiredStar">*</span>
            </div>
            <div>
                <input aria-labelledby="repoAccount required" type="text" ng-model="Group.Name" style="width:100%" required on-blur-validator override-default="false" />
            </div>

            <div>
                <label for="description"><Lf:Localizer runat="server" Key="DESCRIPTION" /></label>
            </div>
            <div>
                <input id="description" type="text" ng-model="Group.Description" style="width:100%"/>
            </div>

            <div style="margin-top: 16px;">
                <label><Lf:Localizer runat="server" Key="MANAGEMENT_MEMBERS" /></label>
            </div>
            <div>
                <label>
                    {{memberList.length}}&nbsp;<Lf:Localizer runat="server" Key="MANAGEMENT_MEMBERS_LOWER" />
                </label>
                <div style="margin-top: 8px;">
                    <a class="btn-link" href="javascript:void(0);" ng-click="chooseMembers()"><Lf:Localizer runat="server" Key="MANAGEMENT_CHOOSE_MEMBERS" /></a>
                </div>
            </div>

            <div style="margin-top: 16px;">
                <label id="type"><Lf:Localizer runat="server" Key="MANAGEMENT_TYPE" /></label>
            </div>
            <div class="user-info-radio-group">
                <label class="noselect">
                    <input type="checkbox" ng-model="Group.ReadOnlyAccess" aria-labelledby="type mangementOnlyReadOnlyAccess" aria-checked="{{Group.ReadOnlyAccess}}" />
                    <span id="mangementOnlyReadOnlyAccess" lf-localize="MANAGEMENT_TYPE_ONLY_READ_ONLY"></span>
                </label>
            </div>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="addRepositoryGroupForm.$invalid" lf-localize="OK" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
