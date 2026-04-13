<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="false" CodeBehind="ReopenFolder.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ReopenFolder" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <div class="section">
        <div>
            <div lf-localize="{{ description }}"></div>
        </div>
    </div>    
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <button ng-click="start();" class="btn btn-primary" style="margin-right: 5px" lf-default lf-localize="OK"></button>
    <button ng-click="close();" class="btn btn-default" lf-localize="CANCEL"></button>
</asp:Content>