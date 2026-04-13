<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="NewFolderDialog.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.NewFolderDialog" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <div role="alert" aria-live="assertive" aria-atomic="true">{{message}}</div>
        <div class="table-container" style="table-layout: fixed">
            <div class="table-row">
                <div class="table-cell">
                    <label for="txtNewFolderName" style="vertical-align: sub;"><Lf:Localizer runat="server" Key="NAME_PROMPT" /></label>
                </div>
                <div class="table-cell">
                    <input type="text" id="txtNewFolderName" ng-model="newFolderName" select-all ng-enter="trySubmit()" style="margin-bottom: 10px;" />
                </div>
            </div>
        </div>
    </div>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="okClick()" ng-disabled="!nameIsValid()" class="btn btn-primary" LabelKey="OK" lf-default/>
    <Lf:LocalizedButton runat="server" ng-click="cancelClick()" class="btn btn-default" LabelKey="CANCEL"/>
</asp:Content>
