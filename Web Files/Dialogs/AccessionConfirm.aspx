<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="AccessionConfirm.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.AccessionComfirm" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <div class="section">
        <div>
            <div ng-model="description">{{description}}</div>
        </div>
        <table>
            <tr>
                <td>
                    <div class="event" lf-localize="LOCATION" lf-localize-title="LOCATION"></div>
                </td>
                <td>
                    <div class="location" ng-model="accessionLocation">{{accessionLocation}}</div>
                </td>
            </tr>
        </table>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <button ng-click="exportBriefcase()" class="btn btn-link pull-left" ng-class="{disabled: !allowExport}" lf-localize="DOWNLOAD"></button>
    <button ng-click="start();" class="btn btn-primary" lf-default lf-localize="CONFIRM"></button>
    <button ng-click="close();" class="btn btn-default" lf-localize="CANCEL"></button>
</asp:Content>

