<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddClassificationLevel.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.AddClassificationLevel" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="addLevelForm">
        <div style="display: flex; flex-direction: column; gap: 10px;">
            <div>
                <div>
                    <label id="name" lf-localize="NAME"></label>
                    <span class="requiredStar">*</span>
                </div>
                <div>
                    <input aria-labelledby="name required" type="text" ng-model="Level.Name" ng-disabled="!loginInfo.ManageClassificationLevels" required on-blur-validator override-default="false"/>
                </div>
            </div>

            <div>
                <div>
                    <label id="level" lf-localize="MANAGEMENT_CLASSIFICATION_LEVEL"></label>
                    <span class="requiredStar">*</span>
                </div>
                <div>
                    <input aria-labelledby="level required" type="number" ng-model="Level.ID" ng-disabled="editMode" required on-blur-validator override-default="false" aria-required="true"/>
                </div>
            </div>

            <div>
                <div>
                    <label for="description"lf-localize="DESCRIPTION"></label>
                </div>
                <div>
                    <textarea id="description" style="resize:none; width: 100%; height: 5em" ng-model="Level.Description" ng-disabled="!loginInfo.ManageClassificationLevels" maxlength="1000" ng-maxlength="1000"></textarea>
                </div>
            </div>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="addLevelForm.$invalid || !loginInfo.ManageClassificationLevels" lf-localize="OK" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
