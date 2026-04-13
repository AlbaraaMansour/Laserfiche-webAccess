<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ImportBriefcaseTemplateMatchingDialog.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ImportBriefcaseTemplateMatchingDialog" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">

    <form name="briefcaseTemplateForm">
    <div class="section briefcaseTemplateMatchDialog" id="briefcaseTemplateMatchDialog">
        <div class="table-container">
            <div class="table-row">
                <div class="table-cell">
                    <label><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("TEMPLATE_FROM_BRIEFCASE")) %></label>
                </div>
                <div class="table-cell">
                    <label><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("SELECT_MATCHED_TEMPLATE")) %></label>
                </div>
                <div class="table-cell" style="text-align: center;">
                    <label><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("IGNORE_FIELD_DATA")) %></label>
                </div>
            </div>
            <div class="table-row" style="height: 50px;" ng-repeat="briefcaseTemplate in options.BriefcaseInfo" >
                <div class="table-cell">
                    <span class="briefcaseTemplateName">{{briefcaseTemplate.briefcaseTemplateName}}</span>
                </div>
                <div class="table-cell">
                    <span ng-show="options.ignoreAll || briefcaseTemplate.ignoreAll" lf-localize="NONE_PARENTHESES"></span>
                    <span ng-hide="options.ignoreAll || briefcaseTemplate.ignoreAll">
                        <select class="form-control" ng-show="!isNewTemplate($index)" ng-model="briefcaseTemplate.matchTemplate" ng-change="briefcaseTemplateChanged($index)">
                            <option value="" ng-if="briefcaseTemplate.validTemplateNames.length == 0">{{::getString("NONE_PARENTHESES")}}</option>
                            <option ng-repeat="matchedTemplate in briefcaseTemplate.validTemplateNames" value="{{matchedTemplate}}" role="option">{{matchedTemplate}}</option>
                            <option ng-if="options.canCreateTemplate" class="briefcaseAddTemplateOption"> + {{::getString("ADD_TEMPLATE")}}</option>
                        </select>
                        <span ng-show="isNewTemplate($index) && briefcaseTemplate.matchTemplate.length > 0">
                            <button ng-click="renameMatchTemplate($index)" class="btn-link">{{briefcaseTemplate.matchTemplate}}</button>
                            <span ng-show="briefcaseTemplate.validTemplateNames.length > 0" ng-click="removeMatchTemplate($index)" class="btn" style="float: right">
                                <svg class="waicon18" wa-icon="delete"></svg>
                            </span>
                        </span>
                    </span>
                </div>
                <div class="table-cell" style="text-align: center;">
                    <input type="checkbox" ng-model="briefcaseTemplate.ignoreAll" id="ignoreTemplateData{{$index}}" data-size="small" data-on-text="YES_UPPERCASE" data-off-text="NO_UPPERCASE"
                         ng-disabled="options.ignoreAll || ((briefcaseTemplate.validTemplateNames.length == 0) && !options.canCreateTemplate)" />
                </div>
            </div>
        </div>
    </div>

    <br /><br />

    <label><input type="checkbox" ng-model="options.ignoreAll" ng-disabled="options.forceIgnoreAll"/><%= Laserfiche.WebAccess.Resources.StringTable.GetString("IGNORE_ALL_FIELD_DATA_IN_THIS_BRIEFCASE") %></label>
    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="ok()"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("OK") %></button>
    <button class="btn btn-default" ng-click="cancel()"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("CANCEL") %></button>
</asp:Content>