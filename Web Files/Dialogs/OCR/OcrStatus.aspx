<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="OcrStatus.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.OCR.OcrStatus" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">

    <div class="section" ng-show="hasErrors">
        <div class="alert alert-danger">
            {{ errorMessage }}
        </div>
    </div>    

    <div class="section" ng-hide="hasErrors">
        <div ng-show="ocrJobData.length > 0">
            <div ng-show="(ocrJobData | filter:impededFilter).length > 0" class="alert alert-danger alert-dismissable block">
                {{ (ocrJobData | filter:impededFilter).length }}&nbsp{{getString("OCR_JOBS_IMPEDED")}}.
                <button type="button" class="close" data-dismiss="alert" aria-hidden="true">&times;</button>
            </div>
            <div ng-show="(ocrJobData | filter:failedFilter).length > 0" class="alert alert-danger alert-dismissable block">
                {{ (ocrJobData | filter:failedFilter).length }}&nbsp{{getString("OCR_JOBS_FAILED")}}.
                <button type="button" class="close" data-dismiss="alert" aria-hidden="true">&times;</button>
            </div>
            <div class=" block">
                <span class="totalJobsLabel">{{getString("TOTAL_JOBS")}}&nbsp<b>{{ocrJobData.length}}</b></span>
                <span class="explanation">{{getString("ACTIVITY_IN_THE_LAST")}}&nbsp{{statusTimespan}}</span>
            </div>
        </div>
        <div style="position:relative;" ng-show="ocrJobData.length > 0">
            <span class="statusFilterLabel">{{getString("STATUS_FILTER")}}</span>
            <input type="checkbox" ng-model="statusFilter.completed" id="statusFilterCompleted" /><label for="statusFilterCompleted" class="filterLabel"><Lf:Localizer runat="server" Key="COMPLETED" /></label>
            <input type="checkbox" ng-model="statusFilter.inProgress" id="statusFilterInProgress" /><label for="statusFilterInProgress"  class="filterLabel"><Lf:Localizer runat="server" Key="IN_PROGRESS" /></label>
            <input type="checkbox" ng-model="statusFilter.impeded" id="statusFilterImpeded" /><label for="statusFilterImpeded"  class="filterLabel"><Lf:Localizer runat="server" Key="IMPEDED" /></label>
            <input type="checkbox" ng-model="statusFilter.fail" id="statusFilterFail" /><label for="statusFilterFail"><Lf:Localizer runat="server" Key="FAILED" /></label>

            <button class="btn tbButton" ng-click="refresh()" ng-show="!refreshing" class="OcrRefresh">
                <svg class="waicon18" wa-icon="refresh" style="fill:#646464"></svg>
            </button>
            <span class="btn tbButton" ng-show="refreshing" class="OcrRefresh">
                <i class="icon-spinner-small icon-spin"></i>
                <!-- .icon-spinner-small -->
            </span>
        </div>

        <div ng-show="ocrJobData.length == 0" class="font-color-empty empty">
           {{getString("OCR_NO_JOBS")}}
        </div>

        <div ng-show="ocrJobData.length > 0" class="ocrStatusContainer outerTableBorder">
            <table class="table table-hover table-condensed">
                <thead>
                <tr class="tableHeaderRow">
                    <th id="TableStatusHeader" style="text-align: center" width="{{ headerWidths.Status }}">{{getString("STATUS")}}</th>
                    <th id="TableStatusTime"   width="{{ headerWidths.Time }}">{{getString("TIME")}}</th>
                    <th id="TableStatusDuration" width="{{ headerWidths.Duration }}">{{getString("DURATION")}}</th>
                    <th id="TableStatusTotalPages" width="{{ headerWidths.TotalPages }}">{{getString("TOTAL_PAGES")}}</th>
                    <th id="TableStatusJobID" width="{{ headerWidths.JobID }}">{{getString("JOB_ID")}}</th>
                </tr>
                </thead>
                <tbody>
                <tr ng-show="((ocrJobData | filter:rowFilterFn).length) == 0">
                    <td colspan="5" class="hasRowSpan">
                        <div class="font-color-empty empty">
                            {{getString("OCR_NO_MATCH")}}
                        </div>
                    </td>
                </tr>
                <tr ng-repeat-start="ocrJob in ocrJobData | filter:rowFilterFn" ng-click="onRowClicked(ocrJob.jobNo)" class="rowListing" ng-class="{ rowSelected : ocrJob.isShowing }" 
                    uib-tooltip="{{ocrJob.documents + ' ' + getString('OCR_DOCUMENTS_TOTAL')}}" uib-tooltip-placement="top" uib-tooltip-append-to-body="true" uib-tooltip-animation="false">
                    <td align="center">
                        <svg class="waicon24" wa-icon="{{getStatusIconSrc(ocrJob.status)}}" title="{{ getStatusIconTitle(ocrJob.status) }}"></svg>

                        <%--<img ng-src="{{ getStatusIconSrc(ocrJob.status) }}" title="{{ getStatusIconTitle(ocrJob.status) }}" />--%>
                    </td>
                    <td>{{ ocrJob.datetime }}</td>
                    <td>{{ ocrJob.duration }}</td>
                    <td>{{ ocrJob.pages }}</td>
                    <td>{{ ocrJob.jobNo }}</td>
                </tr>
                <tr ng-repeat-end="" ng-show="ocrJob.isShowing" >
                    <td colspan="5" class="hasRowSpan">
                        <div style="padding-left:60px;">

                            <div ng-show="!ocrJob.hasDocumentsInList" ng-class="'explanation'">
                                {{getString("OCR_NO_DOCUMENTS")}}
                            </div>

                            <div ng-show="ocrJob.hasDocumentsInList">
                                <table class="table borderless transparentbackground">
                                    <tr ng-repeat="docName in ocrJob.docNames track by $index">
                                        <td  class="hasRowSpan">
                                            <div ng-class="'docName'">{{ docName }}</div>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </div>
                    </td>
                  </tr>
                  </tbody>
            </table>
        </div>

    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-primary" LabelKey="CLOSE" />
</asp:Content>