<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="ManageSavedSearch.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ManageSavedSearch" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <div class="section" role="document">
        <div simple-grid="simpleGridOptions"></div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <Lf:LocalizedButton runat="server" ng-click="okClick()" class="btn btn-primary" LabelKey="OK" lf-default ng-disabled="simpleGridOptions.editing" />
    <Lf:LocalizedButton runat="server" ng-click="cancel()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>

<asp:Content ContentPlaceHolderID="StylePlaceHolder" runat="server">
    <script>
        $(document).ready(function () {
            $(".simpleGrid").sortable({
                containment: ".modal-body"
            })
        });
    </script>
</asp:Content>