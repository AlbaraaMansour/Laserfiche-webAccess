<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="Publish.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Scanning.Publish" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div>
        <span lf-localize="DOWNLOAD_SCANNING_DESCRIPTION"></span>
    </div>

    <div class="section" style="text-align: center;">
        <a id="DownloadButton" href="<%= installLocation %>" target="_blank" title="{{downloadTitle}}" class="btn btn-primary" ng-show="errorMessage.length == 0" ng-click="closeToInstall()">
            <%= DownloadMessage %>
        </a>
        <div class="alert alert-danger" ng-show="errorMessage.length > 0">{{errorMessage}}</div>
    </div>

    <div class="section">
        <span style="font-weight:bold; vertical-align:baseline"><Lf:Localizer runat="server" Key="NOTE_PROMPT" />:</span>&nbsp;<Lf:Localizer runat="server" Key="SCANNING_PUBLISH_NOTE_ONE" /></u> 
    </div>
    
    <script type="text/javascript">
        document.getElementById("DownloadButton").focus();
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-primary" LabelKey="CLOSE" />
</asp:Content>