<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="Briefcase.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Signing.Briefcase" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <table>
            <tr>
                <td class='image'>
                    <div class="signatureImageContainer">
                        <div ng-hide="hasImage">
                            <div class="noImage"></div>
                            <div class="noImageText unselectable" lf-localize="NO_IMAGE"></div>
                        </div>
                        <img ng-show="hasImage" class="signatureImage" ng-src="{{imageData}}" />
                    </div>
                    <div class="signatureValidationContainer" ng-class="{overlayWithImage: hasImage}">
                        <i ng-if="isValid" class="icon-goodsig validationIcon"></i>
                        <i ng-if="!isValid" class="icon-badsig validationIcon"></i>
                    </div>
                </td>
                <td>
                    <table class="content">
                        <tr><td lf-localize="SIGNED_BY"></td><td>{{signerName}}</td></tr>
                        <tr><td></td><td class="caption">{{timestampString}}</td></tr>
                        <tr ng-show="comments"><td lf-localize="REASON_PROMPT"></td><td>{{comments}}</td></tr>
                        <tr ng-show="!isValid && validationMessage"><td lf-localize="INVALID"></td><td class="validationMessage">{{validationMessage}}</td></tr>

                        <tr ng-show="showDetails && certInfo.IssuedToOrganization"><td lf-localize="ISSUED_TO_PROMPT"></td><td>{{certInfo.IssuedToOrganization}}</td></tr>
                        <tr ng-show="showDetails && certInfo.IssuedByOrganization"><td lf-localize="ISSUED_BY_PROMPT"></td><td>{{certInfo.IssuedByOrganization}}</td></tr>
                        <tr ng-show="showDetails && certInfo.IssuedOn"><td lf-localize="VALID_FROM_PROMPT"></td><td>{{certInfo.IssuedOn | date:"medium"}}</td></tr>
                        <tr ng-show="showDetails && certInfo.ExpiresOn"><td lf-localize="VALID_TO_PROMPT"></td><td>{{certInfo.ExpiresOn | date:"medium"}}</td></tr>
                        <tr ng-show="showDetails && certInfo.ProtocolName"><td lf-localize="PROTOCOL_NAME_PROMPT"></td><td>{{certInfo.ProtocolName}}</td></tr>
                        <tr ng-show="showDetails && certInfo.KeySize"><td lf-localize="KEY_SIZE_PROMPT"></td><td>{{certInfo.KeySize}}</td></tr>
                        <tr ng-show="showDetails && certInfo.Fingerprint"><td lf-localize="THUMBPRINT_PROMPT"></td><td>{{certInfo.Fingerprint | longhex:8}}</td></tr>
                        
                        <tr>
                            <td colspan="2" class="showDetails" >
                                <a href="javascript:void(0)" class="btn-links" ng-click="showDetails = !showDetails" >
                                    <span ng-show="showDetails"><svg class="waicon18" wa-icon="arrow-up"></span>
                                    <span ng-show="!showDetails"><svg class="waicon18" wa-icon="arrow-right"></span>
                                    <span ng-show="!showDetails" lf-localize="SHOW_DETAILS"></span>
                                    <span ng-show="showDetails" lf-localize="HIDE_DETAILS"></span>
                                </a>
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button ng-click="ok()" class="btn btn-primary" lf-localize="OK"></button>
    <button ng-click="close()" class="btn btn-default" lf-localize="CLOSE"></button>
</asp:Content>
