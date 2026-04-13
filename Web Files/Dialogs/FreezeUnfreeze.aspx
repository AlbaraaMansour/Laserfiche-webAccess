<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="FreezeUnfreeze.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.FreezeUnfreeze" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section" role="document" aria-describedby="FreezeUnfreezeDescriptionDiv">
        <div ng-show="action != 'freeze'">
            <div id="FreezeUnfreezeDescriptionDiv">{{ description }}</div>
        </div>
        <div ng-show="action == 'freeze'">
            <div lf-localize="{{ freezeReasonKey }}"></div>
            <textarea class="freezeReasonInput" ng-model="freezeReason" style="margin-top: 10px;" conflict-placeholder="conflicted"></textarea>
        </div>
    </div>    
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="close(true)" class="btn btn-primary" LabelKey="OK" lf-default ng-disabled="action == 'freeze' && !freezeReason" />
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>