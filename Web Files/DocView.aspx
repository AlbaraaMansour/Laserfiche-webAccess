<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="DocView.aspx.cs" Inherits="Laserfiche.WebAccess.DocView" %>

<%@ Register TagPrefix="Laserfiche" TagName="BizProcControl" Src="~/Controls91/BizProcControl.ascx" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon" %>

<!DOCTYPE html>

<html ng-app="app" lang="<%= UICultureName %>">
<head runat="server" ng-controller="responsiveDocViewerController">
    <lf:cssincluder id="CssIncluder" runat="server" compfile="DocView" />
    <lf:cssincluder id="CssIncluder2" runat="server" compfile="DocView2" />
    <lf:localizedcssincluder id="CssIncluder3" runat="server" csspath="assets/localizedCss/docview_{0}.css" />
    <link rel="stylesheet" ng-if="!desktopView" ng-href="<%= GetStaticResourceUrl("/assets/docview_responsive.css") %>" />
    <meta http-equiv="X-UA-Compatible" content="IE=11" />
    <meta name="viewport" ng-if="!desktopView" content="width=device-width, initial-scale=1,  maximum-scale=1, user-scalable=no">

    <%-- SCR 142622 --%>
    <meta name="apple-itunes-app" content="app-id=440318265, app-argument={{mobileUrl}}">

    <lf:fontcss id="FontCss" runat="server" />
    <lf:cursorcss id="CursorCss" runat="server" viewmode="DocView" />

    <style type="text/css">
        [ng\:cloak], [ng-cloak], .ng-cloak {
            display: none;
        }

        [class*=" icon-"], [class^="icon-"] {
            background-image: url('<%= GetStaticResourceUrl("/assets/images/newdoc_sprite.png") %>');
        }
    </style>

    <link rel="SHORTCUT ICON" href="<%= "./favicon.ico" + RepositoryParam %>" />
    <% if (!CloudMode) { %>
    <link rel="stylesheet" href="assets/custom/doc-view-custom.css" />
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


<body class="ng-cloak <%= BrowserType %> <%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>" dir="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>" style="overflow: hidden;">
    <div mobile-detection-banner type="dv">
    </div>
    <div id="mainContainer" ng-controller="DocViewerMainController" ng-app="docViewerApp" ng-class="getDocViewerClasses()" role="application">
        <div class="ng-cloak" ng-if="!officeEdgeToEdge()">
            <div class="navbar navbar-inverse navbar-fixed-top actionBar has-bottom-stripe" ng-if="desktopView">
                <div>
                    <div class="container mainMenu btn-no-shadow-container" ng-app="toolbarApp" ng-controller="DocViewerMenuController">
                        <div class="responsiveNameItem" ng-show="desktopView && desktopSmall" ng-style="hasNativeView && !showStreamingMediaViewer && { 'text-align': 'center' }">
                            <!-- document name banner -->
                                <span lf-overflow-tooltip="{{documentDisplayName}}" overflow-tooltip-placement="bottom">{{documentDisplayName}}</span>
                                <span id="versionNumber" ng-if="versionNum > 0" style="margin-left:10px;"></span>
                        </div>
                        <ul class="nav navbar-nav" id="LFlogo">
                            <li ng-repeat="cmd in goToFolder track by $index" role="presentation" ng-if="!cmd || (cmd && cmd.isAllowed())">
                                <!--ng-class="{divider: !cmd, disabled: cmd && !cmd.isEnabled()}"-->
                                <a ng-if="cmd" class="GoToDoc" role="menuitem" ng-disabled="!cmd.isEnabled()" ng-style="cmd && !cmd.isEnabled() && {'cursor': 'not-allowed', 'text-decoration': 'none'}" href="javascript:void(0);" tabindex="{{cmd && cmd.isEnabled() ? '0' : '-1'}}" ng-click="cmd.invoke();">
                                    <div ng-if="!isRTL">
                                        <svg style="margin-right: 10px;" class="waicon24" ng-hide="desktopMedium" wa-icon="back-arrow"></svg><span ng-hide="desktopMedium" lf-bind-once="cmd.Text"></span>
                                        <svg class="waicon24" ng-show="desktopMedium" wa-icon="back-arrow" uib-tooltip="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("GO_TO_DOCUMENTS") %>" uib-tooltip-placement="right" uib-tooltip-animation="false" uib-tooltip-append-to-body="true"></svg>
                                    </div>
                                    <div ng-if="isRTL">
                                        <svg style="margin-left: 10px;" class="waicon24" ng-hide="desktopMedium" wa-icon="forward-arrow"></svg><span ng-hide="desktopMedium" lf-bind-once="cmd.Text"></span>
                                        <svg class="waicon24" ng-show="desktopMedium" wa-icon="forward-arrow" uib-tooltip="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("GO_TO_DOCUMENTS") %>" uib-tooltip-placement="left" uib-tooltip-animation="false" uib-tooltip-append-to-body="true"></svg>
                                    </div>
                                </a>
                            </li>
                        </ul>
                        <div id="inDocSearchBox" class="inDocSearchBox" ng-class="{hideSearch: isSearchHidden, focusSearch: inputSearchFocus && !showFullScreen, searchRunning: searchRunning, noSearchResults: !searchRunning && showSearchResults && searchResults.length == 0}"
                            ng-style="!showFullScreen && ((desktopMedium && !desktopSmall && searchRunning && !showFullScreen && {width: 'calc(50% - 30px)'}) 
                            || (!desktopMedium && searchRunning && {width: 'calc(35% - 30px)'}) 
                            || (desktopMedium && !desktopSmall && !searchRunning && (showSearchResults && searchResults.length == 0) && {width: 'calc(50% - 80px)'}) 
                            || (!desktopMedium && !searchRunning && (showSearchResults && searchResults.length == 0) && {width: 'calc(35% - 80px)'}) 
                            || (desktopMedium && !desktopSmall && !((searchQuery || initialSearchHandle) && showSearchResults) && {width: '50%'}) 
                            || (desktopMedium && !desktopSmall && ((searchQuery || initialSearchHandle) && showSearchResults) && {width: 'calc(50% - 170px)'})
                            || (!desktopMedium && ((searchQuery || initialSearchHandle) && showSearchResults) && {'width' : 'calc(35% - 170px)'}))">
                            <div ng-hide="showEdocViewer && (isOffice() || isMetis())">
                                <form ng-submit="launchSearch($event);" ng-controller="SearchFormController" ng-app="docViewerApp" autocomplete="on" target="remember" action="about:blank" method="post">
                                    <div class="searchInputDiv" style="position: relative; z-index: 100" ng-style="(showFullScreen && searchRunning && {'width':'90%'}) || (showFullScreen && showSearchResults && searchResults.length == 0 && {'width':'75%'}) ">
                                        <input type="text" ng-model="searchQuery" placeholder="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("SEARCH_IN_DOCUMENT")%>"
                                            id="docSearchInput" autocomplete="on" ng-focus="onFocus()" ng-blur="onBlur()" ng-keydown="searchInputHandleKeydown($event)" tabindex="0" />
                                        <div ng-show="searchQuery || (initialSearchHandle && showSearchResults)" tabindex="0" class="input-icon-button btn-icon_clear_text" style="cursor: pointer;" ng-enter="clearSearchQuery();showSearchResults = false;" ng-click="clearSearchQuery();showSearchResults = false;">
                                            <svg class="waicon16" wa-icon="clear-text"></svg>
                                        </div>
                                        <button ng-click="launchSearch(searchQuery);" class="btn btn-success search-button" ng-click="launchSearch($event);" lf-localize-title="SEARCH" tabindex="0">
                                            <svg class="waicon16" wa-icon="search" role="search"></svg>
                                        </button>
                                    </div>
                                </form>
                                <iframe name="remember" src="about:blank" style="display: none;"></iframe>
                                <a class="btn btn-link" ng-if="showFullScreen" style="box-shadow: none; z-index: 101; position: absolute; top: 55px;" ng-click="hideSearch()" ng-enter="hideSearch()" id="closeSearchButton" ng-keydown="closeSearchHandleKeydown($event)" tabindex="0">Close</a>
                                <!-- Search results dropdown -->
                                <div ng-cloak id="searchResultsDiv" class="searchResultsDiv" tabindex="0" style="position: absolute; outline: none; background-color: transparent;" ng-show="searchQuery || (initialSearchHandle && showSearchResults)"
                                    ng-class="{ showSearchResults: showSearchResults, collapsedSearchResults: (!showSearchResults || !showHitPreviews) && (!searchRunning && !(showSearchResults && searchResults.length == 0)), focusSearch: inputSearchFocus && !showFullScreen && !searchRunning}"
                                    ng-style="getResultsStyle()">
                                    <div class="searchStatus" ng-style="(searchRunning && {}) || (showSearchResults && !searchRunning && searchResults.length == 0 && !showFullScreen && {'padding-right': '16px'})"
                                        ng-show="searchRunning || (showSearchResults && searchResults.length == 0)">
                                        <div ng-show="searchRunning">
                                            <i ng-if="showFullScreen" class="icon-spinner-small icon-spin"></i>
                                            <i ng-if="!showFullScreen" class="icon-spinner-white-small icon-spin"></i>
                                        </div>
                                        <div ng-show="showSearchResults && !searchRunning && searchResults.length == 0" ng-style="showFullScreen && {'color':'#646464'}">
                                            <span style=""><%= Laserfiche.WebAccess.Resources.StringTable.GetString("NO_RESULTS") %></span>
                                        </div>
                                    </div>
                                    <div style="position: relative">
                                        <div class="showSearchResultsHeader" ng-show="showSearchResults && !searchRunning && searchResults.length > 0" ng-style="!showHitPreviews && {'padding-right':'0', 'padding-left':'0'}">
                                            <div class="btn searchResultsPrevious" tabindex="0" role="button" ng-click="previousSearchResult()" ng-enter="previousSearchResult()" ng-disabled="!canMoveToPreviousSearchResult()" uib-tooltip="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("PREVIOUS") %>" uib-tooltip-placement="bottom" uib-tooltip-append-to-body="true">
                                                <svg class="waicon22" wa-icon="next-up" style="fill: #6D6D6D; z-index: -1"></svg>
                                            </div>
                                            <div class="btn searchResultsNext" tabindex="0" role="button" ng-click="nextSearchResult()" ng-enter="nextSearchResult()" ng-disabled="!canMoveToNextSearchResult()" uib-tooltip="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("NEXT") %>" uib-tooltip-placement="bottom" uib-tooltip-append-to-body="true">
                                                <svg class="waicon22" wa-icon="next-down" style="fill: #6D6D6D; z-index: -1"></svg>
                                            </div>
                                            <span ng-show="!showHitPreviews" ng-click="setShowHitPreviews(true)" tabindex="0" ng-enter="setShowHitPreviews(true)" ng-keydown="expandHitsHandleKeydown($event)" uib-tooltip="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("CONTEXT_HITS_SHOW") %>" uib-tooltip-placement="bottom" uib-tooltip-animation="false" uib-tooltip-append-to-body="true">
                                                <div style="display: inline-block; font-size: 12px;">
                                                    {{contextHitOptions.getRowIndex()}} <%= Laserfiche.WebAccess.Resources.StringTable.GetString("OF_LOWERCASE") %> {{searchResults.length}}
                                                </div>
                                                <div class="showHideSearchPreview" ng-show="!showHitPreviews" style="padding-top: 3px">
                                                    <svg class="waicon22" wa-icon="double-down" style="fill: #6D6D6D"></svg>
                                                </div>
                                            </span>
                                            <span ng-show="showHitPreviews" ng-click="setShowHitPreviews(false)" tabindex="0" ng-enter="setShowHitPreviews(false)" uib-tooltip="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("CONTEXT_HITS_HIDE") %>" uib-tooltip-placement="bottom" uib-tooltip-animation="false" uib-tooltip-append-to-body="true">
                                                <div style="display: inline-block; font-size: 12px;">
                                                    {{contextHitOptions.getRowIndex()}} <%= Laserfiche.WebAccess.Resources.StringTable.GetString("OF_LOWERCASE") %> {{searchResults.length}}
                                                </div>
                                                <div class="showHideSearchPreview" ng-show="showHitPreviews" style="padding-top: 3px">
                                                    <svg class="waicon22" wa-icon="double-up" style="fill: #6D6D6D"></svg>
                                                </div>
                                            </span>
                                        </div>
                                        <div class="searchResultHitPreviews" style="left: 5px; position: absolute; top: 30px" id="SearchHitDiv" ng-class="{'no-border': !(showSearchResults && !searchRunning && searchResults.length > 0)}" ng-style="{ height: (showSearchResults && !searchRunning && searchResults.length > 0 && (getSearchResultGridHeight()) + 'px') || '0px', width: (showFullScreen && 'calc(100% - 5px)') || 'calc(100% - 10px)' }">
                                            <div fix-ng-grid>
                                                <div class="searchResultGridStyle" id="SearchHitDivInner" context-hit-grid context-hit-params="contextHitParams" options="contextHitOptions" initial-chunk-size="100000" auto-adjust="true"></div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!--
                            <div ng-show="showEdocViewer && supportOfficeSearch()" class="officeInDocSearchBox">
                                <Lf:Localizer runat="server" Key="OFFICE_SEARCH_DESCRIPTION" />
                            </div> -->
                        </div>
                        <div class="rightNavbar" ng-app="paneOptionApp" ng-controller="PaneOptionController" ng-if="desktopView">
                            <ul class="nav navbar-nav navigations" ng-class="{'desktop-small-view': desktopSmall }">
                                <li ng-repeat="cmd in navigationalItems track by $index" role="presentation" ng-class="{'divider': !cmd && showDivider }" ng-if="!cmd || (cmd && cmd.isAllowed())">
                                    <!--ng-class="{divider: !cmd, disabled: cmd && !cmd.isEnabled()}"-->
                                    <a ng-if="cmd" class="cmd-item" role="menuitem" ng-style="cmd && !cmd.isEnabled() && {'cursor': 'not-allowed', 'text-decoration': 'none','opacity':'0.35'}" href="javascript:void(0);" tabindex="{{cmd && cmd.isEnabled() ? '0' : '-1'}}" ng-click="cmd.invoke();">
                                        <span ng-hide="desktopMedium" lf-bind-once="cmd.Text"></span>
                                        <svg class="waicon18" ng-show="desktopMedium" wa-icon="{{cmd.iconClass}}" uib-tooltip="{{cmd.Text}}" uib-tooltip-placement="bottom" uib-tooltip-animation="false" uib-tooltip-append-to-body="true"></svg>
                                    </a>
                                </li>
                            </ul>
                            <ul class="nav navbar-nav pull-right">
                                <div id="placeForAppPicker"></div>
                                <li class="dropdown">
                                    <a class="dropdown-toggle" role="button" data-toggle="dropdown" href="javascript:void(0);">
                                        <span ng-hide="desktopLarge" lf-bind-once="loginInfo.DisplayUser"></span>
                                        <span ng-if="desktopLarge">
                                            <svg class="waicon24" wa-icon="avatar"></svg>
                                        </span>
                                        <svg class="waicon24" wa-icon="arrow-down"></svg>
                                    </a>
                                    <ul id="commandMenu" class="dropdown-menu" role="menu" aria-labelledby="drop5">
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
                </div>
            </div>

            <div class="navbar navbar-inverse navbar-fixed-top actionBar has-bottom-stripe respActionBar" lf-class-and-style="{ classes: { }, styles: { 'height': '40px' } }" id="respActionBar" ng-if="!desktopView" ng-hide="respAnnotationMode" style="color: #fff; overflow: hidden;">
                <span class="backButton" ng-click="respBackButton()" style="padding: 7px 20px; position: absolute;">
                    <svg class="waicon18" wa-icon="arrow-left-18" style="fill: #fff"></svg>
                    <span style="vertical-align: middle;" lf-localize="FOLDERS"></span>
                </span>
                <span class="nameContainer" lf-class-and-style="{ classes: { 'tabletNameSpan': true }, 
                    styles: { 'top': '0', 'position': 'default', 'margin-top': '9px', 'margin-left': '120px', 'color': 'white', 'background-color': 'auto' } }">
                    <span id="respDocName">{{documentDisplayName}}</span>
                    <span class="versionNumber" ng-if="versionNum > 0" lf-bind-once="versionNumDisplay"></span>
                </span>
                <span class="pull-right responsiveRightToolbar" style="margin: 4px;">
                    <button class="btn btn-primary iconography-primary" ng-disabled="!respSaveEnabled()" ng-click="respSaveClicked()" style="margin: 0;">
                        <span><%= Laserfiche.WebAccess.Resources.StringTable.GetString("SAVE") %></span>
                    </button>
                    <button class="btn tbButton metaButton" ng-if="!readOnly" ng-click="toggleRespAnnotationMode()" ng-class="{activeRespPane: respAnnotationMode}" role="presentation" style="background-color: transparent; box-shadow: none;">
                        <svg class="waicon18 waicon-white" wa-icon="edit-annotations" fill="#ffffff"></svg>
                    </button>
                    <button class="btn tbButton metaButton" ng-click="toggleRespSearch()" ng-class="{activeRespPane: showRespSearch}" role="presentation" style="background-color: transparent; box-shadow: none;">
                        <svg class="waicon18 waicon-white" wa-icon="search" fill="#ffffff"></svg>
                    </button>
                    <button id="showMetaPane" class="btn tbButton metaButton" ng-class="{activeRespPane: !showRespSearch && !respHideMetadataPane} " ng-click="toggleResponsiveMetadataPane()" role="presentation" style="background-color: transparent; box-shadow: none;">
                        <svg class="waicon18 waicon-white" wa-icon="details" fill="#ffffff"></svg>
                    </button>
                    <span ng-controller="DocViewerMenuController">
                        <button class="btn tbButton dropdown-toggle iconography-primary" type="button" data-toggle="dropdown" id="responsiveOptionsMenuButton" style="box-shadow: none;">
                            <svg class="waicon18 waicon-white" wa-icon="overflow" fill="#ffffff"></svg>
                        </button>
                        <ul id="responsiveOptionsMenuDropdown" class="dropdown-menu name-menu pull-right long-dropdown-menu" role="menu" style="overflow-y: auto;" aria-labelledby="responsiveOptionsMenuButton">
                            <li ng-repeat="cmd in responsiveOptions track by $index" role="presentation" ng-hide="!cmd.isEnabled() && cmd.hideOnDisabled()" ng-class="{disabled: !cmd.isEnabled()}">
                                <a role="menuitem" tabindex="-1" href="javascript:void(0)" ng-click="cmd.invoke()" ng-style="!$last && {'border-bottom':'1px solid #DDDDDD', 'padding-top':'5px', 'padding-bottom':'5px'}">
                                    <%--<svg ng-if="!desktopView" class="waicon18 respToolbarIcon" wa-icon="{{cmd.iconClass}}"></svg>--%>
                                    <span lf-bind-once="cmd.Text"></span>
                                </a>
                            </li>
                        </ul>
                    </span>
                </span>
            </div>
            <div ng-if="respAnnotationMode" style="position: fixed; left: 0; right: 0; z-index: 1030; background-color: #FAFAFA; top: 0" ng-style="!hideMobileBanner && {'top':'50px'}">
                <div doc-viewer-toolbar id="touchAnnotationBar" class="docViewerMainToolbar btn-no-shadow-container" read-only="readOnly" has-native-view="isPdf() || isEmail() || isOffice() ||isMetis() || canShowMediaViewer || canShowNativeImageViewer" annotation-mode="annotationMode" show-pdf-viewer="showEdocViewer && isPdf()" show-office-viewer="showEdocViewer && isOffice()" show-email-viewer="showEdocViewer && isEmail()" show-metis-viewer="showEdocViewer && isMetis()" show-streaming-media-viewer="showEdocViewer && hasStreamingMediaExtension" show-native-image-viewer="showEdocViewer && canShowNativeImageViewer" file-extension="{{entryInfo.extension}}" entry-security="entrySecurity" first-toolbar="true" thumbnail-pane-visible="showingThumbnailPane()" text-pane-visible="showingTextPane()" has-any-images="hasAnyImages" has-any-text="hasAnyText"></div>
                <span ng-click="toggleRespAnnotationMode()" class="closeAnnotations">
                    <svg class="waicon22" style="fill: #767676; opacity: 0.75" wa-icon="x"></svg></span>
            </div>
            <div id="inDocSearchBox" class="inDocSearchBox" ng-class="{ hideSearch: isSearchHidden, expandedRespSearch: expandedRespSearch }" ng-if="!desktopView" ng-show="showRespSearch">
                <form ng-submit="launchSearch($event)" ng-controller="SearchFormController" ng-app="docViewerApp" autocomplete="on" target="remember" action="about:blank" method="post">
                    <div class="searchInputDiv" style="position: relative; display: inline-block;">
                        <input type="text" ng-model="searchQuery" placeholder="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("SEARCH_IN_DOCUMENT")%>"
                            id="docSearchInput" autocomplete="off" ng-focus="onFocus()" ng-keydown="searchInputHandleKeydown($event)" />
                        <div ng-show="searchQuery || (initialSearchHandle && showHitPreviews)" class="icon-clear input-icon-end" style="cursor: pointer;" ng-click="clearSearchQuery();showHitPreviews = false;"></div>
                        <a class="btn btn-link" style="box-shadow: none;" ng-click="hideSearch()">Close</a>
                    </div>
                </form>

                <iframe name="remember" src="about:blank" style="display: none;"></iframe>

                <!-- Search results dropdown -->
                <div ng-cloak class="searchResultsDiv" ng-class="{ showSearchResults: showSearchResults, collapsedSearchResults: (!showSearchResults || !showHitPreviews) && (!searchRunning && !(showSearchResults && searchResults.length == 0)), searchRunning: searchRunning, noResults: !searchRunning && showSearchResults && searchResults.length == 0 }"
                    ng-style="(!showHitPreviews && !(showSearchResults && !searchRunning && searchResults.length == 0) && {'padding-right':'0', 'padding-left':'0'})">
                    <div style="margin-top: 15px; overflow: hidden;" ng-show="searchRunning || (showSearchResults && searchResults.length == 0)">
                        <span style="width: 200px; display: inline-block" ng-show="searchRunning">
                            <i class="icon-spinner-small icon-spin"></i>
                        </span>
                        <span style="width: 200px; color: #7F7F7F" ng-show="showSearchResults && !searchRunning && searchResults.length == 0">
                            <%= Laserfiche.WebAccess.Resources.StringTable.GetString("NO_RESULTS") %>
                        </span>
                    </div>
                    <div class="showSearchResultsHeader" tabindex="0" ng-show="showSearchResults && !searchRunning && searchResults.length > 0">
                        <span class="showHideSearchPreview" ng-click="toggleRespSearchHits()">
                            <span ng-show="!showHitPreviews">
                                <a class="btn btn-link" ng-show="!showHitPreviews">
                                    <svg class="waicon26" wa-icon="double-down" style="fill: #6D6D6D"></svg>
                                </a>
                            </span>
                            <span ng-show="showHitPreviews">
                                <a class="btn btn-link" ng-show="showHitPreviews">
                                    <svg class="waicon26" wa-icon="double-up" style="fill: #6D6D6D"></svg>
                                </a>
                            </span>
                        </span>
                        <div style="display: inline-block;" class="hitsCount" ng-click="toggleRespSearchHits()">
                            {{contextHitOptions.getRowIndex()}} <%= Laserfiche.WebAccess.Resources.StringTable.GetString("OF_LOWERCASE") %> {{searchResults.length}}
                        </div>
                        <div class="searchHitControls">
                            <div class="searchResultsPrevious">
                                <a class="btn" ng-click="previousSearchResult()" ng-disabled="!canMoveToPreviousSearchResult()">
                                    <svg class="waicon26" wa-icon="next-up" style="fill: #6D6D6D"></svg>
                                </a>
                            </div>
                            <div class="searchResultsNext">
                                <a class="btn" ng-click="nextSearchResult()" ng-disabled="!canMoveToNextSearchResult()">
                                    <svg class="waicon26" wa-icon="next-down" style="fill: #6D6D6D"></svg>
                                </a>
                            </div>
                        </div>
                    </div>
                    <div class="searchResultHitPreviews" id="SearchHitDiv" ng-class="{'no-border': !(showSearchResults && !searchRunning && searchResults.length > 0)}" ng-style="{ height: (showSearchResults && !searchRunning && searchResults.length > 0 && (getSearchResultGridHeight()) + 'px') || '0px' }">
                        <div fix-ng-grid>
                            <div class="searchResultGridStyle" id="SearchHitDivInner" context-hit-grid context-hit-params="contextHitParams" options="contextHitOptions" initial-chunk-size="100000" auto-adjust="true" resp-search="true"></div>
                        </div>
                    </div>

                </div>
            </div>

            <div ng-cloak ng-class="{alert: true, documentAlertNotification: true, documentSavedSuccess: successNotification, 'alert-warning': warningNotification, 'alert-danger': dangerNotification, documentHelp: helpNotification  }" role="banner">
                <span style="width: 400px;" ng-hide="!documentAlertMessage">
                    <span style="display: inline-block; text-align: center; width: 100%;" role="alert" aria-live="assertive" aria-atomic="true">{{documentAlertMessage}}
                    </span>
                    <span class="documentAlertNotificationIcon">
                        <i class="icon-close" ng-click="closeDocumentAlertMessage()" title="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("CLOSE") %>"></i>
                    </span>
                </span>
            </div>

            <%--<webtools-download-banner></webtools-download-banner>--%>

            <div class="pane-border-bottom toolbarContainer" ng-class="{ readOnly: readOnly }">
                <div class="desktopRightToolbar" ng-if="(desktopSmall || desktopEmbed)">
                    <button ng-hide="showEdocViewer && (isOffice() || isMetis())" ng-if="desktopEmbed" ng-click="focusOnSearchInput()" ng-keydown="searchButtonHandleKeydown($event)" id="embedViewSearchButton" class="btn tbButton small iconography-primary" role="button" tabindex="0">
                        <svg class="waicon24" wa-icon="search"></svg>
                    </button>
                    <ul class="nav navbar-nav">
                        <li class="dropdown">
                            <button id="togglePanesDropButton" class="iconography-primary btn tbButton" role="button" data-toggle="dropdown" href="javascript:void(0);" ng-keydown="togglePanesDropButton($event)" ng-class="{yellow:readOnly}" ng-disabled="showEdocViewer">
                                <svg class="waicon24" wa-icon="panes" style="fill: #646464"></svg>
                            </button>
                            <ul id="togglePanesDrop" class="dropdown-menu has-check-icon-prefix displayOptionsDocView has-check-icon-prefix" role="menu" aria-labelledby="togglePanesDropButton">
                                <li role="presentation"><span class="menuSubheading stopClose" lf-localize="SHOW_ON_SCREEN" style="padding-top: 5px"></span></li>
                                <!-- thumbs pane -->
                                <li role="presentation" class="block" ng-click="respPaneView('thumbnail', $event)" ng-show="!showEdocViewer">
                                    <i ng-show="!respHideThumbnailPane" class="icon-checked"></i>
                                    <a role="menuitemcheckbox" href="javascript:void(0)" tabindex="0"><span lf-localize="THUMBNAIL"></span></a>
                                </li>
                                <!-- text pane -->
                                <li role="presentation" class="block" ng-click="respPaneView('text', $event)" ng-show="!showEdocViewer">
                                    <i ng-show="!respHideTextPane" class="icon-checked"></i>
                                    <a role="menuitemcheckbox" href="javascript:void(0)" tabindex="0"><span lf-localize="TEXT"></span></a>
                                </li>
                            </ul>
                        </li>
                    </ul>
                </div>

                <div ng-if="desktopView" class="DocViewMainToolbarContainer" ng-class="{'showEdocView': showEdocViewer}" ng-hide="desktopSmallWidthPaneOnTop()" doc-viewer-toolbar read-only="readOnly" annotation-mode="annotationMode" show-full-screen="showFullScreen" has-native-view="isPdf() || isEmail() || isOffice() || isMetis() ||canShowMediaViewer || canShowNativeImageViewer" show-pdf-viewer="showEdocViewer && isPdf()" show-office-viewer="showEdocViewer && isOffice()" show-metis-viewer="showEdocViewer && isMetis()" show-email-viewer="showEdocViewer && isEmail()" show-streaming-media-viewer="showEdocViewer && hasStreamingMediaExtension" show-native-image-viewer="showEdocViewer && canShowNativeImageViewer" file-extension="{{entryInfo.extension}}" entry-security="entrySecurity" document-display-name="{{documentDisplayName}}" version-num="{{versionNum}}" is-starred="{{isStarred}}" first-toolbar="true" thumbnail-pane-visible="showingThumbnailPane()" text-pane-visible="showingTextPane()" has-any-images="hasAnyImages" has-any-text="hasAnyText"></div>            
            </div>
        </div>
        <div class="pageLoading" ng-show="pageIsLoading"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("LOADING") %></div>


        <div class="waBody waRow ng-cloak pageContents" id="docContents" ng-style="{height: getMainContentHeight() + 'px'}" ng-show="!pageIsLoading" ng-class="{ 'respSmallPaneOnTop': desktopSmallWidthPaneOnTop() }" ng-mouseup="savePaneWidthsTimer($event)">
            <div class="thumbAndImageAndBpAndTextPane waCol" ng-class="{thumbAndImageAndBpAndTextPaneFullWidth: ((!desktopView) || desktopEmbed)}">
                <div ng-if="desktopView && (!showEdocViewer || (showEdocViewer && isMetis()))" ng-hide="desktopSmallWidthPaneOnTop()" doc-viewer-toolbar  show-full-screen="showFullScreen" has-native-view="isPdf() || isEmail() || isOffice() || isMetis() || canShowMediaViewer || canShowNativeImageViewer" entry-security="entrySecurity" second-toolbar="true" third-toolbar ="{{showThirdToolbar}}" read-only="readOnly" show-metis-viewer="showEdocViewer && isMetis()" show-native-image-viewer="showEdocViewer && canShowNativeImageViewer" thumbnail-pane-visible="showingThumbnailPane()" text-pane-visible="showingTextPane()" has-any-images="hasAnyImages" has-any-text="hasAnyText" annotation-mode="annotationMode"></div> 
                <div class="thumbnailToggle" ng-if="!desktopView && pageCount > 1" ng-hide="showEdocViewer" ng-click="toggleRespThumbnails()">
                    <span class="thumbnailToggleText" ng-if="respHideThumbnailPane">
                        <svg class="waicon24" style="fill: #ddd; margin-right: 5px; margin-top: -1px;" wa-icon="thumbnails-24"></svg>{{currentPageNum}}&nbsp;<%= Laserfiche.WebAccess.Resources.StringTable.GetString("OF_LOWERCASE") %> {{pageCount}}</span>
                    <span class="thumbnailToggleText" ng-if="!respHideThumbnailPane" style="padding: 6px;"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("BACK_TO_PAGE") %></span>
                </div>
                <div ng-show="showThumbnail && !respHideThumbnailPane" id="ThumbnailPane" class="thumbnailPane waCol pane-border-right pane-border-top scroll-y" thumbonkeyhandler tabindex="0">
                    <span class="respCloseThumbnails" ng-show="desktopSmall" ng-click="respPaneView('thumbnail')">
                        <svg class="waicon22 headerIcon icon-fading responsiveCloseIcon" wa-icon="x"></svg>
                    </span>
                    <div thumbnail-viewer="thumbnailViewerOptions" repository="repositoryName" entry-id="docId" is-disabled="!(showThumbnail && !respHideThumbnailPane)"></div>
                </div>

                <div class="imageAndBpAndTextPane waCol pane-border-top" ng-style="panesContainerStyle()">
                    <div class="imagePaneColumn waCol" ng-style="getRespImageStyle()">
                        <div class="resetZoomToggle" ng-if="!desktopView && zoomed" ng-click="respResetZoom()" >
                            <%= Laserfiche.WebAccess.Resources.StringTable.GetString("RESET_ZOOM") %>
                        </div>
                        <div class="pageSelectToggle" ng-if="!desktopView && pageCount > 1" ng-hide="showEdocViewer" ng-click="respPageSelector()">
                            <span class="pageSelectToggleText" ng-if="showRespImage"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("GO_TO") %> </span>
                        </div>
                        <div class="imagePane" ng-style="showEdocViewer? {} : getHeightBasedOnThirdToolbar()">
                            <div ng-show="!hasAnyPages" class="imagePaneStatusText" ng-if="!showEdocViewer" ng-cloak>
                                <div class="noImageIndicatorOuter">
                                    <div class="noImageIndicatorInner">
                                        <div class="font-color-empty empty" style="display: table; margin: 0 auto; font-size: 18px;">
                                            <%= Laserfiche.WebAccess.Resources.StringTable.GetString("THIS_DOCUMENT_CONTAINS_NO_PAGES") %>
                                            <span ng-if="supportEdocViewer()">
                                                <br />
                                                <button class="btn btn-link" ng-click="viewEdoc()">
                                                    <span ng-show="isPdf()" lf-localize="VIEW_PDF"></span>
                                                    <span ng-show="isOffice()" lf-localize="VIEW_OFFICE"></span>
                                                    <span ng-show="isEmail()" lf-localize="VIEW_EMAIL"></span>
                                                </button>
                                            </span>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <%--<div ng-show="hasAnyPages && hasPDF" ng-cloak>
                                    <div class="pageViewButton waRow">
                                        <div class="btn-group" data-toggle="buttons-radio" style="float: right;">
                                            <button type="button" class="btn btn-primary">Pages</button>
                                            <button type="button" class="btn btn-primary">PDF</button>
                                        </div>
                                    </div>
                                </div>--%>

                            <div id="imageDisplayDiv" ng-class="{drawMode: annotationMode == 15}" hm-doubletap="respZoom($event)" ng-show="hasAnyPages && !showEdocViewer" ng-app="pageViewApp" ng-controller="PageViewController" class="pageView waRow" when-scrolled="scroll" tabindex="-1"
                                lf-resize="ImagePane" desktop-view="{{desktopView === true}}" pan-handler zoom-handler arrow-key-handler style="height: 100%; -webkit-overflow-scrolling: touch;">

                                <div id="imageCanvasDiv" style="left: 0; top: 0; width: 0; height: 0; position: absolute;"></div>

                                <div id="annotationControl{{annControl._pageid}}" annotation-control="{{annControl._pageid}}" lf-context-menu="makeContextMenuItems()" mobile-context-menu="true"
                                    ng-repeat="annControl in annotationControls" repeat-done="annotationRepeatDone()" style="position: absolute; z-index: 3; overflow: hidden; width: 0; height: 0;">
                                </div>

                                <div id="imageDisplay{{pageView.ControllerNum}}" ng-repeat="pageView in pageViews" repeat-done="imageRepeatDone()" style="display: none; position: absolute; top: 0;" lf-context-menu="contextMenuItems"
                                    ng-class="{currentImageBoxShadow: showPadding && pageView.pageNum == currentPageNum, imageBoxShadow: showPadding && pageView.pageNum != currentPageNum && !pageView.emptyImage}">
                                    <div ng-show="pageView.emptyImage" class="imagePaneStatusText" ng-cloak>
                                        <div class="noImageIndicatorOuter">
                                            <div class="noImageIndicatorInner">
                                                <div class="font-color-empty empty" style="display: table; margin: 0 auto; font-size: 18px;">
                                                    <%= Laserfiche.WebAccess.Resources.StringTable.GetString("THIS_PAGE_CONTAINS_NO_IMAGE") %>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div ng-show="!pageView.emptyImage" style="z-index: 2;" ng-app="imgApp" ng-controller="ImageController" ng-init="init(pageView.ControllerNum)" ondragstart="return false;">

                                        <div ondragstart="return false;" style="z-index: 0;">
                                            <!--
                                                <button type="button" style="position:absolute;z-index:3;" tabindex="0" class="btn btn-primary" ng-show="allowImageAdjustments && !showThirdToolbar && currentPageNum == pageNum" ng-click="toggleEditImageToolbar()">
                                                    <%= Laserfiche.WebAccess.Resources.StringTable.GetString("EDIT") %>
                                                </button>
                                                    -->
                                            <img ng-repeat="tile in imgTiles" ng-src="{{tile.url}}" ng-style="{position: 'absolute', left: tile.x + 'px', top: tile.y + 'px'}" tile-loader />
                                        </div>

                                        <canvas width="{{canvasWidth}}" height="{{canvasHeight}}" ondragstart="return false;" ng-if="imageMode == 'webgl'" style="position: absolute; top: 0; left: 0; z-index: 1;"></canvas>
                                    </div>
                                </div>
                            </div>

                            <div pdf-viewer initial-page="initialPage" ng-if="isPdf();" ng-show="showEdocViewer" is-disabled="!showEdocViewer"></div>


                            <div office-online-viewer ng-if="isOffice()" ng-show="showEdocViewer" is-disabled="!showEdocViewer" edit-mode="{{<%= OpenInEditMode? "true" : "false" %> || officeEditMode}}" hide-edit ="{{<%= OpenInEditMode? "false" : "true" %> && !officeEditMode}}" read-only="{{readOnly}}"></div>
                            <div lf-wopi-office-viewer ng-if="isOffice()" ng-show="showEdocViewer" is-disabled="!showEdocViewer" edit-mode="{{<%= OpenInEditMode? "true" : "false" %> || officeEditMode}}" hide-edit ="{{<%= OpenInEditMode? "false" : "true" %> && !officeEditMode}}" read-only="{{readOnly}}"></div>
                            <div metis-viewer ng-if="isMetis()" ng-show="showEdocViewer" is-disabled="!showEdocViewer" repository="repositoryName" entry-id="docId" version="{{versionNum}}" extension="entryInfo.extension">
                            </div>
                            <div email-viewer ng-if="isEmail()" is-disabled="!showEdocViewer" repository="repositoryName" entry-id="docId"></div>

                            <div media-viewer media="mediaViewerInfo" ng-if="canShowMediaViewer" ng-show="showEdocViewer" is-disabled="!showEdocViewer" style="width:100%; height:100%;"></div>
                            <native-image-viewer ng-if="canShowNativeImageViewer" ng-show="showEdocViewer" repository="repositoryName" entry-id="docId" version-num="versionNum" login-info="loginInfo" style="width:100%; height:100%;"></native-image-viewer>
                        </div>
                    </div>
                    <div class="bpAndTextPaneColumn waCol" ng-style="getRespTextBPStyle()" ng-if="desktopView && !enableTranscriptPane" >
                        <div class="bpAndTextPane pane-border-left" id="TheBpAndTextPane" tabindex="-1">
                            <div ng-if="showBusiness" class="bpPane waRow" ng-controller="BpController" ng-app="bpApp">
                                <div class="paneHeader">
                                    <div class="paneHeaderButton" ng-show="showText">
                                        <div lf-sprite="assets/images/newdoc_sprite.png" ng-class="{
                                                    paneExpandImage: showText && showBusiness && expandText,
                                                    paneCollapseImage: showText && showBusiness && !expandText,
                                                    paneHidden: !showText}"
                                            ng-click="toggleExpandText();">
                                        </div>
                                    </div>
                                    <span class="paneTitle">
                                        <lf:localizer runat="server" key="BUSINESS_PROCESSES" />
                                    </span>
                                    <button id="BusinessProcessHelpButton" ng-click="LaunchPaneHelp('businessprocess');" class="btn paneHelpButton inactive small" uib-tooltip-placement="bottom" uib-tooltip-append-to-body="true" uib-tooltip-popup-delay="1000" uib-tooltip="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("HELP") %>">
                                        <i class="icon-panehelp"></i>
                                    </button>
                                </div>
                                <div class="bpInternalPane waRow scroll-x scroll-y">
                                    <laserfiche:bizproccontrol runat="server" />
                                </div>
                            </div>
                            <div class="textPane waRow" ng-controller="TextController" ng-app="textApp" ng-keypress="handleKeyPress($event)" tabindex="-1" role="document">
                                <div id="TextSplitter" class="SplitterVertical" ng-dblclick="setTextPaneToDefaultWidth()"></div>
                                <div class="hiddenDescription" id="TextLabel" aria-live="assertive" aria-atomic="true">{{lastDocumentTextLabel}} {{lastDocumentText}}</div>
                                <button id="toggleEditButton" class="btn textPaneEditButton" ng-show="showText" ng-if="!readOnly && editTextRight" ng-click="toggleEditMode();">
                                    <span ng-if="!editingText">
                                        <lf:localizer runat="server" key="EDIT" />
                                    </span>
                                    <span ng-if="editingText">
                                        <lf:localizer runat="server" key="DONE" />
                                    </span>
                                </button>
                                <span style="position: absolute; top: 10px; z-index: 1000" class="respToggleText" ng-show="desktopSmall" ng-click="respPaneView('text')">
                                    <svg class="waicon22 headerIcon icon-fading" style="float: right; fill: #767676; opacity: 0.75; background: transparent;" wa-icon="x"></svg>
                                </span>
                                <div ng-show="pageCount > 0 && textLoading" class="textPaneStatusText">
                                    <%= Laserfiche.WebAccess.Resources.StringTable.GetString("LOADING") %>
                                </div>
                                <div ng-show="textLoadError.length > 0" class="textPaneStatusText font-color-empty empty" ng-cloak>
                                    <%= Laserfiche.WebAccess.Resources.StringTable.GetString("TEXT_INSUFFICIENT_RIGHTS") %>
                                </div>
                                <div ng-show="pageCount == 0 && (!textLoading || !hasText) && textLoadError.length == 0" class="textPaneStatusText font-color-empty empty">
                                    <%= Laserfiche.WebAccess.Resources.StringTable.GetString("THIS_DOCUMENT_CONTAINS_NO_PAGES") %>
                                </div>
                                <div ng-show="pageCount > 0 && !textLoading && !hasText && !editingText && !pageText && !textLoadError" class="textPaneStatusText font-color-empty empty">
                                    <%= Laserfiche.WebAccess.Resources.StringTable.GetString("THIS_PAGE_CONTAINS_NO_TEXT") %>
                                </div>
                                <div ng-show="!textLoading && pageCount > 0 && textLoadError.length == 0" tabindex="0" id="textInternalPane" role="document" class="textInternalPane waRow"
                                    text-annotations text-selection-handler text-edit-handler>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="transcriptPaneColumn waCol pane-border-left" id="transcriptPane"
                        ng-style="(!respHideMetadataPane && desktopSmall) && {'width':'100%'}" ng-hide="respHideMetadataPane" tabindex="0"
                        ng-if="enableTranscriptPane && !officeEdgeToEdge()" tabindex="-1">
                         <div id="TranscriptSplitter" class="SplitterVertical" ng-dblclick="setTranscriptPaneToDefaultWidth()"></div>
                        <div class="transcriptPaneCloseButton" ng-click="setVisibilityTranscriptPane($event);" ng-keydown="setVisibilityTranscriptPaneKeypress($event)" tabindex="0">
                            <svg class="waicon22 transcriptPaneToggleIcon" wa-icon="caret-right-panel" ng-if="!isRTL"></svg>
                            <svg class="waicon22 transcriptPaneToggleIcon" wa-icon="caret-left-panel" ng-if="isRTL"></svg>
                        </div>
                        <div class="transcriptPane" id="transcriptPaneInner">
                            <transcript-pane></transcript-pane>
                        </div>
                    </div>
                    <div ng-if="enableTranscriptPane && desktopView && !officeEdgeToEdge()" class="hiddenTranscriptTogglePane" ng-click="setVisibilityTranscriptPane($event);" ng-keydown="setVisibilityTranscriptPaneKeypress($event)" tabindex="0">
                        <div class="hiddenTranscriptTogglePaneIcon">
                            <svg class="waicon18 headerIcon noBack metadataPaneToggleIcon" wa-icon="caret-left-panel" ng-if="!isRTL"></svg>
                            <svg class="waicon18 headerIcon noBack metadataPaneToggleIcon" wa-icon="caret-right-panel" ng-if="isRTL"></svg>
                        </div>
                        <span class="hiddenTranscriptTogglePaneText" lf-localize="TRANSCRIPT_ALLCAPS"></span>
                    </div>
                 </div>
            </div>
            <div class="metadataPaneColumn waCol pane-border-left" id="metadataPane" ng-style="(!respHideMetadataPane && desktopSmall) && {'width':'100%'}" ng-hide="respHideMetadataPane" tabindex="0" ng-if="!officeEdgeToEdge()">
                <div class="metadataPane" id="metadataPaneInner" ng-controller="MetadataController">
                    <!--class="simplifiedMetadata"-->
                    <div id="RightSplitter" ng-mousedown="metadataResizeStart()" class="SplitterVertical" ng-dblclick="setMetadataPaneToDefaultWidth()"></div>
                    <div class="paneHeader waRow">
                        <button id="MetadataHelpButton" ng-click="LaunchMetadataHelp();" style="display: none" class="btn paneHelpButton inactive small">
                            <i class="icon-panehelp"></i>
                        </button>
                    </div>
                        <div class="metadataDataPane waRow simplifiedMetadata" ng-class="{ unsaved: hasUnsavedChanges(), unsavedMetadata: detailsUpdate  && !hideTabs}">

                        <div class="metadataPaneCloseButtonContainer" ng-if="desktopView" ng-hide="hideTabs || getCurrentView() == 'tags' || getCurrentView() == 'links' || getCurrentView() == 'versioncontrol' || getCurrentView() == 'digitalsignatures' || getCurrentView() == 'freezes'" >
                            <div class="metadataPaneCloseButton" ng-click="setVisibilityMetadataPane($event);" ng-keydown="setVisibilityMetadataPaneKeypress($event)" tabindex="0">
                                <svg class="waicon22 metadataPaneToggleIcon" wa-icon="caret-right-panel" ng-if="!isRTL"></svg>
                                <svg class="waicon22 metadataPaneToggleIcon" wa-icon="caret-left-panel" ng-if="isRTL"></svg>
                            </div>
                        </div>

                        <div class="waRow paneHeader" metadata-pane-title-header entries="{{openedEntryIdArray}}" readonly="readOnly" reload-starred-info="true" ng-hide="hideTabs || getCurrentView()=='versioncontrol' || getCurrentView()=='links' || getCurrentView()=='digitalsignatures' || getCurrentView()=='freezes'" ng-style="{'padding-top': '1px'}">
                        </div>
                        
                        <div class="waRow metadataPaneContentWrapper" ng-class="{hideTabs: hideTabs || editing}">
                            <div class="backOverlay" ng-show="!hideTabs && (getCurrentView() == 'tags' || getCurrentView() == 'links' || getCurrentView() == 'versioncontrol' || getCurrentView() == 'digitalsignatures' || getCurrentView() == 'freezes')">
                                <a href="javascript:void(0)" class="backArrowDiv" tabindex="0" ng-click="setCurrentView('properties')">
                                    <svg class="waicon18 headerIcon noBack" wa-icon="arrow-left-18"></svg>
                                </a>
                                <span class="headerTitle body2" ng-if="getCurrentView() == 'tags'" lf-localize="TAGS"></span>
                                <span class="headerTitle body2" ng-if="getCurrentView() == 'links'" lf-localize="LINKS"></span>
                                <span class="headerTitle body2" ng-if="getCurrentView() == 'versioncontrol'" lf-localize="VERSIONS"></span>
                                <span class="headerTitle body2" ng-if="getCurrentView() == 'digitalsignatures'" lf-localize="SIGNATURES"></span>
                                <span class="headerTitle body2" ng-if="getCurrentView() == 'freezes'" lf-localize="FREEZES"></span>
                            </div>
                            <ul overflow-tabs lf-context-menu="getMetadataTabContextMenuItems()" class="waTabs nav nav-tabs tab-border-bottom simpleBrowseNavigation" id="simpleBrowseNavigation" role="tablist" ng-hide="hideTabs || editing">
                                <li ng-class="{ 'active body': isTabActive(tab.key) }" id="{{tab.id}}" ng-show="isTabShowing(tab) && !isViewHidden(tab.key) && !tab.filtered" role="presentation" ng-repeat="tab in metadataDisplayTabs">
                                    <a ng-click="setCurrentView(tab.key)" href="javascript:void(0)" style="cursor: pointer" role="tab" aria-selected="{{isTabActive(tab.key)}}">
                                        <div style="text-overflow: ellipsis; white-space: nowrap; overflow: hidden" lf-bind-once="tab.name"></div>
                                    </a>
                                </li>
                            </ul>
                            <div class="tab-content waRow" ng-class="{hideTabs: hideTabs || editing}">
                                <div class="tab-pane" ng-class="{ active: getCurrentView() == 'fields' }" lf-localize-aria-label="FIELDS" role="tabpanel" tabindex="0">
                                    <div fields-directive="metadataOptions" hide-tabs="hideTabs" is-disabled="getCurrentView() != 'fields'"></div>
                                </div>
                                <div class="tab-pane" ng-class="{ active: getCurrentView() == 'links' }" ng-if="isViewSupported('links')" lf-localize-aria-label="DOCUMENT_RELATIONSHIP" role="tabpanel" tabindex="0">
                                    <div link-directive hide-tabs="hideTabs" repository="repository" document-relationship="metadata.documentRelationship" link-group="metadata.linkGroup" read-only="linkReadOnly || readOnly" entry-security="entrySecurity" new-root="newRoot" is-disabled="getCurrentView() != 'links'"></div>
                                </div>
                                <div class="tab-pane" ng-class="{ active: getCurrentView() == 'versioncontrol' }" lf-localize-aria-label="VERSIONS" role="tabpanel" tabindex="0">
                                    <div versions-directive repository="repository" hide-tabs="hideTabs" version-info="metadata.versionInfo" digital-signatures="metadata.digitalSignatures" read-only="readOnly" entry-security="entrySecurity" new-root="newRoot" is-disabled="currentView != 'versioncontrol'"></div>
                                </div>
                                <div class="tab-pane" ng-class="{ active: getCurrentView() == 'digitalsignatures' }" lf-localize-aria-label="DIGITAL_SIGNATURE" role="tabpanel" tabindex="0">
                                    <div digital-signatures-directive repository="{{repository}}" entry-id="{{entries[0]}}" delete-signature-func="deleteSignature" validate-signatures-func="validateSignatures" signatures="metadata.digitalSignatures" entry-version="versionNum" read-only="readOnly" dsax-current-version="<%= DigSigVersion %>" is-disabled="getCurrentView() != 'digitalsignatures'"></div>
                                </div>
                                <div class="tab-pane" ng-class="{ active: getCurrentView() == 'annotationlist' }" lf-localize-aria-label="ANNOTATION" role="tabpanel" tabindex="0">
                                    <div annotations-directive='<%= WebAccessServices.HttpHandlers.AnnotationsService.AnnTypeOrderDictJson %>' read-only="readOnly" repository="repository" read-only-annotate="readOnlyAnnotate" is-disabled="getCurrentView() != 'annotationlist'"></div>
                                </div>
                                <div class="tab-pane" ng-class="{ active: getCurrentView() == 'properties' }" lf-localize-aria-label="DETAILS" role="tabpanel" tabindex="0">
                                    <div properties-directive hide-tabs="hideTabs" properties="metadata.properties" read-only="readOnlyMetadata" tag-read-only="tagReadOnly" tag-can-set="tagCanSet" tag-can-remove="tagCanRemove" can-freeze="canFreeze" repository="repository" doc-viewer-mode="true" new-root="newRoot" is-disabled="getCurrentView() != 'properties'"></div>
                                </div>
                                <div class="tab-pane" ng-class="{ active: getCurrentView()=='freezes' }" ng-if="isViewSupported('freezes')" lf-localize-aria-label="FREEZE" role="tabpanel" tabindex="0">
                                    <div freeze-directive hide-tabs="hideTabs" repository="repository" freeze-data="metadata.freezes" read-only="freezeReadOnly || readOnly" entry-security="entrySecurity" new-root="newRoot" is-disabled="getCurrentView() != 'freezes'"></div>
                                </div>
                                <div class="tab-pane" ng-class="{ active: getCurrentView() == 'bp' }" ng-if="isViewSupported('bp')" lf-localize-aria-label="BP_METADATA_HEADER" role="tabpanel" tabindex="0">
                                    <div bp-directive repository="repository" entry-id="docId" read-only="readOnly" is-disabled="getCurrentView() != 'bp'"></div>
                                </div>
                                <div class="tab-pane noFocusOutline" id="recordpropertiesTabPane" ng-class="{ active: getCurrentView() == 'recordproperties' }" ng-if="isViewSupported('recordproperties')" lf-localize-aria-label="RECORDS" role="tabpanel" tabindex="0">
                                    <div record-properties repository="repository" entries="{{getCurrentView() == 'recordproperties' && [docId]}}" can-freeze="canFreeze" is-disabled="getCurrentView() != 'recordproperties'" entry-security="entrySecurity"></div>
                                </div>
                                <div class="tab-pane noFocusOutline" id="socialBPMTabPane" ng-class="{ active: getCurrentView() == 'socialbpm' }" ng-if="isViewSupported('socialbpm')" role="tabpanel" tabindex="0">
                                    <div social-bpm-directive repository="repository" entry-id="{{entries[0]}}" ng-if="entries.length"></div>
                                </div>
                                <div class="tab-pane noFocusOutline" ng-repeat="ct in customTabs" ng-class="{ active: getCurrentView() == ct.key }" aria-label="{{::ct.name}}" role="tabpanel" tabindex="0">
                                    <div custom-tab="ct" is-disabled="getCurrentView() != ct.key"></div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div ng-hide="hideTabs" class="saveMetadataFooter waRow pane-border-top"  ng-class="{unsavedMetadata: detailsUpdate}">
                        <div >
                            <button id="saveBtn" class="btn btn-primary" ng-show="detailsUpdate" ng-disabled="locking" ng-click="save();" lf-localize="SAVE"></button>
                            <button id="cancelBtn" class="btn" ng-show="detailsUpdate" ng-click="revertMetadata(); unsaveMetadata();" lf-localize="CANCEL"></button>
                        </div>
                    </div>
                </div>
            </div>
            <div ng-hide="showFullScreen && !desktopEmbed" ng-if="desktopView && !officeEdgeToEdge()" class="hiddenMetadataTogglePane" ng-click="setVisibilityMetadataPane($event);" ng-keydown="setVisibilityMetadataPaneKeypress($event)" tabindex="0">
                <div class="hiddenMetadataTogglePaneIcon">
                    <svg class="waicon18 headerIcon noBack metadataPaneToggleIcon" wa-icon="caret-left-panel" ng-if="!isRTL"></svg>
                    <svg class="waicon18 headerIcon noBack metadataPaneToggleIcon" wa-icon="caret-right-panel" ng-if="isRTL"></svg>
                </div>
                <span class="hiddenMetadataTogglePaneText" lf-localize="DETAILS_ALLCAPS"></span>
            </div>
        </div>
        
        

    </div>

    <iframe id="exportIFrame" src="javascript:false" style="height: 1px; width: 1px; visibility: hidden; position: absolute;"></iframe>
    <iframe id="renewSessionIframe" src="javascript:false" style="height: 1px; width: 1px; visibility: hidden; position: absolute;"></iframe>
    <div id="webtoolsNotification"></div>

    <!-- jquery/angular are inclued in PreReqs for release builds. The pre-minified angular is included by RunPostBuildStepRelease.vbs -->
    <% if (ReleaseMode == "false") { %>
    <lf:script runat="server" type="text/javascript" src="assets/bootstrap/js/jquery.debug.js"></lf:script>
    <lf:script runat="server" type="text/javascript" src="js-src/angularjs/angular-1.8.2.js"></lf:script>
    <lf:script runat="server" type="text/javascript" src="js-src/angularjs/angular-sanitize.js"></lf:script>
    <% } %>

    <lf:scriptincluder id="ScriptIncluder" runat="server" compfile="PreReqs" />

    <% if (ReleaseMode == "false") { %>
    <!-- These scripts are included in PreReqs.js for release builds (See RunPostBuildRelease.vbs)-->
    <lf:script runat="server" type="text/javascript" src="js-src/hammerjs/hammer.js"></lf:script>
    <lf:script runat="server" type="text/javascript" src="js-src/angular-hammer/angular-hammer.js"></lf:script>
    <lf:script runat="server" type="text/javascript" src="js-src/angularjs/angular-resource.js"></lf:script>
    <lf:script runat="server" type="text/javascript" src="js-src/angularjs/angular-cookies/cookies.js"></lf:script>
    <lf:script runat="server" type="text/javascript" src="js-src/angularjs/angular-cookies/cookieStore.js"></lf:script>
    <lf:script runat="server" type="text/javascript" src="js-src/angularjs/angular-cookies/cookieWriter.js"></lf:script>
    <%--<script type="text/javascript" src="js-src/angular-touch/angular-touch.js"></script>--%>
    <%--<script type="text/javascript" src="js-src/angular-touch/angular-touch.js"></script>--%>
    <% } %>


    <% if (!String.IsNullOrEmpty(DatePickerLanguage)) { %>
        <Lf:Script ID="JQueryCalendarJS" runat="server" type="text/javascript" useCdn="true"></Lf:Script>
        <Lf:Script ID="JQueryCalendarPickerJS" runat="server" type="text/javascript" useCdn="true"></Lf:Script>
    <% } %>

    <script>WSDefs = [];relPathToWS = ".";</script>
    <lf:script runat="server" type="text/javascript" useCdn="true" src="js-src/proxy/all.laserfiche.webaccess.proxy.js"></lf:script>
    <script><!-- #include FILE="js-src/CustomActionsProxy/Laserfiche.WebAccess.CustomActionsWebService.proxy.js" --></script>

    <script type="text/javascript">

        if (!window.waWindow)
            window.waWindow = window;

        (function() {
            var l = waWindow.location;
            var parts = (l.protocol + "//" + l.host + l.pathname).split('/');
            parts.splice(parts.length - 1, 1);
            waWindow.waBaseDir = parts.join('/');
        })();

        waWindow.rootUrl = waWindow.waBaseDir + "/";
    </script>

    <script type="text/javascript">

        var app = angular.module('app', ['docViewerApp','browseApp', 'bpApp', 'textApp', 'thumbnailViewerApp', 'imgApp', 'initContext', 'localization', 'pageViewApp',
            'toolbarApp', 'scroll', 'paneOptionApp', 'dialogs', 'ngGrid', 'util', 'userSettingsApp', 'contextApp', 'colorSelectorApp', 'metadataApp', 'metadataDirectiveApp',
            'storageApp', 'clipboardApp', 'messageApp', 'folderTreeApp', 'actionApp', 'zoomApp', 'docViewerToolbarApp', 'implicitCICOApp', 'encryptionApp', 'dynamicFieldsCacheApp', 
            'localStorageCacheApp', 'listFieldsCacheApp', 'lfSearchUICommonModule', 'iconApp', 'importApp', 'userDropdownApp', 'localeApp', 'openDocumentApp', 'customApp', 'webAccessApiApp', 'keepaliveApp',
            'edocViewerApp', 'mediaApp', 'mapViewerApp', 'scanningServiceApp']);
        
        app.service('browseClipboard', function(){return{};}); // doc viewer doesn't need the real one
        app.filter('newlines', function () {
            return function(text) {
                return text.replace(/\n/g, '<br/>');
            }
        })
        .filter('noHTML', function () {
            return function(text) {
                return text && text
                        .replace(/&/g, '&amp;')
                        .replace(/>/g, '&gt;')
                        .replace(/</g, '&lt;');
            }
        }).config(['officePluginServiceProvider', function(officePluginServiceProvider) {
            officePluginServiceProvider.setAvailableVersion("<%= AvailableOfficePluginVersion %>");
        }]).config(['actionServiceProvider', function(actionServiceProvider) {
            actionServiceProvider.setMode(1);
            actionServiceProvider.loadCustomActions(<%= CustomActionsJson %>);
        }]).config(['SecurityServiceProvider', function(SecurityServiceProvider) {
            SecurityServiceProvider.setEntrySecurity("<%= RepositoryName %>", <%= EntrySecuritiesJson %>);
            SecurityServiceProvider.setVolumeSecurity("<%= RepositoryName %>", <%= VolumeSecuritiesJson %>);
            SecurityServiceProvider.setMode(<%= ReleaseMode %>);
        }]).config(['LocalMessageServiceProvider', function(LocalMessageServiceProvider) {
            LocalMessageServiceProvider.setGuid('<%= System.Guid.NewGuid() %>');
        }]).config(['modalDialogServiceProvider', function(modalDialogServiceProvider) {
            modalDialogServiceProvider.initialize("<%= RepositoryName %>", <%= ReleaseMode %>);
        }]).config(['localUserSettingsServiceProvider', function(localUserSettingsServiceProvider) {
            localUserSettingsServiceProvider.initialize(<%= SettingsJson %>, <%= ReleaseMode %>);
        }]).config(['mediaStreamingInfoServiceProvider', function(mediaStreamingInfoServiceProvider) {
            mediaStreamingInfoServiceProvider.initialize('<%= BaseUrl  %>', <%= Laserfiche.WebAccess.Common.Media.MediaHelper.GetSupportMediaMapJson() %>);
        }]).config(['customTabServiceProvider', function(customTabServiceProvider) {
            customTabServiceProvider.loadCustomTabs(<%= CustomTabsJson %>);
        }]).config(['userTabServiceProvider', function(userTabServiceProvider) {
            userTabServiceProvider.loadUserTabs(<%= UserTabsJson %>);
        }]).config(['versionPathServiceProvider', function(versionPathServiceProvider){
            versionPathServiceProvider.setVersionAndCDN('<%= JavaScriptVersion %>', '<%= CDNPath %>');
        }]).config(['toolbarServiceProvider', function(toolbarServiceProvider) {
            toolbarServiceProvider.loadTools(<%= DocViewerToolsetJson %>);
        }]).config(['customActionServiceProvider', function(customActionService) {
            customActionService.loadCustomTools(<%= Laserfiche.WebAccess.Common.WACustomActions.GetCustomToolsetsJson(RepositoryName) %>);
        }]).config(['localizationServiceProvider', function(localizationServiceProvider) {
            localizationServiceProvider.initialize("<%= CultureName %>", "<%= UICultureName %>");
        }]).config(['metisTypeServiceProvider', function(metisTypeServiceProvider) {
            <% if (Laserfiche.WebAccess.Common.WAConfigHelper.IsMetisSupported) { %>
            metisTypeServiceProvider.initialize(true, <%= Laserfiche.WebAccess.Common.Util.MetisUtil.SupportedExtensions() %>, <%= Laserfiche.WebAccess.Common.Util.MetisUtil.GetMaxPageCount() %> );
            <% } else { %>
            metisTypeServiceProvider.initialize(false, <%= Laserfiche.WebAccess.Common.Util.MetisUtil.SupportedExtensions() %>, <%= Laserfiche.WebAccess.Common.Util.MetisUtil.GetMaxPageCount() %>);
            <% } %>
        }]).config(['$locationProvider', function ($locationProvider) {
            $locationProvider.hashPrefix('');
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
    </script>
    <script type="text/javascript" src="<%=JavaScriptStringsUrl%>"></script>
    <Lf:Script runat="server" type="text/javascript" src="js-src/modernTemplateRenderer/renderer.umd.js"></Lf:Script>
    <lf:scriptincluder id="ScriptIncluderDocView" runat="server" compfile="DocView" />
    <!-- Includes docview.js -->

    <% if (ReleaseMode == "false") { %>
    <!-- In debug builds, include all dialog code to make it possible to set breakpoints -->
    <lf:scriptincluder id="ScriptIncluderDialog" runat="server" scriptdirectory="Dialogs" />
    <% } %>

    <script type="text/javascript">
        waWindow.context = <%= ContextJson %>;
        waWindow.docViewerMode = true;
        var initContext = <%= PageContext %>;

        angular.module('initContext', [])
            .service('initContextService', function () {
                return {
                    getZoomLevel: function () {
                        return initContext.ZoomLevel;
                    },
                    getKeepZoom: function () {
                        return initContext.KeepZoom;
                    },
                    getSelectedPages: function() {
                        return ""; // TODO
                    }
                };
            }).service('tileUrlService', function() {
                return {
                    makeTileUrl: function(qsObj){
                        if (typeof(qsObj.pi) !== 'undefined') {
                            return "/tile?" + lf.core.objectToQuery(qsObj);
                        }
                        else {
                            return "./Helper/TileData.aspx?" + lf.core.objectToQuery(qsObj);
                        }
                    }
                };
            });

    </script>

    <script>
        // initialize twitter-bootstrap-hover-dropdown.js
        $(function () {
            $('.js-activated').dropdownHover().dropdown();
            $(document.body).prepend($('<div style="display: none">').load('<%= GetStaticResourceUrl("/assets/images/svg_icons/waicon_all.svg") %>'));
        });

        var svgValidate = function (src, svg, use) {
            // We don't want to run svg4everybody on any of the SVGs within the LDPS viewer.
            // When svg4everybody tries to process embedded images within the LDPS viewer, 
            // it removes them instead.
            if ($(svg).closest("#metisPaneDisplayDiv").length) {
                return false;
            }
            return true;
        }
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
</body>
</html>
