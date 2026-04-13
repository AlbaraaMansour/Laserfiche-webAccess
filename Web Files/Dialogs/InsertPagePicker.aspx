<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="InsertPagePicker.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.InsertPagePicker" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">

    <div class="section" id="MessageDiv" runat="server">
        <asp:Label ID="MessageLbl" runat="server"></asp:Label>
    </div>

    <div class="section" id="PageLocationPicker" runat="server" style="display: none; position: relative;">
        <div class="table-container">
            <div class="table-row">
                <div class="table-cell"><Lf:Localizer runat="server" Key="INSERT_PAGES_PROMPT" /></div>
                <div class="table-cell">
                    <div insert-page-picker selection="selection" page-count="<%= PageCount %>" default="last" disable-options="notAgain"></div>
                </div>
            </div>
        </div>        
        <label class="block">
            <input type="checkbox" ng-disabled="notAgainDisabled" ng-model="notAgain" /><Lf:Localizer runat="server" Key="DO_NOT_SHOW_DIALOG_AGAIN" />
        </label>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="okClick()" class="btn btn-primary" LabelKey="OK" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="cancelClick()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>