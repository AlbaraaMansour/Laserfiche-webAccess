<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="NewObjectForm.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.NewObjectForm" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <div role="alert" aria-live="assertive" aria-atomic="true">{{message}}</div>
        <div class="table-container" style="table-layout: fixed">
            <div class="table-row" ng-repeat="row in rows">
                <div class="table-cell">
                    <label for="{{::row.id}}Input" style="vertical-align: sub;"><span lf-localize="{{::row.label}}"></span></label>
                </div>
                <div class="table-cell">
                    <input ng-if="row.inputType == 'input'" type="text" id="{{::row.id}}Input" ng-model="row.model" select-all ng-enter="trySubmit()" style="margin-bottom: 10px; width: 100%;" />
                    <textarea ng-if="row.inputType == 'textarea'" id="{{::row.id}}Input" style="resize: none; width: 100%;" ng-model="row.model" maxlength="1000" ng-maxlength="1000"></textarea>
                    <span ng-show="row.explanation" class="font-secondary" style="font-size: 12px; display: inline; word-wrap: break-word; white-space: normal;">{{::row.explanation}}</span>
                </div>
            </div>
        </div>
    </div>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="okClick()" ng-disabled="!isInputValid()" class="btn btn-primary" LabelKey="OK" lf-default/>
    <Lf:LocalizedButton runat="server" ng-click="cancelClick()" class="btn btn-default" LabelKey="CANCEL"/>
</asp:Content>
