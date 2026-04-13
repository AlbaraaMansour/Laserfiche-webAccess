<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ImportDialog.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ImportDialog" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyHeaderPlaceHolder" Runat="Server">
    <div class="ImportDialogHeader" ng-hide="hideDialog">
        <ul class="dialogTab nav nav-tabs" id="importDialogTab" ng-hide="hideTabs" role="tablist">
            <li ng-class="{ active: selectedTab=='general' }" ng-show="showGeneralTab" id="generalTabLi" role="tab" aria-selected="{{ selectedTab=='general' }}">
                <a ng-click="selectedTab='general'" tabindex="0" href="javascript:void(0)"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("GENERAL")) %></a></li>
            <li ng-class="{ active: selectedTab=='fields' }" ng-show="showFieldsTab" id="fieldsTabLi" role="tab" aria-selected="{{ selectedTab=='fields' }}">
                <a ng-click="selectedTab='fields'" tabindex="0" href="javascript:void(0)"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("FIELDS")) %></a>
            </li>
            <li ng-class="{ active: selectedTab=='versions' }" ng-show="showVersionsTab" id="versionsTabLi" role="tab" aria-selected="{{ selectedTab=='versions' }}">
                <a ng-click="selectedTab='versions'" ><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("VERSIONS")) %></a>
            </li>
            <li ng-class="{ active: selectedTab=='signatures' }" ng-if="showSignaturesTab" id="signaturesTabLi" role="tab" aria-selected="{{ selectedTab=='signatures' }}">
                <a ng-click="selectedTab='signatures'" ><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("SIGNATURES")) %></a>
            </li>
            <li ng-class="{ active: selectedTab=='email' }" ng-show="showEmailTab" id="emailTabLi" role="tab" aria-selected="{{ selectedTab=='email' }}">
                <a ng-click="selectedTab='email'" ><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("EMAIL_PROMPT")) %></a>
            </li>
            <li ng-class="{ active: selectedTab=='distributionList' }" ng-show="showDistributionListTab" id="distributionListTabLi" role="tab" aria-selected="{{ selectedTab=='distributionList' }}">
                <a ng-click="selectedTab='distributionList'" ><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("DISTRIBUTION_LIST")) %></a>
            </li>
            <li ng-class="{ active: selectedTab=='geoLocation' }" ng-show="showGeoLocationTab" id="geoLocationTabLi" role="tab" aria-selected="{{ selectedTab=='geoLocation' }}">
                <a ng-click="selectedTab='geoLocation'" href="javascript:void(0)"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("GEO_LOCATION")) %></a>
            </li>
        </ul>
        <div ng-show="enablePreview" class="showPreviewButton">
            <span ng-show="!showingPreview && !resizing"><a ng-click="showPreviewPane()" lf-localize="SHOW_PREVIEW" href="javascript:void(0)"></a></span>
            <span ng-show="showingPreview || resizing"><a ng-click="hidePreviewPane()" lf-localize="HIDE_PREVIEW" href="javascript:void(0)"></a></span>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form novalidate name="importForm" role="document">
    <div class="tab-content importDialog" ng-class="{ importDialogWithPreview: showingPreview, oneCheckbox: metadataCheckboxes == 1, twoCheckbox: metadataCheckboxes == 2 }"  ng-mouseup="examinePaneWidthsTimer()">
        <div class="tab-pane importTabPadding" id="generalTab" ng-show="showGeneralTab" style="overflow-y: auto;" ng-style="getTabBodyStyle()" ng-class="{ active: selectedTab=='general' }" role="tabpanel">
            <div class="section" role="document">
                <div class="dropdown importProfileDropdown" style="display: inline-block; margin-top: 5px; margin-bottom: 10px;" ng-show="!importingNewVersion && !importingFromPages">
                    <a class="dropdown-toggle" data-toggle="dropdown" role="button" href="javascript:void(0)" id="savedSearchList">
                        <div class="currentImportProfile">{{getSelectedImportProfileName()}}</div>
                        <div class="dropdownArrow" style="display: inline-block; position: absolute; top: 0; right: -18px;"><svg class="waicon16" wa-icon="arrow-down-solid-narrow"></div>
                    </a>
                    <ul class="dropdown-menu" role="menu" lf-localize-aria-label="IMPORT_PROFILE">
                        <li role="presentation" ng-class="{'divider divider-thin' : profile == null}" ng-repeat="profile in generalTabParams.importProfiles | filter: { applicable: true }"> <!-- TODO: demarcate global -->
                            <a role="menuitem" ng-if="profile != null" ng-click="switchProfile(profile)" href="javascript:void(0)">
                                {{profile.name}}
                                <span ng-show="profile.importProfileGroupNames" class="groupNameNote">
                                    &nbsp;({{profile.importProfileGroupNames.join(', ')}})
                                </span>
                            </a>
                        </li>
                    </ul>
                </div>
                <div class="importProperties">
                    <label id="NamePromptLabel"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("NAME_PROMPT")) %></label><span class="requiredStar"> *</span>
                    <div class="importProperty profileProperty">
                        <input type="text" id="EntryNameBox" ng-model="generalTabParams.entryName"
                            ng-disabled="(applyToAll && generalTabParams.importProfile.docName && generalTabParams.importProfile.docName.length > 0) || importingNewVersion"
                            aria-labelledby="NamePromptLabel" entry-name-validation required on-blur-validator override-default="false"/>
                        <div class="block error" ng-show="importForm.$error.entryName"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ENTRY_NAME_VALIDATOR")) %></div>
                    </div>
                    <label id="FolderPromptLabel"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("FOLDER_PROMPT")) %></label>
                    <div class="importProperty profileProperty browseButtonContainer">
                        <input class="browseInput" type="text" ng-model="generalTabParams.folderPath"
                            ng-disabled="disableChangeFolder()"
                            aria-labelledby="FolderPromptLabel" />
                        <button class="btn browseButton noSubmit" ng-click="BrowseForFolder();" ng-enter="BrowseForFolder();" ng-disabled="disableChangeFolder()"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("BROWSE") %></button>
                    </div>
                    <label id="TemplatePromptLabel" ng-show="!importingNewVersion"><a ng-click="selectedTab='fields'" ng-enter="selectedTab='fields'" tabindex="0" href="javascript:void(0)" class="noSubmit"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("TEMPLATE")) %></a></label>
                    <div class="importProperty profileProperty" ng-show="!importingNewVersion">
                        <div template-dropdown-directive template-id="metadataOptions.fields.templateId" templates="getImportTemplates()" is-locked-down="isEmail && isLockedDown"></div>
                    </div>
                    <label id="TagsPromptLabel"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("TAGS")) %></label>
                    <div class="importProperty importTags">
                        <div tags-directive hide-tabs="hideTabs" tags="tags" tag-definitions="tagDefinitions" repository="repository" read-only="false" tag-can-set="true" tag-can-remove="true" entry-security="null" importing="true" inline="true" scrolling-parent-id="generalTab"></div>
                    </div>
                </div>
                <div class="importDialogDivider"></div>
                <div class="table-row" ng-show="generalTabParams.showGenerateTextForDocument">
                    <div class="table-cell">
                        <label id="GenerateTextLabel"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("TEXT")) %></label>
                    </div>
                    <div class="table-cell">
                        <label class="block">
                            <input type="checkbox" ng-model="generalTabParams.generateTextForDocument" ng-disabled="isLockedDown" /><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("GENERATE_TEXT_CHECKBOX_TEXT")) %>
                        </label>
                    </div>
                </div>
                <div class="table-row" ng-show="generalTabParams.showGeneratePages">
                    <div class="table-cell">
                        <label id="GeneratePagesLabel"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("PAGES")) %></label>
                    </div>
                    <div class="table-cell">
                        <label class="block">
                            <input type="checkbox" ng-model="generalTabParams.generatePages" ng-disabled="isLockedDown" /><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("GENERATE_PAGES_CHECKBOX_TEXT")) %>
                        </label>
                    </div>
                </div>
                <div class="table-row" ng-show="generalTabParams.showGeneratePages">
                    <div class="table-cell"></div>
                    <div class="table-cell">
                        <label class="block">
                            <select ng-model="generalTabParams.generatePageType" ng-options="genPageType.value as genPageType.name for genPageType in generatePageTypeOptions"
                                ng-disabled="isLockedDown || !generalTabParams.generatePages" style="width: 100%" ng-class="{invalidPageType: generatePageTypeSelectionInvalid()}"
                                id="generatePageType"></select>
                        </label>
                    </div>
                </div>
                <div class="table-row" ng-show="generalTabParams.showGeneratePages && !isLockedDown">
                    <div class="table-cell">
                    </div>
                    <div class="table-cell">
                        <label class="block indentedImportOption">
                            <input type="checkbox" ng-model="saveGeneratePageTypeAsDefault" ng-disabled="!generalTabParams.generatePages" /><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("SAVE_GENERATE_PAGE_TYPE_DEFAULT")) %>
                        </label>
                    </div>
                </div>
                <div class="table-row" ng-show="generalTabParams.showIndexPages && !importingNewVersion">
                    <div class="table-cell">
                        <label id="IndexPagesLabel"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("INDEX")) %></label>
                    </div>
                    <div class="table-cell">
                        <label class="block">
                            <input type="checkbox" ng-model="generalTabParams.indexPages" /><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("INDEX_CHECKBOX_TEXT")) %>
                        </label>
                    </div>
                </div>
                <div class="table-row" ng-show="generalTabParams.showVolumes && !importingNewVersion">
                    <div class="table-cell">
                        <label id="VolumePromptLabel"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("VOLUME_PROMPT")) %></label>
                    </div>
                    <div class="table-cell profileProperty">
                        <select ng-model="generalTabParams.defaultVolume" ng-disabled="isLockedDown" ng-options="volume.name for volume in generalTabParams.volumes" style="width: 100%"></select>
                    </div>
                </div>
                <div class="table-row" ng-show="generalTabParams.showClassificationLevel && !importingNewVersion">
                    <div class="table-cell">
                        <label id="ClassificationLevelPromptLabel"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("CLASSIFICATION_LEVEL_PROMPT")) %></label>
                    </div>
                    <div class="table-cell">
                        <select ng-model="generalTabParams.classificationLevel" ng-options="classificationLevel for classificationLevel in generalTabParams.classificationLevels"></select>
                    </div>
                </div>
                <div class="table-row" ng-show="generalTabParams.showDigitalSignature">
                    <div class="table-cell">
                        <label id="DigitalSignatureLabel"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("SIGNATURES")) %></label>
                    </div>
                    <div class="table-cell">
                        <label class="block">
                            <input type="checkbox" ng-model="generalTabParams.signDocument" ng-disabled="isLockedDown" /><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("SIGN_DOCUMENT_PROMPT")) %>
                        </label>
                    </div>
                </div>
                <div class="table-row" ng-if="generalTabParams.allowPopulateOCRLanguageList" ng-show="!hidePopulatedOCRLanguagePicker()">
                    <div class="table-cell">
                        <label id="OCRLanguageLabel"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("OCR_LANGUAGE")) %></label>
                    </div>
                    <div class="table-cell">
                        <select ng-model="generalTabParams.ocrLanguage" ng-options="language.IETFTag as language.Language for language in generalTabParams.ocrLanguageList"></select>
                    </div>
                </div>
            </div>
        </div>

        <div class="tab-pane simplifiedMetadata" id="fieldsTab" ng-show="showFieldsTab" ng-style="getTabBodyStyle()" ng-class="{ active: selectedTab=='fields' }" role="tabpanel">
            <div fields-directive="metadataOptions" class="fieldTabContent" hide-tabs="hideTabs" fields-control="fieldsControl" is-import-dialog="true" creating-document="{{::creatingDocument}}" is-locked-down="isEmail && isLockedDown"></div>
        </div>

        <div class="tab-pane importTabPadding" id="emailTab" ng-show="showEmailTab" style="overflow-y: auto" ng-style="getTabBodyStyle()" ng-class="{ active: selectedTab=='email' }" role="tabpanel">
            <div class="section" role="document" ng-if="emailTabParams.attachments.length > 0">
                <div class="attachmentGridOuterStyle" ng-style="{height: getAttachmentGridHeight() + 'px'}">
                    <div class="attachmentGridStyle" ui-grid="attachmentGridOptions" role="grid" aria-readonly="true" ng-style="{height: getAttachmentGridHeight() + 'px'}"></div>
                </div>

                <label class="block" ng-show="emailTabParams.linkOptions">
                    <label><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("LINK_FROM_MSG_LBL")) %></label>
                    <select ng-options="link.name for link in emailTabParams.linkOptions" ng-disabled="isLockedDown" ng-model="emailTabParams.selectedAttachmentLinkType"  ng-disabled="!hasSeparatedAttachments()" style="right: 0"></select>
                </label>
            </div>
        </div>

        <div class="tab-pane importTabPadding" id="geoLocationTab" ng-if="showGeoLocationTab && initializeGeoLocationTab" style="overflow-y: auto" ng-style="getTabBodyStyle()" ng-class="{ active: selectedTab=='geoLocation' }" role="tabpanel">
            <div embedded-map-viewer enabled="true" new-document="true" map-container="import" map-height="{{getDialogHeight() - 70}}" address="geoLocationTabParams.locationDescription" style="height: 100%"></div>
        </div>

        <div class="pane-border-top importOptionCheckbox" ng-show="showOptionCheckbox()">
            <label class="block" ng-show="emailTabParams.attachments.length > 0">
                <input type="checkbox" ng-model="emailTabParams.applyMetadataToAttachments" ng-disabled="isLockedDown || !hasSeparatedAttachments()"/><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("APPLY_METADATA_TO_ATTACHMENTS")) %>
            </label>
            <label class="block" ng-show="currentFile < fileCount">
                <input type="checkbox" ng-model="applyToAll" ng-disabled="lockApplyToAll" ng-change="toggleBatchMode(applyToAll)" /><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("BATCH_IMPORT")) %>
            </label>
        </div>
    </div>

    <div ng-if="showingPreview" class="ImportDialogPreviewPane" id="ImportDialogPreviewPane" ng-style="{height: getDialogHeight() + 'px'}" >
        <div id="importPreviewSplitter" class="importPreviewSplitter" ng-mousedown="previewResizeStart()" ng-mouseup="examinePaneWidthsTimer()" ng-dblclick="resetPreviewPaneWidth()"></div>
        <div class="ImportDialogPreviewPaneContent">
            <div ng-show="initializingPreview"><span lf-localize="LOADING_EXPAND"></span><i class="icon-spinner-small icon-spin"></i></div>
            <div ng-show="previewError">{{previewError}}</div>

            <div ng-if="previewPages.length > 0">

                <div ng-if="newPreviewPane" import-preview-pane repository="repository" import-tokens="previewTokens" ng-mouseup="examinePaneWidthsTimer()"></div>
                <div ng-if="!newPreviewPane">
                    <div class="ImportDialogPreviewToolbar">
                        <button class="btn iconography-primary" ng-disabled="!canZoomIn()" ng-click="zoomIn()" uib-tooltip="{{getString('ZOOM_IN')}}" uib-tooltip-placement="bottom" uib-tooltip-append-to-body="true">
                            <svg wa-icon="zoom-in" class="waicon24"></svg>
                        </button>
                        <button class="btn iconography-primary" ng-disabled="!canZoomOut()" ng-click="zoomOut()" uib-tooltip="{{getString('ZOOM_OUT')}}" uib-tooltip-placement="bottom" uib-tooltip-append-to-body="true">
                            <svg wa-icon="zoom-out" class="waicon24"></svg>
                        </button>
                    </div>
                    <div class="ImportDialogPreviewPages">
                        <div ng-repeat="previewPage in previewPages">
                            <img ng-src="{{previewPage.previewUrl}}" ng-hide="!previewPage.previewUrl" ng-style="getImageStyle(previewPage)" style="box-shadow: 0 2px 5px rgba(0, 0, 0, 0.4); margin: 5px;"/><br />
                        </div>
                    </div>
                </div>
            </div>
            <div ng-if="previewInfo.isPdf">
                <div import-pdf-preview token="previewTokens[0]" preview-height="getDialogHeight()"></div>
            </div>
            <div ng-if="previewInfo.isEmail">
                <div import-email-preview token="previewTokens[0]" preview-height="getDialogHeight()" ></div>
            </div>
            <div office-online-preview ng-if="previewInfo.wopiUrl" url="previewInfo.wopiUrl" style="width: 100%;" ng-style="{ height: getDialogHeight() + 'px' }"></div>
            <div lf-wopi-office-preview ng-if="previewInfo.isOffice" file-name="previewInfo.fileName" file-size="previewInfo.fileSize" file-url="previewInfo.fileUrl" style="width: 100%;" ng-style="{ height: getDialogHeight() + 'px' }"></div>
            <div ng-if="previewInfo.isNativeViewImage">
                <native-image-viewer token="previewTokens[0]"></native-image-viewer>
            </div>
        </div>
    </div>
    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <!-- Button ID will be importDialogImportButton or importDialogCreateButton-->
    <button class="btn btn-primary" id="<%=OKButtonID%>" ng-click="ok()" ng-disabled="displayingProgressDialog || !fieldsControl.fieldsReady() || importForm.$error.entryName || importForm.$invalid || generatePageTypeSelectionInvalid() || !metadataOptions.valid" lf-default><%= Laserfiche.WebAccess.Resources.StringTable.GetString(OKButtonTitle) %></button>
    <button class="btn btn-default" ng-click="cancel()" ng-disabled="displayingProgressDialog"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("CANCEL") %></button>
</asp:Content>