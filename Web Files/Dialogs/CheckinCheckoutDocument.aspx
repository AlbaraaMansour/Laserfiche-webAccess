<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="CheckinCheckoutDocument.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.CheckinCheckoutDocument" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form novalidate name="cicoForm" role="document">
        <div class="alert alert-info section" ng-show="checkinMode && (requiresUpload || downloadedEdocOnCheckout) && !completed && !bypassUpload" id="UploadDirectionsDiv">
            <%= Laserfiche.WebAccess.Resources.StringTable.GetString("UPLOAD_FILE_TO_CHECK_IN")%>
        </div>

        <div class="section" ng-show="checkinMode && !bypassUpload" >
            <div class="table-container">
                <div class="table-row">
                    <div class="table-cell">
                        <%= Laserfiche.WebAccess.Resources.StringTable.GetString("FILE_UPLOAD")%>
                    </div>
                    <div class="table-cell" id="CheckinUploader">
                        <div upload class="fileUploader" url="uploadUrl" data-auto-upload="true" role="form" aria-labelledby="UploadDirectionsDiv"></div>
                        <div style="color: #555;" ng-style="completed && {'margin-top':0}">
                            <span ng-hide="!completed">
                                <img ng-src="{{iconUrl}}" ng-show="iconUrl.length > 0" /><span aria-live="polite" aria-relevant="text" aria-atomic="true">{{filename}} - {{prettyFilesize}}</span>
                            </span>

                            <span ng-hide="completed" class="explanation">
                                <%= Laserfiche.WebAccess.Resources.StringTable.GetString("NO_FILE_SELECTED") %>
                            </span>

                            <div class="ErrorMessage block" ng-show="errorMessage">{{errorMessage}}</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="section" ng-show="checkinMode && (requiresUpload || downloadedEdocOnCheckout) && hasEdoc" aria-labelledby="CheckinOptionsLabel">
            <label><input type="checkbox" ng-model="bypassUpload"/><%= Laserfiche.WebAccess.Resources.StringTable.GetString("BYPASS_UPLOAD_IN_CHECKIN")%></label>
        </div>

        <div class="section" ng-show="checkinMode && !versionControlled" aria-labelledby="CheckinOptionsLabel">
            <label class="block" id="CheckinOptionsLabel"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("WHAT_TO_DO_WITH_CHANGES_QUESTION")%></label>
            <label class="block" ng-repeat="checkinOption in checkinTypes"><input type="radio" name="radioCheckinType" ng-disabled="!selectEnabled" ng-model="data.checkinType" value="{{checkinOption.value}}" /> {{checkinOption.name}}</label>
        </div>

        <div class="section" ng-show="checkoutMode || (checkinMode && (data.checkinType == 0)) || (checkinMode && versionControlled)">
            <div ng-show="checkoutMode || (checkinMode && (data.checkinType == 0))">
                <label class="block" ng-show="checkinMode && versionControlled"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("VERSION_COMMENTS")%></label>
                <label class="block" ng-show="!checkinMode || !versionControlled"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("COMMENTS_PROMPT")%></label>                
                <textarea class="block" name="versionComment" ng-model="versionComment" ng-maxlength="800" style="width: 100%; height: 80px;" maxlength="800" placeholder="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("VERSION_COMMENTS_PLACEHOLDER_TEXT") %>"></textarea>
                <div class="block error" ng-show="cicoForm.versionComment.$error.maxlength" class="error"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("INVALID_VERSION_COMMENT_LENGTH_ERROR")%></div>
            </div>
            <div ng-model="versionCommentError" ng-show="versionCommentError.length" class="ErrorMessage">
                {{versionCommentError}}
            </div>
            <div ng-if="checkinMode && versionControlled && !loginInfo.HiddenFeatures.HideVersionLabels">
                <div>
                    <label class="block"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("VERSION_LABELS")%></label>
                    <input class="block" type="text" name="versionLabels" version-label-validation onsubmit="doNothing();" ng-model="versionLabels" Style="width: 500px;" href="javascript:void(0)" placeholder="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("VERSION_LABELS_PLACEHOLDER_TEXT") %>" />
                    <div class="block error" ng-show="cicoForm.versionLabels.$error.versionLabelPattern" class="error"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("INVALID_VERSION_LABEL_LENGTH_ERROR")%></div>
                </div>
                <div>
                    <div ng-model="versionLabelsError" ng-show="versionLabelsError.length" class="ErrorMessage">
                        {{versionLabelsError}}
                    </div>
                </div>
            </div>
        </div>
        <div class="section" ng-show="checkinMode && (data.checkinType == 3)">
            <label class="block"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("COMMENTS_PROMPT")%></label>                
            <textarea class="block" name="linkGroupComment" ng-model="linkGroupComment" ng-maxlength="800" style="width: 100%; height: 80px;" maxlength="800" placeholder="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("LINK_GROUP_COMMENTS_PLACEHOLDER_TEXT") %>"></textarea>
            <div class="block error" ng-show="cicoForm.linkGroupComment.$error.maxlength" class="error"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("INVALID_LINK_GROUP_COMMENT_LENGTH_ERROR")%></div>
        </div>

        <div class="section" ng-show="checkoutMode && hasEdoc && hasExport">
            <label class="block" id="ExportAndDownloadLabel"><input type="checkbox" ng-model="downloadEdoc" aria-checked="{{downloadEdoc}}" aria-labelledby="ExportAndDownloadLabel"/><%= Laserfiche.WebAccess.Resources.StringTable.GetString("EXPORT_ELECTRONIC_FILE_AND_DOWNLOAD")%></label>
        </div>

    </form>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">    
    <Lf:LocalizedButton runat="server" ng-click="okClick()" ng-show="checkinMode" ng-disabled="disableButton || cicoForm.$invalid || ((requiresUpload || downloadedEdocOnCheckout) && !bypassUpload) && !completed" class="btn btn-primary" LabelKey="OK" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="okClick()" ng-show="checkoutMode" ng-disabled="disableButton || cicoForm.$invalid" class="btn btn-primary" LabelKey="OK" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="close(null)" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>
