<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Publish.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.OfficePlugin.Publish" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <%-- 
        <div class="section" ng-show="officeEditUrl">
            <button class="btn btn-link" ng-click="openOfficeEdit();"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("EDIT_VIA_OFFICE_365") %></button>
        </div>
        <div class="section" ng-show="officeEditUrl" style="border-top: 1px solid black; position: relative;">
            <div style="position: absolute; width: 100%; top: -10px;">
                <span class="background-primary" style="padding: 0 10px;"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("OR_UPPERCASE") %></span>
            </div>
        </div>
            --%>
        <div ng-show="errorMessage.length == 0" style="margin-bottom:20px;"><%= DownloadMessage %><br />
            <a style="margin-top:10px; padding-left:50px; padding-right:50px;" id="DownloadButton" runat="server" target="_blank" class="btn btn-primary" ng-click="closeToInstall()">
                <span ng-show="curver"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("UPGRADE_OFFICE_INTEGRATION") %></span>
                <span ng-hide="curver"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("INSTALL_OFFICE_INTEGRATION") %></span>
            </a>
        </div>
        <div class="alert alert-danger" ng-show="errorMessage.length > 0">{{errorMessage}}</div>
        <div class="section">
            <div>
                <span class="background-primary" style="padding: 0 10px;"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("OR_UPPERCASE") %></span>
            </div>
        </div>
        <div class="section">
            <button class="btn" ng-hide="curver" ng-click="exportEdoc();" style="white-space: normal; word-wrap: normal; padding-left:50px; padding-right:50px;"><%= ExportMessage %></button>
            <button class="btn" ng-show="curver" ng-click="continueOP();" style="white-space: normal; word-wrap: normal; padding-left:50px; padding-right:50px;"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("CONTINUE_WITHOUT_UPGRADING") %></button>
        </div>
        <%--<div class="section"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("DO_NOT_USE_OFFICE_INTEGRATION")%><a href="https://doc.laserfiche.com/laserfiche.documentation/12/userguide/en-us/content/doc-doc-viewer.htm" style="vertical-align: baseline;" target="_blank" ><%= Laserfiche.WebAccess.Resources.StringTable.GetString("HERE_LOWERCASE")%></a>.</div>--%>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
</asp:Content>