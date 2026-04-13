<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="UploadBitmapForm.aspx.cs" Inherits="Laserfiche.WebAccess.UploadBitmapForm" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section" ng-cloak>
        <label class="block"><Lf:Localizer runat="server" Key="SELECT_IMAGE_FILE_512KB_PROMPT" /></label>
        <div>
            <div upload style="display: inline;" url="uploadUrl" data-max-file-size="0x7ffff" data-auto-upload="true" data-accept-file-types="(\.|\/)(gif|jpe?g|png|bmp|tif?f)$" data-accept="image/bmp,image/gif,image/jpeg,image/png,image/tiff" data-not-supported-error="NOT_IMAGE_FILE_ERROR"></div>
            <div class="uploadStatus">
                <span ng-hide="!completed">
                    {{filename}} - {{prettyFilesize}}
                </span>

                <span ng-hide="completed || errorMessage" style="color: #999999;">
                    <Lf:Localizer runat="server" Key="NO_FILE_SELECTED" />
                </span>
                <span style="color: red;" ng-show="errorMessage">{{errorMessage}}</span>
            </div>
        </div>
    </div>
    <div class="section" ng-show="completed" ng-style="divStyle">
        <img id="previewImage" ng-src="{{url}}" />
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="okClick()" ng-disabled="!completed" class="btn btn-primary" lf-default LabelKey="OK" />
    <Lf:LocalizedButton runat="server" ng-click="close(null)" class="btn btn-default" LabelKey="CANCEL" />    
</asp:Content>