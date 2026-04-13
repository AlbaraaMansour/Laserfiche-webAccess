<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="AddImportProfile.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.AddImportProfile" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="importProfileForm">
        <div class="section">
            <div class="table-container" style="width: 100%">
                <div class="table-row">
                    <div class="table-cell importProfilePrompt">
                        <label class="block" for="ProfileNameInput" lf-localize="IMPORT_PROFILE_NAME_PROMPT"></label>
                    </div>
                    <div class="table-cell">
                        <input type="text" ng-model="profile.name" id="ProfileNameInput" class="profileProperty" maxlength="48" />
                    </div>
                </div>
            </div>
            
            <div style="margin-bottom: 12px">
                <input type="checkbox" ng-model="tokenizeFilename" id="TokenizeFilenameCheck" style="margin-bottom: 15px; margin-right: 7px;" />
                <label for="TokenizeFilenameCheck" lf-localize="USE_FILENAME_TOKENS_PROMPT" style="margin-bottom: 15px;"></label>
                <div class="importTokenExplanation" ng-show="tokenizeFilename">
                    <span lf-localize="IMPORT_PROFILE_TOKEN_EXPLANATION"></span><br />
                    <a class="tracingLearnMoreLink" lf-localize="LEARN_MORE" href="{{helpUrl}}" target="_blank"></a>
                </div>
            </div>
                
            <div class="table-container" style="width: 100%">
                <div class="table-row" ng-show="tokenizeFilename">
                    <div class="table-cell importProfilePrompt indented">
                        <div>
                            <label class="block" lf-localize="IMPORT_PROFILE_FILE_NAME_PROMPT"></label>
                        </div>
                    </div>
                    <div class="table-cell btn-no-shadow-container">
                        <div ng-repeat="token in profile.filenameTokens track by $index" style="display: inline-block">
                            <input type="text" ng-class="{ 'invalidName' : isTokenNameInvalid($index) }" ng-model="profile.filenameTokens[$index]" class="filenameToken" ng-blur="refreshTokens()" ng-focus="removeInvalidFlag($index)"
                                uib-tooltip="{{ getTokenNameError($index) }}" uib-tooltip-animation="false" uib-tooltip-placement="bottom" uib-tooltip-append-to-body="true" />
                            <span ng-hide="$last" style="vertical-align: sub; display: inline-block; min-width: 12px; text-align: center">{{profile.filenameDelimiter}}</span>
                        </div>
                        <button class="btn tbButton iconography-primary" lf-localize-aria-label="DELETE" ng-click="deleteToken()" ng-show="profile.filenameTokens.length > 1" uib-tooltip="{{::getString('DELETE')}}" uib-tooltip-placement="bottom" uib-tooltip-animation="false">
                            <svg wa-icon="delete" class="waicon18"></svg>
                        </button>
                        <button class="btn tbButton iconography-primary" lf-localize-aria-label="ADD" ng-click="addToken()" uib-tooltip="{{::getString('ADD')}}" uib-tooltip-placement="bottom" uib-tooltip-animation="false">
                            <span style="display: inline-block">
                                <svg wa-icon="add" class="waicon18"></svg>
                            </span>
                        </button>
                        <label class="block" style="margin-top: -5px; font-style: italic; font-size: 13px;"><span lf-localize="CUSTOM_TOKENS_LABEL"></span></label>
                    </div>
                </div>
                <div class="table-row" ng-show="tokenizeFilename">
                    <div class="table-cell importProfilePrompt indented">
                        <div>
                            <label class="block" lf-localize="FILENAME_TOKEN_SEPARATOR_PROMPT"></label>
                        </div>
                    </div>
                    <div class="table-cell btn-no-shadow-container">
                        <input type="text" ng-model="profile.filenameDelimiter" ng-trim="false" class="singleChar" />
                    </div>
                </div>
                <div class="table-row">
                    <div class="table-cell importProfilePrompt">
                        <label class="block" for="DocNameInput" lf-localize="DOCUMENT_NAME_PROMPT"></label>
                    </div>
                    <div class="table-cell">
                        <div style="position:relative;">
                            <input type="text" ng-model="profile.docName" id="DocNameInput" class="profilePropertyTok picker-input" lf-localize-placeholder="FILE_NAME_PLACEHOLDER" entry-name-validation/>
                            <div token-input="'DocNameInput'" class="btn-group tokenButton picker-toggle"></div>
                        </div>
                        <div class="block error" ng-show="importProfileForm.$error.entryName"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ENTRY_NAME_VALIDATOR")) %></div>
                    </div>
                </div>
                <div class="table-row">
                    <div class="table-cell importProfilePrompt">
                        <label class="block" for="DocPathInput" lf-localize="DOCUMENT_LOCATION_PROMPT"></label>
                    </div>
                    <div class="table-cell">
                        <div style="position:relative; display: inline;">
                            <input type="text" ng-model="profile.docPath" id="DocPathInput" class="profilePropertyTok picker-input" lf-localize-placeholder="CURRENT_FOLDER_PLACEHOLDER"/>
                            <div token-input="'DocPathInput'" class="btn-group tokenButton picker-toggle"></div>
                        </div>
                        <button class="btn" style="margin-left: 5px;" ng-click="browseForFolder();"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("BROWSE") %></button>
                    </div>
                </div>
                <div class="table-row">
                    <div class="table-cell">
                        <label class="block" for="TemplateSelect" lf-localize="TEMPLATE_PROMPT"></label>
                    </div>
                    <div class="table-cell">
                        <select ng-model="profile.templateId" id="TemplateSelect"
                            ng-options="template.id as template.displayName for template in templates" class="profileProperty"></select>
                    </div>
                </div>
                <div class="table-row" ng-if="::!loginInfo.CloudMode">
                    <div class="table-cell importProfilePrompt">
                        <label class="block" for="VolumeSelect" lf-localize="VOLUME_PROMPT"></label>
                    </div>
                    <div class="table-cell">
                        <select ng-model="profile.volumeId" id="VolumeSelect"
                            ng-options="volume.id as volume.name for volume in volumes" class="profileProperty"></select>
                    </div>
                </div>

                <div class="table-row" ng-show="::loginInfo.ManageRepoConfig">
                    <div class="table-cell importProfilePrompt">
                        <label class="block" for="DocNameInput"><Lf:Localizer runat="server" Key="APPLY_TO" /></label>
                    </div>
                    <div class="table-cell">
                        <div class="table-container objectOwnerPicker" >
                            <div class="table-row">
                                <div class="table-cell">
                                    <input type="radio" id="currentUserType" ng-model="model.profileOwnerType" ng-value="ObjectOwnerType.CURRENT_USER"/>
                                </div>
                                <div class="table-cell">
                                    <label class="block" for="currentUserType"><Lf:Localizer runat="server" Key="APPLY_TO_MYSELF" /></label>
                                </div>
                            </div>
                            <div class="table-row">
                                <div class="table-cell">
                                    <input type="radio" id="everyoneGroupType" ng-model="model.profileOwnerType" ng-value="ObjectOwnerType.GROUP"/>
                                </div>
                                <div class="table-cell">
                                    <label class="block" for="everyoneGroupType"><Lf:Localizer runat="server" Key="APPLY_TO_GROUP" /></label>
                                    <span trustee-picker style="width: 313px; margin-bottom: 5px;" is-disabled="model.profileOwnerType == ObjectOwnerType.CURRENT_USER"
                                          allow-multiple="true" allow-groups="true" allow-user="false" allow-lfds-user="false" allow-domain-user="false" show-arrow="false" skip-everyone-group="false" ng-model="model.profileOwnerGroup" domain="{{curDomain}}"></span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">    
    <Lf:LocalizedButton runat="server" ng-click="okClick()" class="btn btn-primary" LabelKey="OK" ng-disabled="!profile.name || !profile.name.length || importProfileForm.$error.entryName || !validTrustees()" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="close({ canceled: true })" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>