<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="EffectiveLockdown.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.EffectiveLockdown" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content3" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <div ng-show="Ignored" style="margin-bottom: 5px">
        <span lf-localize="TRUSTEE_LOCKDOWNS_IGNORED" class="embed-alert-right embed-alter-warning"></span>
    </div>
    <label><Lf:Localizer runat="server" Key="EFFECTIVELY_LOCKED_CATAGORIES" /></label>
    <div id="effectiveLockdownList" >
        <div class="effective-lockdown" ng-repeat="prop in lockedProps" ng-click="selectProp(prop)" ng-class="{ 'selected': selected == prop }">
            {{getFriendly(prop)}}
        </div>
         <div class="no-lockdown-prompt" ng-show="lockedProps.length == 0">
            <span><Lf:Localizer runat="server" Key="NO_LOCKDOWNS_ASSIGNED" /></span>
        </div>
    </div>

    <label><Lf:Localizer runat="server" Key="MANAGEMENT_LOCKDOWN_TRUSTEE_PROMPT" /></label>
    <div id="effectiveLockdownTrusteeList">
        <div class="granted-trustee" ng-repeat="trustee in trustees">
            <span class="granted-trustee-icon"><svg class="waicon24" wa-dynamic-icon="getIconClass(trustee)" /></span>
            <span>{{trustee.Name}}</span>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <button class="btn btn-primary" ng-click="okClick()" lf-localize="OK" lf-default></button>
</asp:Content>
