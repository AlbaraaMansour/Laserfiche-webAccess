<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="AddVersionComment.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.AddVersionComment" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <textarea ng-model="VersionComment" id="VersionComment" Enabled="true" style="resize: none; width: 400px; height: 150px"></textarea>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">    
    <Lf:LocalizedButton runat="server" ng-click="close()" ng-disabled="disableButton" class="btn btn-primary" LabelKey="OK" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="cancel()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>
