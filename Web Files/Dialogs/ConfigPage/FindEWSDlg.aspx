<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="FindEWSDlg.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ConfigPage.FindEWSDlg" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.UtilControls" TagPrefix="Lf" %>

<asp:Content ID="Content3" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <form name="findEWSUrlForm" autocomplete="off">
        <div class="form-group">
            <label for="testEmail"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("EWS_AUTODISCOVER_DIALOG_DESCRIPTION")%></label>
            <input type="email" class="form-control" id="testEmail" ng-model="testEmail" required="true" ng-enter="ok()"/>
        </div>
    </form>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="FooterPlaceHolder" runat="server">    
    <Lf:LocalizedButton runat="server" ng-click="ok()" class="btn btn-primary" LabelKey="OK" ng-disabled="!findEWSUrlForm.$dirty || findEWSUrlForm.$invalid" lf-default/>
    <Lf:LocalizedButton runat="server" ng-click="cancel()" class="btn btn-default" LabelKey="CANCEL"/>
</asp:Content>
