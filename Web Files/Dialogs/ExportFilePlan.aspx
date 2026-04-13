<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="ExportFilePlan.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ExportFilePlan" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content3" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <div class="section">
        <%= Laserfiche.WebAccess.Resources.StringTable.GetString("REPORT_FORMAT")%><br />
        <div style="padding-left: 20px;">
            <label style="padding: 5px;">
                <input type="radio" name="exportOptionExcel" value="EXCEL" ng-model="option.reportFormat"/>Excel
            </label>
            <br />
            <label style="padding: 5px;">
                <input type="radio" name="exportOptionText" value="CSV" ng-model="option.reportFormat"/><%= Laserfiche.WebAccess.Resources.StringTable.GetString("TEXT")%>
            </label>
            <br />
            <label style="padding:5px;">
                <input type="radio" name="exportOptionList" value="LIST" ng-model="option.reportFormat"/><%= Laserfiche.WebAccess.Resources.StringTable.GetString("PRINT_LIST")%>
            </label>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <button ng-click="start();" class="btn btn-primary" lf-default lf-localize="OK"></button>
    <button ng-click="close();" class="btn btn-default" lf-localize="CANCEL"></button>
</asp:Content>
