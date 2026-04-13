<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddLink.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.AddLink" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="addLinkForm">
        <label ng-show="false" lf-localize="REQUIRED" id="required"></label>
        <div class="section" role="document">
            <div>
                <label id="relationship"><Lf:Localizer runat="server" Key="RELATIONSHIP_PROMPT" /></label>
                <span class="requiredStar">*</span>
            </div>
            <div>
                <input aria-labelledby="relationship required" type="text" ng-model="Link.SourceLabel" style="width: 100%;" required on-blur-validator override-default="false" />
            </div>

            <div>
                <label id="reverseRelationship"><Lf:Localizer runat="server" Key="REVERSE_RELATIONSHIP_PROMPT" /></label>
                <span class="requiredStar">*</span>
            </div>
            <div>
                <input aria-labelledby="reverseRelationship required" type="text" ng-model="Link.TargetLabel" style="width: 100%;" required on-blur-validator override-default="false" />
            </div>

            <div>
                <label for="description" lf-localize="DESCRIPTION"></label>
            </div>
            <div>
                <textarea id="description" style="resize:none; width: 100%; height: 5em" ng-model="Link.Description" maxlength="1000" ng-maxlength="1000"></textarea>
            </div>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="addLinkForm.$invalid || !loginInfo.ManageLink" lf-localize="OK" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
