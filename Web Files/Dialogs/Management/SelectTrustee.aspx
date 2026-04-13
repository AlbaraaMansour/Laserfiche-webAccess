<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="SelectTrustee.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.SelectTrustee" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <div>
            <div style="margin-bottom: 8px;">
                <label><Lf:Localizer runat="server" Key="MANAGEMENT_ENTER_USER_NAME" /></label>
            </div>
            <div class="input-group">
                <span class="input-group-btn domain-button" ng-if="domainCount > 1">
                    <button type="button" class="btn btn-default" data-toggle="dropdown" ng-disabled="trusteeType == WebTrusteeType.LfdsUser || trusteeType == WebTrusteeType.LfdsGroup">
                        <svg wa-icon="arrow-down-solid" class="waicon24"></svg>
                    </button>
                    <ul class="dropdown-menu" uib-dropdown-menu role="menu" aria-labelledby="split-button">
                        <li role="menuitem" ng-repeat="(domain, value) in Domains" ng-class="{ 'selected': curDomain == value }">
                            <a href="javascript:void(0)" ng-click="selectDomain(value, $event)">{{domain}}</a>
                        </li>
                    </ul>
                </span>
                
                <input type="text" class="form-control" id="searchBox" ng-keyup="checkEnter($event)" ng-model="searchString" />

                <span class="input-group-btn search-button">
                    <button id="searchButton" type="button" class="btn btn-default" ng-click="updateTrusteeList()">
                        <span lf-localize="SEARCH"></span>
                    </button>
                </span>
            </div>
        </div>
        <div class="management-grid" id="TrusteeGrid"
             ui-grid="gridOptions" ui-grid-selection ui-grid-auto-resize ui-grid-resize-columns ng-cloak
             management-grid-navigation="gridNavigationOptions" tabindex="0" role="grid">
            <div class="gridEmptyState" ng-show="!loadingGrid && filteredList.length == 0">
                <div class="gridEmptyStateDiv" lf-localize="MANAGEMENT_EMPTY_STATE"></div>
            </div>
            <div class="gridLoadingState" ng-show="loadingGrid">
                <span class="gridLoadingStateSpinner">
                    <i class="icon-spinner icon-spin"></i>
                </span>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="selectedRows.length == 0" lf-localize="OK" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
