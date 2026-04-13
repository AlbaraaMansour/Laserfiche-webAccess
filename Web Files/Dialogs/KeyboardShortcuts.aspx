<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="false" CodeBehind="KeyboardShortcuts.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.KeyboardShortcuts" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <div class="KeyboardShortcutsContainer" role="document" id="KeyboardShortcutsDiv">
        <div class="heading" style="display: flex;">
            <div role="presentation">
                <span lf-localize="{{title}}" role="heading"></span>
            </div>
            <div role="presentation">
                <a role="link" class="btn-link" href="{{helpUrl}}" target="_blank" lf-localize="KEYBOARD_SHORTCUTS_HELP"></a>
            </div>
        </div>

        <div class="keyboardShortcutsList" role="presentation">
            <ul ng-repeat="group in groups" role="list">
                <li class="groupName" role="listitem">
                    <span lf-localize="{{group.Name}}" role="presentation"></span>
                </li>

                <li class="field" ng-repeat="field in group.fields" role="listitem">
                    <span class="valueName">{{field.Value}}</span>
                    <span lf-localize="{{field.Name}}"></span>
                </li>
                <li class="divider" ng-show="group.isInFilter && !$last"></li>
            </ul>
        </div>
    </div>
</asp:Content>


