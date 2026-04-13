<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddCutoff.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.AddCutoff" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>
<%@ Import Namespace="Laserfiche.WebAccess.Resources" %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="addCutoffForm">
        <label ng-show="false" lf-localize="REQUIRED" id="required"></label>
        <div role="document" style="min-height: 570px;">
            <table>
                <div class="dialog-section">
                    <div>
                        <label id="name" lf-localize="NAME"></label>
                        <span class="requiredStar">*</span>
                    </div>
                    <input aria-labelledby="name required" type="text" ng-model="Cutoff.Name" required on-blur-validator override-default="false" />
                </div>
            
                <div class="dialog-section">
                    <div>
                        <label for="description" lf-localize="DESCRIPTION"></label>
                    </div>
                    <textarea id="description" style="resize:none; width: 100%; height: 5em" ng-model="Cutoff.Description" maxlength="1000" ng-maxlength="1000"></textarea>
                </div>

                <div class="dialog-section">
                    <div>
                        <label for="type" lf-localize="TYPE"></label>
                    </div>

                    <div style="margin-bottom: 10px;">
                        <select id="type" ng-model="Cutoff.Type" ng-options="value as getString(key.toUpperCase()) for (key, value) in WebRetentionType" style="width: 100%"></select>
                    </div>

                    <div>
                        <div class="optional-section" ng-show="Cutoff.Type == WebRetentionType.Time || Cutoff.Type == WebRetentionType.TimeAndEvent">
                            <div>
                                <label for="cycle" lf-localize="CYCLE"></label>
                            </div>
                            <select id="cycle" ng-model="Cutoff.CycyleId" ng-options="value.ID as getCycleName(value) for (key, value) in Cutoff.Cycles"></select>
                        </div>

                        <div class="optional-section" ng-show="Cutoff.Type == WebRetentionType.Interval || Cutoff.Type == WebRetentionType.IntervalAndEvent">
                            <div style="vertical-align: bottom;">
                                <label id="interval1" lf-localize="INTERVAL"></label>
                            </div>
                            <div>
                                <input type="number" aria-labelledby="interval1 interval2" ng-model="Cutoff.Interval" style="width: 64px; vertical-align: bottom;" ng-required="Cutoff.Type == WebRetentionType.Interval || Cutoff.Type == WebRetentionType.IntervalAndEvent"/>
                                &nbsp;
                                <label id="interval2" lf-localize="MONTHS_UPPERCASE"></label>
                            </div>
                        </div>
                    
                        <div class="optional-section" ng-show="Cutoff.Type == WebRetentionType.LinkedDisposition">
                            <div class="section-row">
                                <div>
                                    <label for="docRelationship" lf-localize="DOCUMENT_RELATIONSHIP"></label>
                                </div>
                                <select id="docRelationship" ng-model="Cutoff.TriggerLinkType" ng-options="value.ID as getDocRelationName(value) for (key, value) in Cutoff.DocLinks"></select>
                            </div>

                            <div class="section-row">
                                <div>
                                    <label for="linkAction" lf-localize="LINKED_DOCUMENT_ACTION"></label>
                                </div>
                                <select id="linkAction" ng-model="Cutoff.LinkAction" ng-options="value as getString('MANAGEMENT_ACTION_' + key.toUpperCase()) for (key, value) in applicableAction"></select>
                            </div>

                            <div class="section-row" ng-show="Cutoff.LinkAction == WebRetentionTriggerAction.Transfer">
                                <div>
                                    <label for="location" lf-localize="LOCATION"></label>
                                </div>
                                <select id="location" ng-model="Cutoff.TriggerLocation" ng-options="value.ID as value.Name for (key, value) in Cutoff.Locations"></select>
                            </div>
                        </div>

                        <div class="optional-section" ng-show="Cutoff.Type == WebRetentionType.Event || Cutoff.Type == WebRetentionType.TimeAndEvent || Cutoff.Type == WebRetentionType.IntervalAndEvent">
                            <div>
                                <label id="addEvent" lf-localize="MANAGEMENT_ADD_EVENT"></label>
                            </div>
                            <div class="radio-button-group">
                                <label class="noselect management-line" aria-labelledby="addEvent">
                                    <input type="radio" ng-value="true" ng-model="Cutoff.IsTriggerWithAnyEvent" />
                                    <span><%= StringTable.GetString("MANAGEMENT_ANY_EVENT")%></span>
                                </label>
                                <label class="noselect management-line" aria-labelledby="addEvent">
                                    <input type="radio" ng-value="false" ng-model="Cutoff.IsTriggerWithAnyEvent" />
                                    <span><%= StringTable.GetString("MANAGEMENT_ALL_EVENT")%></span>
                                </label>
                            </div>

                            <div class="dropdown select-event-dropdown" id="SelectEventDropdown">
                                <a class="dropdown-toggle fake-select" role="button" type="button" data-toggle="dropdown" id="selectEventButton" tabindex="0" href="javascript:void(0);">
                                    <div class="select-event-name"><%= StringTable.GetString("MANAGEMENT_SELECT_EVENT") %></div>
                                    <div class="dropdownArrow" style="display: inline-block">
                                        <svg class="waicon16" wa-icon="arrow-down-solid-narrow"></svg>
                                    </div>
                                </a>
                                <ul class="dropdown-menu long-dialog-dropdown-menu" role="menu" aria-labelledby="selectEventButton" id="selectEventList">
                                        <li role="presentation" ng-repeat="event in Cutoff.Events">
                                        <a role="menuitem" href="javascript:void(0);" ng-click="toggleSelectEvent($event, event)" ng-keypress="{32: $event.which == 32 && toggleSelectEvent($event, event) }" aria-checked="{{eventSelected(event)}}" tabindex="-1">
                                            <svg ng-if="eventSelected(event)" class="waicon22" wa-icon="checkbox-checked"></svg>
                                            <svg ng-if="!eventSelected(event)" class="waicon22" wa-icon="checkbox"></svg>
                                            {{event.Name}}
                                        </a>
                                    </li>
                                </ul>
                            </div>

                            <div id="selectedEventList">
                                <div class="list-row" ng-repeat="event in Cutoff.Events" ng-if="eventSelected(event)">
                                    <div class="list-content" lf-overflow-tooltip="{{event.Name}}">
                                        {{event.Name}}
                                    </div>
                                    <div class="list-icon" ng-click="toggleSelectEvent($event, event)" tabindex="0" role="button" style="top: 4px;" ng-keypress="{13: $event.which == 13 && toggleSelectEvent($event, event)}">
                                        <svg class="waicon18 remove-circle" wa-icon="cancel-bleach" lf-localize-title="REMOVE"></svg>
                                    </div>
                                </div>
                            </div>

                            <div style="margin-top: 8px;">
                                <a class="btn-link" href="javascript:void(0);" ng-click="createNewEvent()" lf-localize="MANAGEMENT_CREATE_NEW_EVENT"></a>
                            </div>
                        </div>
                    </div>
                </div>
            </table>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="addCutoffForm.$invalid || !loginInfo.ManageRM" lf-localize="OK" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
