<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ImportErrorDialog.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ImportErrorDialog" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
 
        <div role="document" tabindex="0" class="noFocusOutline">
            {{msg}}
        <br /><br />
            {{errMessage}}
        </div>
    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="retryClick()" class="btn btn-default" LabelKey="RETRY_FILE" ng-if="allowRetry" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="skipClick()" class="btn btn-default" LabelKey="SKIP_FILE" ng-if="allowSkip"/>
    <Lf:LocalizedButton runat="server" ng-click="cancelClick()" class="btn btn-default" LabelKey="CANCEL" ng-if="allowSkip || allowRetry" />
    <Lf:LocalizedButton runat="server" ng-click="cancelClick()" class="btn btn-default" LabelKey="OK" ng-if="!allowSkip && !allowRetry" />
</asp:Content>