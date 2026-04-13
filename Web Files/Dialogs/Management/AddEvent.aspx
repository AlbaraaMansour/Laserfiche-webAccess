<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddEvent.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.AddEvent" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="addEventForm">
        <label ng-show="false" lf-localize="REQUIRED" id="required"></label>
        <div class="section" role="document">
            <div>
                <label id="name" lf-localize="NAME" ></label>
                <span class="requiredStar">*</span>
            </div>
            <div>
                <input aria-labelledby="name required" type="text" ng-model="Event.Name" style="width: 100%;" required on-blur-validator override-default="false" />
            </div>

            <div>
                <label for="description" lf-localize="DESCRIPTION"></label>
            </div>
            <div>
                <textarea id="description" style="resize:none; width: 100%; height: 5em" ng-model="Event.Description" maxlength="1000" ng-maxlength="1000"></textarea>
            </div>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="addEventForm.$invalid || !loginInfo.ManageRM" lf-localize="OK" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
