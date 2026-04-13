<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ManageElecFile.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ManageElecFile" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section" ng-if="hasEfile">
        <span lf-localize="ELECTRONIC_FILE"></span>
        <button class="btn tbButton" style="display: inline" class="btn" ng-if="allowDelete" ng-click="deleteEfile()"><svg class="waicon18" wa-icon="delete"></svg></button>
    </div>
    <div class="section" ng-if="!hasEfile">
        <span>{{uploadPromptString}}</span>
    </div>
    <div class="section" ng-if="allowUpload">
        <div style="display: inline;" upload url="uploadUrl" use-s3="true" data-auto-upload="true" max-chunk-size="{{maxChunkSize}}" ng-if="allowDelete" ng-hide="!hasEfile || uploading" data-multiple="false" button-title="REPLACE"></div>
        <div style="display: inline;" upload url="uploadUrl" use-s3="true" data-auto-upload="true" max-chunk-size="{{maxChunkSize}}" ng-hide="hasEfile || uploading" data-multiple="false" button-title="UPLOAD"></div>
        <uib-progressbar ng-hide="!uploading" value="dynamicObject.value" type="info" class="active progress-striped block"></uib-progressbar>
        <div ng-show="(!hasEfile || allowDelete) && !uploading && !completed" lf-localize="NO_FILE_UPLOADED"></div>
        <div ng-show="!uploading && completed">{{uploadedFile.filename}}</div>
    </div>
    <div class="section" ng-if="!allowUpload">
        <div class="alert-danger alert" lf-localize="INSUFFICIENT_RIGHTS_UPLOAD_EFILE"></div>
    </div>
    <div class="section" ng-if="!allowDelete && hasEfile">
        <div class="alert-danger alert" lf-localize="INSUFFICIENT_RIGHTS_DELETE_EFILE"></div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CLOSE"/>
</asp:Content>
