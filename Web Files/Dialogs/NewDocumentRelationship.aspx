<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="NewDocumentRelationship.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.NewDocumentRelationship" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="NewDocumentRelationshipForm">
        <div class="section">
             <div>
                <label for="relationshipDropdown" class="general-padding-right"><Lf:Localizer runat="server" Key="RELATIONSHIP_TYPE_PROMPT" /><span ng-show="editMode">:</span></label>
                <select ng-show="!editMode" id="relationshipDropdown" ng-disabled="editMode" ng-options="link.name for link in linkTypes" ng-model="currentLinkType"></select>
                <span ng-show="editMode">{{currentLinkType.name}}</span>
            </div>
            <div class="entryListingPicker">
                <div entry-listing-picker class="use-background-color"  repository="{{repository}}" selected-entry="selectedEntry" selected-breadcrumb="selectedBreadcrumb" entry-id="{{startId}}" edit-mode="editMode" other-entry-id="{{otherEntryId}}"></div>
            </div>

            <div tabindex="0" ng-show="!editMode" ng-click="toggleProperties()" ng-keypress="{32: $event.which == 32 && toggleProperties() }" >
                <label ng-show="!showProperties" class="noselect" style="cursor:pointer;color:#005bae;font-weight:600;">
                    <svg wa-icon="arrow-right" class="waicon18"></svg>
                    <span lf-localize="SHOW_CUSTOM_PROPERTIES_OPTIONAL"></span>
                </label>
                <label ng-show="showProperties" class="noselect" style="cursor:pointer;color:#005bae;font-weight:600">
                    <svg wa-icon="arrow-down" class="waicon18"></svg>
                    <span lf-localize="HIDE_CUSTOM_PROPERTIES_OPTIONAL"></span>
                </label>
            </div>

             <table class="propertyTable" ng-class="{'editMode':editMode}" ng-show="showProperties">
                <tr>
                    <th class="firstHeader">
                        <label style="font-weight:bold" lf-localize="NAME"></label>
                    </th>
                    <th class="secondHeader">
                        <label style="font-weight:bold" lf-localize="VALUE"></label>
                    </th>
                    <th class="thirdHeader"></th>
                </tr>
                <tr ng-repeat="obj in properties">
                    <td>
                        <input class="propertyInput" type="text" ng-model="obj.key" maxlength="200" ng-maxlength="200" on-blur-validator required override-default="false" />
                    </td>
                    <td>
                        <input class="propertyInput" type="text" ng-model="obj.value" maxlength="800" ng-maxlength="800" on-blur-validator required override-default="false" />
                    </td>
                    <td>
                        <button class="propertyInput btn iconography-primary" lf-localize-aria-label="REMOVE" ng-click="removeProperty(obj)" uib-tooltip="{{::getString('REMOVE')}}" uib-tooltip-placement="bottom" uib-tooltip-animation="false">
                            <svg class="waicon18" wa-icon="remove"></svg>
                        </button>
                    </td>
                </tr>
            </table>
            <div ng-show="showProperties">
                <a href="" ng-click="addProperty()" lf-localize="ADD_CUSTOMPROPERTY"></a>
            </div>
        </div>
    </form>
</asp:Content>    

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="saveClick()" ng-disabled="NewDocumentRelationshipForm.$invalid || (!selectedEntry && !editMode)" class="btn btn-primary" LabelKey="SAVE" lf-default/>
    <Lf:LocalizedButton runat="server" ng-click="cancelClick()" class="btn btn-default" LabelKey="CANCEL"/>
</asp:Content>