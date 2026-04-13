<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="AdvancedSearchPanel.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.AdvancedSearchPanel" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyHeaderPlaceHolder" runat="server">
    <div class="searchPanelHeader"> 
        <!-- Left side of header: Search type dropdown -->
        <div class="searchPanelLeftHeader">
            <div class="searchTypesLabel"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("SEARCH_TYPES") %></div>
            <div class="dropdown addSearchDropdown" id="AddSearchDropdown">
                <a class="dropdown-toggle fake-select" role="button" type="button" data-toggle="dropdown" id="addSearchButton" tabindex="0" ng-click="closeSubmenu()" style="cursor: pointer" href="javascript:void(0)">
                    <div class="addSearchTypeName"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("ADD_SEARCH_TYPE") %></div>
                    <div class="dropdownArrow" style="display: inline-block"><svg class="waicon16" wa-icon="arrow-down-solid-narrow"></div>
                </a>
                <ul class="dropdown-menu" role="menu" aria-labelledby="addSearchButton" id="addSearch" ng-class="{ 'dropup': smallWindow && !smallMenu }">
                    <!-- Regular searches -->
                    <li role="presentation" ng-repeat="search in regularSearches" ng-class="{ 'hidden': search.hideInMenu }">
                        <a role="menuitem" href="javascript:void(0)" ng-click="selectSearch(search.directiveName)" tabindex="-1">{{search.displayName}}</a>
                    </li>
                    <!-- RM submenu -->
                    <li role="presentation" class="divider divider-thin" ng-if="hasRM && possibleSearches"></li>
                    <li role="presentation" class="dropdown-submenu" ng-if="hasRM && showRMMenu()" lf-submenu="true">
                        <a role="menuitem" class="dropdown-toggle" href="javascript:void(0)" tabindex="-1" id="RmMenuName" aria-haspopup="true"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("RECORD_MANAGEMENT") %></a>
                        <ul class="dropdown-menu" role="menu" aria-labelledby="RmMenuName" id="RmMenu">
                            <li role="presentation" ng-repeat="search in rmSearches" ng-class="{ 'hidden': search.hideInMenu }">
                                <a role="menuitem" href="javascript:void(0)" ng-click="selectSearch(search.directiveName)" tabindex="-1">{{search.displayName}}</a>
                            </li>
                        </ul>
                    </li>
                </ul>
            </div>
            <div class="dropdown columnProfileDropdown" id="columnProfileDropdown" ng-if="columnProfiles.length > 0" ng-hide="mode == 'RecycleBin'">
                <a class="dropdown-toggle btn columnButton" role="button" type="button" data-toggle="dropdown" id="columnProfileButton" tabindex="0" style="cursor: pointer" href="javascript:void(0)" uib-tooltip="{{::getString('COLUMN_PROFILE_PROMPT')}}" uib-tooltip-placement="{{isRtl() ? 'left' : 'right'}}" uib-tooltip-animation="false" uib-tooltip-append-to-body="true">
                    <svg class="waicon24" wa-icon="columns"></svg>
                    <svg class="overlay" wa-icon="circle-check" ng-if="currentColumnProfile && currentColumnProfile.name"></svg>
                    <div class="dropdownArrow" style="display: inline-block"><svg class="waicon16" wa-icon="arrow-down-solid-narrow"></svg></div>
                </a>
                <ul class="dropdown-menu" role="menu" aria-labelledby="columnProfileButton" id="columnProfileList">
                    <li role="presentation" ng-repeat="profile in columnProfiles">
                        <a role="menuitem" href="javascript:void(0)" ng-click="toggleSelectProfile(profile)" aria-checked="{{profileSelected(profile)}}" tabindex="-1">
                            <svg ng-if="profileSelected(profile)" class="waicon20" wa-icon="check-bold"></svg>
                            <svg ng-if="!profileSelected(profile)" class="waicon20" wa-icon="icon-TODO"></svg>
                            {{profile.name}}
                            <span ng-if="profile.groupName" class="groupNameNote">
                                &nbsp({{profile.groupName}})
                            </span>
                        </a>
                    </li>
                </ul>
            </div>
        </div>
        <!-- Right side of header: Saved search dropdown -->
        <div class="searchPanelSavedSearchSelector" ng-hide="mode == 'RecycleBin'">
            <div class="dropdown" id="SavedSearchDropdown">
                <a class="dropdown-toggle" role="button" data-toggle="dropdown" href="javascript:void(0)" id="savedSearchList" tabindex="0">
                    <div class="savedSearchName" ng-style="searchNameWidth()" lf-overflow-tooltip="{{loadedSearchName(curLoadSavedSearchState)}}">
                            {{loadedSearchName(curLoadSavedSearchState)}}
                    </div>
                    <div class="dropdownArrow" style="display: inline-block"><svg class="waicon16" wa-icon="arrow-down-solid-narrow"></div>
                </a>
                <ul class="dropdown-menu" role="menu" aria-labelledby="savedSearchList" ng-show="savedSearches.length > 0">
                    <li role="presentation" ng-repeat="search in savedSearches | filter: { Applicable: true }" lf-bind-title-once="search.Title">
                        <a role="menuitem" href="javascript:void(0)" ng-click="loadSearch(search)">
                            {{search.Name}}
                             <span ng-if="search.GroupName" class="groupNameNote">
                                &nbsp({{search.GroupName}})
                            </span>
                        </a>
                    </li>
                    <li role="presentation" class="divider divider-thin"></li>
                    <li role="presentation">
                        <a role="menuitem" href="javascript:void(0)" ng-click="manageSavedSearch()" lf-localize="MANAGE_SAVED_SEARCH"></a>
                    </li>
                </ul>
                <ul class="dropdown-menu" role="menu" aria-labelledby="savedSearchList" ng-show="savedSearches.length === 0">
                    <li role="presentation" class="noSavedSearchesMsg">
                        <span role="menuitem" lf-localize="NO_SAVED_SEARCHES"></span>
                    </li>
                </ul>
            </div>
        </div>
        <!-- This might need to come back based on features at some future point. -->
        <div ng-if="false" style="float:right; clear:right;">
            <a class="btn" ng-click="Settings()" lf-localize="OPTIONS" style="padding-right:0px;"></a>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="BodyPlaceHolder" class="AdvancedSearchPanel" runat="server">
    <!-- Search blocks -->
    <div class="searchOptionContainer noFocusOutline" tabindex="-1" ng-show="currentSavedSearchSyntax">
        <div ng-show="!isLoading">
            <div lf-search-builder="true" debug="model.debug" is-loading="isLoading"></div>
        </div>
        <div ng-show="isLoading" style="display: table; margin: 0 auto; padding: 20px"> 
            <i class="icon-spinner icon-spin"></i><span style="padding-left: 10px" lf-localize="LOADING_EXPAND"></span>
        </div>
	</div>
    <div ng-hide="currentSavedSearchSyntax" class="noSearchCriteria font-color-empty empty" ng-hide="currentSavedSearchSyntax" lf-localize="NO_VALID_SEARCH_CRITERIA_SPECIFIED"></div>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="FooterPlaceHolder" runat="server">  
    <!-- Custom quick search -->
    <div class="CustomQuickSearchDiv" ng-show="showingSyntax && mode != 'RecycleBin' && !isQuickSearchLockedDown"><a href="javascript:void(0)" ng-click="createCustomQuickSearch()" lf-localize="CREATE_CUSTOM_FILTER"></a></div>
    <!-- Search syntax display -->
    <div class="SyntaxDisplayWrapper" id="SyntaxDisplayWrapper" ng-style="{ 'height': showingSyntax ? '150px' : '0px', 'margin-top': ( mode == 'RecycleBin' || isQuickSearchLockedDown ) ? '5px' : '0px' }">
        <div lf-localize-aria-label="SEARCH_SYNTAX" search-syntax-display current-search-syntax="currentSearchSyntax" editable="false" show-large="mode == 'RecycleBin' || isQuickSearchLockedDown" ng-show="showingSyntax"></div>
        <div class="SyntaxUrlButton" uib-tooltip="{{::getString('COPY_LINK')}}" uib-tooltip-placement="top" uib-tooltip-animation="false" ng-show="showingSyntax">
            <button lf-localize-aria-label="GENERATE_SEARCH_URL" class="btn" ng-click="copySyntaxUrl();">
                <svg class="waicon18" wa-icon="link">
            </button>
        </div>
    </div>
    <!-- Footer buttons, styled to be an absolutely positioned version of the footer -->
    <div class="NormalFooterWrapper" id="NormalFooterWrapper">
        <div id="LeftButton" class="pull-left">
            <Lf:LocalizedButton runat="server" ng-if="mode != 'RecycleBin'" ng-click="Save()" class="btn btn-default" style="text-decoration:none;" LabelKey="SAVE" ng-disabled="searchIsEmpty" />
        </div>
        <div id="ToggleSearchSyntaxDiv" ng-class="{ 'invisible': !toggleSyntaxButtonShowing }">
            <button class="btn-link ToggleSearchSyntaxLink" ng-click="toggleShowingSyntax();" title="{{toggleSyntaxString}}">
                <span ng-show="!showingSyntax"><svg class="waicon18" wa-icon="arrow-up"></span><span ng-show="showingSyntax"><svg class="waicon18" wa-icon="arrow-down"></span>
                <span class="toggleSyntaxString">{{toggleSyntaxString}}</span>
                <span class="respToggleSyntaxString"><span lf-localize="SYNTAX"></span></span>
            </button>
        </div>
        <div id="RightButtons" class="pull-right">
            <Lf:LocalizedButton runat="server" ng-click="Search()" class="btn btn-primary" LabelKey="SEARCH" style="padding-left: 20px; padding-right: 20px;" ng-disabled="!currentSearchSyntax" lf-default />
            <Lf:LocalizedButton runat="server" ng-click="Reset()" class="btn btn-default" style="text-decoration: none;" LabelKey="RESET" />
        </div>
    </div>
</asp:Content>
