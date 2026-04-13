<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddSearches.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.AddSearches" MasterPageFile="~/Dialogs/AngularMasterDialog.Master"%>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="searchTypesContainer">
        <span tabindex="0" ng-repeat="search in regularSearches track by search.directiveName" style="padding: 0px 15px;display:block; position: relative;" class="searchTypeLabel" ng-style=" {'border-bottom': '1px solid #e3e3e3'}">
            <input id="toggle_{{search.directiveName}}" type="checkbox" ng-model="searchSelected[search.directiveName]" />
            <label for="toggle_{{search.directiveName}}" style="width:100%; padding: 5px initial;">{{search.displayName}}</label>
        </span>

        <span tabindex="1" ng-show="rmSearches.length > 0" style="padding: 0px 15px;display:block; position: relative;" class="searchSubTypeLabel" ng-style="!($last) && {'border-bottom': '1px solid #e3e3e3'}">
            <input ng-checked="showRMSearches" id="toggle_showRMSearches" type="checkbox" ng-model="showRMSearches" />
            <label for="toggle_showRMSearches" style="width:100%; padding: 5px initial;"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("RECORD_MANAGEMENT") %></label>
        </span>

        <span tabindex="2" ng-repeat="search in rmSearches track by search.directiveName" ng-show="showRMSearches" style="padding: 0px 15px;display:block; position: relative; padding-left: 30px;" class="searchTypeLabel" ng-style="!($last) && {'border-bottom': '1px solid #e3e3e3'}">
            <input id="toggle_{{search.directiveName}}" type="checkbox" ng-model="searchSelected[search.directiveName]" />
            <label for="toggle_{{search.directiveName}}" style="width:100%; padding: 5px initial;">{{search.displayName}}</label>
        </span>
    </div>

    
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <div style="margin-left: auto;margin-right: auto">        
        <button ng-click="changeSearchesAndClose()" class="btn btn-primary"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ADD")) %></button>
        <button ng-click="close()" class="btn btn-default"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("CANCEL")) %></button>
    </div>
</asp:Content>