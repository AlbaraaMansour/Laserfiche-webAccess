<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ImportDialogUploadForm.aspx.cs" Inherits="Laserfiche.WebAccess.ImportDialogUploadForm" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <!-- TODO: Use uploadForm directive? -->
    <div class="uploadFormContainer" id="UploadFormContainer" upload-dropzone dropzone-overlay-id="uploadDropzone">
        <div ng-cloak class="section" ng-hide="uploadNewVersion && files.length > 0">
            <span id="UploadInstructionsLabel" style="display: inline">
                <label ng-if="uploadNewVersion && files.length == 0" style="padding-top: 4px;"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("SELECT_FILE_TO_UPLOAD") %></label>
                <label ng-if="!uploadNewVersion" style="padding-top: 4px;"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("SELECT_FILES_TO_UPLOAD") %></label>
            
                <span role="form" aria-describedby="UploadInstructionsLabel" id="ImportUploader" style="padding-left: 10px;">
                    <div style="display: inline;" upload url="uploadUrl" use-s3="true" max-chunk-size="{{maxChunkSize}}" data-auto-upload="true" data-multiple="::!uploadNewVersion" data-concurrent-upload-limit="{{concurrentUploadLimit}}" button-title="BROWSE"></div>
                    <div style="display: inline-block; margin-left: 20px;" ng-show="uploading && files.length > 0">{{progressMessage}}</div>
                </span>
            </span>
            <uib-progressbar value="dynamicObject.value" class="active progress-striped block" ng-show="uploading && files.length > 0"></uib-progressbar>
        </div>
    
        <div class="section" ng-show="files.length > 0" role="document">
            <div id="FilesToImportDiv"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("FILES_TO_IMPORT_PROMPT") %></div>

            <table style="display: block; text-align: left; color: #555; padding-left: 10px;" role="grid" tabindex="0" aria-labelledby="FilesToImportDiv">
                <tr ng-repeat="uploadedfile in files" role="row">
                    <td style="min-width: 20px;" role="gridcell">
                        <span ng-show="uploadedfile.completed">
                            <i class="icon-goodsig small"></i>
                        </span>
                    </td>
                    <td style="overflow-wrap: break-word; max-width: 230px" role="gridcell">
                        <span class="uploadFormFilename">{{uploadedfile.filename}}</span>
                        <div class="ErrorMessage" ng-show="uploadedfile.errorMessage">{{uploadedfile.errorMessage}}</div>
                    </td>
                    <td style="text-wrap: none; white-space: nowrap;" role="gridcell">
                        <span class="uploadFormFilesize">{{uploadedfile.prettyFilesize}}</span>
                    </td>
                    <td style="min-width: 100px; text-align: right; role="gridcell">
                        <span>{{uploadedfile.prettyProgress}}</span>
                    </td>
                    <td role="gridcell">
                        <span ng-show="uploadedfile.completed && uploadedfile.removing">
                                <%= Laserfiche.WebAccess.Resources.StringTable.GetString("REMOVE") %>
                            </span>
                        <a href="javascript:void(0)" ng-show="uploadedfile.completed && !uploadedfile.removing" ng-click="removeFile(uploadedfile);" style="cursor: pointer;"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("REMOVE") %></a>
                        <a href="javascript:void(0)" ng-show="!uploadedfile.completed" ng-click="cancelUpload(uploadedfile);" style="cursor: pointer;"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("CANCEL") %></a>
                    </td>
                </tr>
            </table>
        </div>

        <div class="section" ng-show="files.length == 0"><span style="color: #b9b9b9;"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("NO_FILES_UPLOADED") %></span></div>
    
        <div id="uploadDropzone" class="uploadDropzone">
            <div class="uploadDropzoneInner">
            </div>
        </div>

        <div ng-if="showCloudImport" ng-show="files.length == 0" runat="server" id="cloudImportSection">
            <hr class="cloudImportDivider"></hr>
            <span style="font-weight: 600;"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("SELECT_FILE_UPLOAD_WEB_APPS") %></span>
            <div ng-if="googleDriveImport"  style="" runat="server" id="googleDrive">
                <a ng-click="doCloudImport('GoogleDrive')" style="cursor: pointer"><img lf-src="assets/images/CloudImport/GoogleDrive.png" style="margin: 5px;" />Google Drive</a>
            </div>
            <div ng-if="oneDriveImport" style="" runat="server" id="oneDrivePersonal">
                <a ng-click="doCloudImport('OneDrive')" style="cursor: pointer"><img lf-src="assets/images/CloudImport/OneDrive.png" style="margin: 5px;"/>OneDrive</a>
            </div>
            <div ng-if="oneDriveImport" style="" runat="server" id="oneDriveBusiness">
                <a ng-click="doCloudImport('OneDriveBusiness')" style="cursor: pointer"><img lf-src="assets/images/CloudImport/OneDriveBusiness.png" style="margin: 5px;" />OneDrive Business</a>
            </div>
        </div>

        <div ng-if="showScanningServiceImport" style="" runat="server" id="scannerService">
            <hr class="cloudImportDivider"></hr>
            <span style="font-weight: 600; display: block"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("SELECT_FILE_UPLOAD_OTHER") %></span>
            <a ng-click="doScanningServiceImport()" style="cursor: pointer; display: block"><img lf-src="assets/images/Scan.png" style="margin: 5px; width: 24px; height: 24px" />Scanner</a>
        </div>
     </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button ng-click="okClick()" ng-disabled="(files.length == 0) || !completed" class="btn btn-primary" lf-default><%= Laserfiche.WebAccess.Resources.StringTable.GetString("OK")%></button>
    <button ng-click="cancelClick()" class="btn btn-default"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("CANCEL")%></button>
</asp:Content>