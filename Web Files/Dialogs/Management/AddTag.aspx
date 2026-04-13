<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddTag.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.AddTag" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyHeaderPlaceHolder" Runat="Server">
    <div class="AddTagDialogHeader">
        <ul class="dialogTab nav nav-tabs" id="AddTagDialogTab" role="tablist">
            <li ng-class="{ active: selectedTab=='general' }" id="generalTabLi" role="tab" aria-selected="{{ selectedTab=='general' }}">
                <a ng-click="selectedTab='general'" href="javascript:void(0)" tabindex="0"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("GENERAL")) %></a>
            </li>
            <li ng-class="{ active: selectedTab=='watermark' }" id="watermarkTabLi" role="tab" aria-selected="{{ selectedTab=='watermark' }}" ng-show="loginInfo.HasWatermark">
                <a ng-click="selectedTab='watermark'" href="javascript:void(0)" tabindex="0"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("WATERMARK")) %></a>
            </li>
            <li ng-class="{active: selectedTab=='Properties'}" id="PropertiesTabLi" role="tab" aria-selected="{{selectedTab=='Properties'}}">
                 <a ng-click="selectedTab='Properties'" href="javascript:void(0)" tabindex="0"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("LANGUAGE_PROMPT")) %></a>
             </li>
        </ul>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="addTagForm">
        <div class="dialog-tab-content">
            <div class="dialog-tab-pane" ng-class="{ active: selectedTab=='general' }" role="tabpanel" style="min-height: 371px;">
                <div class="section" role="document">
                    <div>
                        <label id="addTagNameLabel" lf-localize="NAME"></label>
                        <span class="requiredStar">*</span>
                    </div>
                    <div>
                        <input aria-labelledby="addTagNameLabel" type="text" ng-model="Tag.Name" ng-disabled="!loginInfo.ManageTags" disabled="disabled" required on-blur-validator override-default="false" />
                    </div>
                    <div>
                        <label id="addTagDescriptionLabel" lf-localize="DESCRIPTION"></label>
                    </div>
                    <div>
                        <input aria-labelledby="addTagDescriptionLabel" type="text" ng-model="Tag.Description" ng-disabled="!loginInfo.ManageTags" disabled="disabled" style="width: 100%;"/>
                    </div>

                    <div>
                        <label class="noselect">
                            <input type="checkbox" ng-model="Tag.IsSecure" ng-disabled="IsOriginallySecure" />
                            <span lf-localize="MANAGEMENT_SECURITY_TAG"></span>
                        </label>
                    </div>

                    <div class="trusteesToggleButton" tabindex="0" style="margin-top: 28px"
                        ng-click="toggleTrustees()" ng-keypress="{32: $event.which == 32 && toggleTrustees() }" ng-show="editMode && Tag.IsSecure && IsOriginallySecure">
                        <label aria-labelledby="addTagMgmtShowTrustees" ng-show="!showTrustees" class="noselect">
                            <svg wa-icon="arrow-right" class="waicon22"></svg>
                            <span id="addTagMgmtShowTrustees" lf-localize="MANAGEMENT_SHOW_TRUSTEES"></span>
                        </label>
                        <label aria-labelledby="addTagMgmtHideTrustees" ng-show="showTrustees" class="noselect">
                            <svg wa-icon="arrow-down" class="waicon22"></svg>
                            <span id="addTagMgmtHideTrustees" lf-localize="MANAGEMENT_HIDE_TRUSTEES"></span>
                        </label>
                    </div>

                    <div ng-show="showTrustees && Trustees.length == 0" ng-if="editMode && Tag.IsSecure">
                        <span lf-localize="MANAMGEMENT_NO_TRUSTEE_ASSIGNED"></span>
                    </div>

                    <div ng-show="showTrustees && Trustees.length > 0" ng-if="editMode && Tag.IsSecure">
                        <div id="addTagMgmtTrusteesList" lf-localize="MANAGEMENT_TRUSTEES"></div>
                        <ul aria-labelledby="addTagMgmtTrusteesList" id="TagTrusteeList">
                            <li ng-repeat="trustee in Trustees">
                                <span class="waicon24" wa-icon="{{getIconClass(trustee)}}"></span>
                                    {{trustee.Name}}
                            </li>
                        </ul>
                    </div>
                </div>
            </div>

            <div class="dialog-tab-pane" ng-class="{ active: selectedTab=='watermark' }" role="tabpanel">
                <div class="section" role="document">
                    <div class="tag-row" style="position: relative; display: inline-block;">
                        <label class="block" for="TagWatermarkTextInput" lf-localize="TEXT"></label>
                        <div class="tag-watermark-flex-wrapper">
                            <input type="text" ng-model="Tag.Watermark.Text" ng-disabled="!loginInfo.ManageTags" disabled="disabled" id="TagWatermarkTextInput" class="picker-input" style="width: 424px; vertical-align: top;"  />
                            <div token-input="'TagWatermarkTextInput'" class="btn-group tokenButton picker-toggle" token-input-disabled="!loginInfo.ManageTags"></div>
                        </div>
                    </div>

                    <div class="tag-row">
                        <div ng-if="pageDir == 'ltr'" style="display: inline-block;">
                            <label class="block" lf-localize="POSITION"></label>
                            <div class="positionPicker" tabindex="0" position-picker picker-id="#tagWatermarkPositionBox" ng-focus="focusPicker()">
                                <div ng-repeat="v in [0, 1, 2]" class="positionBoxGroup">
                                    <div  class="positionBox" id="tagWatermarkPositionBox" ng-repeat="h in [0, 1, 2]" ng-click="setPosition(h, v)" ng-class="{ 'disabled': (!loginInfo.ManageTags), 'selected': (Tag.Watermark.XPosition == h && Tag.Watermark.YPosition == v) }" 
                                          uib-tooltip="{{ loginInfo.ManageTags ?getTooltip(h, v) : ''  }}" uib-tooltip-placement="bottom" uib-tooltip-animation="false"></div>
                                </div>
                            </div>
                        </div>
                        <div ng-if="pageDir == 'rtl'" style="display: inline-block;">
                            <label class="block" lf-localize="POSITION"></label>
                            <div class="positionPicker" tabindex="0" position-picker picker-id="#tagWatermarkPositionBox" ng-focus="focusPicker()">
                                <div ng-repeat="v in [0, 1, 2]" class="positionBoxGroup">
                                    <div class="positionBox" id="tagWatermarkPositionBox" ng-class="{ 'disabled': (!loginInfo.ManageTags), 'selected': (Tag.Watermark.XPosition == h && Tag.Watermark.YPosition == v) }" ng-repeat="h in [2, 1, 0]" ng-click="setPosition(h, v)" 
                                         uib-tooltip="{{ loginInfo.ManageTags ?getTooltip(h, v) : '' }}" uib-tooltip-placement="bottom" uib-tooltip-animation="false"></div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="tag-row">
                        <div>
                            <label class="block" for="TagWatermarkAngleInput" lf-localize="TEXT_ANGLE_PROMPT"></label>
                            <div class="component">
                                <input type="text" ng-model="Tag.Watermark.RotationAngle" ng-disabled="!loginInfo.ManageTags" disabled="disabled" id="TagWatermarkAngleInput" style="width: 64px;" ng-class="{ 'invalidInput': !validateAngle() }" ng-enter="validateAngle(true)" ng-blur="validateAngle(true)" constraint-validator="/^([0-9]|[1-9][0-9]{0,2})$/" />
                                <div class="dropdown optionDropdown angleDropdown">
                                    <button type="button" class="btn dropdown-toggle" data-toggle="dropdown" ng-disabled="!loginInfo.ManageTags">
                                        <svg class="waicon16" wa-icon="arrow-down-solid-narrow"></svg>
                                    </button>
                                    <ul class="dropdown-menu pull-right" role="menu" lf-localize-aria-label="TEXT_ANGLE_PROMPT">
                                        <li ng-repeat="a in suggestedAngles">
                                            <a tabindex="0" href="javascript:void(0)" ng-click="selectAngle(a.value)">{{a.key}}</a>
                                        </li>
                                    </ul>
                                </div>
                            </div>
                            <span lf-localize="DEGREE_SIGN"></span>
                            <div class="component">
                                <div class="angleCircle"></div>
                                <div class="angleLine" ng-style="getAngleLineStyle()"></div>
                            </div>
                        </div>
                    </div>

                    <div class="tag-row">
                        <div>
                            <label id="addTagSpanInputLabel" class="block" for="SpanInput" lf-localize="PERCENT_OF_PAGE_SPANNED" style="width: 180px; word-wrap: break-word; white-space: normal;"></label>
                            <input type="text" ng-model="Tag.Watermark.PercentSize" ng-disabled="!loginInfo.ManageTags" disabled="disabled" id="SpanInput" style="width: 50px; vertical-align: top;" ng-class="{ 'invalidInput': !validateSpan() }" ng-blur="validateSpan(true)" aria-labelledby="addTagSpanInputLabel" />
                            <div style="display: inline; position: relative; top: 3px;"><span lf-localize="_PERCENT_SIGN"></span></div>
                        </div>
                    </div>

                    <div class="tag-row">
                        <div>
                            <label id="addTagIntensityInputLabel" class="block" for="IntensityInput" lf-localize="OPACITY" style="width: 180px; word-wrap: break-word; white-space: normal;"></label>
                            <input type="text" ng-model="Tag.Watermark.Intensity" id="IntensityInput" ng-disabled="!loginInfo.ManageTags" disabled="disabled" style="width: 50px; vertical-align: top;" ng-class="{ 'invalidInput': !validateOpacity() }" ng-blur="validateOpacity(true)" aria-labelledby="addTagIntensityInputLabel" />
                            <div style="display: inline; position: relative; top: 3px;"><span lf-localize="_PERCENT_SIGN"></span></div>
                        </div>
                    </div>

                    <div class="tagWatermarkPreview">
                        <label class="block" lf-localize="PREVIEW"></label>
                        <div class="previewCanvas" id="TagWatermarkPreviewCanvas">
                            <div class="previewText" id="TagWatermarkPreviewText" ng-style="getPreviewTextStyle()">
                                {{Tag.Watermark.Text}}
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="PropertiesTab dialog-tab-pane" ng-class="{ 'active': selectedTab=='Properties' }" role="tabpanel">
                   <div localized-field-section field-languages="Tag.property.languages" edit-mode="editMode" is-tag="true"></div>
            </div>   
        </div>
    </form> 
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="addTagForm.$invalid || !loginInfo.ManageTags" lf-localize="OK" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
