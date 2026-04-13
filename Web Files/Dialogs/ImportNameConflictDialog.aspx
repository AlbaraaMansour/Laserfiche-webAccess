<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ImportNameConflictDialog.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ImportNameConflictDialog" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div wcag-directive ng-model="model.nameConflictResolution" class="section" role="document" aria-describedby="DescriptionDiv">
        <div style="overflow-wrap: break-word">
            <%= EntryExistsFormatted %>
        </div>
        <br />

        <div style="display: inline-block">
            <label class="block" id="newDocumentLabel" ng-show="showNewDocument" style="height: 27px;"><input ng-model="model.nameConflictResolution" value="newDocument" type="radio" role="radio" aria-labelledby="newDocumentLabel">
                <%= Laserfiche.WebAccess.Resources.StringTable.GetString("AUTOMATICALLY_RENAME") %>
                <span style="padding-left: 20px; vertical-align: initial;"><input type="text" ng-model="model.newDocumentName" ng-disabled="model.nameConflictResolution != 'newDocument'" /></span>
            </label>
        </div>

        <label class="block" id="newVersionLabel" ng-show="showNewVersion" style="height: 27px;"><input ng-model="model.nameConflictResolution" value="newVersion" type="radio" role="radio" aria-labelledby="newVersionLabel">
            <%= Laserfiche.WebAccess.Resources.StringTable.GetString("ADD_AS_NEW_VERSION") %>
        </label>
        <div ng-show="model.nameConflictResolution == 'newVersion'" style="margin-left: 6px;">
            <table style="width: 90%">
                <tr>
                    <td><label><%= Laserfiche.WebAccess.Resources.StringTable.GetString("VERSION_COMMENT_PROMPT") %></label></td>
                    <td>
                        <form name="editVersionForm">
                            <span style="padding-left: 20px;">
                                <textarea ng-model="model.versionComments" style="width: 100%; resize: none; height: 8em" maxlength="800" ng-maxlength="800"></textarea>
                            </span>
                            <%--<span style="padding-left: 20px;"><input type="text" ng-model="model.versionComment" /></span>--%>
                            <div ng-show="editVersionForm.$error.maxlength" class="error" lf-localize="INVALID_VERSION_COMMENT_LENGTH_ERROR"></div>
                        </form>
                    </td>
                </tr>
                <tr ng-show="::!loginInfo.HiddenFeatures.HideVersionLabels">
                    <td><%= Laserfiche.WebAccess.Resources.StringTable.GetString("VERSION_LABELS_PROMPT") %></td>
                    <td>
                        <span style="padding-left: 20px;">
                            <input type="text" style="width: 100%;" ng-model="model.versionLabels" version-label-validation placeholder="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("VERSION_LABELS_PLACEHOLDER_TEXT") %>"/>
                        </span>
                    </td>
                </tr>
            </table>
        </div>

        <label class="block" id="overwriteLabel" ng-show="showOverwrite" style="height: 27px;"><input ng-model="model.nameConflictResolution" value="overwrite" type="radio" role="radio" aria-labelledby="overwriteLabel">
            <%= Laserfiche.WebAccess.Resources.StringTable.GetString("OVERWRITE_EXISTING_DOCUMENT") %>
        </label>

        <label class="block" id="skipFileLabel" style="height: 27px;"><input ng-model="model.nameConflictResolution" value="skipFile" type="radio" role="radio" aria-labelledby="skipFileLabel">
            <%= Laserfiche.WebAccess.Resources.StringTable.GetString("SKIP_THIS_FILE") %>
        </label>

        <label class="block" ng-show="showApplyToAll">
            <br />
            <input type="checkbox" ng-model="model.applyToAll" /><Lf:Localizer runat="server" Key="APPLY_TO_ALL" />
        </label>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton id="OkButton" runat="server" ng-click="okClick()" class="btn btn-primary" LabelKey="OK" lf-default />
    <Lf:LocalizedButton id="CancelButton" runat="server" ng-click="cancelClick()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>