<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EditFreeze.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.EditFreeze" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>
<%@ Import Namespace="Laserfiche.WebAccess.Resources" %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="editFreezeForm">
        
        <label ng-show="false" lf-localize="REQUIRED" id="required"></label>
        <div class="section" role="document" style="min-height: 200px;">
            <div>
                <label for="reason" lf-localize="FREEZE_REASON"></label>
            </div>
            <div>
                <textarea id="reason" style="resize:none; width: 100%; height: 5em" ng-model="reason" maxlength="400" ng-maxlength="400"></textarea>
            </div>
            <div>
                <label for="type" lf-localize="FREEZE_DATE"></label>
            </div>
            <div>
                <input type="text" datetime-picker date="true" time="false" ng-model="freezeDate" ng-disabled="true" />
            </div>
            <div>
                <label for="type" lf-localize="DUE_DATE_OPTIONAL"></label>
            </div>
            <div>
                <input type="text" datetime-picker date="true" time="false" lower-bound="dueDateLowerBound" ng-model="expectedEndDate" ng-model-options="{ updateOn: 'keydown' }" on-blur-validator />
            </div>
            <div>
                <a href="javascript:void(0)" class="btn-link ViewEntriesLink" aria-role="button" tabindex="0" ng-click="performEntrySearchForFreeze()">
                    <span lf-localize="VIEW_ENTRIES"></span>
                </a>
            </div>

        </div>
    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="saveClick()" ng-disabled="editFreezeForm.$invalid || !loginInfo.ManageRM" lf-localize="SAVE" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
