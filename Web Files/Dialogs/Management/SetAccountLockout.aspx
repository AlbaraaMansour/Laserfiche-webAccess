<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="SetAccountLockout.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.SetAccountLockout" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="setAccountLockout">
        <div class="section" role="document">
            <div>
                <div class="setting-entry">
                    <label class="noselect management-line">
                        <input type="checkbox" ng-model="HasAccountLockFailed"/>
                        <Lf:Localizer runat="server" Key="MANAGEMENT_ACCOUNT_LOCKED_FAILED" />
                    </label>
                </div>
            
                <div class="sub-section">
	                <div class="setting-entry">
		                <label class="noselect">
                            <Lf:Localizer runat="server" Key="MANAGEMENT_TRIES_BEFORE_ACCOUNT_LOCKED" />
			                <input type="number" ng-model="AccountLockout.AccountLockoutThreshold" ng-disabled="!HasAccountLockFailed" ng-required="HasAccountLockFailed"
                                   constraint-validator ng-pattern="/^([1-9]|[1-9][0-9])$/"/>
		                </label>
	                </div>
                </div>
            </div>

            <div>
                <div class="setting-entry">
                    <label class="noselect management-line">
                        <input type="checkbox" ng-model="HasAccountLockInactive"/>
                        <Lf:Localizer runat="server" Key="MANAGEMENT_ACCOUNT_LOCKED_INACTIVE" />
                    </label>
                </div>
            
                <div class="sub-section">
	                <div class="setting-entry">
		                <label class="noselect">
                            <Lf:Localizer runat="server" Key="MANAGEMENT_INACTIVE_BEFORE_ACCOUNT_LOCKED" />
			                <input type="number" ng-model="AccountLockout.UnusedAccountLockoutDays" ng-disabled="!HasAccountLockInactive" ng-required="HasAccountLockInactive"
                                   constraint-validator ng-pattern="/^([1-9]|[1-9][0-9]|[1-9][0-9][0-9]|[1-9][0-9][0-9][0-9])$/"/>
		                </label>
	                </div>
                </div>
            </div>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="setAccountLockout.$invalid" lf-localize="OK" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
