<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ClipboardConfirm.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ClipboardConfirm" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>


<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section" role="document" aria-describedby="ConfirmMessageLabel">
        <label class="block" ng-show="mode != 'PagePicker'" id="ConfirmMessageLabel">{{messageText}}</label>
        <div class="table-container" ng-show="mode == 'PagePicker'">
            <div class="table-row">
                <div class="table-cell">
                    <label><Lf:Localizer runat="server" Key="INSERT_PAGES_PROMPT" /></label>
                </div>
                <div class="table-cell">
                    <div insert-page-picker selection="selection" page-count="<%= PageCount %>" default="last"></div>
                </div>
            </div>
        </div>
        <label class="block" ng-show="mode == 'Message'"><input type="checkbox" ng-model="doNotShow" /><Lf:Localizer runat="server" Key="DO_NOT_SHOW_THIS_DIALOG_AGAIN" /></label>
    </div>    
</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">    
    <Lf:LocalizedButton runat="server" ng-click="close();" class="btn btn-primary" LabelKey="OK" />
    <Lf:LocalizedButton runat="server" ng-click="cancel();" class="btn btn-default" LabelKey="CANCEL" ng-disabled="doNotShow" />
</asp:Content>