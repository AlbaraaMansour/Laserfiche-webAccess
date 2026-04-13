<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddRetSchedule.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.AddRetSchedule" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyHeaderPlaceHolder" Runat="Server">
    <div class="AddRetScheduleDialogHeader">
        <ul class="dialogTab nav nav-tabs" id="AddRetScheduleDialogTab" role="tablist">
            <li ng-class="{ active: selectedTab=='general' }" id="generalTabLi" role="tab" aria-selected="{{ selectedTab=='general' }}">
                <a ng-click="selectedTab='general'" href="javascript:void(0)" tabindex="0"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("GENERAL")) %></a>
            </li>
            <li ng-class="{ active: selectedTab=='instructions' }" id="instructionsTabLi" role="tab" aria-selected="{{ selectedTab=='instructions' }}">
                <a ng-click="selectedTab='instructions'" href="javascript:void(0)" tabindex="0"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("INSTRUCTIONS")) %></a>
            </li>
            <li ng-class="{ active: selectedTab=='altInstructions' }" id="altIntrustionsTabLi" role="tab" aria-selected="{{ selectedTab=='altInstructions' }}">
                <a ng-click="selectedTab='altInstructions'" href="javascript:void(0)" tabindex="0"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("MANAGEMENT_ALTERNATE_INSTRUCTIONS")) %></a>
            </li>
        </ul>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="addRetScheduleForm" id="retScheduleForm">
        <label ng-show="false" lf-localize="REQUIRED" id="required"></label>
        <div class="dialog-tab-content">
            <div class="dialog-tab-pane" ng-class="{ active: selectedTab=='general' }" role="tabpanel" style="min-height: 414px;">
                <div class="section" role="document">
                    <div>
                        <label id="name" lf-localize="NAME"></label>
                        <span class="requiredStar">*</span>
                    </div>
                    <div>
                        <input id="retScheduleName" type="text" aria-labelledby="name required" ng-model="RetSchedule.Name" style="width: 100%;" required on-blur-validator override-default="false" />
                    </div>

                    <div>
                        <label id="description" lf-localize="DESCRIPTION"></label>
                    </div>
                    <div>
                        <textarea aria-labelledby="description" style="resize:none; width: 100%; height: 8em" ng-model="RetSchedule.Description" maxlength="1000" ng-maxlength="1000"></textarea>
                    </div>
                </div>
            </div>

            <div class="dialog-tab-pane" ng-class="{ active: selectedTab=='instructions' }" role="tabpanel" style="min-height: 414px;">
                <div class="section" role="document">
                    <div id="retainDurationInput" style="">
                        <span id="durationPrompt"><Lf:Localizer runat="server" Key="MANAGEMENT_RETENTION_DURATION_PROMPT" /></span>
                        <input id="durationPromptInput" aria-labelledby="durationPrompt" type="number" ng-model="RetSchedule.RetentionMonths" />
                    </div>

                    <div style="position: relative;">
                        <div class="management-command-bar">
                            <div>
                                <span>
                                    <Lf:Localizer runat="server" Key="TRANSFERS" />
                                </span>
                                <span ng-hide="transfers.length == 0">
                                    <Lf:Localizer runat="server" Key="TRANSFER_EDIT_PROMPT" />
                                </span>
                                <a href="javascript:void(0)" ng-click="addTransfer()" ng-hide="transfers.length != 0">
                                    <Lf:Localizer runat="server" Key="ADD" />
                                </a>
                            </div>
                            <div management-toolbar tools="retScheduleTools" ng-hide="transfers.length == 0"></div>
                        </div>
                        <div ng-hide="transfers.length == 0" style="height: 224px;">
                            <div class="management-grid" id="TransferGrid" ui-grid="gridOptions"
                                ui-grid-selection ui-grid-cellNav ui-grid-auto-resize ui-grid-resize-columns ui-grid-edit role="grid">
                                <div class="gridEmptyState" ng-show="!loadingGrid && transfers.length == 0">
                                    <div class="gridEmptyStateDiv" lf-localize="MANAGEMENT_EMPTY_STATE"></div>
                                </div>
                                <div class="gridLoadingState" ng-show="loadingGrid">
                                    <span class="gridLoadingStateSpinner">
                                        <i class="icon-spinner icon-spin"></i>
                                    </span>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div>
                        <div class="retentionDiv">
                                <label id="finalDisposition" class="retentionDivLabel" lf-localize="FINAL_DISPOSITION"></label>
                                <select aria-describedby="finalDisposition" ng-model="RetSchedule.FinalDisposition" ng-options="value as getString(key) for (key, value) in DispositionType" 
                                        style="vertical-align: text-bottom;"></select>
                        </div>
                        <div class="retentionDiv">
                            <label for="archiveLocation" class="retentionDivLabel" lf-localize="MANAGEMENT_ARCHIVAL_LOCATION"></label>
                            <select id="archiveLocation" ng-model="RetSchedule.FinalLocationId" ng-options="location.ID as location.Name for (index, location) in RetSchedule.Locations" 
                                        ng-disabled="RetSchedule.FinalDisposition != DispositionType.ACCESSION" ng-required="RetSchedule.FinalDisposition == DispositionType.ACCESSION"></select>
                        </div>
                        <label class="noselect retentionDiv">
                            <input aria-labelledby="retainMetadata" type="checkbox" ng-model="RetSchedule.RetainMetadata" ng-disabled="RetSchedule.FinalDisposition == DispositionType.NONE"/>
                            <span id="retainMetadata"><Lf:Localizer runat="server" Key="MANAGEMENT_RETAIN_METADATA" /></span>
                        </label>
                    </div>

                </div>
            </div>

            <div class="dialog-tab-pane" ng-class="{ active: selectedTab=='altInstructions' }" role="tabpanel" style="min-height: 414px;">
                <div class="section" role="document">
                    <label class="noselect management-line">
                        <input id="altScheduleInput" type="checkbox" ng-model="RetSchedule.HasAlternateSchedule"/>
                        <Lf:Localizer runat="server" Key="MANAGEMENT_ENABLE_ALT_RETENTION" />
                    </label>
                    <div class="sub-section" style="font-size: 12px;">
                        <Lf:Localizer runat="server" Key="MANAGEMENT_ENABLE_ALT_RETENTION_PROMPT" />
                    </div>
                    <div class="sub-section">
                        <div class="selection-row">
                                <label for="event" class="retentionDivLabel"><Lf:Localizer runat="server" Key="EVENT" /></label>
                                <select id="event" ng-model="RetSchedule.AltEvent" ng-options="event for event in RetSchedule.Events"
                                        ng-disabled="!RetSchedule.HasAlternateSchedule" ng-required="RetSchedule.HasAlternateSchedule"></select>
                        </div>
                        <div class="selection-row">
                                <label for="retSchedule" class="retentionDivLabel"><Lf:Localizer runat="server" Key="RETENTION_SCHEDULE" /></label>
                                <select id="retSchedule" ng-model="RetSchedule.AltScheduleID" ng-options="schedule.ID as schedule.Name for (index, schedule) in RetSchedule.Schedules" 
                                        ng-disabled="!RetSchedule.HasAlternateSchedule" ng-required="RetSchedule.HasAlternateSchedule"></select>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="addRetScheduleForm.$invalid || !loginInfo.ManageRM" lf-localize="OK" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
