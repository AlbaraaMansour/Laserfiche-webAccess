<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="AccessRightsPage.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.AccessRightsPage" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content3" ContentPlaceHolderID="BodyHeaderPlaceHolder" Runat="Server" >
    <div class="dialogFilePath" style="margin-right:10px;border-bottom:1px solid #dddddd;" ng-hide="(showAccessRights && showPhoneAddTrustee)">
        <span style="position: relative">
            <svg ng-show="imageClass" class="waicon22 headerIcon" wa-dynamic-icon="imageClass"></svg>
            <span lf-sprite="assets/images/newdoc_sprite.png" class="Overlay {{overlayClass}}" ng-show="overlayClass"></span>
        </span>
        <span class="filePathText">{{curEntryARInfo.entryFullPath}}</span>
        <div ng-if="otherEntryARInfo && otherEntryARInfo.canReadSecurity" class="targetOrShortcutLink">
            <span class="otherEntryLabel">{{getViewOtherEntryLabel()}}</span>
            <span>{{otherEntryARInfo.entryFullPath}}</span>
            <span>&nbsp;&nbsp;<a ng-click="switchTarget()"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("VIEW_SECURITY")) %></a></span>
        </div>
    </div>
    <ul class="dialogTab nav nav-tabs" id="accessRightsTab" role="tablist">
        <li class="active" role="tab" aria-selected="{{showAccessRights}}"><a data-toggle="tab" href="javascript:void(0)" id="accesstab" tabindex="0" ng-click="changeTabAcc()" ><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ACCESS_RIGHTS")) %></a></li>
        <li role="tab" aria-selected="{{!showAccessRights}}" ><a data-toggle="tab" href="javascript:void(0)" id="effectivetab" tabindex="0" ng-click="changeTabEff()" ><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("EFFECTIVE_RIGHTS")) %></a></li>
    </ul>
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">

    <div ng-show="showAccessRights" id="accessRightsOptions1" style="margin-bottom:10px;">
        <label>
            <input type="checkbox" ng-model="model.showInherited" ng-change="updateInheritedRights()" ng-checked="model.showInherited" role="checkbox">
            <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("SHOW_INHERITED_RIGHTS")) %>
        </label>
    </div>
    <div id="arTabContainer">
        <div id="changeRightsContainer" tabindex="0" class="noFocusOutline" ng-show="showChangeRights" ng-style="changeRightsSize()" style="margin-top:0px;">
            <a ng-click="toggleChangeRights()" class='icon-close dialogClose icon-fading' style="top:5px;"></a>
            <div id="changeRights" style="margin-top:0px;">
                <div style="background-color:#F3F3F3; padding-top:5px !important; padding-bottom:5px !important; margin-bottom: 5px;" id="scopeLabel">
                    <span style="margin-left:5px;" class="earPropertyLabel"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("SCOPE_SELECTION")) %></span>
                </div>
                <div style="overflow: hidden; white-space: nowrap; text-overflow: ellipsis;" ng-if="inheritFrom && inheritFrom != notInheritedText">
                    <span class="earPropertyLabel"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("FROM_COLON")) %></span>&nbsp;&nbsp;<span title="{{trimPath(inheritFrom)}}">{{trimPath(inheritFrom)}}</span>
                </div>
                <div id="scopeSelectionText" class="earPropertyLabel" style="display: inline-block"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("CHOOSE_AN_OPTION")) %></div>
                <select class="scopeSelect" ng-model="scopeNewSelected" ng-change="scopeChanged()" ng-disabled="inheritedRights || !curEntryARInfo.canWriteSecurity" aria-readonly="{{inheritedRights}}" id="changeRightsScopeDropdown"
                    aria-label="{{scopeNewSelected}}" tabindex="0" role="listbox" aria-labelledby="scopeSelectionText" style="width: auto; margin: 5px 4px 13px;">
                   <option ng-repeat="(key, val) in properScopeOptions" value="{{val}}" ng-selected="val == scopeNewSelected" role="option">{{key}}</option>
                </select>
                <div class="changeRightsTable" style="overflow-y: auto; " ng-style="getARTableHeight();" tabindex="-1">
                    <div ng-hide="aceTable" class="changeRightsLoadingDiv">
                        <i class="icon-spinner icon-spin"></i>
                    </div>
                    <table class="tableElement changeRightsTableHead">
                        <thead role="rowgroup" >
                            <tr role="row" class="aceTableRow">
                                <th class="cellFirst">
                                    <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("RIGHT")) %>
                                </th>
                                <th>
                                    <span ng-click="allowAll()" style="cursor: default; vertical-align: text-bottom;">
                                        <svg wa-dynamic-icon="getCheckboxClass(null, 'allow')" class="waicon22"
                                            aria-checked="{{allAllowed}}" aria-disabled="{{inheritedRights || !curEntryARInfo.canWriteSecurity}}" role="checkbox"
                                             aria-label="{{::getString('ALLOW_ALL')}}"></svg>
                                        <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ALLOW")) %>
                                    </span>
                                </th>
                                <th>
                                    <span ng-click="denyAll()" style="cursor: default">
                                        <svg wa-dynamic-icon="getCheckboxClass(null, 'deny')" class="waicon22"
                                            aria-checked="{{allDenied}}" aria-disabled="{{inheritedRights || !curEntryARInfo.canWriteSecurity}}" role="checkbox"
                                             aria-label="{{::getString('DENY_ALL')}}"></svg>
                                        <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("DENY")) %>
                                    </span>
                                </th>
                            </tr>
                        </thead>
                        <tbody role="rowgroup" role="list">
                            <tr class="aceCheckboxesRow aceTableRow" ng-repeat="aceTableRow in getACETableView()" ng-show="showAceRow(aceTableRow)" role="listitem" id="aceRow_{{$index}}"
                                ng-keydown="handleChangeRightsRowKeydown($event, $index, aceTableRow)" tabindex="{{$first ? 0 : -1}}" aria-label="{{getChangeRightsLabel(aceTableRow)}}" aria-readonly="{{inheritedRights}}">
                                <td class="changeRight cellFirst" role="gridcell" ng-click="aceTableRow.IsCategory && ToggleACECategory(aceTableRow.CategoryNum)" ng-style="aceTableRow.IsCategory && {'cursor': 'default'}">

                                    <span ng-if="aceTableRow.IsCategory" >
                                        <span ng-show="!showACECategory(aceTableRow.CategoryNum)"><svg class="waicon18" wa-icon="arrow-right"/></span>
                                        <span ng-show="showACECategory(aceTableRow.CategoryNum)"><svg class="waicon18" wa-icon="arrow-down"/></span>
                                    </span>&nbsp;

                                    <span ng-style="getARNameStyle(aceTableRow);" style="white-space: nowrap">
                                        {{aceTableRow.RowDisplayName}} <span ng-show="showARNameTooltip(aceTableRow)" uib-tooltip="{{getARNameTooltip(aceTableRow)}}" uib-tooltip-append-to-body="true">(*)</span>
                                    </span>
                                </td>

                                <!-- Category checkboxes -->
                                <td class="changeRightsAllow" ng-if="aceTableRow.IsCategory" id="aceRowAllowedBox_{{$index}}">
                                    <svg wa-dynamic-icon="getCheckboxClass(aceTableRow, 'allow')" class="waicon22" ng-click="$event.stopPropagation(); checkCategory(aceTableRow.CategoryNum, 'allow', true);"
                                        aria-checked="{{anySelected(aceTableRow.CategoryNum, 'allow')}}" ng-keydown="handleChangeRightsAllowBoxKeydown($event, $index)" aria-disabled="{{inheritedRights}}" role="checkbox"
                                         aria-label="{{aceTableRow.RowDisplayName + ' ' + getString('ALLOW')}}"></svg>
                                </td>
                                <td class="changeRightsDeny" ng-if="aceTableRow.IsCategory" id="aceRowDeniedBox_{{$index}}">
                                    <svg wa-dynamic-icon="getCheckboxClass(aceTableRow, 'deny')" class="waicon22" ng-click="$event.stopPropagation(); checkCategory(aceTableRow.CategoryNum, 'deny', true);"
                                        aria-checked="{{anySelected(aceTableRow.CategoryNum, 'deny')}}" ng-keydown="handleChangeRightsDenyBoxKeydown($event, $index)" aria-disabled="{{inheritedRights}}" role="checkbox"
                                        aria-label="{{aceTableRow.RowDisplayName + ' ' + getString('DENY')}}"></svg>
                                </td>

                                <!-- Individual rights checkboxes -->
                                <td class="changeRightsAllow" ng-if="!aceTableRow.IsCategory" id="aceRowAllowedBox_{{$index}}">
                                    <svg wa-dynamic-icon="getCheckboxClass(aceTableRow, 'allow')" class="waicon22" ng-click="!inheritedRights && curEntryARInfo.canWriteSecurity && checkBehavior(aceTableRow.ace, 'allow', true)"
                                        aria-checked="{{aceTableRow.ace.allowed}}" ng-keydown="handleChangeRightsAllowBoxKeydown($event, $index)" aria-disabled="{{inheritedRights}}" role="checkbox"
                                         aria-label="{{aceTableRow.RowDisplayName + ' ' + getString('ALLOW')}}"></svg>
                                </td>
                                <td class="changeRightsDeny" ng-if="!aceTableRow.IsCategory" id="aceRowDeniedBox_{{$index}}">
                                    <svg wa-dynamic-icon="getCheckboxClass(aceTableRow, 'deny')" class="waicon22" ng-click="!inheritedRights && curEntryARInfo.canWriteSecurity && checkBehavior(aceTableRow.ace, 'deny', true)"
                                        aria-checked="{{aceTableRow.ace.denied}}" ng-keydown="handleChangeRightsDenyBoxKeydown($event, $index)" aria-disabled="{{inheritedRights}}" role="checkbox"
                                        aria-label="{{aceTableRow.RowDisplayName + ' ' + getString('DENY')}}"></svg>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
            <div ng-show="showCategories && getACETableView().length" style="padding-top: 10px; float: right">
                <a class="btn btn-link" ng-click="expandAllACECategories()">{{anyACECategoriesCollapsed() ? getString('EXPAND_ALL') : getString('COLLAPSE_ALL')}}</a>
            </div>
        </div>
        <div style="position:relative" class="rightsContainer">
            <div id="accessrights" ng-show="showAccessRights" class="rightsInnerContainer">
                <div id="accessRightsContainer" style="overflow-y:auto" ng-style="trusteeListWidth()" tabindex="-1">
                    <table id="accessRightTable" style="table-layout:auto;">
                        <thead role="rowgroup">
                            <tr role="row" class="headerRow">
                                <th ng-if="curEntryARInfo.canWriteSecurity" ng-click="order('remove', false)" ng-style="sortPredicate=='remove' && {'background-color':'#F3F3F3'}" >
                                </th>
                                <th ng-click="reverse=(!reverse && sortPredicate=='trustee.AccountName'); order('trustee.AccountName', reverse)" ng-style="sortPredicate=='trustee.AccountName' && {'background-color':'#F3F3F3'}" style="width: 20%;">
                                    <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("TRUSTEE")) %>
                                    <svg class="waicon16" ng-if="sortPredicate=='trustee.AccountName' && reverse" wa-icon="arrow-down-solid"></svg>
                                    <svg class="waicon16" ng-if="sortPredicate=='trustee.AccountName' &&!reverse" wa-icon="arrow-up-solid"></svg>
                                </th>
                                <th ng-click="reverse=(!reverse && sortPredicate=='inherited');order('inherited', reverse)" style="width: 25%; overflow-x:hidden; white-space:nowrap" ng-style="sortPredicate=='inherited' && {'background-color':'#F3F3F3'}" ng-show="!showChangeRights">
                                    <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("INHERITED_FROM")) %>
                                    <svg class="waicon16" ng-if="sortPredicate=='inherited' && reverse" wa-icon="arrow-down-solid"></svg>
                                    <svg class="waicon16" ng-if="sortPredicate=='inherited' &&!reverse" wa-icon="arrow-up-solid"></svg>
                                </th>
                                <th ng-click="reverse=(!reverse && sortPredicate=='scope');order('scope', reverse)" ng-style="sortPredicate=='scope' && {'background-color':'#F3F3F3'}" ng-show="!showChangeRights" style="width: 50%">
                                    <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("SCOPE")) %>
                                    <svg class="waicon16" ng-if="sortPredicate=='scope' && reverse" wa-icon="arrow-down-solid"></svg>
                                    <svg class="waicon16" ng-if="sortPredicate=='scope' &&!reverse" wa-icon="arrow-up-solid"></svg>
                                </th>
                            </tr>
                        </thead>
                        <tbody role="rowgroup">
                            <tr class="accessRightRow noselect" ng-repeat="ac in accessControlTable track by $index" role="row" tabindex="{{$first ? 0 : -1}}"  ng-click="showARC(ac)"
                                ng-class="{new: ac.isNew && highlightNew, wasNew: ac.isNew, selected: ac == aceSelected}" 
                                aria-label="{{getAcLabel(ac)}}"
                                id="accessRightRow_{{$index}}" ng-keydown="handleAcRowKeydown($event, ac, $index)">
                                <td ng-if="curEntryARInfo.canWriteSecurity" class="accessRightRemove" tabindex="-1" id="acRowRemove_{{$index}}" role="button"
                                    ng-keydown="handleAcRemoveKeydown($event, ac, $index)" ng-click="removeARC(ac); $event.stopPropagation(); $event.preventDefault()">
                                    <div ng-if="curEntryARInfo.canWriteSecurity && !ac.isInherited" class="icon-clear" style="cursor: pointer;"></div>
                                </td>
                                <td class="accessRightTrustee" role="gridcell">
                                    <span  uib-tooltip="{{ac.DisplayName || ac.trustee.AccountName}}" uib-tooltip-append-to-body="true">
                                        <i class="waicon24" wa-dynamic-icon="getTrusteeIconClass(ac.trustee)"></i>
                                        {{ac.DisplayName || ac.trustee.AccountName}} <i ng-show="ac.isDisabled" lf-localize="DISABLE_PARENTHESIS"></i>
                                    </span>
                                </td>
                                <td class="accessRightInherited" ng-show="!showChangeRights" role="gridcell">
                                    {{ac.inherited}}
                                </td>
                                <td class="accessRightScope" ng-show="!showChangeRights" role="gridcell">
                                    {{ac.scope}}
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>     
            </div>
            <div id="effectiverights" ng-show="!showAccessRights">
                <div class="effectiveRightsTrustee" style="margin-bottom: 5px">
                    <table style="width: 100%">
                        <tr>
                            <td style="vertical-align: middle;">
                                <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("SELECT_ANOTHER_TRUSTEE")) %>:
                            </td>
                            <td style="width: 100%">
                                <div class="domainPickerDropDown btn-no-shadow-container" ng-show="showDomainPicker()">
                                    <button type="button" class="btn dropdown-toggle" data-toggle="dropdown" lf-bind-aria-label-once="getString('DOMAIN')">
                                        <svg class="waicon24" wa-icon="arrow-down-solid"></svg>
                                    </button>
                                    <ul class="dropdown-menu long-dialog-dropdown-menu" role="menu">
                                        <li ng-repeat="domain in domainList" role="presentation">
                                            <a href="javascript:void(0)" ng-click="chooseDomain(domain)">
                                                <svg ng-if="curDomain == domain" class="waicon20" wa-icon="check-bold"></svg>
                                                <svg ng-if="curDomain != domain" class="waicon20" wa-icon="icon-none"></svg>
                                                <span lf-bind-once="getString(domain)"></span>
                                            </a>
                                        </li>
                                    </ul>
                                </div>
                                <span trustee-picker ng-model="effRightsTrustee" domain="{{curDomain}}" allow-groups="true" ng-style="getEffTrusteePickerStyle()" skip-account-cache-update="true"></span>
                            </td>
                        </t>
                    </table>
                </div>
                <table class="erTable">
                    <thead role="rowgroup">
                        <tr role="row" class="effectiveRightRow effectiveRightHeader">
                            <th>
                                <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("RIGHT")) %>
                            </th>
                            <th>
                                <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("GRANTED")) %>
                            </th>
                        </tr>
                    </thead>
                </table>
                <div style="overflow-y:auto; border: 1px solid #bbb" ng-style="getEffRightTableHeight()" tabindex="-1">
                    <table class="erTable" ng-hide="effectiveRightsError">
                        <tbody role="rowgroup" role="list">
                            <tr class="effectiveRightRow" ng-repeat="effectiveRightsRow in effectiveRightsTable" ng-show="showEffRightRow(effectiveRightsRow)" ng-click="effectiveRightsRow.AccessRight == 0 && toggleEffRightCategory(effectiveRightsRow.CategoryNum)"
                                 role="listitem" tabindex="{{$first ? 0 : -1}}" id="erRow_{{$index}}" ng-keydown="handleErRowKeydown($event, $index, effectiveRightsRow)" aria-readonly="true" aria-label="{{getErLabel(effectiveRightsRow)}}">
                                <!-- category row -->
                                <td ng-if="effectiveRightsRow.AccessRight == 0">
                                    <span ng-show="!showEffRightCategory(effectiveRightsRow.CategoryNum)"><svg class="waicon18" wa-icon="arrow-right"/></span>
                                    <span ng-show="showEffRightCategory(effectiveRightsRow.CategoryNum)"><svg class="waicon18" wa-icon="arrow-down"/></span>
                                    {{effectiveRightsRow.CategoryDisplayName}}
                                </td>
                                <td ng-if="effectiveRightsRow.AccessRight == 0" class="effectiveRightGranted" role="gridcell">
                                    <svg wa-dynamic-icon="effectiveRightsRow.checkboxClass" class="waicon22"
                                        aria-checked="{{effectiveRightsRow.GrantedTriState != 'none'}}" role="checkbox"></svg>
                                </td>

                                <!-- individual right row -->
                                <td ng-if="effectiveRightsRow.AccessRight != 0" class="effectiveRightName" ng-style="getEffRightNameStyle(effectiveRightsRow);" role="gridcell" ng-click="selectEffectiveRight(effectiveRightsRow.AccessRight)">
                                    {{effectiveRightsRow.AccessRightDisplayName}} <span ng-show="showERNameTooltip(effectiveRightsRow.AccessRight)" uib-tooltip="{{getERNameTooltip(effectiveRightsRow.AccessRight)}}" uib-tooltip-append-to-body="true">(*)</span>
                                </td>
                                <td ng-if="effectiveRightsRow.AccessRight != 0" class="effectiveRightGranted" role="gridcell">
                                    <svg wa-dynamic-icon="effectiveRightsRow.Granted ? 'checkbox-checked-disabled' : 'checkbox-disabled'" class="waicon22"
                                        aria-checked="{{effectiveRightsRow.Granted}}" role="checkbox"></svg>
                                </td>
                            </tr>
                            <tr ng-show="hasAdvancedRights && !showAdvancedRights && showCategories">
                                <td colspan="2" style="padding-left: 32px; padding-top: 10px;">
                                    <a ng-click="toggleShowAdvanced()" lf-localize="SHOW_ADVANCED"></a>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    <div class="effectiveRightsError" ng-show="effectiveRightsError">
                        <span>{{effectiveRightsError}}</span>
                    </div>
                </div>
                <div id="effectiveRightsLinkContainer">
                    <div class="effectiveRightsLinkCell">
                        <div ng-show="allowAdvancedEffectiveRights && !showingAdvancedEffectiveRights && advancedEffectiveRightsTrustee" style="padding-top: 10px; display: inline-block;">
                            <a ng-click="showAdvancedEffectiveRights()" href="javascript:void(0)"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("VIEW_INHERITANCE_DETAILS")) %></a>
                        </div>
                        <div ng-show="allowAdvancedEffectiveRights && showingAdvancedEffectiveRights" style="padding-top: 10px; display: inline-block; font-weight: bold">
                            <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("RIGHTS_INHERITANCE")) %> 
                            (<a ng-click="recalculateAdvancedRights()" href="javascript:void(0)"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("UPDATE")) %></a>)
                        </div>
                    </div>
                    <div class="effectiveRightsLinkCell" id="effectiveRightsExpandCollapse">
                        <div ng-show="showCategories && effectiveRightsTable && effectiveRightsTable.length" style="padding-top: 10px; display: inline-block;">
                            <a ng-click="expandAllEffCategories()" href="javascript:void(0)">{{anyEffCategoriesCollapsed() ? getString('EXPAND_ALL') : getString('COLLAPSE_ALL')}}</a>
                        </div>
                    </div>
                </div>
            </div>
            <div ng-show="!showAccessRights" style="margin-top: 10px;">
                
                <div ng-show="showingAdvancedEffectiveRights" class="effectiveRightsAdvancedSection">
                    <div class="effectiveRightsAdvancedBodyDiv">
                        <span ng-show="!selectedAdvancedEffectiveRight && !calculatingEffectiveRightsDetails" lf-localize="SELECT_A_RIGHT_ABOVE_TO_VIEW_DETAILED_INHERITANCE"></span>
                        <span ng-show="calculatingEffectiveRightsDetails" lf-localize="CALCULATING"></span>
                        <span ng-show="selectedAdvancedEffectiveRight && cachedEffectiveRightsDetails[selectedAdvancedEffectiveRight]" id="advancedEffectiveRightsSpan"></span>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div ng-show="showAccessRights" id="accessRightsOptions2" style="margin-top:20px;margin-bottom:10px;">
        <input type="checkbox" ng-model="curEntryARInfo.inheritParents" data-size="small" ng-disabled="!curEntryARInfo.canWriteSecurity" ng-change="updateInheritedParents()" bootstrap-switch />
        <label ng-if="curEntryARInfo.canWriteSecurity" style="margin-left:10px">
            <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("INHERIT_RIGHTS_FROM_PARENTS_CHKBOX_DESC")) %>
        </label>
        <br />
    </div>
    <div style="padding-bottom: 16px; top:0; padding-top:10px;" ng-show="showAccessRights" class="trusteeAdder">
        <table style="width:100%" ng-if="curEntryARInfo.canWriteSecurity">
            <tr style="width: 100%">
                <td style="width: 90%;">
                    <div class="domainPickerDropDown btn-no-shadow-container" ng-show="showDomainPicker()">
                        <button type="button" class="btn dropdown-toggle" data-toggle="dropdown" lf-bind-aria-label-once="getString('DOMAIN')"> <!-- ng-click="initQuickSearches()-->
                            <svg class="waicon24" wa-icon="arrow-down-solid"></svg>
                        </button>
                        <ul class="dropdown-menu long-dialog-dropdown-menu" role="menu">
                            <li ng-repeat="domain in domainList" role="presentation">
                                <a href="javascript:void(0)" ng-click="chooseDomain(domain)">
                                    <svg ng-if="curDomain == domain" class="waicon20" wa-icon="check-bold"></svg>
                                    <svg ng-if="curDomain != domain" class="waicon20" wa-icon="icon-none"></svg>
                                    <span lf-bind-once="getString(domain)"></span>
                                </a>
                            </li>
                        </ul>
                    </div>
                    <span trustee-picker allow-multiple="false" allow-groups="true" show-arrow="true" ng-model="model.trustee" domain="{{curDomain}}" skip-account-cache-update="true"></span>
                </td>
                <td style="width:10%; padding-left: 5px; padding-right: 5px">
                    <button class="btn btn-primary trusteeSearchButton" aria-disabled="{{!model.trustee || model.trustee.length == 0}}" role="button" tabindex="0" ng-disabled="!model.trustee || model.trustee.length == 0" ng-click="addTrustees(model.trustee)">
                        <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ADD")) %>
                    </button>
                </td>
            </tr>
        </table>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">    
    <button ng-click="saveAndClose();" ng-disabled="!activateSave" class="btn btn-primary" lf-default lf-localize="SAVE"></button>
    <button ng-click="close();" class="btn btn-default" lf-localize="CANCEL"></button>
    <button class="btn btn-link independentHelpButton"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("LEARN_MORE")) %></button>
</asp:Content>

