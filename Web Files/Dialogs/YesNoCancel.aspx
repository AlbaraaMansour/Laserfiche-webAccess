<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="YesNoCancel.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.YesNoCancel" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section" role="document" aria-describedby="DescriptionDiv">
        <div class="alert alert-danger" ng-show="showWarning">
            {{ warning }}
        </div>
        <div id="DescriptionDiv" style="margin-bottom: 24px;">
            <span style="white-space: pre-wrap;">{{ literalDescription || description }}</span>
        </div>
        <label class="block" ng-hide="hideDoNoShow">
            <input type="checkbox" ng-model="dontAsk" /><Lf:Localizer runat="server" Key="DO_NOT_SHOW_DIALOG_AGAIN" />
        </label>
    </div>    
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <div lf-bind-class-once="showWarning || mode == 'dc' || mode == 'd'? 'pull-left' : ''">
        <Lf:LocalizedButton id="DeleteButton" runat="server" ng-click="close(true)" class="btn btn-danger" ng-show="mode == 'dc' || mode == 'd'" lf-default />
        <Lf:LocalizedButton id="DiscardButton" runat="server" ng-click="close(true)" class="btn btn-danger" ng-show="mode == 'dic' || mode == 'di'" lf-default />
        <Lf:LocalizedButton id="YesButton" runat="server" ng-click="close(true)" class="btn" ng-class='{ "btn-primary": !showWarning, "btn-danger": showWarning }' ng-show="mode == 'ync' || mode == 'yn'" lf-default />
        <Lf:LocalizedButton id="OkButton" runat="server" ng-click="close(true)" class="btn" ng-class='{ "btn-primary": !showWarning, "btn-danger": showWarning }' ng-show="mode == 'o' || mode == 'oc'" lf-default />
        <Lf:LocalizedButton id="NoButton" runat="server" ng-click="close(false)" class="btn" ng-class='{ "btn-default": !dangerNoButton, "btn-danger": dangerNoButton }' ng-show="mode == 'ync' || mode == 'yn'" ng-disabled="dontAsk" />
        <Lf:LocalizedButton id="CancelButton" runat="server" ng-click="close()" class="btn btn-default" ng-show="!hideCancel && (mode == 'ync' || mode == 'oc' || mode == 'c' || mode == 'dc' || mode == 'dic')" ng-disabled="dontAsk" />
    </div>
</asp:Content>