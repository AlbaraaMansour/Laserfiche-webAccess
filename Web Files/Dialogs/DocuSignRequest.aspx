<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="DocuSignRequest.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.DocuSignRequest" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>

<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon" %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" runat="Server">
    <div class="section">
        <div class="documentsSection" role="region" aria-labelledby="DocumentsLabel">
            <label id="DocumentsLabel" class="sectionHeading"><span lf-localize="DOCUMENTS"></span>({{entries.length}})</label>
            <div style="float: right">
                <a href="javascript:void(0)" class="btn-link addDocLink" ng-click="openDocPicker()" lf-localize-aria-label="ADD_DOCUMENT">
                    <div class="plusSign">+</div>
                    <span lf-localize="ADD_DOCUMENT"></span></a>
            </div>
            <div class="docList" role="list">
                <div ng-repeat="entry in entries" class="docListItem noFocusOutline" role="listitem" tabindex="0" docusign-entry-list-item="{{entry}}">
                    <div class="docListItemInner">
                        <div ng-show="entries.length > 1">
                            <svg class="waicon24 movableIcon" wa-icon="movable"></svg>
                        </div>
                        <div style="margin-right: 2px;">
                            <svg class="waicon22" wa-icon="{{ entry.imageClass }}" />
                        </div>
                        <div>{{ entry.name }}</div>
                        <div style="float: right;">
                            <a href="javascript:void(0)" ng-click="removeEntryByIndex($index)" class="removeDocLink" lf-localize-aria-label="REMOVE">
                                <svg class="waicon16" wa-icon="x" style="width: 14px; height: 14px;"></svg>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="section" style="margin-top: 16px">
        <ul class="dialogTab nav nav-tabs" role="tablist">
            <li ng-class="{ active: selectedTab=='general' }" id="generalTabLi" role="tab" aria-controls="generalTab" aria-selected="{{ selectedTab=='general' }}">
                <a ng-click="selectedTab='general'" tabindex="0" href="javascript:void(0)"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("GENERAL")) %></a>
            </li>
            <li ng-class="{ active: selectedTab=='message' }" id="messageTabLi" role="tab" aria-controls="messageTab" aria-selected="{{ selectedTab=='message' }}">
                <a ng-click="selectedTab='message'" tabindex="0" href="javascript:void(0)"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("MESSAGE")) %></a>
            </li>
        </ul>

        <div class="tab-content" role="document" style="min-height: 265px">
            <!-- General tab -->
            <div class="tab-pane" id="generalTab" ng-show="selectedTab=='general'" ng-class="{ active: selectedTab=='general' }" role="tabpanel">
                <div class="templatesSection" role="region" aria-labelledby="TemplatesLabel" ng-show="templatesReady">
                    <label id="TemplatesLabel" lf-localize="DOCUSIGN_TEMPLATE" class="sectionHeading"></label>
                    <div ng-show="noTemplates">
                        <span lf-localize="DS_NO_TEMPLATES_FOUND"></span>
                    </div>
                    <div ng-show="!noTemplates">
                        <select ng-model="selectedTemplate" style="width: 50%; margin-bottom: 8px" update-on-keydown aria-labelledby="TemplatesLabel"
                            ng-options="env.id as env.name for env in envelopes">
                        </select>
                        <div ng-show="selectedTemplate && !templateInfo && !templateError" style="margin-bottom: 24px;">
                            <i class="icon-spinner icon-spin"></i>
                        </div>
                        <div ng-show="templateError">
                            <i class="icon-red-exclamation" style="margin-right: 4px; position: relative; bottom: 3px;"></i>
                            <label class="text-danger" style="display: inline;">{{ templateErrMsg }}</label>
                        </div>
                        <div ng-show="selectedTemplate && templateInfo && !templateError" style="margin-bottom: 24x;" class="table-container font-color-secondary noFocusOutline" tabindex="0">
                            <div ng-show="templateInfo.required" class="table-row templateProperty">
                                <div class="table-cell" lf-localize="REQUIRED" class="templatePropName"></div>
                                <div class="table-cell">{{ templateInfo.required }}</div>
                            </div>
                            <div ng-show="templateInfo.description" class="table-row templateProperty">
                                <div class="table-cell" lf-localize="DESCRIPTION" class="templatePropName"></div>
                                <div class="table-cell">{{ templateInfo.description }}</div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="recipientsSection" role="region" aria-labelledby="RecipientsLabel" ng-show="templatesReady && !noTemplates && !templateError && recipientsReady">
                    <label id="RecipientsLabel" lf-localize="RECIPIENTS" class="sectionHeading"></label>
                    <div class="recipientsList" role="list" ng-class="{ 'showErrorFields': showErrorFields }">
                        <div ng-repeat="recipient in templateInfo.recipients" class="recipientsListItem noFocusOutline" ng-class="{ 'firstInStep' : shouldShowOrder($index) }" role="listitem" tabindex="0">
                            <div class="recipientsOrderDiv">
                                <span ng-show="shouldShowOrder($index)">{{ recipient.order }}</span>
                            </div>
                            <div class="signerPrompt" id="RoleName">
                                <span>{{ recipient.roleName }}</span>
                            </div>
                            <div class="nameInput">
                                <input type="text" ng-model="recipient.userName" placeholder="{{ recipient.optional ? getString('NAME') : getString('NAME_REQUIRED') }}"
                                    ng-class="{ 'needsInput' : !recipient.optional && !recipient.userName }" list="UserNameList" ng-blur="checkForEmail(recipient)" />
                                <input ng-show="recipient.showSignerName" class="signerNameInput" type="text" placeholder="{{ recipient.optional ? getString('SIGNER_NAME') : getString('SIGNER_NAME_REQUIRED') }}"
                                    ng-model="recipient.signerName" ng-class="{ 'needsInput' : recipient.showSignerName && !recipient.optional && !recipient.signerName }" />
                            </div>
                            <div class="emailInput">
                                <input type="text" ng-model="recipient.email" placeholder="{{ recipient.optional ? getString('EMAIL_PROMPT') : getString('EMAIL_REQUIRED') }}"
                                    ng-class="{ 'needsInput' : !recipient.optional && !recipient.email }" list="EmailList" ng-blur="checkForUserName(recipient)" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <datalist id="UserNameList">
                <option ng-repeat="user in dsUsers" value="{{ user.userName }}"></option>
            </datalist>
            <datalist id="EmailList">
                <option ng-repeat="user in dsUsers" value="{{ user.email }}"></option>
            </datalist>

            <!-- Message tab -->
            <div class="tab-pane" id="messageTab" ng-show="selectedTab=='message'" ng-class="{ active: selectedTab=='message' }" role="tabpanel">
                <div class="emailSection">
                    <label id="EmailSubjectLabel" class="block" lf-localize="EMAIL_SUBJECT"></label>
                    <input type="text" ng-model="emailSubject" aria-labelledby="EmailSubjectLabel" style="width: 100%" />
                    <label id="EmailBodyLabel" class="block" lf-localize="EMAIL_BODY" style="margin-top: 15px;"></label>
                    <textarea ng-model="emailBody" aria-labelledby="EmailBodyLabel" style="width: 100%" class="emailBodyInput"></textarea>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" runat="Server">
    <button ng-click="requestSignature()" ng-disabled="noTemplates" class="btn btn-primary" lf-localize="REQUEST_SIGNATURE"></button>
    <button ng-click="close()" class="btn btn-default" lf-localize="CANCEL"></button>
</asp:Content>
