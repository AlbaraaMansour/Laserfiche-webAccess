<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="NewTag.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.NewTag" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <div>
            <label class="block" for="TagNameBox" lf-localize="TAG_NAME"></label>
            <div>
            <form name="createTagForm">
                <input type="text" ng-model="tagName" name="tagName" id="TagNameBox" ng-maxlength="63" required ng-trim="false" ng-pattern="/[^\\s]$/" metadata-key-handler />
                <div ng-show="createTagForm.tagName.$error.maxlength" class="error" lf-localize="INVALID_TAG_DATA_LENGTH_ERROR"></div>
            </form>
            </div>
            <span ng-show="showWarning">
                <i class="icon-red-exclamation"></i><label class="text-danger">{{warning}}</label></span>
            </span>
       </div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton LabelKey="OK" runat="server" ng-click="close(tagName)" class="btn btn-primary" lf-default/>
    <Lf:LocalizedButton LabelKey="CANCEL" runat="server" ng-click="close()" class="btn btn-default"/>
</asp:Content>