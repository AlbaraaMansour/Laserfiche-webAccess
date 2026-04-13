<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="DestroyConfirm.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.DestroyConfirm" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content5" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <div class="section">
        <div>
            <div ng-model="description">{{description}}</div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <button ng-click="start();" class="btn btn-primary" lf-default lf-localize="CONFIRM"></button>
    <button ng-click="close();" class="btn btn-default" lf-localize="CANCEL"></button>
</asp:Content>
