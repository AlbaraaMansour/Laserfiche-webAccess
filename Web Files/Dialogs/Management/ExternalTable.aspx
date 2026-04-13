<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ExternalTable.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.ExternalTable" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="externalTableForm" novalidate>
        <div>
            <label id="aliasLabel" lf-localize="ALIAS"></label>
            <span class="requiredStar">*</span>
        </div>
        <div>
            <input aria-labelledby="aliasLabel" ng-disabled="!loginInfo.ManageExternalTable" id="externalTableAlias" type="text" ng-model="table.Name" ng-required="true" on-blur-validator override-default="false" />
        </div>

        <div>
            <label id="databaseNameLabel" lf-localize="DATABASE_NAME"></label>
            <span class="requiredStar">*</span>
        </div>
        <div>
            <input aria-labelledby="databaseNameLabel" ng-disabled="!loginInfo.ManageExternalTable" id="externalTableDb" type="text" ng-model="table.DatabaseName" ng-required="true" on-blur-validator override-default="false" />
        </div>

        <div>
            <label lf-localize="SCHEMA" for="externalTableSchema"></label>
        </div>
        <div>
            <input ng-disabled="!loginInfo.ManageExternalTable" id="externalTableSchema" type="text" ng-model="table.Schema" />
        </div>

        <div>
            <label id="tableNameLabel" lf-localize="TABLE_NAME"></label>
            <span class="requiredStar">*</span>
        </div>
        <div>
            <input aria-labelledby="tableNameLabel" ng-disabled="!loginInfo.ManageExternalTable" id="externalTableTableName" type="text" ng-model="table.TableName" ng-required="true"  on-blur-validator override-default="false" />
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="ok()" lf-localize="OK" ng-disabled="externalTableForm.$invalid || externalTableForm.$pristine || !loginInfo.ManageExternalTable" lf-default></button>
    <button class="btn" ng-click="cancel()" lf-localize="CANCEL"></button>
</asp:Content>