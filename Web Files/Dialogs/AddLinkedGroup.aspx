<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddLinkedGroup.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.AddLinkedGroup" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div entry-listing-picker class="entryPicker use-background-color" repository="{{repository}}" selected-entry="selectedLinkGroupEntry" selected-breadcrumb="selectedBreadcrumb" exclude-selection="0,1" entry-id="{{startId}}"></div>
    <div>
        <form name="addLinkForm">
            <div id="linkPaneLinkGroupComment" style="margin-top:10px">
                <label class="body2" lf-localize="COMMENTS_PROMPT"></label>
                <div class="linkInfoBlockContent">
                    <textarea style="resize:none; width: 100%; height: 5em" ng-model="newLinkComment" maxlength="1000" ng-maxlength="1000"></textarea>
                    <div ng-show="addLinkForm.$error.maxlength" class="error" lf-localize="INVALID_LINK_COMMENT_LENGTH_ERROR"></div>
                </div>
            </div>
        </form>
    </div>
    <h5 class="textDivider"><span lf-localize="OR_UPPERCASE"></span></h5>
    <div class="btn btn-link" tabindex="0" lf-localize="IMPORT_NEW_DOCUMENT_PROMPT" style="padding-left:0px" ng-click="importHandler()" ng-enter="importHandler()"></div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="addLinkForm.$invalid || !canSelectEntry(selectedLinkGroupEntry)" lf-localize="SELECT"></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>