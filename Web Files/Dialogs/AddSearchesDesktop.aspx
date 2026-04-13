<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddSearchesDesktop.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.AddSearchesDesktop" MasterPageFile="~/Dialogs/AngularMasterDialog.Master"%>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="PickerOptionsTable">
        <div ng-repeat="search in allSearches">
            <label class="pickerItemName">
                <input ng-model="searchSelected[search.directiveName]" type="checkbox" class="pickerItemCheckBox"/>
                <span>{{search.displayName}}</span>
            </label>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <div style="margin-left: auto;margin-right: auto">        
        <button class="btn btn-link btn-no-shadow pull-left" ng-if="!inRecycleBin" ng-click="openManageCustomFilters()"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("MANAGE_CUSTOM_FILTERS_TITLE")) %></button>
        <button ng-click="changeSearchesAndClose()" class="btn btn-primary"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("OK")) %></button>
        <button ng-click="close()" class="btn btn-default"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("CANCEL")) %></button>
    </div>
</asp:Content>