<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ManageSavedColumns.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ManageSavedColumns" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">

    <div class="section" role="document">
        <div simple-grid="simpleGridOptions"></div>
    </div>

</asp:Content>


<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <Lf:LocalizedButton runat="server" ng-click="okClick()" class="btn btn-primary" LabelKey="OK" lf-default ng-disabled="simpleGridOptions.editing" />
    <Lf:LocalizedButton runat="server" ng-click="cancel()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>
