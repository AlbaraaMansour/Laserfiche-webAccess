<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="UploadAttachmentForm.aspx.cs" Inherits="Laserfiche.WebAccess.UploadAttachmentForm" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section" ng-cloak>
        <label class="block"><Lf:Localizer runat="server" Key="ATTACH_FILE_PROMPT" /></label>
        <div class="block">
            <div upload style="display: inline;" url="uploadUrl" data-auto-upload="true"></div>
            <div ng-if="dynamicObject">
                <uib-progressbar value="dynamicObject.value" type="info" class="active progress-striped block"></uib-progressbar>
            </div>
            <div class="uploadStatus" ng-hide="dynamicObject">
                <span ng-hide="!completed">
                    {{filename}} - {{prettyFilesize}}
                </span>

                <span ng-hide="completed" class="explanation">
                    <Lf:Localizer runat="server" Key="NO_FILE_SELECTED" />
                </span>
            </div>
            <div class="ErrorMessage" ng-show="errorMessage">{{errorMessage}}</div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="okClick()" ng-disabled="!completed" class="btn btn-primary" LabelKey="OK" />
    <Lf:LocalizedButton runat="server" ng-click="close(null)" class="btn btn-default" LabelKey="CANCEL" />    
</asp:Content>
