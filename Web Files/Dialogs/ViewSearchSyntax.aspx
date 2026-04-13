<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ViewSearchSyntax.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ViewSearchSyntax" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <button class="btn btn-link btn-no-shadow pull-right" id="CreateCustomFilterLink" ng-if="!inRecycleBin" ng-click="openCreateCustomFilter()" style="padding: 10px 0px 5px 0px">
        <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("CREATE_CUSTOM_FILTER")) %>
    </button>
    <div class="section" role="document">
        <textarea id="SearchQueryBox" class="searchQueryInput" ng-model="model.searchQuery" aria-label="{{::getString('SEARCH_QUERY')}}" readonly="true"></textarea>
    </div>    
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="copyQuery()" class="btn btn-primary" LabelKey="COPY" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>