<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddTemplate.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.AddTemplate" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="addFieldForm">
        <div class="section" role="document">
            <div class="templateInfoRow">
                <label>
                    <span lf-localize="NAME" id="addTemplateNameLabel"></span>
                    <span class="requiredStar">*</span>
                </label>
                <input type="text" ng-model="template.Name" maxlength="63" ng-maxlength="63" required on-blur-validator override-default="false" aria-labelledby="addTemplateNameLabel" />
            </div>
            <div class="templateInfoRow">
                <label lf-localize="DESCRIPTION" id="addTemplateDescriptionLabel"></label>
                <input type="text" ng-model="template.Description" maxlength="200" ng-maxlength="200" aria-labelledby="addTemplateDescriptionLabel" />
            </div>
            <div class="templateInfoRow">
                <label lf-localize="COLOR" id="addTemplateColorLabel"></label>
                <div class="btn-group" id="ColorMenu">
                    <button data-toggle="dropdown" class="btn btn-default dropdown-toggle" aria-labelledby="addTemplateColorLabel">
                        <span ng-show="!isDefault()" class="templateColorPickerSelectedColor" ng-style="{ backgroundColor : selectedColor }"></span>
                        <span ng-show="isDefault()" class="templateColorPickerSelectedColor">{{getText()}}</span>
                        <span class="caret"></span>
                    </button>
                    <ul class="dropdown-menu" id="templateColorPicker" role="menu">
                        <li role="presentation">
                            <a href="javascript:void(0)" class="templateDefaultColor" ng-click="setDefaultColor($event)" role="option">
                                {{getText()}}
                            </a>
                            <div class="colorPickerBar" role="presentation">
                                <a href="javascript:void(0)" role="option" ng-repeat="item in availableColors" ng-style="{ 'backgroundColor' : getBackgroundColor(item) }" class="colorBoxMeta" ng-class="{selectedColorBox: isSelectedColor(item)}" aria-selected="{{isSelectedColor(item)}}" ng-click="updateSelectedColor(item,$event);"></a>
                            </div>
                        </li>
                    </ul>
                </div>
            </div>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="!template.Name" lf-localize="OK" lf-default></button> 
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>