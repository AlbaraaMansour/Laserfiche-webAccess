<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="DeleteDialog.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.DeleteDialog" MasterPageFile="~/Dialogs/AngularMasterDialog.Master"%>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Laserfiche" TagName="ProgressBar" Src="~/Controls/ProgressBar.ascx" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div> 
        <div style="vertical-align: middle; line-height: 24px;">
            <label><Lf:Localizer runat="server" Key="STATUS_PROMPT" /></label>
            <span style="margin: 0px 12px;">{{status}}</span>
        </div>
        <div>
            <Laserfiche:ProgressBar ID="progressBar" BackgroundColor="white" Width="275" Height="16" runat="server" />
        </div>
    </div>
    <div style="vertical-align: middle;">
        <span style="margin: 12px 12px;"></span>
    </div>
</asp:Content>
    
<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="okClick()" class="btn btn-primary" LabelKey="OK" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="cancelClick()" ng-disabled="cancelling" class="btn btn-primary" LabelKey="CANCEL" />
</asp:Content>

