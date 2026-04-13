<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="AccessTokenView.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.AccessTokenView" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="exportOptionPicker">
        <label>
            {{::getString('REPORT_TYPE')}}
            <select ng-options="opt.val as opt.key for opt in reportOptions" ng-model="reportOption"></select>
        </label>
    </div>
    <div ng-show="showTrusteePicker">
        <!-- we may want to add phone-access-rights back in for phone view? -->
        <select ng-model="curDomain" ng-show="showDomainPicker()" role="combobox" aria-label="{{::getString('DOMAIN')}}" ng-options="value as key for (key, value) in domainList"></select>
        <span trustee-picker allow-multiple="{{multipleTrustees}}" allow-groups="true" show-arrow="false" ng-model="trustee" domain="{{curDomain}}" skip-everyone-group="true"></span>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button ng-click="download();" ng-disabled="!canDownload()" class="btn btn-primary" lf-default><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("OK")) %></button>
    <button ng-click="close();" class="btn"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("CANCEL")) %></button>
</asp:Content>