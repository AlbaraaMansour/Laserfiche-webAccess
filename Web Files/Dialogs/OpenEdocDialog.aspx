<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="OpenEdocDialog.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.OpenEdocDialog" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
 
        <div role="document" tabindex="0" class="noFocusOutline">
            <span ng-show="cloudMode || !supportOfficeOnlineOrWOPI ">
                <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("AUTO_CHECKOUT_PROMPT_DESC")) %>
            </span>
            <span ng-show="!cloudMode && supportOfficeOnlineOrWOPI">
                <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("OPEN_EDOC_PROMPT_WITH_OFFICE_ONLINE")) %>
            </span>
        </div>
    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="checkoutClick(true)" class="btn btn-primary" LabelKey="EDIT" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="readOnlyClick()" class="btn btn-primary" LabelKey="VIEW" />
    <Lf:LocalizedButton runat="server" ng-click="close(null)" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>