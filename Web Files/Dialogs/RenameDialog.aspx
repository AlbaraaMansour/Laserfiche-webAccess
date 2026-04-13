<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="RenameDialog.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.RenameDialog" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section" ng-show="hasConflict">
        <span class="block" lf-localize="OBJECT_WITH_THAT_NAME_ALREADY_EXISTS"></span>
        <span class="block">{{nameConflict}}</span>
    </div>
    <div class="section">
        <label class="block"><Lf:Localizer runat="server" Key="PLEASE_ENTER_A_NEW_NAME_PROMPT" /></label>
        <input class="block" type="text" ng-model="newName" style="width:100%;" ng-pattern="regex" constraint-validator/>
        <span ng-show="showApplyToAll">
            <label class="block" style="padding-top: 15px">
                <input type="checkbox" ng-model="applyToAll" />
                <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("AUTOMATICALLY_RENAME")) %>
            </label>
        </span>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="rename()" class="btn btn-primary" LabelKey="OK" lf-default ng-disabled="!allowRename() || renaming" />
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL" ng-disabled="renaming" />
</asp:Content>
