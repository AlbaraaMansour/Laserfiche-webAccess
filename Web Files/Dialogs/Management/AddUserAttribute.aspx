<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="AddUserAttribute.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.AddUserAttribute" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="addAttributeForm" id="userAttributeForm">
        <div class="section" role="document">
            <div>
                <label><Lf:Localizer runat="server" Key="NAME" /></label>
                <span class="requiredStar">*</span>
            </div>
            <div>
                <input id="attributeName" type="text" ng-model="attributeDisplayName" ng-disabled="editMode" style="width: 100%;" tabindex="0" required on-blur-validator override-default="false" />
            </div>

            <div>
                <label lf-localize="DATA_UPPERCASE"></label>
            </div>
            <div>
                <textarea style="resize:none; width: 100%; height: 8em" ng-model="Attribute.Data" maxlength="3000" ng-maxlength="3000" spellcheck="false" ng-disabled="disabled"></textarea>
            </div>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="addAttributeForm.$invalid || disabled" lf-localize="OK" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>

