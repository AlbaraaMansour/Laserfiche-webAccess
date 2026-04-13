<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DefaultValue.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.DefaultValue" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="DefaultValueForm">
        <div class="dropdown token-picker-wrapper">           
            <div class="defaultValueNumberWidth" ng-if="field.Type == 72" int-field value="field.DefaultValue" definition="definition" is-conflicted="isConflicted" field-read-only="fieldReadOnly"  label=""></div>
            <div class="defaultValueNumberWidth" ng-if="field.Type == 73" int-field value="field.DefaultValue" definition="definition" is-conflicted="isConflicted" field-read-only="fieldReadOnly"  label=""></div>               
            <div class="defaultValueDateStringWidth" ng-if="field.Type == 83" ><div style="width:100%" string-field value="field.DefaultValue" definition="definition" is-conflicted="isConflicted" field-read-only="fieldReadOnly" label="" always-edit="true"></div></div>  
            <div class="defaultValueDateStringWidth"  ng-if="field.Type == 65 || field.Type == 68 || field.Type == 84" date-time-field-metadata value="field.DefaultValue" str-value="" definition="definition"></div> 
            <div class="defaultValueNumberWidth" ng-if="field.Type == 78" number-field-metadata value="field.DefaultValue" str-value="" definition="definition"></div>
             <div ng-show ="field.Type == 76">
                <input class="width100percent" ng-model="field.DefaultValue" type="text" data-toggle="dropdown" href="javascript:void(0)" tabindex="0"/>          
                <ul class="dropdown-menu pull-right" role="menu" style="margin-top:-5px;">
                    <li role="presentation" ng-repeat="item in field.ListItems track by $index">
                        <a role="menuitem" href="javascript:void(0)" tabindex="0" ng-click="setDefaultList(item)" lf-bind-once="item" ng-style="item==' ' && {'height':'28px'}">
                        </a>
                    </li>
               </ul>
           </div>
            <div  class="btn-group fieldTokenButton">
                <button class="btn btn-default dropdown-toggle" role="button" data-toggle="dropdown" href="javascript:void(0)" id="defaultList" tabindex="0" ng-hide ="field.Type == 76"> 
                    <svg wa-icon="arrow-right" class="waicon22" />
                </button>           
                <ul class="dropdown-menu pull-right" role="menu" aria-labelledby="defaultList">
                    <li role="presentation" ng-repeat="item in tokenMenu track by $index">
                        <a role="menuitem" href="javascript:void(0)" tabindex="0" ng-click="setDefaultOption(item.token)" lf-bind-once="getString(item.key)">
                        </a>
                    </li>
               </ul>
           </div>
       </div>   

    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="DefaultValueForm.$invalid" lf-localize="OK" id="okButton" lf-default></button> 
    <button class="btn" ng-click="cancelClick()" id="cancelButton" lf-localize="CANCEL"></button>
</asp:Content>