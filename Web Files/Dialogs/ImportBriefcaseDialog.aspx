<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ImportBriefcaseDialog.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ImportBriefcaseDialog" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">

    <div class="section">
        <div class="table-container">
            <div class="table-row">
                <div class="table-cell">
                    <label><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("FOLDER_PROMPT")) %></label>
                </div>
                <div class="table-cell">
                    <input type="text" ng-model="options.folderPath" />
                    <button class="btn" ng-click="BrowseForFolder();"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("BROWSE") %></button>
                </div>
            </div>
            <div class="table-row" ng-show="volumesList && volumesList.length > 1">
                <div class="table-cell">
                    <label><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("VOLUME")) %></label>
                </div>
                <div class="table-cell">
                    <select ng-model="selected.volume" ng-options="volume as volume.name for volume in volumesList" ng-change="selectVolume()"></select>
                </div>
            </div>
        </div>
        <div>
            <table>
                <tr>
                    <td style="vertical-align: top">
                        <input type="checkbox" ng-model="options.mergeFolderStructure" id="mergeFolderStructureCheckbox"/>
                    </td>
                    <td>
                        <label for="mergeFolderStructureCheckbox">
                            <%= Laserfiche.WebAccess.Resources.StringTable.GetString("MERGE") %>
                        </label>
                    </td>
                </tr>
            </table>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="ok()" ng-disabled="displayingProgressDialog || !allowOk"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("OK") %>
    </button>
    <button class="btn btn-default" ng-click="cancel()" ng-disabled="displayingProgressDialog"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("CANCEL") %></button>
</asp:Content>