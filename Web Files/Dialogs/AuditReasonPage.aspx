<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="AuditReasonPage.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.AuditReasonPage" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <div class="table-container">
            <div class="table-row">
                <div class="table-cell">
                    <label for="ReasonDD"><Lf:Localizer runat="server" Key="SELECT_A_REASON_PROMPT" /></label>
                </div>
                <div class="table-cell">
                    <select ID="ReasonDD" runat="server" ng-model="auditReason" ng-options="r.Key for r in reasons" style="width: 300px;"></select>
                </div>
            </div>
            <div class="table-row">
                <div class="table-cell">
                    <label for="CommentTB"><Lf:Localizer runat="server" Key="COMMENT_PROMPT" /></label>
                </div>
                <div class="table-cell">
                    <textarea ID="CommentTB" ng-model="comment" style="width: 300px;" maxlength="800"></textarea>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="okClick()" class="btn btn-primary" LabelKey="OK" ng-disabled="!auditReason" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="cancelClick()" class="btn btn-default" LabelKey="CANCEL" />    
</asp:Content>