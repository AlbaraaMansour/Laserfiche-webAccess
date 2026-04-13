<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="StampManager.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Annotations.StampManager" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content4" ContentPlaceHolderID="StylePlaceHolder" Runat="Server">
    <style type="text/css">

.StampManagerDialog .dropdown-button {
    border: 1px solid #e5e5e5;
    border-radius: 2px;
    padding: 3px 10px 4px;
    display: inline-block;
    margin-right: 5px;
}
.StampManagerDialog .dropdown-button:focus {
    border: 1px solid #37b3e6;
}
.StampManagerDialog .dropdown-button:hover {
    border: 1px solid lightgray;
    background-color: lightgray;
}
.StampManagerDialog .dropdown-toggle {
    width: 250px;
}
.StampManagerDialog .dropdown-dialog {
    display: block;
    padding: 15px;
    white-space: nowrap;
    z-index: 1001;
    margin-left: -1px;
}
.StampManagerDialog .dropdown-button .dropdown-text {
  display: inline-block;
  width: 200px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  position: relative;
}

.StampManagerDialog .dropdown-button b {
  float: right;
}

.StampManagerDialog .dropdown-container {
    position: relative;
}
.StampManagerDialog .dropdown-container li.selected
{
    background-color: #fff8d8;
}
.StampManagerDialog .dropdown-container:hover {
    cursor: pointer;
}

.StampManagerDialog .dropdown-menu .divider {
    margin: 0 0 9px 0 !important;
}

.StampManagerDialog .dropdown-container li > a:hover > [class^="icon-"],
.StampManagerDialog .dropdown-container li > a:focus > [class^="icon-"],
.StampManagerDialog .dropdown-container li > a:hover > [class*=" icon-"],
.StampManagerDialog .dropdown-container li > a:focus > [class*=" icon-"],
.StampManagerDialog .dropdown-container > .active > a > [class^="icon-"],
.StampManagerDialog .dropdown-container > .active > a > [class*=" icon-"] {
  background-image: url("../img/glyphicons-halflings-white.png");
}
.StampManagerDialog .dropdown-container li > a {
  display: block;
  padding: 3px 20px;
  clear: both;
  font-weight: normal;
  line-height: 20px;
  color: #333333;
  white-space: nowrap;
  text-decoration: none;
  border-left: none;
  border-right: none;
}

.StampManagerDialog .dropdown-container li > a:hover,
.StampManagerDialog .dropdown-container li > a:focus {
    background-color: var(--lfRowSelected);
    background-image: none;
    color: #333;
    text-decoration: none;
    border-left: none;
    border-right: none;
}

.StampManagerDialog .listItem
{
}

.StampManagerDialog .listItem :hover
{
    background-color: #86ddf1;
}

.StampManagerDialog .dialog
{
    border: 1px solid #ddd;
    padding: 10px;
    background-color: white;
    min-width: 200px;
    border-radius: 4px;
}

.StampManagerDialog .dialog .btn-row
{
    text-align: right;
}

.StampManagerDialog .modal-body {
    overflow: visible;
}

.buttonContainer {
    display: inline;
    position: relative;
    top: -5px;
}
.ltr .buttonContainer {
    left: 80px;
}
.rtl .buttonContainer {
    right: 80px;
}
#stampSelection,
ColorMenu,
.stamp-selection-btn {
    margin-top: -4px;
} 

</style>
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section StampManagerDialog">
        <div class="table-container">
            <div class="table-row">
                <div class="table-cell">
                    <Lf:Localizer runat="server" Key="SELECT_STAMP_FROM" />
                </div>
                <div class="table-cell">
                    <span class="dropdown-button dropdown-container dropdown-toggle" id="stampSelection" ng-click="toggleSelection()" click-outside="selectVisible = false" tabindex="0" role="button" ng-enter="toggleSelection()" style="margin-bottom: 10px;">
                        <span class="dropdown-text">{{(stampSelection && stampSelection.StampName) || getString("SELECT_STAMP_DROPDOWN_DEFAULT")}}</span>
                        <b class="caret" style="margin-top: 8px"></b>
                        <span ng-show="selectVisible" class="in-place-form" ng-class="{'dropdown-dialog': true, 'dropdown-menu': true, 'force-left': false}" ng-click="$event.stopPropagation();">
                            <input type="text" ng-model="searchString" style="padding-left: 24px;" placeholder="{{::getString('SEARCH_STAMPS')}}"/>
                            <div class="icon-search input-icon" style="margin-top: 18px; margin-left: 16px"></div>
                            <div style="overflow-x: hidden; height: 225px;" tabindex="0" id="scrollContainer" ng-keydown="handleListKeydown($event)" >
                                <label class="bpMinorLabel" style="margin-top: 10px"><Lf:Localizer runat="server" Key="MOST_RECENT_STAMPS" /></label>
                                <ul style="margin: 0px; padding: 0;">
                                    <li ng-repeat="stamp in filteredRecentStampList = (recentStampList | filter:{StampName: searchString})" class="listItem" ng-class="{'selected': stamp == stampSelection}" style="list-style-type: none;">
                                        <a role="menuitem" tabindex="-1"  id="listedStamp_{{$index}}" ng-click="selectStamp(stamp);" ng-keydown="handleStampKeydown($event, $index, stamp)">{{stamp.StampName}}</a>
                                    </li>
                                </ul>

                                <div class="divider"></div>

                                <div ng-show="alphabetize">
                                    <ul style="margin: 0px; padding: 0;">
                                        <li ng-repeat="stamp in filteredStampList = (stampList | filter:{StampName: searchString})" class="listItem" ng-class="{'selected': stamp == stampSelection}" style="list-style-type: none; max-width: 200px">
                                            <a role="menuitem" tabindex="-1" id="listedStamp_{{filteredRecentStampList.length + $index}}" ng-click="selectStamp(stamp);"
                                                ng-keydown="handleStampKeydown($event, filteredRecentStampList.length + $index, stamp)">{{stamp.StampName}}</a>
                                        </li>
                                    </ul>
                                </div>

                                <div ng-show="!alphabetize">
                                    <div ng-click="personalCollapse = !personalCollapse" class="collapsable bpMinorLabel" ng-show="(stampList | filter:{StampName: searchString} | filter:{IsPublic: false}).length">
                                        <i  lf-sprite="assets/images/newdoc_sprite.png" class="icon-expand" ng-class="{bpCollapsed: personalCollapse, bpExpanded: !personalCollapse}"></i>
                                        <span class="bpMinorLabel" style="vertical-align: bottom;"><Lf:Localizer runat="server" Key="PERSONAL_STAMPS" /></span>
                                    </div>
                                    <ul style="margin: 0px;" ng-show="!personalCollapse">
                                        <li ng-repeat="stamp in filteredPersonalStampList = (stampList | filter:{StampName: searchString} | filter:{IsPublic: false})" ng-class="{'selected': stamp == stampSelection}" class="listItem" style="list-style-type: none;">
                                            <a role="menuitem" tabindex="-1" id="listedStamp_{{filteredRecentStampList.length + $index}}" ng-click="selectStamp(stamp);" 
                                                ng-keydown="handleStampKeydown($event, filteredRecentStampList.length + $index, stamp)">{{stamp.StampName}}</a>
                                        </li>
                                    </ul>
                                    <div ng-click="publicCollapse = !publicCollapse" class="collapsable" ng-show="(stampList | filter:{StampName: searchString} | filter:{IsPublic: true}).length">
                                        <i  lf-sprite="assets/images/newdoc_sprite.png" class="icon-expand" ng-class="{bpCollapsed: publicCollapse, bpExpanded: !publicCollapse}"></i>
                                        <span class="bpMinorLabel" style="vertical-align: bottom;"><Lf:Localizer runat="server" Key="PUBLIC_STAMPS" /></span>
                                    </div>
                                    <ul style="margin: 0px;" ng-show="!publicCollapse">
                                        <li ng-repeat="stamp in filteredPublicStampList = (stampList | filter:{StampName: searchString} | filter:{IsPublic: true})" ng-class="{'selected': stamp == stampSelection}" class="listItem" style="list-style-type: none;">
                                            <a role="menuitem" tabindex="-1" id="listedStamp_{{filteredPersonalStampList.length + filteredRecentStampList.length + $index}}" ng-click="selectStamp(stamp);" 
                                                ng-keydown="handleStampKeydown($event, filteredPersonalStampList.length + filteredRecentStampList.length + $index, stamp)">{{stamp.StampName}}</a>
                                        </li>
                                    </ul>
                                </div>
                            </div>
                            <div class="divider"></div>
                            <label><input type="checkbox" ng-model="alphabetize" /><Lf:Localizer runat="server" Key="DISPLAY_STAMP_ALPHABETICAL" /></label>
                        </span>
                    </span>
                    <Lf:LocalizedButton ng-click="newStamp()" class="btn btn-primary stamp-selection-btn" runat="server" LabelKey="PLUS_NEW_STAMP" />
                </div>
            </div>
            <div class="table-row" ng-show="getRowVisible()">
                <div class="table-cell"></div>
                <div class="table-cell">
                    <div style="color: #888; font-size: 12px;"><Lf:Localizer runat="server" Key="STAMP_TYPE_PROMPT" /> {{ stampSelection.PublicLabel }}
                    <div class="btn-no-shadow-container buttonContainer">
                        <button ng-click="showRename()" title='{{::getString("RENAME_STAMP")}}' class="btn tbButton iconography-primary" ng-class="{inactive: !rename, active: rename}">
                            <svg class="waicon18" wa-icon="rename" />
                        </button>
                        <div ng-show="rename" style="position: absolute; z-index: 100; right: 32px;" click-outside="rename = false" filter="rename" class="dialog">
                            <input type="text" ng-model="newName" style="width: 100%;">
                            <div class="btn-row block">
                                <Lf:LocalizedButton class="btn btn-primary btn-sm" ng-click="closeRename()" LabelKey="OK" runat="server" />
                            </div>
                        </div>
                        <button ng-click="showDelete()" title='{{::getString("DELETE_STAMP")}}' class="btn tbButton iconography-primary" ng-class="{inactive: !deleteVis, active: deleteVis}">
                            <svg class="waicon18" wa-icon="delete" />
                        </button>
                        <div ng-show="deleteVis" style="position: absolute; z-index: 100; line-height: 20px; right: 0px;" click-outside="deleteVis = false" filter="deleteVis" class="dialog">
                            <!--{{::getString("STAMP_DELETE_CONFIRM")}} '{{ stampSelection.StampName }}'.-->
                            <div>{{stampConfirmMessage}}</div>
                            <div class="btn-row block">
                                <Lf:LocalizedButton class="btn btn-danger btn-sm" ng-click="closeDelete()" LabelKey="DELETE" runat="server" />
                                <Lf:LocalizedButton class="btn btn-sm" ng-click="deleteVis = false" LabelKey="CANCEL" runat="server" />
                            </div>
                        </div>
                    </div>
                    <div style="display: inline; float: right;">                        
                    </div>
                </div>
                </div>
            </div>
            <div class="table-row">
                <div class="table-cell">
                    <Lf:Localizer runat="server" Key="SELECT_STAMP_COLOR_FROM" />
                </div>
                <div class="table-cell">
                    <span color-selector params="stampColorParams" label="SELECT_STAMP_COLOR_FROM"></span>
                </div>
            </div>
        </div>
    </div>    

    <div class="section" style="height: 250px; border: 1px solid #ddd; margin-left: auto; margin-right: auto; background-color: #fff;">
        <div class="font-color-empty empty" style="margin: auto; position: relative; top: 45%;" ng-style="{'display': (previewUrl && 'none') || 'table'}">{{::getString("SELECT_STAMP_SEE_PREVIEW")}}</div>
        <div ng-hide="!previewUrl" ng-style="divStyle" style="margin: auto;">
            <img ng-src="{{previewUrl}}" style="max-width: 100%; max-height: 100%;" lf-load="previewLoaded" />
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="apply()" class="btn btn-primary" ng-disabled="!allowApply" LabelKey="APPLY_STAMP" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="close(null)" class="btn btn-default" LabelKey="CLOSE" />
</asp:Content>