<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ConfirmWithAuditReason.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ConfirmWithAuditReason" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="confirmWithAuditReasonForm">
        <div class="section">
            <div>{{description}}</div>
            <label class="block"><Lf:Localizer runat="server" Key="AUDIT_DELETE_SECTION_PROMPT" /></label>
            <select class="block" ng-model="auditReasonId" ng-options="obj.id as obj.reason for obj in auditReasons" ng-required="auditReasonRequired" style="width: 100%"></select>
            <label class="block"><Lf:Localizer runat="server" Key="COMMENT_PROMPT" /></label>
            <textarea class="block" name="auditComment" rows="6" cols="40" ng-maxlength="<%= TEXTAREA_LIMIT %>" ng-model="auditComment" style="width: 100%"></textarea>
            <div class="error" ng-show="confirmWithAuditReasonForm.auditComment.$error.maxlength">
                <%= Server.HtmlEncode(String.Format(Laserfiche.WebAccess.Resources.StringTable.GetString("COMMENT_TOO_LONG_ERROR"), TEXTAREA_LIMIT)) %>
            </div>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton id="DeleteButton" runat="server" ng-click="okClick(true)" class="btn btn-danger" LabelKey="DELETE" ng-disabled="confirmWithAuditReasonForm.$invalid" lf-default />
    <Lf:LocalizedButton id="CancelButton" runat="server" ng-click="cancelClick()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>