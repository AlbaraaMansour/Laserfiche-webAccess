<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ErrorDialog.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ErrorDialog" MasterPageFile="~/Dialogs/AngularMasterDialog.Master"%>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section noFocusOutline" ng-show="messages" tabindex="0" role="document">
        <div ng-repeat="message in messages track by $index">{{message}}</div>
    </div>
    <div class="section noFocusOutline" ng-show="errorDetails.length > 0" tabindex="0" role="document">
        <button type="button" class="btn btn-default" ng-show="!expandDetails" ng-click="expandDetails = !expandDetails"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("SHOW_DETAILS") %></button>
        <div ng-show="expandDetails" class="scroll-x scroll-y error-details">
            <table>
                <tr ng-repeat="err in errorDetails">
                    <td class="errorDetailsLabel" >{{err.Label}}</td><td class="errorDetails" ng-class="{errorDetailsPreformatted: err.Preformatted}">{{err.Details}}</td>
                </tr>
            </table>
            {{details}}
            <br />
            <button type="button" class="btn btn-default" ng-show="clipboardText.length > 0" ng-click="promptToCopyDetails()"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("COPY_DETAILS_TO_CLIPBOARD") %></button>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton id="OkButton" runat="server" ng-click="close(true)" class="btn btn-primary"/>
</asp:Content>