<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="EmailBasket.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.EmailBasket" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon" %>


<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
        <div class="tab-content">
            <div class="tab-pane active" id="general" role="tabpanel" ng-class="{ active: generalSelected }">  <!--aria-labelledby="generalTab"-->
                <div class="section">
                    <div class="emailGridOuterStyle" role="document" tabindex="0">
                        <div class="emailGridStyle" ui-grid="emailGridOptions" role="grid" aria-readonly="true"></div>
                    </div>
                    <div>
                        <div class="explanation" style="color: #707070;">
                            <span ng-show="sendOptions.shareType == constants.shareType.email"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("DOCUMENT_SELECTED_TO_BE_SENT_IN_EMAIL") %></span>
                            <span ng-show="sendOptions.shareType == constants.shareType.directShare"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("DOCUMENT_SELECTED_TO_BE_SENT_VIA_SHARE") %></span>
                        </div>
                        <div ng-hide="!loginInfo.FileShareEnabled">
                            <div class="shareOptionsHeading"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("SHARE_VIA") %></div>
                            <label><input type="radio" ng-model="sendOptions.shareType" ng-value="0" ng-change="onChangeShareType()"/> <%= Laserfiche.WebAccess.Resources.StringTable.GetString("EMAIL_PROMPT") %></label>
                            <div style="display: inline-block; width: 10%;"></div>
                            <label ng-style="(hasPagelessImageFiles) && { 'color': '#8E8E8E' }">
                                <input type="radio" ng-model="sendOptions.shareType" ng-value="1" ng-change="onChangeShareType()" ng-disabled="hasPagelessImageFiles"/> 
                                &nbsp;<%= Laserfiche.WebAccess.Resources.StringTable.GetString("SECURE_SHARE") %>&nbsp;&nbsp;
                                <div ng-if="hasPagelessImageFiles" style="display: inline-block; margin-top: -6px;" uib-tooltip="{{getDisabledShareMessage()}}" uib-tooltip-placement="bottom" uib-tooltip-animation="false">
                                    <svg style="height: 13px; width: 13px;" class="waicon14" wa-icon="help-grey"></svg>
                                </div>
                            </label>
                        </div>
                        <div class="table-container" style="margin-top: 10px">
                            <div class="table-row" ng-show="sendOptions.shareType == constants.shareType.email">
                                <div class="table-cell">
                                    <label><%= Laserfiche.WebAccess.Resources.StringTable.GetString("SEND_AS_PROMPT") %></label>
                                </div>
                                <div class="table-cell">
                                    <select ng-model="email.sendAs" ng-options="s.id as s.name for s in sendAsOptions" lf-localize-aria-label="SEND_AS_PROMPT" style="width: 45%; min-width: 180px;"></select>
                                    <select ng-model="email.imageFormat" ng-if="email.sendAs == constants.sendAs.files && hasImages && hasSendAsPages();" ng-options="f.Value as f.Key for f in ImageFormatTypes" lf-localize-aria-label="IMAGE_TYPE_PROMPT" style="width: 45%; min-width: 180px;"></select>
                                </div>
                            </div>
                            <div class="table-row" ng-show="sendOptions.shareType == constants.shareType.email">
                                <div class="table-cell">
                                    <label id="emailPromptLabel"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("EMAIL_PROMPT") %></label>
                                </div>
                                <div class="table-cell" id="emailOptions" role="radiogroup" aria-labelledby="emailPromptLabel">
                                    <label class="block" id="outlookLabel"><input ng-model="email.outlookMode" ng-disabled="!desktopView" type="checkbox" role="checkbox" aria-labelledby="outlookLabel"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("SEND_USING_OUTLOOK") %></label>
                                </div>
                            </div>
                            <div class="table-row" ng-show="sendOptions.shareType == constants.shareType.directShare" ng-class="{ 'table-row-hide': email.outlookMode && sendOptions.shareType == constants.shareType.email}">
                                <div class="table-cell">
                                    <label for="emailSenderAddress"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("FROM_PROMPT") %></label>
                                </div>
                                <div class="table-cell">
                                    <span ng-if="email.hasExistingAddress">
                                        <span id="emailSenderAddressReadonly">{{::email.senderAddress}}</span>
                                        <div>
                                            <label class="infoMessage" lf-localize="CONTACT_ADMIN_TO_CHANGE_ADDRESS"></label>
                                        </div>
                                    </span>
                                    <span ng-if="!email.hasExistingAddress">
                                        <form id="rememberContact" target="rememberContact" autocomplete="on" action="about:blank" method="post">
                                            <input ng-disabled="loginInfo.CloudMode" ng-class="{'warningBorder': emailSenderAddressWarningMessage}" type="text" ng-model="email.senderAddress" id="emailSenderAddress" ng-blur="validateInput('emailSenderAddress')" ng-change="validateInput('emailSenderAddress')" style="width: 100%" />
                                        </form>
                                        <iframe style="display: none;" src="about:blank" name="rememberContact"></iframe>
                                        <div ng-if="emailSenderAddressWarningMessage" class="warningDiv">
                                            <label class="warningText">{{emailSenderAddressWarningMessage}}</label>
                                        </div>
                                    </span>
                                </div>
                            </div>
                            <div class="table-row" ng-show="WebAccessEmailConfigured || sendOptions.shareType == constants.shareType.directShare" ng-class="{ 'table-row-hide': email.outlookMode && sendOptions.shareType == constants.shareType.email}">
                                <div class="table-cell">
                                    <label for="emailDestination"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("TO_PROMPT") %></label>
                                </div>
                                <div class="table-cell">
                                    <form id="rememberContact" target="rememberContact" autocomplete="on" action="about:blank" method="post">
                                        <input ng-class="{'warningBorder': emailDestinationWarningMessage}" type="text" ng-model="email.destination" id="emailDestination" ng-blur="validateInput('emailDestination')" ng-change="validateInput('emailDestination')" style="width: 100%" />
                                    </form>
                                    <iframe style="display: none;" src="about:blank" name="rememberContact"></iframe>
                                    <div ng-if="emailDestinationWarningMessage" class="warningDiv">
                                        <label class="warningText">{{emailDestinationWarningMessage}}</label>
                                    </div>
                                </div>
                            </div>
                            <div class="table-row" ng-show="WebAccessEmailConfigured || sendOptions.shareType == constants.shareType.directShare" ng-class="{ 'table-row-hide': email.outlookMode && sendOptions.shareType == constants.shareType.email}">
                                <div class="table-cell">
                                    <label for="emailSubject"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("SUBJECT_PROMPT") %></label>
                                </div>
                                <div class="table-cell">
                                    <input ng-class="{'warningBorder': emptyEmailSubjectWarningMessage}" type="text" ng-model="email.subject" id="emailSubject" ng-blur="validateInput('emailSubject')" ng-change="validateInput('emailSubject')" style="width: 100%" autocomplete="nope"/>
                                    <div ng-if="emptyEmailSubjectWarningMessage" class="warningDiv">
                                        <label class="warningText">{{emptyEmailSubjectWarningMessage}}</label>
                                    </div>
                                </div>
                            </div>
                            <div class="table-row" ng-show="WebAccessEmailConfigured || sendOptions.shareType == constants.shareType.directShare" ng-class="{ 'table-row-hide': email.outlookMode && sendOptions.shareType == constants.shareType.email}">
                                <div class="table-cell">
                                    <label for="emailMessage"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("MESSAGE_PROMPT") %></label>
                                </div>
                                <div class="table-cell">
                                    <textarea ng-model="email.message" id="emailMessage" ng-change="messageChanged()" style="width: 100%; height: 115px;"></textarea>
                                </div>
                            </div>
                            <div class="table-row" ng-show="sendOptions.shareType == constants.shareType.directShare">
                                <div class="table-cell">
                                    <label style="vertical-align: middle; margin-top: 3px;"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("SET_SHARE_EXPIRATION") %></label>
                                </div>
                                <div class="table-cell">
                                    <input ng-class="{'warningBorder': dateWarningMessage}" type="number" id="emailShareExpirationInDays"  ng-blur="validateInput('emailShareExpirationInDays')" ng-change="validateInput('emailShareExpirationInDays')" style="width: 65px" ng-model="email.shareExpirationInDays"/>&nbsp;
                                    <label style="vertical-align: middle; margin-top: 3px;"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("DAYS_LOWERCASE_PLURAL")%></label>
                                     <div ng-if="dateWarningMessage" class="warningDiv">
                                        <label class="warningText">{{dateWarningMessage}}</label>
                                    </div>
                                </div>
                            </div>
                            <div class="table-row" ng-show="sendOptions.shareType == constants.shareType.directShare">
                                <div class="table-cell">
                                     <label><%= Laserfiche.WebAccess.Resources.StringTable.GetString("PASSWORD_PROMPT") %></label>
                                </div>
                                <div class="table-cell">
                                    <input id="setOneTimePassword" type="checkbox" ng-model="email.setOneTimePassword"></input>
                                    <label for="setOneTimePassword"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("SET_OTP") %></label>
                                </div>
                            </div>
                            <div class="table-row" ng-show="sendOptions.shareType == constants.shareType.directShare || 
                                <%= System.Security.Cryptography.CryptoConfig.AllowOnlyFipsAlgorithms ? "false" : "true" %>">
                                <div class="table-cell">
                                     <label ng-show="sendOptions.shareType != constants.shareType.directShare"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("PASSWORD_PROMPT") %></label>
                                </div>
                                <div class="table-cell">
                                    <input id="setPassword" type="checkbox" ng-model="email.setPassword" />
                                    <label for="setPassword"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("SET_A_PASSWORD") %></label>
                                </div>
                            </div>
                            <div class="table-row" ng-show="email.setPassword && (sendOptions.shareType == constants.shareType.directShare ||
                                <%= System.Security.Cryptography.CryptoConfig.AllowOnlyFipsAlgorithms ? "false" : "true" %>)">
                                <div class="table-cell">
                                    
                                </div>
                                <div class="table-cell">
                                    <input ng-class="{'warningBorder': passwordDoNotMatchWarningMessage}" type="password" ng-trim="false" ng-model="email.password1" id="password1" cols="20" rows="1" TextMode="Password" style="max-width: 50%;" Enabled="true" ng-disabled="sendOptions.shareType != constants.shareType.directShare && (!(email.sendAs == constants.sendAs.files && ((hasImages && email.imageFormat==constants.imageFormat.pdf) || sendAsZip)))" lf-localize-placeholder="PASSWORD"></input>
                                    <input ng-class="{'warningBorder': passwordDoNotMatchWarningMessage}" type="password" ng-trim="false" ng-model="email.password2" id="password2" ng-blur="validateInput('password2')" cols="20" rows="1" TextMode="Password" style="max-width: 50%;" Enabled="true" ng-disabled="sendOptions.shareType != constants.shareType.directShare && (!(email.sendAs == constants.sendAs.files && ((hasImages && email.imageFormat==constants.imageFormat.pdf) || sendAsZip)))" lf-localize-placeholder="REENTER_PASSWORD_PROMPT"></input>
                                    <div ng-if="passwordDoNotMatchWarningMessage" class="warningDiv">
                                        <label class="warningText">{{passwordDoNotMatchWarningMessage}}</label>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="alert alert-warning" ng-show="(email.outlookMode == '0' && sendOptions.shareType == constants.shareType.email) && !WebAccessEmailConfigured"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("WEB_ACCESS_NOT_CONFIGURED_SEND_EMAIL") %></div>
                </div>
            </div>
        </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button runat="server" ng-click="emailSettings()" ng-if="desktopView && !desktopEmbedView" class="btn btn-link pull-left"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("EMAIL_OPTIONS") %></button>
    <button class="btn btn-primary" ng-click="close(0, $event)" ng-disabled="myData.length==0 || (email.outlookMode == '0' && sendOptions.shareType == constants.shareType.email && !WebAccessEmailConfigured)" form="rememberContact" lf-default><%= Laserfiche.WebAccess.Resources.StringTable.GetString("SEND") %></button>
    <button class="btn btn-default" ng-click="close(1)"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("CLOSE") %></button>
    <button class="btn btn-link pull-right" ng-if="desktopEmbedView" ng-click="emailSettings();"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("EMAIL_OPTIONS") %></button>
</asp:Content>