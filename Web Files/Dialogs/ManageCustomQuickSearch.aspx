<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ManageCustomQuickSearch.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ManageCustomQuickSearch" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    
    <div role="document">
        <div class="section addQuickSearchButtonContainer">
            <a href="javascript:void(0)" ng-click="addSearch()" lf-localize="ADD_CUSTOM_QUICK_SEARCH"></a>
        </div>
        <div class="section">
            <div simple-grid="simpleGridOptions"></div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="okClick()" class="btn btn-primary" LabelKey="OK" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="cancel()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>