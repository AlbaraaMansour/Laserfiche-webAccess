<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="LinkGroupComment.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.LinkGroupComment" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <label class="block"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("COMMENTS_PROMPT") %></label>
        <textarea class="block" style="width: 100%;" ng-model="comment" rows="5"></textarea>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="okClick()" class="btn btn-primary" LabelKey="OK" ng-disabled="disable" />
</asp:Content>