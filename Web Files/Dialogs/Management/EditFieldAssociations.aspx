<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EditFieldAssociations.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.EditFieldAssociations" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="editFieldForm">
        <div class="section" role="document">
            <table id="emailFieldPropertyTable">
                <tr>
                    <th><Lf:Localizer runat="server" Key="NAME" /></th>
                    <th><Lf:Localizer runat="server" Key="PROPERTY" /></th>
                </tr>
                <tr ng-repeat="field in Properties">
                    <td>
                        <div class="emailFieldName" lf-overflow-tooltip="{{field.Name}}">{{field.Name}}</div>
                    </td>
                    <td>
                        <select ng-model="field.Value" ng-disabled="!loginInfo.ManageRepoConfig"
                                ng-options="convertToInt(key) as property for (key, property) in getEmailPropertyOptions(field)"></select>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="addEventForm.$invalid || !allowSave()" lf-localize="SAVE" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
