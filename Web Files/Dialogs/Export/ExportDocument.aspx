<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ExportDocument.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Export.ExportDocument" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Laserfiche" TagName="Watermark" Src="~/Controls91/WatermarkSelection.ascx" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="exportDocumentForm">
        <div id="MainForm" runat="server">
            <div class="section">
                <div class="table-container">
                    <div style="margin-bottom: 20px">
                        {{selectionString}}
                    </div>
                    <div class="table-row">
                        <select ng-model="exportType" class="exportTypeDropdown" ng-options="type.value as type.key for type in exportTypesList"></select>
                        <select ng-show="exportType == 'image' || (exportType == 'zip' && multiselect)" class="exprtImageFormatDropdown" ng-model="exportFormat" ng-options="f.Key for f in exportOptions"></select>
                    </div>      
                </div>         
            </div>

            <div class="section">
                <div class="table-container" ng-show="exportType != 'briefcase' && exportType != 'zip_mixed'">
                    <div class="table-row exportOption" ng-if="exportType == 'image' || exportType == 'text'"> 
                        <div class="table-cell exportOptionCol1">
                            <label><Lf:Localizer runat="server" Key="SELECT_PAGES_PROMPT" /></label>
                        </div>
                        <div class="table-cell exportOptionCol2">
                            <div page-picker-container></div>
                        </div>
                    </div>
                
                    <div class="table-row exportOption" ng-show="watermarks && watermarks.length > 1 && (exportType == 'image' || (exportType == 'zip' && exportFormat.Value != -10 && exportFormat.Value != -20))"> 
                        <div class="table-cell exportOptionCol1">
                            <label for="WatermarkDropdown" ng-show="!optionalWatermarks"><Lf:Localizer runat="server" Key="SELECT_A_WATERMARK_PROMPT" /></label>
                            <label for="WatermarkDropdown" ng-show="optionalWatermarks"><Lf:Localizer runat="server" Key="OPTIONAL_WATERMARKS" /></label>
                        </div>
                        <div class="table-cell exportOptionCol2">
                            <Laserfiche:Watermark id="Watermarks" runat="server" />
                        </div>
                    </div>

                    <div class="table-row exportOption" ng-show="exportType == 'image' && <%= System.Security.Cryptography.CryptoConfig.AllowOnlyFipsAlgorithms ? "false" : "true" %>"> 
                        <div class="table-cell exportOptionCol1">
                            <label for="exportPasswordBox"><Lf:Localizer runat="server" Key="PASSWORD" /></label>
                        </div>
                        <div class="table-cell">
                            <input ng-disabled="exportFormat.Value != <%= (int)Laserfiche.WebAccess.Common.WA_Document_Format.DOCUMENT_FORMAT_PDF %>" type="password" ng-trim="false" ng-model="pdfPassword" id="exportPasswordBox" placeholder="<%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("PASSWORD")) %>" autocomplete="off" />
                        </div>
                    </div>
                </div>
                <!-- export as briefcase options (desktop/tablet) -->
                <div class="table-container" ng-show="exportType == 'briefcase'">
                    <div class="table-row"> 
                        <div class="table-cell briefcaseOptionCol1">
                            <label for="briefcaseBox"><Lf:Localizer runat="server" Key="BRIEFCASE_NAME" /></label>
                        </div>
                        <div class="table-cell briefcaseOptionCol2">
                            <input type="text" ng-model="briefcaseName" id="briefcaseBox"/>
                        </div>
                    </div>
               
                    <div class="table-row"> 
                        <div class="table-cell briefcaseOptionCol1">
                            <label id="IncludeSubfoldersLabel"><Lf:Localizer runat="server" Key="INCLUDE_SUBFOLDER" /></label>
                        </div>
                        <div class="table-cell briefcaseOptionCol2">
                            <div>
                                <input type="checkbox" data-size="small" ng-model="includeSubfolders" id="includeSubfoldersSwitch" aria-labelledby="IncludeSubfoldersLabel" bootstrap-switch/>
                                <span role="alert" aria-relevant="all" class="hiddenDescription" aria-live="assertive" aria-atomic="true">{{includeSubfolders ? getString("ON") : getString("OFF")}}</span>
                            </div>
                        </div>
                    </div>

                    <div class="table-row" ng-show="isQuickAccessView"> 
                        <div class="table-cell briefcaseOptionCol1">
                            <label id="PreserveFolderStructureLabel"><Lf:Localizer runat="server" Key="PRESERVE_FOLDER_STRUCTURE" /></label>
                        </div>
                        <div class="table-cell briefcaseOptionCol2">
                            <div>
                                <input type="checkbox" data-size="small" ng-model="preserveStructure" id="preserveStructureSwitch" aria-labelledby="PreserveFolderStructureLabel"/>
                                <span role="alert" aria-relevant="all" class="hiddenDescription" aria-live="assertive" aria-atomic="true">{{preserveStructure ? getString("ON") : getString("OFF")}}</span>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- more briefcase options -->
                <div ng-show="exportType == 'briefcase'">
                    <div style="margin: 10px 0;">
                        <label>
                            <input type="checkbox" ng-model="encryptBriefcase" aria-labelledby="EncryptLabel">
                            <Lf:Localizer ID="Localizer2" runat="server" Key="ENCRYPT" />
                        </label>
                    </div>
                    <div class="table-container" ng-show="encryptBriefcase">
                        <div class="table-row"> 
                            <div class="table-cell briefcaseOptionCol1">
                                <label for="exportPasswordBox"><Lf:Localizer runat="server" Key="PASSWORD" /></label>
                            </div>
                            <div class="table-cell">
                                <input type="password" id="exportPasswordBox" ng-trim="false" ng-model="password1" ng-disabled="!encryptBriefcase" autocomplete="off">
                            </div>
                        </div>
               
                        <div class="table-row"> 
                            <div class="table-cell briefcaseOptionCol1">
                                <label for="exportPasswordBox2"><Lf:Localizer runat="server" Key="VERIFY" /></label>
                            </div>
                            <div class="table-cell">
                                <input type="password" id="exportPasswordBox2" ng-trim="false" ng-model="password2" ng-disabled="!encryptBriefcase" autocomplete="off">
                            </div>
                        </div>
                    </div>
                    <div style="margin: 10px 0;" ng-hide="loginInfo.HiddenFeatures.HideSignatures || !loginInfo.HasDigitalSignatures">
                        <label>
                            <input type="checkbox" ng-model="signBriefcase" aria-labelledby="SignLabel">
                            <Lf:Localizer ID="Localizer5" runat="server" Key="SIGN_BRIEFCASE" />
                        </label>
                    </div>
                </div>
                <!-- export folder contents options -->
                <div class="export-zip-mixed" ng-show="exportType == 'zip_mixed'">

                    <%= Laserfiche.WebAccess.Resources.StringTable.GetString("CHOOSE_IMAGE_FORMAT") %>
                    <br />

                    <select class="exprtImageFormatDropdown" ng-model="exportFormat" ng-options="f.Key for f in exportOptions"
                         ng-disabled="!exportFolderContentsOptions.edocOptions.exportImage && !exportFolderContentsOptions.pdfOptions.exportImage && !exportFolderContentsOptions.imageOptions.exportImage"></select>
                   
                    <br />
                    <br />

                    <div ng-show="addedReport">
                        <span>
                            <%= Laserfiche.WebAccess.Resources.StringTable.GetString("METADATA_REPORT_ADDED") %>
                        </span>
                        <span style="float: right">
                            <a class="exportDocumentSettings" href="javascript:void(0);" ng-click="removeMetadataReport();"><Lf:Localizer runat="server" Key="REMOVE" /></a>
                        </span>
                    </div>

                    <div ng-show="!addedReport && allowReport()">
                        <a class="exportDocumentSettings" href="javascript:void(0);" ng-click="addMetadataReport();"><Lf:Localizer runat="server" Key="ADD_METADATA_REPORT" /></a>
                    </div>

                    <br />

                    <!-- "SHOW/HIDE ADVANCED" -->
                    <a href="javascript:void(0)" class="btn-link ToggleAdvancedPropertiesLink" aria-role="button" tabindex="0" ng-click="toggleAdvancedZipOptions()">
                        <span ng-show="showingAdvancedZipOptions"><svg class="waicon18" wa-icon="arrow-down"/></span>
                        <span ng-show="!showingAdvancedZipOptions"><svg class="waicon18" wa-icon="arrow-right"/></span>
                        <%= Laserfiche.WebAccess.Resources.StringTable.GetString("ADVANCED_ZIP_OPTIONS") %>
                    </a>

                    <br />
                    <br />

                    <div class="table-container" style="border: 1px solid #e0e0e0; border-collapse: collapse;" ng-show="showingAdvancedZipOptions">
                        <div class="table-row" style="border-bottom: 1px solid #e0e0e0;"> 
                            <div class="table-cell exportFolderContentsOptionCol1">
                                <Lf:Localizer runat="server" Key="FILE_TYPE_PROMPT" />
                            </div>
                            <div class="table-cell exportFolderContentsOptionCol2">
                                <Lf:Localizer runat="server" Key="ELECTRONIC_FILE" />
                            </div>
                            <div class="table-cell exportFolderContentsOptionCol2">
                                <Lf:Localizer runat="server" Key="IMAGE" />
                            </div>
                            <div class="table-cell exportFolderContentsOptionCol2">
                                <Lf:Localizer runat="server" Key="TEXT" />
                            </div>
                        </div>

                        <div class="table-row"> 
                            <div class="table-cell exportFolderContentsOptionCol1">
                                <svg wa-icon="edoc-generic-20" class="waicon20" /> <Lf:Localizer runat="server" Key="ELECTRONIC_FILE" />
                            </div>
                            <div class="table-cell exportFolderContentsOptionCol2">
                                <input type="checkbox" disabled checked />
                            </div>
                            <div class="table-cell exportFolderContentsOptionCol2">
                                <input type="checkbox" ng-model="exportFolderContentsOptions.edocOptions.exportImage" />
                            </div>
                            <div class="table-cell exportFolderContentsOptionCol2">
                                <input type="checkbox" ng-model="exportFolderContentsOptions.edocOptions.exportText" />
                            </div>
                        </div>

                        <div class="table-row"> 
                            <div class="table-cell exportFolderContentsOptionCol1">
                                <svg wa-icon="edoc-pdf-20" class="waicon20" /> <Lf:Localizer runat="server" Key="PDF" />
                            </div>
                            <div class="table-cell exportFolderContentsOptionCol2">
                                <input type="checkbox" disabled checked />
                            </div>
                            <div class="table-cell exportFolderContentsOptionCol2">
                                <input type="checkbox" ng-model="exportFolderContentsOptions.pdfOptions.exportImage" />
                            </div>
                            <div class="table-cell exportFolderContentsOptionCol2">
                                <input type="checkbox" ng-model="exportFolderContentsOptions.pdfOptions.exportText" />
                            </div>
                        </div>

                        <div class="table-row"> 
                            <div class="table-cell exportFolderContentsOptionCol1">
                                <svg wa-icon="document-20" class="waicon20"/> <Lf:Localizer runat="server" Key="IMAGE" />
                            </div>
                            <div class="table-cell exportFolderContentsOptionCol2">
                                <input type="checkbox" disabled />
                            </div>
                            <div class="table-cell exportFolderContentsOptionCol2">
                                <input type="checkbox" disabled checked />
                            </div>
                            <div class="table-cell exportFolderContentsOptionCol2">
                                <input type="checkbox" ng-model="exportFolderContentsOptions.imageOptions.exportText" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="section" ng-show="showMoreExportOptions == true">
                <a class="exportDocumentSettings" href="javascript:void(0);" ng-click="showSettings();"><Lf:Localizer ID="Localizer1" runat="server" Key="MORE_EXPORT_PROMPT" /></a>
            </div>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="showOptions()" class="btn btn-link pull-left optionsLink" LabelKey="DOWNLOAD_OPTIONS"/>
    <Lf:LocalizedButton runat="server" ng-click="showOptions()" class="btn btn-link pull-left smallOptionsLink" LabelKey="OPTIONS"/>
    <Lf:LocalizedButton runat="server" ng-click="okClick()" class="btn btn-primary" LabelKey="DOWNLOAD" lf-default ng-disabled="exportType == 'image' && pageRangeOption == 'some' && (exportDocumentForm.$error.pageRangeFormat || exportDocumentForm.$error.pageRangeLimit)"/>
    <Lf:LocalizedButton runat="server" ng-click="cancelClick()" class="btn btn-default" LabelKey="CANCEL"/>
</asp:Content>