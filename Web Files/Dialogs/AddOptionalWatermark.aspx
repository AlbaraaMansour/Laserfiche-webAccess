<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="AddOptionalWatermark.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.AddOptionalWatermark" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Laserfiche" TagName="Watermark" Src="~/Controls91/WatermarkSelection.ascx" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="chooseWatermarkForm">
        <div id="ErrorMessage" runat="server"></div>
        <div id="MainForm" runat="server">
            <div class="section">
                <div class="table-container watermarkOptionsTable" style="width: 100%; margin-bottom: 30px;">
                    <div class="table-row">
                        <div class="table-cell">
                            <label class="block" for="WatermarkTextInput"><Lf:Localizer runat="server" Key="WATERMARK_TEXT_PROMPT" /></label>
                            <input type="text" ng-model="text" id="WatermarkTextInput" style="width: 74%; margin-bottom: 7px;"/>
                        </div>
                    </div>
                    <div class="table-row">
                        <div class="table-cell" style="width: 100%">
                            <div ng-if="pageDir == 'ltr'" style="display: inline-block; width: 33%">
                                <label class="block" lf-localize="POSITION"></label>
                                <div class="positionPicker" tabindex="0" position-picker ng-focus="focusPicker()">
                                    <span ng-repeat="v in ['0','1','2']">
                                        <div class="positionBox" ng-class="{ 'selected': (xPos == h && yPos == v) }" ng-repeat="h in ['0','1','2']" ng-click="setPosition(h, v)"
                                            uib-tooltip="{{ getTooltip(h, v) }}" uib-tooltip-placement="bottom" uib-tooltip-animation="false"></div>
                                    </span>
                                </div>
                            </div>
                            <div ng-if="pageDir == 'rtl'" style="display: inline-block; width: 33%">
                                <label class="block" lf-localize="POSITION" />
                                <div class="positionPicker" tabindex="0" position-picker ng-focus="focusPicker()">
                                    <span ng-repeat="v in ['0','1','2']">
                                        <div class="positionBox" ng-class="{ 'selected': (xPos == h && yPos == v) }" ng-repeat="h in ['2','1','0']" ng-click="setPosition(h, v)" 
                                            uib-tooltip="{{ getTooltip(h, v) }}" uib-tooltip-placement="bottom" uib-tooltip-animation="false"></div>
                                    </span>
                                </div>
                            </div>
                            <div style="display: inline-block; width: 33%">
                                <label class="block" for="AngleInput" lf-localize="TEXT_ANGLE_PROMPT"></label>
                                <div class="text-angle-settings">
                                    <div class="text-angle-settings-select">
                                        <input type="text" ng-model="angle" id="AngleInput" style="width: 64px" ng-class="{ 'invalidInput': !validateAngle() }" ng-enter="validateAngle(true)" ng-blur="validateAngle(true)" constraint-validator="/^([0-9]|[1-9][0-9]{0,2})$/"/> 
                                        <div class="dropdown angleDropdown">
                                            <button type="button" class="btn dropdown-toggle" data-toggle="dropdown">
                                                <div><svg class="waicon16" wa-icon="arrow-down-solid-narrow"></div>
                                            </button>
                                            <ul class="dropdown-menu pull-right" role="menu" lf-localize-aria-label="TEXT_ANGLE_PROMPT">
                                                <li ng-repeat="a in suggestedAngles">
                                                    <a tabindex="0" href="javascript:void(0)" ng-click="selectAngle(a.value)">{{a.key}}</a>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <span lf-localize="DEGREE_SIGN"></span>
                                    <div class="angleCircleDiv">
                                        <div class="angleCircle"></div><div class="angleLine" ng-style="getAngleLineStyle()"></div>
                                    </div>
                                </div>
                            </div>
                            <div style="display: inline-block;">
                                <label class="block" for="SpanInput" lf-localize="PERCENT_OF_PAGE_SPANNED" style="width: 180px; word-wrap: break-word; white-space: normal;"></label>
                                <input type="text" ng-model="span" id="SpanInput" style="width: 41px" ng-class="{ 'invalidInput': !validateSpan() }" ng-blur="validateSpan(true)" />
                                <div style="display: inline; position: relative; top: 3px;"><span lf-localize="_PERCENT_SIGN"></span></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="okClick()" class="btn btn-primary" LabelKey="OK" ng-disabled="!text || !validateAngle() || !validateSpan() || !isDirty()" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>