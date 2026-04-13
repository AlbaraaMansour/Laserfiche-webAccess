<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="SelectReportType.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.SelectReportType" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <%= Laserfiche.WebAccess.Resources.StringTable.GetString("SECURITY_REPORT_PROMPT") %>
    </div>
    <div class="section">
        <span style="position: relative; display: inline-block;" ng-show="reportsAllowed['metadata']" uib-tooltip="{{disabledTooltip['metadata']}}"  uib-tooltip-animation="false" uib-tooltip-placement="top" uib-tooltip-append-to-body="true"  uib-tooltip-enable="reportsDisabled['metadata']">
            <button class="reportOption" ng-style="reportsDisabled['metadata'] && {'pointer-events': 'none' }" ng-click="generateReport('metadata')" ng-disabled="reportsDisabled['metadata']" ng-class="{ 'active' : activeReport == 'userRights' }">
                <div class="reportName">
                    <%= Laserfiche.WebAccess.Resources.StringTable.GetString("METADATA_REPORT") %>
                </div>
                <div class="reportDescription">
                    <%= Laserfiche.WebAccess.Resources.StringTable.GetString("METADATA_REPORT_DESCRIPTION") %>
                </div>
            </button>
        </span>
        <span style="position: relative; display: inline-block;" ng-show="reportsAllowed['entryRights']" uib-tooltip="{{disabledTooltip['entryRights']}}"  uib-tooltip-animation="false" uib-tooltip-placement="top" uib-tooltip-append-to-body="true"  uib-tooltip-enable="reportsDisabled['entryRights']">
            <button class="reportOption" ng-style="reportsDisabled['entryRights'] && {'pointer-events': 'none' }" ng-click="generateReport('entryRights')" ng-disabled="reportsDisabled['entryRights']" ng-class="{ 'active' : activeReport == 'entryRights' }">
                <div class="reportName">
                    <%= Laserfiche.WebAccess.Resources.StringTable.GetString("ENTRY_EFFECTIVE_RIGHTS_REPORT") %>
                </div>
                <div class="reportDescription">
                    <%= Laserfiche.WebAccess.Resources.StringTable.GetString("ENTRY_EFFECTIVE_RIGHTS_REPORT_DESCRIPTION") %>
                </div>
            </button>
        </span>
        <span style="position: relative; display: inline-block;" ng-show="reportsAllowed['userRights']" uib-tooltip="{{disabledTooltip['userRights']}}"  uib-tooltip-animation="false" uib-tooltip-placement="top" uib-tooltip-append-to-body="true"  uib-tooltip-enable="reportsDisabled['userRights']">
            <button class="reportOption" ng-style="reportsDisabled['userRights'] && {'pointer-events': 'none' }" ng-click="generateReport('userRights')" ng-disabled="reportsDisabled['userRights']" ng-class="{ 'active' : activeReport == 'userRights' }">
                <div class="reportName">
                    <%= Laserfiche.WebAccess.Resources.StringTable.GetString("USER_EFFECTIVE_RIGHTS_REPORT") %>
                </div>
                <div class="reportDescription">
                    <%= Laserfiche.WebAccess.Resources.StringTable.GetString("USER_EFFECTIVE_RIGHTS_REPORT_DESCRIPTION") %>
                </div>
            </button>
        </span>
        <span style="position: relative; display: inline-block;" ng-show="reportsAllowed['accessToken']" uib-tooltip="{{disabledTooltip['accessToken']}}"  uib-tooltip-animation="false" uib-tooltip-placement="top" uib-tooltip-append-to-body="true"  uib-tooltip-enable="reportsDisabled['accessToken']">
            <button class="reportOption" ng-style="reportsDisabled['accessToken'] && {'pointer-events': 'none' }" ng-click="generateReport('accessToken')" ng-disabled="reportsDisabled['accessToken']" ng-class="{ 'active' : activeReport == 'accessToken' }">
                <div class="reportName">
                    <%= Laserfiche.WebAccess.Resources.StringTable.GetString("ACCESS_TOKEN_REPORT") %>
                </div>
                <div class="reportDescription">
                    <%= Laserfiche.WebAccess.Resources.StringTable.GetString("ACCESS_TOKEN_REPORT_DESCRIPTION") %>
                </div>
            </button>
        </span>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL"/>
</asp:Content>