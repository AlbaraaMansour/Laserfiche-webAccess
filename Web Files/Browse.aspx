<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="Browse.aspx.cs" Inherits="Laserfiche.WebAccess.Browse" %>
<%@ Register TagPrefix="Laserfiche" TagName="BizProcControl" Src="~/Controls91/BizProcControl.ascx" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<!DOCTYPE html>

<html ng-app="app" lang="<%= UICultureName %>">
<head runat="server" ng-controller="responsiveController">
    <meta http-equiv="X-UA-Compatible" content="IE=11" />
    <meta ng-if="!desktopView" name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=no, maximum-scale=1">

    <%-- SCR 142622 --%>
    <meta name="apple-itunes-app" content="app-id=440318265, app-argument={{mobileUrl}}">

    <Lf:CssIncluder id="CssIncluder" runat="server" CompFile="Browse" />
    <Lf:CssIncluder id="CssIncluder2" runat="server" CompFile="Browse2" />
    <Lf:FontCss id="FontCss" runat="server" />
    <Lf:CursorCss id="CursorCss" runat="server" ViewMode="Browse"/>

    <link rel="stylesheet" ng-if="!desktopView" ng-href="<%= GetStaticResourceUrl("/assets/browse_responsive.css") %>" />

    <style type="text/css">
    [ng\:cloak], [ng-cloak], .ng-cloak { display: none; }
    [class*=" icon-"], [class^="icon-"] {
        background-image: url('<%= GetStaticResourceUrl("/assets/images/newdoc_sprite.png") %>');
    }
    </style>
    <link rel="SHORTCUT ICON" href="<%= "./favicon.ico" + RepositoryParam %>" />

    <% if (!CloudMode) { %>
    <link rel="stylesheet" href="assets/custom/browse-custom.css" />
    <% } %>
    <script type="text/javascript"><%= WalkMeScript %></script>
    <%=AppPickerScriptDeclaration%>

    <% if (CloudMode) { %>
    <script src='https://lfxstatic.com/npm/-/zone.js@0.11.4/bundles/zone.umd.min.js'></script>
    <!-- Laserfiche UI Components -->
    <script src="https://lfxstatic.com/npm/@laserfiche/lf-ui-components@14/cdn/lf-ui-components.js" defer></script>

    <!-- A default Angular Material theme (required for Laserfiche UI Components components) -->
    <link href="https://lfxstatic.com/npm/@laserfiche/lf-ui-components@14/cdn/indigo-pink.css" rel="stylesheet" />

    <!-- Laserfiche-themed styles -->
    <link href="https://lfxstatic.com/npm/@laserfiche/lf-ui-components@14/cdn/lf-laserfiche-lite.css" rel="stylesheet" />
    <% } %>

</head>

<body class="ng-cloak <%= BrowserType %> <%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>" dir="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>" style="overflow: hidden;" role="application">
    <input type="hidden" id="WebAccessCurrentFolderPath" />
    <input type="hidden" id="WebAccessCurrentFolderDisplayName" />
    <input type="hidden" id="WebAccessCurrentFolderID" />
    <input type="hidden" id="WebAccessVersion" value="<%=WebAccessVersion%>"/>
    <input type="hidden" id="WebAccessLFSHost" value="<%=LFSHost%>"/>
    <input type="hidden" id="WebAccessLFSVersion" value="<%=LFSVersion%>"/>
    <input type="hidden" id="WebAccessLFSPort" value="<%=LFSPort%>"/>
    <input type="hidden" id="WebAccessLFSUseSSL" value="<%=LFSUseSSL%>"/>
    <input type="hidden" id="WebAccessRepositoryName" value="<%=Server.HtmlEncode(RepositoryName)%>"/>
    <input type="hidden" id="WebAccessRepositoryDisplayName" value="<%=Server.HtmlEncode(RepositoryDisplayName)%>"/>
    <input type="hidden" id="WebAccessUserName"  value="<%=Server.HtmlEncode(UserName)%>"/>

    <div id="mainContainer" ng-controller="BrowseMainController" vertical-layout="window"
        ng-class="{
            showFolderPane: showFolderPane,
            showRespLeftPane: (showRespFolderPane || showRespSearchPane),
            showMetadataPane: showMetadataPane && !(currentView == 'folders' && recycleBinMode),
            hideMetadataPane: !showMetadataPane || (currentView == 'folders' && recycleBinMode) || (currentView == 'search' && recycleBinMode),
            hasDigitalSignatures: !loginInfo.HiddenFeatures.HideSignatures && loginInfo.HasDigitalSignatures,
            switchRecycleBinMode: switchRecycleBinMode,
            searchMode: currentView == 'search',
            desktopSmall: desktopSmall,
            desktopMedium: desktopMedium,
            desktopLarge: desktopLarge,
            desktopView: desktopView,
            hasSearch: loginInfo.Search && currentSearchResultsHandle, 
            hasRecycleBin: (loginInfo.HasRecyclebin || loginInfo.HasRecyclebinItems), 
            hasRecentItems: hasRecentItems(), 
            hasDocsInUse: hasDocsInUse(),
            recycleBinMode: recycleBinMode,
            desktopEmbed: desktopEmbed,
            showMetadataPaneSplitter: desktopView && showMetadataPane && !desktopMedium && !recycleBinMode,
            showFolderPaneSplitter: desktopView && showFolderPane && !desktopMedium,
            folderChangesAvailable: folderChangesAvailable
        }">
        <div class="ng-cloak" static-pane ng-click="listingBlur()">

            <div mobile-detection-banner type="fb"></div>

            <!-- Responsive hamburger menu-->
            <div ng-if="!desktopView" ng-hide="!toggleMenu">
                <div class="modal-backdrop" style="z-index:1051" ng-click="toggleMenuPane()" ng-if="toggleMenu"></div>

                <nav class="navbar navbar-default mobileHamburgerMenu" role="navigation" ng-swipe-left="!isRTL && toggleMenuPane()" ng-swipe-right="isRTL && toggleMenuPane()">
                    <!-- Brand and toggle get grouped for better mobile display -->
                    <div class="navbar-header">
                        <span class="navbar-brand" style="color:#202020" lf-bind-once="loginInfo.DisplayUser"></span>
                    </div>
                    <hr />
                    <!-- Collect the nav links, forms, and other content for toggling -->
                    <div class="collapse navbar-collapse" style="overflow-y: auto !important;">
                        <ul class="nav navbar-nav folderCommands">
                            <li tabindex="0" ng-class="{ selected: folderMode }" ng-click="showFolders();">
                                <a href="javascript:void(0)" >
                                    <svg class="waicon24 respFolderIcon" wa-icon="folder"></svg>
                                    <span class="containerName"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("FOLDERS")) %></span>
                                </a>
                            </li>
                            <li tabindex="0" ng-class="{ selected: searchMode }" ng-if="loginInfo.Search && currentSearchResultsHandle && !isRecycleBinSearch" ng-click="showCurrentResults()">
                                <a href="javascript:void(0)" >
                                    <svg class="waicon24 respFolderIcon" wa-icon="search"></svg>
                                    <span class="containerName"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("SEARCH_RESULTS")) %></span>
                                </a>
                            </li>
                            <%-- In case we ever bring Docs in Use onto Mobile
                            <li tabindex="0" ng-class="{ selected: checkoutItemsMode }" ng-if="hasDocsInUse()" ng-click="showDocsInUse();">
                                <a href="javascript:void(0)" >
                                    <svg class="waicon24 respFolderIcon" style="margin-left: -2px;" wa-icon="check-out-by-me"></svg>
                                    <span class="containerName" style="margin-left:8px"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("DOCUMENTS_IN_USE")) %></span>
                                </a>
                            </li>--%>
                            <li tabindex="0" ng-class="{ selected: starredItemsMode }" ng-click="showStarredItems();">
                                <a href="javascript:void(0)" >
                                    <svg class="waicon24 respFolderIcon" style="margin-left: -2px;" wa-icon="starred-dark"></svg>
                                    <span class="containerName" style="margin-left:8px"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("STARRED_ITEMS")) %></span>
                                </a>
                            </li>
                            <li tabindex="0" ng-class="{ selected: recentItemsMode }" ng-if="hasRecentItems()" ng-click="showRecentItems();">
                                <a href="javascript:void(0)" >
                                    <svg class="waicon24 respFolderIcon" wa-icon="recent"></svg>
                                    <span class="containerName"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("RECENT")) %></span>
                                </a>
                            </li>                          
                            <li tabindex="0" ng-class="{ selected: recordsMode }" ng-if="loginInfo.HasRM && loginInfo.ManageRM" ng-click="showRecordsView();">
                                <a href="javascript:void(0)" >
                                    <svg class="waicon24 respFolderIcon" wa-icon="recordseries-16"></svg>
                                    <span class="containerName"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("RECORDS_MANAGEMENT")) %></span>
                                </a>
                            </li>
                            <li tabindex="0" ng-class="{ selected: recycleBinMode }" ng-if="loginInfo.HasRecyclebin || loginInfo.HasRecyclebinItems" ng-click="showRecycleBin();">
                                <a href="javascript:void(0)" >
                                    <svg class="waicon24 respFolderIcon" wa-icon="delete"></svg>
                                    <span class="containerName"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("RECYCLE_BIN")) %></span>
                                </a>
                            </li>
                        </ul>
                        <hr />
                        <span ng-if="allowRespChooseColumns()">
                            <ul class="nav navbar-nav">
                                <li tabindex="0" ng-click="respChooseColumns();">
                                    <a href="javascript:void(0)" class="respMenuOption"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("CHOOSE_COLUMNS")) %>
                                    </a>
                                </li>
                                <li tabindex="0" ng-click="respFilterColumns();">
                                    <a href="javascript:void(0)" class="respMenuOption">
                                        <i ng-show="showingListingFilter()" class="icon-checked" style="margin-left: -22px"></i>
                                        <span><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("FILTER_COLUMNS_TITLE")) %></span>
                                    </a>
                                </li>
                            </ul>
                            <ul class="nav navbar-nav" >
                                <li role="presentation" title="{{profile.name}}">
                                    <a class="respMenuOption" href="javascript:void(0)" ng-click="toggleMobileShowColProfileSubmenu()">
                                        <span><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("COLUMN_PROFILES")) %></span>
                                        <span ng-if="!mobileShowColProfileSubmenu">
                                            <svg class="waicon16" wa-icon="arrow-down"></svg>
                                        </span>
                                        <span ng-if="mobileShowColProfileSubmenu">
                                            <svg class="waicon16" wa-icon="arrow-up"></svg>
                                        </span>
                                    </a>
                                    
                                </li>
                            </ul>
                            <ul class="nav navbar-nav navbar-submenu" ng-show="mobileShowColProfileSubmenu">
                                <li role="presentation" ng-repeat="profile in colProfileNameInfos track by profile.key" lf-bind-title-once="profile.name">
                                    <a role="menuitem" class="respMenuOption" href="javascript:void(0)" ng-click="applyColumnProfile(profile)">
                                        <span lf-bind-once="profile.name"></span>
                                        <span ng-if="profile.columnProfileGroupNames">
                                            &nbsp;(<span lf-bind-once="profile.columnProfileGroupNames.join(', ')"></span>)
                                        </span>
                                    </a>
                                </li>
                                <hr />
                                <li role="presentation" ng-if="userHasProfile">
                                    <a role="menuitem" class="respMenuOption" href="javascript:void(0)" ng-click="openColumnManager(); toggleMenuPane()"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("MANAGE_SAVED_COLUMN_PROFILES")) %></a>
                                </li>
                            </ul>
                            <hr />
                        </span>
                        <ul class="nav navbar-nav userCommands" ng-controller="BrowseMenuController" style="position: relative;">
                            <div id="placeForAppPicker" class="mobileAppPicker" forceResponsive="true"></div>
                            <div id="mobileAppPickerName" ng-if="::(!loginInfo.HiddenFeatures.HideACS && loginInfo.CloudMode)" lf-localize="APPLICATIONS"></div>
                            <hr ng-if="::!loginInfo.HiddenFeatures.HideACS" />
                            <li ng-repeat="cmd in TopCommands track by $index" role="presentation" ng-class="{divider: !cmd, disabled: cmd && !cmd.isEnabled()}">
                                <hr ng-if="$last" />
                                <a ng-if="$last" role="menuitem" href="javascript:void(0)" tabindex="0" ng-click="viewDesktopSite()"><span><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("GO_TO_DESKTOP_SITE")) %></span></a>
                                <a ng-if="$last" role="menuitem" href="javascript:void(0)" tabindex="0" ng-click="launchMobileApp()"><span><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("OPEN_ON_MOBILE_APP")) %></span></a>
                                <a role="menuitem" href="javascript:void(0)" tabindex="0" ng-click="cmd.invoke();" ng-hide="!cmd || !cmd.isEnabled()" lf-bind-once="cmd.Text"></a>
                            </li>
                        </ul>
                    </div><!-- /.navbar-collapse -->
                </nav>
            </div>

            <div ng-if="!desktopView && toggleSearch" class="respSearchContainer" ng-hide="hideRespSearch">
                <div class="navbar navbar-default has-bottom-stripe" ng-style="savingSearch && {'zIndex':'1030'}">
                    <div class="respSearchHeader">
                        <div class="backContainer" ng-click="respEditSearch()">
                            <svg class="waicon24 trayIcon" wa-icon="arrow-left"></svg>
                        </div>
                        <span class="headerText" ng-hide="recycleBinMode"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("SEARCH")) %></span>
                        <span class="headerText" ng-show="recycleBinMode"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("RECYCLE_BIN_SEARCH")) %></span>
                        <div class="btn btn-primary" ng-click="initiateRespSearch()">
                            <span><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("SEARCH")) %></span>
                        </div>
                    </div>
                    <div class="searchOptions">
                        <!-- Left side of search options header: 'Add search type' button -->
                        <span class="btn btn-default selectSearchesButton" style="" ng-click="selectSearches()">
                            <span><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ADD_SEARCH_TYPE")) %></span>
                        </span>
                        <!-- Right side of search options header: Saved search dropdown -->
                        <div ng-hide="recycleBinMode" class="searchPanelSavedSearchSelector">
                            <div class="dropdown pull-right" style="display: inline-block; width: 100%;">
                                <a class="dropdown-toggle" data-toggle="dropdown" role="button" href="javascript:void(0)" id="savedSearchList" ng-click="placeMobileSavedSearchDropdown()">
                                    <div class="currentSearchSelection">{{loadedSearchName(curLoadSavedSearchState)}}</div>
                                    <div class="dropdownArrow"><svg class="waicon16" wa-icon="arrow-down-solid-narrow"/></div>
                                </a>
                                <ul class="dropdown-menu" id="mobileSavedSearchDropdown" role="menu" aria-labelledby="savedSearchList" ng-show="savedSearches.length > 0">
                                    <li role="presentation" ng-repeat="search in savedSearches" lf-bind-title-once="search.Name">
                                        <a role="menuitem" href="javascript:void(0)" ng-click="loadSearch(search)">
                                            <span lf-bind-once="search.Name"></span>
                                            <span ng-if="search.GroupName" class="groupNameNote">
                                                &nbsp;(<span lf-bind-once="search.GroupName"></span>)
                                            </span>
                                        </a>
                                    </li>
                                </ul>
                                <ul class="dropdown-menu" role="menu" aria-labelledby="savedSearchList" ng-show="savedSearches.length === 0">
                                    <li role="presentation" class="noSavedSearchesMsg">
                                        <span role="menuitem"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("NO_SAVED_SEARCHES")) %></span>
                                    </li>
                                </ul>
                            </div>  
                        </div>
                    </div>
                    <!-- Search blocks -->
                    <div class="searchesContainer" >
                        <div lf-search-builder responsive="true" ng-if="!desktopView"></div>
                    </div>
                    <!-- Responsive search footer -->
                    <div class="respSearchFooter">
                        <div style="float:right">
                            <div class="btn-link saveRespSearch" ng-click="saveRespSearch()" ng-hide="recycleBinMode">
                                <span><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("SAVE_SEARCH")) %></span>
                            </div>
                            <div class="btn-link resetRespSearch" ng-click="resetRespSearch()">
                                <span><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("RESET")) %></span>
                            </div>  
                            
                        </div>
                    </div>
                </div>
                
            </div>

            <div class="navbar navbar-inverse navbar-fixed-top actionBar has-bottom-stripe" role="banner">
                <div class="navbar-inner upperHeader">
                    <div class="container mainMenu btn-no-shadow-container" ng-if="desktopView" ng-controller="BrowseMenuController">
                        <button ng-show="desktopMedium" class="desktopHamburgerToggle" tabindex="0" role="presentation" ng-click="toggleLeftPane(true); $event.stopPropagation()">
                            <svg wa-icon="hamburger" class="waicon24 whiteIcon"></svg>
                        </button>
                        <div lf-brand class="brand">
                            <div style="opacity: 0; user-select: none">Laserfiche</div>
                        </div>
                        <lf-repo-web-client-product-name></lf-repo-web-client-product-name>

                        <ul class="navbar-nav nav-pills navbar searchPos" style="position: absolute;" ng-show="!inRecycleBin() && !inSearchView() && loginInfo.Search">
                            <li class="nav" style="margin-top: 0px; width:100%" ng-if="::loginInfo.Search">
                                <div class="search-box_wrapper">
                                    <div ng-controller="QuickSearchController" class="quickSearchBlock" ng-class="{hideSearch: isSearchHidden, respSmallSearch: desktopSmall, focusSearch: searchInputFocus}" click-outside="closeQuickSearchFilters($event)">
                                        <saved-searches-menu class="responsiveSavedSearches" ng-show="desktopSmall"></saved-searches-menu>
                                        <div class="quickSearchBox" ng-class="{iosAlignTop: isIOS}">
                                            <div class="searchInputDiv" style="position: relative;">
                                                <input type="text" role="search" autocomplete="off" ng-model="searchQuery" placeholder="{{quickSearchPlaceholder}}" lf-localize-aria-label="ENTER_SEARCH_KEYWORDS" ng-focus="focusSearchInput()" ng-blur="blurSearchInput()"
                                                    id="quickSearchInput" ng-disabled="isLockedOut" ng-enter="launchSearch(searchQuery);" ng-click="openQuickSearchFilters()" ng-keydown="shiftTabToResetButton($event)" />
                                                <div ng-show="searchQuery" class="input-icon-button btn-icon_clear_text" ng-click="clearSearchQuery();" role="button" tabindex="0" lf-localize-aria-label="CLEAR_KEYWORDS">
                                                    <svg class="waicon16" wa-icon="clear-text"></svg>
                                                </div>
                                                <div class="input-icon-button" id="quickSearchMenuToggleArrow" lf-localize-aria-label="ADD_COMMON_SEARCH_FILTERS" role="button" tabindex="0" ng-click="toggleQuickSearchFilters()" ng-keydown="toggleQuickSearchFiltersEvent($event)">
                                                    <svg class="waicon16" style="color: #646464" wa-icon="arrow-down"></svg>
                                                </div>
                                                <button type="button" class="btn btn-success quickSearchLaunch" lf-localize-aria-label="RUN_SEARCH_LABEL" ng-click="launchSearch(searchQuery, $event);" ng-disabled="!currentSearchSyntax && !searchQuery" uib-tooltip="{{getString('SEARCH')}}" uib-tooltip-placement="bottom" uib-tooltip-append-to-body="true">
                                                    <svg class="waicon16 whiteIcon" wa-icon="search" style="cursor:pointer"></svg>
                                                </button>
                                            </div>
                                        </div>
                                        <div class="quickSearchFilters" ng-show="showQuickSearchFilters">
                                            <div class="quickSearchBlocksContainer">
                                                <div id="RecentSearchesBlock">
                                                    <div class="searchBlockUIHeader" lf-localize="RECENT_SEARCHES"></div>
                                                    <div class="recentSearches" uib-tooltip="{{search.searchTerm}}" uib-tooltip-placement="right" ng-repeat="search in recentSearches track by $index" ng-click="selectRecent(search)">{{search.searchTerm}}</div>
                                                </div>
                                                <hr />
                                                <lf-basic-search class="lfBasicSearch" bigpanel="false" quick-search="true"></lf-basic-search>
                                                <lf-within-folder-search bigpanel="false" class="lfWithinFolderSearch" quick-search="true"></lf-within-folder-search>
                                                <lf-date-search-quick bigpanel="false" class="lfDateSearch"></lf-date-search-quick>
                                                <lf-field-template-search bigpanel="false" class="lfFieldTemplateSearch" quick-search="true"></lf-field-template-search>
                                                <div class="custom-search-blocks-container">
                                                    <div class="searchBlockUIHeader">
                                                        <span lf-localize="CUSTOM_FILTER"></span>
                                                        <button type="button" class="btn btn-link btn-no-shadow manage-quick-search-button" ng-click="openManageCustomFilters()" lf-localize="MANAGE_TITLE"></button>
                                                    </div>
                                                    <select ng-model="selectedQuickSearchRelation" class="oneColumn" ng-options="option.value as getString(option.key) for option in quickSearchRelations" ng-change="saveQuickSearchSettings()">
                                                    </select>
                                                    <ul class="custom-search-options">
                                                        <li ng-repeat="customSearch in customQuickSearches track by customSearch.guid" ng-click="toggleCustomQuickSearch($event, customSearch)" role="presentation" ng-show="customSearch.applicable">
                                                            <div class="customSearchName" lf-bind-title-once="customSearch.tooltip">
                                                                <input ng-model="customSearch.checked" type="checkbox" />
                                                                <span class="custom-search-label">
                                                                    <span lf-bind-once="customSearch.name" ></span>
                                                                    <span ng-if="customSearch.groupNames.length && customSearch.groupNames[0].length" class="groupNameNote">
                                                                        &nbsp;(<span lf-bind-once="customSearch.groupNames.join(', ')"></span>)
                                                                    </span>
                                                                </span>
                                                            </div>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="quickSearchFooter">
                                                <button type="button" id="quickSearchRun" class="btn btn-primary pull-right" ng-click="launchSearch(searchQuery, $event);" 
                                                    ng-disabled="!currentSearchSyntax && !searchQuery" lf-localize="SEARCH"></button>
                                                <button id="quickSearchReset" class="btn btn-link btn-no-shadow" lf-localize="RESET" ng-click="resetQuickSearchFilters()"
                                                    ng-keydown="tabToSearchInput($event)" lf-localize-aria-label="RESET_SEARCH"></button>
                                            </div>
                                        </div>
                                    </div>
                                    <saved-searches-menu ng-show="!desktopSmall"></saved-searches-menu>
                                    <div ng-controller="SearchFiltersLinkController" class="advancedSearchNavLink"> 
                                        <a ng-click="openSearchView()" style="color:#fff" role="button" href="javascript:void(0)">
                                            <span class="search-link-toggle-long" lf-localize="SEARCH_FILTERS" lf-localize-aria-label="OPEN_SEARCH_PANE"></span>
                                            <span class="search-link-toggle-short browse-repo-icon" uib-tooltip="{{::SEARCH_FILTERS}}" uib-tooltip-placement="bottom" uib-tooltip-append-to-body="true">
                                                <svg class="waicon24" wa-icon="filter" style="fill:#ffffff; padding-top: 2px;"></svg>
                                            </span>
                                        </a>
                                    </div>
                                </div>
                            </li>
                        </ul> <!-- /tabs -->

                        <div class="rightNavbar" id="rightNavbar">
                            <ul class="nav navbar-nav browseRepositoriesDropdown" ng-if="showRepositoryPicker()" ng-click="triggerCloseQuickSearchFilters()">
                                <li>
                                    <a class="dropdown-toggle browseNavButton" ng-class="{'button-icon-only': desktopMedium}" role="button" id="browseRepositoriesDropdownMenu" data-toggle="dropdown" href="javascript:void(0)">
                                        <span ng-if="!desktopMedium" class="browse-repo-name">
                                            <span>{{::repository}}</span>
                                            <svg class="waicon24" wa-icon="arrow-down" style="margin-bottom: -2px; margin-top: -2px"></svg>
                                        </span>
                                        <span ng-if="desktopMedium" class="browse-repo-icon" uib-tooltip="{{::repository}}" uib-tooltip-placement="bottom" uib-tooltip-append-to-body="true">
                                            <svg class="waicon24" wa-icon="repositories" style="fill:#ffffff; padding-top: 2px;"></svg>
                                        </span>
                                    </a>

                                    <ul browse-repository-picker> </ul>
                                </li>
                            </ul>

                            <ul class="nav navbar-nav" style="height: 0; margin: 0" ng-click="triggerCloseQuickSearchFilters()">
                                <div id="placeForAppPicker"></div>
                                <li class="dropdown">
                                    <a class="dropdown-toggle browseNavButton" ng-class="{'button-icon-only': desktopLarge || collapseName}" role="button" id="nameDropdown" data-toggle="dropdown" href="javascript:void(0)">
                                        <span lf-bind-once="loginInfo.DisplayUser" ng-hide="desktopLarge || collapseName"></span>
                                        <span ng-show="desktopLarge || collapseName"><svg class="waicon24" wa-icon="avatar"></svg></span>
                                        <svg class="waicon24" wa-icon="arrow-down"></svg>
                                    </a>
                                    <ul id="nameDropdownMenu" class="dropdown-menu nameDropdownMenu" role="menu" aria-labelledby="nameDropdown">
                                        <li ng-repeat="cmd in TopCommands track by $index" role="presentation" ng-class="{divider: !cmd, disabled: cmd && !cmd.isEnabled()}" ng-if="!cmd || (cmd && cmd.isEnabled())">
                                            <a role="menuitem" ng-if="cmd.url && cmd.key!='CMD_FEEDBACK'" ng-href="{{cmd.url}}" tabindex="0" ng-click="cmd.invoke($event);" lf-bind-once="cmd.Text"></a>
                                            <a role="menuitem" ng-if="!cmd.url && cmd.key!='CMD_FEEDBACK'" href="javascript:void(0)" tabindex="0" ng-click="cmd.invoke($event);" lf-bind-once="cmd.Text"></a>
                                            <lf-user-feedback ng-if="cmd.key=='CMD_FEEDBACK'" hosting_module="WebClient" hosting_context="" user_id="{{loginInfo.CloudUserID}}" account_id="{{loginInfo.CloudAccountID}}" email="{{loginInfo.EmailAddress}}" ></lf-user-feedback>
                                        </li>
                                    </ul>
                                </li>
                            </ul>

                        </div>
                    </div>

                    <div class="mainMenu btn-no-shadow-container" ng-if="!desktopView && selectedCount == 0" ng-click="closeMenuPane()">
                        <div>
                            <button id="menuButton" class="navbar-toggle" role="presentation" ng-click="toggleMenuPane();$event.stopPropagation()" style="border: none;">
                                <svg wa-icon="hamburger" class="waicon24 whiteIcon"></svg>
                            </button>
                        </div>
                        <div lf-brand class="brand">
                            <div style="opacity: 0; user-select: none">Laserfiche</div>
                        </div>
                        <lf-repo-web-client-product-name></lf-repo-web-client-product-name>
                        <div class="responsiveRightToolbar" >
                            <button class="btn tbButton metaButton btn-meta" ng-click="showResponsiveSearch()" role="presentation" style="border: none !important; fill: #fff !important;">
                                <svg class="waicon24" wa-icon="search"></svg>
                            </button>
                            <button ng-if="!recycleBinMode" id="showMetaPane" class="btn tbButton metaButton btn-meta" ng-class="{hoverPane: responsiveShowMetadata}" ng-click="toggleResponsiveMetadataPane()" role="presentation" style="border: none !important; fill: #fff !important;">
                                <svg class="waicon24" wa-icon="details" style="fill:#646464"></svg>
                            </button>
                            <div browse-toolbar class="browseToolbar"></div>
                        </div>
                    </div>
                    <div class="mainMenu responsive selectionMode btn-no-shadow-container"  ng-if="!desktopView && selectedCount > 0">
                        <div>
                            <span class="respClearSelection">
                                <button role="presentation" ng-click="clearSelection()" style="background-color:transparent; padding: 6px 15px;" class="btn tbButton">
                                    <svg wa-icon="x" class="waicon18 selectionWaicon18"></svg>
                                </button>
                            </span>
                            <span class="entryBrowserLeftToolbar selectedString">
                                {{selectedCountString}}
                            </span>
                            <span class="entryBrowserRightToolbar responsive">
                                <button ng-show="!recycleBinMode" class="btn tbButton metaButton btn-meta" ng-class="{hoverPane: responsiveShowMetadata}" ng-click="toggleResponsiveMetadataPane()" role="presentation">
                                    <svg class="waicon24 selectionWaicon24" wa-icon="details"></svg>
                                </button>
                                <span browse-toolbar class="selectionMode"></span>
                            </span>
                        </div>
                    </div>
                </div>
            </div>
             
            <div class="alertMessageOuterDiv showAlertMessage" ng-if="alertMessage || alertMessages.length" role="banner">
                <div class="alert alertMessageInnerDiv" ng-class="{ 'alert-success': alertMessageType == 'success', 'alert-warning': alertMessageType == 'warning', 'alert-danger': alertMessageType === 'danger' }">
                    <div class="alertMessageContent" id="alertMessageDiv" role="alert" aria-live="assertive" >{{alertMessage}}</div>
                    <div class="alertMessageContent" id="alertMessageDiv" role="alert" aria-live="assertive" >
                        <ul class="alertMessages">
                            <li ng-repeat="singleAlertMessage in alertMessages track by $index">{{singleAlertMessage}}</li>
                        </ul>
                    </div>
                    <span class="alertNotificationIcon">
                        <i title="<%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("CLOSE")) %>" ng-click="closeAlertMessage()" class="icon-close"></i>
                    </span>
                </div>
            </div>
        </div>

         <div class="modal-backdrop" style="z-index:1031;" ng-click="toggleLeftPane(true);" ng-if="showRespFolderPane && desktopMedium" ng-cloak></div>
         <div class="modal-backdrop" style="z-index:1031;" ng-click="toggleRespSearchPane()" ng-if="showRespSearchPane && desktopLarge" ng-cloak></div>

        <%-- This is the responsive left pane, i.e. the overlay.  For desktopLarge and smaller, the left search pane is an overlay.
                For desktopMedium and smaller, the folder tree is an overlay too. --%>
        <div browse-left-pane ng-if="desktopLarge && !desktopEmbed && !showLeftPane()" responsive="true" resp-search="{{ !desktopMedium }}" class="entryBrowserLeftPane waCol pane-border-top pane-border-left pane-border-bottom desktopResponsive" 
            role="navigation" id="ResponsiveEntryBrowserLeftPane" tabindex="0" ng-hide="!showRespFolderPane && !showRespSearchPane"
            style="transition: width 0.3s linear, height 0.3s linear; background-color: #FAFAFA; z-index: 1032; max-width: 352px"
            ng-class="{ 'leftSearchPane' : showRespSearchPane }" ng-cloak>
        </div>

        <div class="pageLoading loadingHidden" id="pageLoading"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("LOADING")) %></div>
        <div flexible-pane class="waBody waRow ng-cloak pageContents" id="browserContents" style="overflow: hidden;" ng-mouseup="savePaneWidthsTimer($event)">
            <%-- This is the inline (not overlay) left pane.  On screens wider than desktopLarge, it holds the folder tree and the left search pane.  
                 For desktopLarge, it only holds the folder tree; the left search pane is an overlay. --%>
            <div id="TheEntryBrowserLeftPane" class="leftPaneContainer waCol">
                <div browse-left-pane ng-if="!desktopSmall || desktopEmbed || showLeftPane()" ng-show="showLeftPane() && showFolderPane" responsive="false" class="entryBrowserLeftPane inlinePane pane-border-top pane-border-left pane-border-bottom" 
                    tabindex="0" ng-click="listingBlur()">
                </div>
            </div>

            <div ng-if="!desktopSmall || showLeftPane()" ng-hide="showFolderPane" class="hiddenFolderTogglePane">
                <div class="hiddenFolderPaneExpandButton" ng-click="toggleFolderPane($event)" ng-keydown="toggleFolderPaneKeypress($event)" tabindex="0">
                    <svg class="waicon20 noBack folderPaneToggleIcon" wa-icon="caret-right-panel" ng-if="!isRTL"></svg>   
                    <svg class="waicon20 noBack folderPaneToggleIcon" wa-icon="caret-left-panel" ng-if="isRTL"></svg>   
                </div>

                <div class="hiddenFolderTogglePaneIcon" ng-if="hasDocsInUse()" ng-class="{ selected: checkoutItemsMode }" ng-click="showDocsInUse();" ng-enter="showDocsInUse();" uib-tooltip="{{getString('DOCUMENTS_IN_USE')}}" uib-tooltip-placement="{{isRTL ? 'left' : 'right'}}" uib-tooltip-append-to-body="true" uib-tooltip-animation="false" tabindex="0">
                    <svg class="waicon24 trayIcon" wa-icon="check-out-by-me"></svg>
                </div>

                <div class="hiddenFolderTogglePaneIcon" ng-class="{ selected: starredItemsMode }" ng-click="showStarredItems();" ng-enter="showStarredItems();" uib-tooltip="{{getString('STARRED_ITEMS')}}" uib-tooltip-placement="{{isRTL ? 'left' : 'right'}}" uib-tooltip-append-to-body="true" uib-tooltip-animation="false" tabindex="0">
                    <svg class="waicon24 trayIcon" wa-icon="starred-dark"></svg>
                </div>

                <div class="hiddenFolderTogglePaneIcon" ng-if="::hasFileShare()" ng-class="{ selected: sharedItemsMode }" ng-click="showSharedItems();" ng-enter="showSharedItems();" uib-tooltip="{{getString('SHARED_ITEMS')}}" uib-tooltip-placement="{{isRTL ? 'left' : 'right'}}" uib-tooltip-append-to-body="true" uib-tooltip-animation="false" tabindex="0">
                    <svg class="waicon24 trayIcon" wa-icon="share-quick-access"></svg>
                </div>

                <div class="hiddenFolderTogglePaneIcon" ng-if="hasRecentItems()" ng-class="{ selected: recentItemsMode }" ng-click="showRecentItems();" ng-enter="showRecentItems();" uib-tooltip="{{getString('CMD_RECENT_DOCUMENTS')}}" uib-tooltip-placement="{{isRTL ? 'left' : 'right'}}" uib-tooltip-append-to-body="true" uib-tooltip-animation="false" tabindex="0">
                    <svg class="waicon24 trayIcon" wa-icon="recent"></svg>
                </div>

                <div class="hiddenFolderTogglePaneIcon" ng-if="loginInfo.HasRM && loginInfo.ManageRM" ng-class="{ selected: recordsMode }" ng-click="showRecordsView();" ng-enter="showRecordsView();" uib-tooltip="{{getString('RECORDS_MANAGEMENT')}}" uib-tooltip-placement="{{isRTL ? 'left' : 'right'}}" uib-tooltip-append-to-body="true" uib-tooltip-animation="false" tabindex="0">
                    <svg class="waicon24 trayIcon" wa-icon="rm"></svg>
                </div>

                <div class="hiddenFolderTogglePaneIcon" ng-if="loginInfo.Search && currentSearchResultsHandle && !isRecycleBinSearch" ng-class="{ selected: searchMode }" ng-enter="showCurrentResults();" ng-click="showCurrentResults();" uib-tooltip="{{getString('SEARCH_RESULTS')}}" uib-tooltip-placement="{{isRTL ? 'left' : 'right'}}" uib-tooltip-append-to-body="true" uib-tooltip-animation="false" tabindex="0">
                    <svg class="waicon24 trayIcon" wa-icon="search"></svg>
                </div>

                <div class="hiddenFolderTogglePaneIcon" ng-class="{ selected: folderMode }" ng-click="switchToLastFolder();" ng-enter="switchToLastFolder();" uib-tooltip="{{getString('FOLDERS')}}" uib-tooltip-placement="{{isRTL ? 'left' : 'right'}}" uib-tooltip-append-to-body="true" uib-tooltip-animation="false" tabindex="0">
                    <svg class="waicon24 trayIcon" wa-icon="go-to-folder"></svg>
                </div>

                <div class="hiddenFolderTogglePaneIcon" ng-if="loginInfo.HasRecyclebin || loginInfo.HasRecyclebinItems" ng-class="{ selected: recycleBinMode }" ng-click="showRecycleBin();" ng-enter="showRecycleBin();" uib-tooltip="{{getString('RECYCLE_BIN')}}" uib-tooltip-placement="{{isRTL ? 'left' : 'right'}}" uib-tooltip-append-to-body="true" uib-tooltip-animation="false" tabindex="0">
                    <svg class="waicon24 trayIcon" wa-icon="delete"></svg>
                </div>
            </div>

            <div class="entryBrowserRightPane waCol">
                <div class="SplitterVertical" id="LeftSplitter">
                    <div class="LeftSpitterInner" ng-dblclick="setFolderPaneToDefaultWidth()"></div>
                </div>
                <div class="entryBrowserRightPaneContent">
                    <div class="entryBrowserToolbar btn-no-shadow-container" ng-class="{'recordsToolbar' : recordsMode}"><%--ng-style="!desktopView && selectedCount > 0 && {'background-color' : '#177D93'}"--%>
                                <div class="entryBrowserLeftToolbar">
                                    <div role="button" ng-if="desktopView && (currentView == 'search')" ng-click="backToFolders()" class="backFromSearchButton" ng-enter="backToFolders()" tabindex="0" lf-localize-aria-label="CMD_GO_TO_ENTRY_BROWSER">
                                        <svg class="waicon24 backArrow" wa-icon="arrow-left"></svg>
                                        <span ng-if="!recycleBinMode" style="vertical-align: middle;font-weight: 600;  font-size: 14px;"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("FOLDERS")) %></span>
                                        <span ng-if="recycleBinMode" style="vertical-align: middle;font-weight: 600;  font-size: 14px;"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("RECYCLE_BIN")) %></span>
                                    </div>
                                    <div class="entryBrowserBreadcrumbDiv" ng-class="{respSearchBreadcrumb : (currentView == 'search') || (!desktopView && searchMode), recordsViewBreadcrumb : recordsMode, sharesBreadcrumb : sharedItemsMode}">
                                        <div entry-list-bread-crumb ng-show="breadcrumbMode=='breadcrumb'" recent-restores="recentRestores" selected-tab="currentView"></div>
                                        <div entry-list-bread-crumb-edit-mode ng-show="breadcrumbMode=='edit'"></div>
                                    </div>
                                    <span ng-show="searchMode && showFullResultsButton && !desktopSmall" class="showFullSearchResultsSpan">
                                        <button class="btn btn-primary" ng-click="showFullSearchResults();"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("SHOW_FULL_RESULTS")) %></button>
                                    </span>
                                    <div class="recordsViewSelectDiv" ng-class="{'recordsViewPreSearch': !ranRecordSearch}">
                                        <select ng-if="recordsMode && breadcrumbMode=='breadcrumb'" ng-model="recordsViewModel.subView" ng-options="subView as subView.label for subView in recordsSubViews"
                                            class="recordsViewSelect" ng-class="{'recordsViewPreSearch': !ranRecordSearch}" ng-change="changeRecordsSubView(true)"></select>
                                        <span ng-show="recordsMode && breadcrumbMode=='breadcrumb' && ranRecordSearch && desktopView" class="folderStringCount">{{selectionString}}</span>
                                        <button ng-if="recordsMode && breadcrumbMode=='breadcrumb' && !ranRecordSearch" class="btn btn-primary" ng-click="runRecordSearch();"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("RUN_SEARCH")) %></button>
                                        <button ng-if="recordsMode && breadcrumbMode=='breadcrumb' && ranRecordSearch && desktopView" class="btn btn-default refreshButton" ng-click="refresh()">
                                            <svg class="waicon18" wa-icon="refresh" style="fill:#646464"></svg>
                                            <Lf:Localizer runat="server" Key="REFRESH" />
                                        </button>
                                    </div>
                                    <div ng-if="breadcrumbMode == 'breadcrumb' && sharedItemsMode" class="shareFilterDiv">
                                        <select ng-model="shareViewModel.shareFilterOption" ng-options="option as option.name for option in shareFilterOptions" ng-change="changeShareFilter()"></select>
                                        <span class="folderStringCount">{{selectionString}}</span>
                                    </div>
                                        </div>
                                <div ng-if="desktopEmbed" class="entryBrowserMiddleToolbar">
                                    <span class="dropdown" ng-if="showRepositoryPicker()" style="padding-left: 16px;">
                                        <a class="dropdown-toggle" role="button" id="browseEmbedRepositoriesDropdownMenu" data-toggle="dropdown" href="javascript:void(0)">
                                            <span uib-tooltip="<%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("REPOSITORIES")) %>" uib-tooltip-placement="bottom" uib-tooltip-append-to-body="true">
                                                <svg class="waicon22" wa-icon="repositories" style="fill:#646464;"></svg>
                                            </span>
                                        </a>
                                        <ul browse-repository-picker> </ul>
                                    </span>
                                </div>
                                <div class="entryBrowserRightToolbar">
                                    <div class="commandButtonsDiv">
                                        <div ng-if="recordsMode && ranRecordSearch && !desktopView" class="respRefresh recordsViewRefreshOuterDiv">
                                            <div style="display: inline-block">
                                                <button class="btn tbButton dropdown-toggle iconography-primary reloadButton" lf-localize-aria-label="REFRESH" ng-click="refresh()" role="presentation" uib-tooltip="<%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("REFRESH")) %>" uib-tooltip-placement="bottom" uib-tooltip-animation="false">
                                                        <svg class="waicon18" wa-icon="refresh"></svg>
                                                </button>
                                            </div>
                                        </div>
                                        <div class="includeRecordsDiv" ng-show="recordsMode && ranRecordSearch && !selectedEntriesCount && (recordsViewModel.subView.query == 'cutoff' || recordsViewModel.subView.query == 'disposition')">
                                            <span style="display: inline-block; vertical-align: middle; position: relative; top: 4px;">
                                                <input type="checkbox" id="IncludeRecordsCheckbox" ng-model="recordsViewModel.includeRecords" ng-change="changeRecordsSubView()" style="margin-right: 6px"/>
                                                <label class="block" style="font-size: 14px; position: relative; bottom: 3px;" for="IncludeRecordsCheckbox">
                                                    <span ng-if="desktopView"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("INCLUDE_RECORDS")) %></span>
                                                    <span ng-if="!desktopView"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("RECORDS")) %></span>
                                                </label>
                                            </span>
                                        </div>
                                        <span ng-if="!desktopView && searchMode" class="btn btn-primary" tabindex="0" ng-click="respEditSearch()"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("EDIT_SEARCH")) %></span>
                                        <button ng-if="recordsMode && ranRecordSearch && desktopView" class="btn tbButton metaButton btn-meta refreshButton iconography-primary" lf-localize-aria-label="REFRESH" ng-click="refresh()" role="presentation" uib-tooltip="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("REFRESH") %>" uib-tooltip-placement="bottom" uib-tooltip-animation="false">
                                            <svg class="waicon18" wa-icon="refresh" style="fill:#646464"></svg>
                                        </button>
                                        <button ng-if="!recycleBinMode && desktopSmall " class="btn tbButton metaButton btn-meta" ng-class="{hoverPane: responsiveShowMetadata}" ng-click="toggleResponsiveMetadataPane()" role="presentation">
                                            <svg class="waicon18" wa-icon="details" style="fill:#646464"></svg>
                                        </button>
                                        <button id="ocrNavbarButton" ng-if="desktopView && !recycleBinMode" class="btn tbButton metaButton btn-meta iconography-primary" type="button" role="presentation" onclick="window.waOcrButton.runOCR(); return false;" uib-tooltip="Run OCR" uib-tooltip-placement="bottom" uib-tooltip-animation="false">
                                            <span style="font-size: 12px; font-weight: 600; color:#646464;">OCR</span>
                                        </button>
                                        <div browse-business-process-dropdown ng-if="!recycleBinMode && desktopView && showBPButton"></div>
                                        <div browse-toolbar ng-if="desktopView && (!recordsMode || ranRecordSearch)" class="browseToolbar"></div>
                                    </div>
                                    <div style="clear: both;"></div>
                                </div>
                            </div>

                    <div multi-column-sort-bar class="browse-bar"></div>
                    <div listing-filter-bar class="browse-bar"></div>
                    
                    <div id="listingContents" class="entryListingContentsPane pane-border-top pane-border-bottom">
                        
                        <div class="entryListingGridPaneColumn waCol" role="main">

                            <div class="entryListingCenter waRow waCol">
                                <div id="entryListingFileDropzone" class="entryListingFileDropzone">
                                    <div id="entryListingFileDropzoneInner" class="entryListingFileDropzoneInner">
                                    </div>
                                </div>
                                <div class="entryListingGridPane" ng-click="listingFocus()" ng-class="{ hasContextHits: hasContextHits, showContextHits: showContextHits() }" ng-controller="FolderListingController">                                
                                    <div class="SplitterVertical MetadataSplitter">
                                        <div id="RightSplitter" ng-mousedown="metadataResizeStart()" ng-dblclick="setMetadataPaneToDefaultWidth()"></div>
                                    </div>
                                    <div ng-if="thumbnailView()" file-dropzone outlook-dropzone entry-id="currentFolder" dropzone-overlay-id="entryListingFileDropzone" > 
                                        <div class="gridViewToolbar"></div>
                                        <folder-listing-thumbnail-view lf-context-menu="getContextMenuItems()" class="entryListingGridStyle entryListingThumbnailView"
                                            empty-listing-message="getEmptyStateMessage()" empty-listing-message-extra="extraMessageText"></folder-listing-thumbnail-view>
                                        <div ng-show="showEntryListingLoadingSpinner()" class="entryListLoadingDiv">
                                            <span class="entryListLoadingSpinner">
                                                <i class="icon-spinner icon-spin"></i>
                                            </span>
                                        </div>
                                    </div>
                                    <div ng-hide="thumbnailView()" class="entryListingGridStyle" id="EntryListingGridDivInner" ng-class="{'listBlur' : !listFocus, 'entryListingGridCompactStyle' : compactListView(), 'entryListingGridCompactRegularStyle' : compactRegularListView(), 'entryListingGridUltraCompactStyle' : ultraCompactListView()}" ng-keydown="entryListingKeyDown($event)" ng-keypress="entryListingKeyPress($event)" file-dropzone outlook-dropzone entry-id="currentFolder" dropzone-overlay-id="entryListingFileDropzone" tabindex="-1">
                                        <div style="width:100%; height: 100%;" ui-grid="gridOptions" ui-grid-resize-columns ui-grid-move-columns ui-grid-selection ui-grid-auto-resize ui-grid-late-load></div>
                                    </div>
                                    <div class="contextHitGridPane" id="contextHitGridPane" ng-hide="!searchInitialized || (desktopView && !hasContextHits) || (!desktopView && (!hitsLoaded || !showRespContextHits))" tabindex="-1">
                                        <div style="position: relative; width: 100%; height: 100%">
                                            <div class="contextHitTitle" style="text-align:center">
                                                <span class="contextHitsHeader"><Lf:Localizer ID="Localizer1" runat="server" Key="CONTEXT_HITS_TITLE" />&nbsp;<span class="contextHitTotal" ng-show="contextHitOptions.getRowCount() > 1">({{contextHitOptions.getRowCount()}})</span></span>
                                                <span ng-if="!desktopView" style="font-weight:600"><svg style="margin: 0 5px 0 0" class="waicon22" wa-dynamic-icon="respHitsImageClass"></svg>{{respHitsName}}</span>
                                                <i class="icon-expand-16" ng-if="desktopView"  ng-click="showContextHits(true);" ng-show="!showContextHits();"></i>
                                                <i class="icon-collapse-16" ng-if="desktopView"  ng-click="showContextHits(false);" ng-show="showContextHits();"></i>
                                            </div>
                                            <div class="contextHitGridOuterStyle">
                                                <div fix-ng-grid>
                                                    <div context-hit-grid context-hit-params="contextHitParams" options="contextHitOptions" class="contextHitGridStyle" delay="100" auto-adjust="true"></div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div id="listingOptionsDiv" class="listingOptionsContainer hideLineNumber btn-group" ng-if="(desktopView || allowRespChooseColumns())">
                                <div class="listingOptionsItem" ng-show="showColumnPicker() && !sharedItemsMode">
                                    <button class="btn iconography-primary" ng-click="toggleContextMenu()" data-toggle="dropdown"  lf-bind-title-once="CHANGE_COLUMN_DISPLAY"  uib-tooltip-placement="left" uib-tooltip="{{::getString('CHANGE_COLUMN_DISPLAY')}}" uib-tooltip-animation="false" uib-tooltip-append-to-body="true"><svg class="waicon24" wa-icon="columns"></svg></button>
                                    <span context-menu items="columnMenuItems" position="style" invoke="columnMenuClick(item);"></span>
                                </div>
                                <div class="listingOptionsItem">
                                    <view-selector-menu></view-selector-menu>
                                </div>
                                <div ng-class="{'listingOptionsItem' : !(showMetadataPane || recycleBinMode || desktopSmall)}">
                                    <button ng-if="desktopView" ng-hide="showMetadataPane || recycleBinMode || desktopSmall" class="btn iconography-primary" ng-click="toggleMetadataPane($event);" ng-keydown="toggleMetadataPaneKeypress($event)" tabindex="0" uib-tooltip-placement="left" uib-tooltip="{{::getString('DETAILS')}}" uib-tooltip-animation="false" uib-tooltip-append-to-body="true">
                                    <div class="hiddenMetadataTogglePaneIcon">
                                        <svg class="waicon18 headerIcon noBack metadataPaneToggleIcon" wa-icon="caret-left-panel" ng-if="!isRTL"></svg>   
                                        <svg class="waicon18 headerIcon noBack metadataPaneToggleIcon" wa-icon="caret-right-panel" ng-if="isRTL"></svg>   
                                    </div>
                                    </button>
                                </div>
                            </div>

                            <div class="entryListingFooter waRow background-primary pane-border-top" ng-if="desktopView;">
                                <span class="entryListingSelectionSpan">{{selectionString}}</span>
                            </div>
                        </div>
                            
                        <div class="metadataPaneColumn background-primary" role="complementary" id="metadataPane" lf-localize-aria-label="METADATA_PANE" tabindex="0" ng-if="desktopView || responsiveShowMetadata" 
                            ng-hide="(desktopSmall && !responsiveShowMetadata) || recycleBinMode" ng-focus="blurTagSuggestions()" ng-click="listingBlur()">
                            <div ng-if="!sharedItemsMode" browse-metadata-pane-simplified class="metadataPane simplifiedMetadata" 
                                ann-type-order='<%= WebAccessServices.HttpHandlers.AnnotationsService.AnnTypeOrderDictJson %>'
                                dsax-current-version="<%= DigSigVersion %>"></div>
                            <div ng-if="sharedItemsMode" browse-file-share-pane class="metadataPane simplifiedMetadata"></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div id="dropIcon" class="dragElement EntryDragDiv" style="z-index: 1200;"><span class="NotDroppable"></span></div>
        <div id="dragImage" class="dragElement EntryDragDiv"></div>
        <canvas id="dragCanvas" class="dragElement" height="40" width="200" style="background-color: #fff; border: 1px dashed #ccc; opacity: 0.8;"></canvas>
    </div>
    <iframe id="exportIFrame" src="javascript:false" style="height: 1px; width: 1px; visibility: hidden; position: absolute;"></iframe>
    <iframe id="renewSessionIframe" src="javascript:false" style="height: 1px; width: 1px; visibility: hidden; position: absolute;"></iframe>
    <div id="webtoolsNotification"></div>
</body>
    <% if (ReleaseMode == "false") { %>
    <%-- jquery/angular are inclued in PreReqs.js for release builds (See RunPostBuildRelease.vbs)--%>
    <Lf:Script runat="server" type="text/javascript" src="assets/bootstrap/js/jquery.debug.js"></Lf:Script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/angularjs/angular-1.8.2.js"></Lf:Script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/angularjs/angular-sanitize.js"></Lf:Script>
    <% } %>
    
    <Lf:ScriptIncluder id="ScriptIncluder" runat="server" CompFile="PreReqs" />

    <% if (ReleaseMode == "false") { %>
    <%-- These scripts are included in PreReqs.js for release builds (See RunPostBuildRelease.vbs)--%>
    <Lf:Script runat="server" type="text/javascript" src="js-src/hammerjs/hammer.js"></Lf:Script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/angular-hammer/angular-hammer.js"></Lf:Script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/angularjs/angular-resource.js"></Lf:Script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/angularjs/angular-cookies/cookies.js"></Lf:Script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/angularjs/angular-cookies/cookieStore.js"></Lf:Script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/angularjs/angular-cookies/cookieWriter.js"></Lf:Script>
    <%--<script type="text/javascript" src="js-src/angular-touch/angular-touch.js"></script>--%>
    <% } %>
    
    <script>WSDefs = []; relPathToWS = ".";</script>
    <script><!-- #include FILE="js-src/CustomActionsProxy/Laserfiche.WebAccess.CustomActionsWebService.proxy.js" --></script>
    <Lf:Script runat="server" type="text/javascript" useCdn="true" src="js-src/proxy/all.laserfiche.webaccess.proxy.js"></Lf:Script>

    <script type="text/javascript">
        if (!window.waWindow)
            window.waWindow = window;
    </script>

    <script type="text/javascript" src="<%=JavaScriptStringsUrl%>"></script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/modernTemplateRenderer/renderer.umd.js"></Lf:Script>
    <Lf:ScriptIncluder id="ScriptIncluderBrowse" runat="server" CompFile="Browse" />
    <Lf:Script runat="server" type="text/javascript" src="assets/custom/ocr-navbar.js"></Lf:Script>

    <% if (ReleaseMode == "false") { %>
    <!-- In debug builds, include all dialog code to make it possible to set breakpoints -->
    <Lf:ScriptIncluder id="ScriptIncluderDialogs" runat="server" ScriptDirectory="Dialogs" />
    <% } %>

    <% if (!String.IsNullOrEmpty(DatePickerLanguage)) { %> 
        <Lf:Script ID="JQueryCalendarJS" runat="server" type="text/javascript" useCdn="true"></Lf:Script>
        <Lf:Script ID="JQueryCalendarPickerJS" runat="server" type="text/javascript" useCdn="true"></Lf:Script>
    <% } %>

    <script type="text/javascript">

        var app = angular.module('app',
            ['browseApp', 'localization', 'scroll', 'dialogs', 'ngGrid', 'util', 'userSettingsApp', 'contextApp', 'metadataApp', 'metadataDirectiveApp',
            'storageApp', 'clipboardApp', 'messageApp', 'security', 'toolbarApp', 'folderTreeApp' , 'lfsearchui', 'actionApp',
            'bpApp', 'implicitCICOApp', 'thumbnailViewerApp', 'encryptionApp', 'dynamicFieldsCacheApp', 'localStorageCacheApp', 'listFieldsCacheApp', 'iconApp', 
            'importApp', 'userDropdownApp', 'localeApp', 'zoomApp', <%-- zoomApp is needed because ActionService needs it (for the doc viewer). Angular dependencies can't be done dynamically. --%>
                'openDocumentApp', 'mediaApp', 'layoutApp', 'customApp', 'webAccessApiApp', 'urlApp', 'keepaliveApp', 'filtersApp', 'textApp', 'edocViewerApp', 'mapViewerApp', 'scanningServiceApp', 'wcagApp'
            ]).config(['SecurityServiceProvider', function(SecurityServiceProvider) {
                SecurityServiceProvider.setMode(<%= ReleaseMode %>);
            }]).config(['LocalMessageServiceProvider', function(LocalMessageServiceProvider) {
                LocalMessageServiceProvider.setGuid('<%= System.Guid.NewGuid() %>');
            }]).config(['modalDialogServiceProvider', function(modalDialogServiceProvider) {
                modalDialogServiceProvider.initialize("<%= RepositoryName %>", <%= ReleaseMode %>);
            }]).config(['localUserSettingsServiceProvider', function(localUserSettingsServiceProvider) {
                localUserSettingsServiceProvider.initialize(<%= SettingsJson %>, <%= ReleaseMode %>);
            }]).config(['officePluginServiceProvider', function(officePluginServiceProvider) {
                officePluginServiceProvider.setAvailableVersion("<%= AvailableOfficePluginVersion %>");
            }]).config(['mediaStreamingInfoServiceProvider', function(mediaStreamingInfoServiceProvider) {
                mediaStreamingInfoServiceProvider.initialize('<%= BaseUrl  %>', <%= Laserfiche.WebAccess.Common.Media.MediaHelper.GetSupportMediaMapJson() %>);
            }]).config(['versionPathServiceProvider', function(versionPathServiceProvider){
                versionPathServiceProvider.setVersionAndCDN('<%= JavaScriptVersion %>', '<%= CDNPath %>');
            }]).filter('noHTML', function () {
                return function(text) {
                    return text && text
                        .replace(/&/g, '&amp;')
                        .replace(/>/g, '&gt;')
                        .replace(/</g, '&lt;');
                }
            }).config(['actionServiceProvider', function(actionServiceProvider) {
                actionServiceProvider.loadCustomActions(<%= CustomActionsJson %>);
            }]).config(['customActionServiceProvider', function(customActionService) {
                customActionService.loadCustomTools(<%= Laserfiche.WebAccess.Common.WACustomActions.GetCustomToolsetsJson(RepositoryName) %>);
            }]).config(['customTabServiceProvider', function(customTabServiceProvider) {
                customTabServiceProvider.loadCustomTabs(<%= CustomTabsJson %>);
            }]).config(['userTabServiceProvider', function(userTabServiceProvider) {
                userTabServiceProvider.loadUserTabs(<%= UserTabsJson %>);
            }]).config(['toolbarServiceProvider', function(toolbarServiceProvider) {
                toolbarServiceProvider.loadTools(<%= FolderBrowserToolsetJson %>);
            }]).config(['localizationServiceProvider', function(localizationServiceProvider) {
                localizationServiceProvider.initialize("<%= CultureName %>", "<%= UICultureName %>");
            }]).config(['$httpProvider', function ($httpProvider) {
                $httpProvider.useApplyAsync(true);
            }]).config(['metisTypeServiceProvider', function(metisTypeServiceProvider) {
                <% if (Laserfiche.WebAccess.Common.WAConfigHelper.IsMetisSupported) { %>
                metisTypeServiceProvider.initialize(true, <%= Laserfiche.WebAccess.Common.Util.MetisUtil.SupportedExtensions() %>, <%= Laserfiche.WebAccess.Common.Util.MetisUtil.GetMaxPageCount() %>);
                <% } else { %>
                metisTypeServiceProvider.initialize(false, <%= Laserfiche.WebAccess.Common.Util.MetisUtil.SupportedExtensions() %>, <%= Laserfiche.WebAccess.Common.Util.MetisUtil.GetMaxPageCount() %>);
                <% } %>
            }]).config(['$locationProvider', function ($locationProvider) {
                $locationProvider.hashPrefix('');
            }]).config(['uploadFilterServiceProvider', function (uploadFilterServiceProvider) {
                uploadFilterServiceProvider.initialize(<%= EnforceBriefcaseUploadLimit ? "true" : "false" %>, <%= BriefcaseUploadLimit %>);
            }]);

        <% if (Laserfiche.WebAccess.Common.Wopi.WopiHelper.IsEnabled()) { %>
            (function() {
                // try to use LF WOPI server first
                var lfWopiServerBaseUrl = "<%= Laserfiche.WebAccess.Common.LfWopi.LfWopiHelper.GetLfWopiServerBaseUrl() %>";
                var lfWopiInfos = <%= Laserfiche.WebAccess.Common.LfWopi.LfWopiHelper.GetWopiInfosJson() %>;

                if (lfWopiServerBaseUrl && lfWopiInfos && !angular.equals(lfWopiInfos, {})) {
                    app.config(['lfWopiOfficeServiceProvider', function(lfWopiOfficeServiceProvider) {
                        lfWopiOfficeServiceProvider.initialize("<%= Laserfiche.WebAccess.Common.LfWopi.LfWopiHelper.GetLfWopiServerBaseUrl() %>", <%= Laserfiche.WebAccess.Common.LfWopi.LfWopiHelper.GetWopiInfosJson() %>);
                    }]);
                }
                else {
                    app.config(['officeOnlineServiceProvider', function(officeOnlineServiceProvider) {
                        officeOnlineServiceProvider.initialize("<%= Laserfiche.WebAccess.Common.Wopi.WopiHelper.GetWopiClientBaseUrl() %>", <%= Laserfiche.WebAccess.Common.Wopi.WopiHelper.GetWopiInfosJson() %>);
                    }]);
                }
            })();
        <% } %>

        <% if (!EnableAngularDebugging()) { %>
        app.config(['$compileProvider', function ($compileProvider) {
            $compileProvider.debugInfoEnabled(false);
        }]);
        <% } %>

            if (!window.waWindow)
                window.waWindow = window;

            (function () {
                var l = waWindow.location;
                var parts = (l.protocol + "//" + l.host + l.pathname).split('/');
                parts.splice(parts.length - 1, 1);
                waWindow.waBaseDir = parts.join('/');
            })();

            waWindow.rootUrl = waWindow.waBaseDir + "/";

    </script>
    
    <script type="text/javascript">
        waWindow.context = <%= ContextJson %>;
        $(function () {
            $(document.body).prepend($('<div style="display: none">').load('<%= GetStaticResourceUrl("/assets/images/svg_icons/waicon_all.svg") %>'));
        });
    </script>

    <script>
        $(window).on('load', function () {
            var targetWindow = window.opener;
            if (targetWindow && window.name == "ACS Login") {
                // Opened in a popup for login, need to close this window after sending the message
                targetWindow.postMessage({ type: "ACSLogin", succeed: "true", loginInfos: <%= LoginInfosJson %> }, "*");
                window.close();
            }
        });
        document.addEventListener('wa.update-ignore-list', (e) => {
            globalThis.lfIgnoreFieldList = e.detail?.ignoreList ?? [];
            globalThis.lfDiscardFieldList = e.detail?.discardList ?? [];
        });
    </script>
</html>