<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="AnnotationProperties.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.AnnotationProperties" validateRequest=false MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<asp:Content ID="Content4" ContentPlaceHolderID="StylePlaceHolder" Runat="Server"></asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="BodyHeaderPlaceHolder" Runat="Server">
    <ul class="dialogTab nav nav-tabs" id="annPropTab" role="tablist" ng-hide="!hasAppearance && !hasHistory && !creation">
        <li ng-class="{'active': showAppearanceTab}" role="tab" aria-controls="appearance" aria-selected="{{showAppearanceTab}}" ng-show="hasAppearance && !creation"><a data-toggle="tab" ng-click="toggleAppearanceTab()" href="javascript:void(0)"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("APPEARANCE")) %></a></li>
        <li ng-class="{'active': showMetadataTab}" role="tab" aria-controls="metadata" aria-selected="{{showMetadataTab}}" ng-show="!creation"><a ng-click="toggleMetadataTab()" data-toggle="tab" href="javascript:void(0)"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("METADATA")) %></a></li>
        <%--<li ng-show="hasText" role="tab" aria-controls="text" aria-selected="false"><a data-toggle="tab" href="#text"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("TEXT")) %></a></li>--%>
        <li ng-class="{'active': showHistoryTab}" role="tab" aria-controls="history" aria-selected="{{showHistoryTab}}" ng-show="hasHistory && !creation"><a data-toggle="tab" ng-click="toggleHistoryTab()" href="javascript:void(0)"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("HISTORY")) %></a></li>
         <li ng-class="{'active': showReasonTab}" role="tab" aria-controls="reason" aria-selected="{{showReasonTab}}" ng-show="hasReason && creation"><a data-toggle="tab" ng-click="toggleReasonTab()" href="javascript:void(0)"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("REASON")) %></a></li>
        <%--<li><a data-toggle="tab" href="#access"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ACCESS_LIST")) %></a></li>--%>
    </ul>
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="tab-content">
        <div class="tab-pane appearanceTab" id="appearance" ng-class="{'active': showAppearanceTab}" ng-show="hasAppearance && showAppearanceTab" role="tabpanel">
            <form name="appearanceForm" role="document" tabindex="0" class="noFocusOutline">
                <div class="section">
                    <div class="table-container">
                        <div class="table-row" ng-show="hasFillColor">
                            <div class="table-cell"><label><nobr><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("FILL_COLOR")) %></nobr></label></div>
                            <div class="table-cell annotationPropertiesRow">
                                <span ng-show="annFillColorDiffers" ng-click="initFillColor()" lf-localize="DIFFERENT_VALUES_ASSIGNED" class="annotationValuesDiffer"></span>
                                <div ng-show="!annFillColorDiffers" color-selector params="fillColorParams" read-only="isreadonly" label="FILL_COLOR"></div>
                            </div>
                        </div>
                        <div class="table-row" ng-show="hasLineColor">
                            <div class="table-cell"><label><nobr><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("LINE_COLOR")) %></nobr></label></div>
                            <div class="table-cell annotationPropertiesRow">
                                <span ng-show="annLineColorDiffers" ng-click="initLineColor()" lf-localize="DIFFERENT_VALUES_ASSIGNED" class="annotationValuesDiffer"></span>
                                <div ng-show="!annLineColorDiffers" color-selector params="lineColorParams" read-only="isreadonly" label="LINE_COLOR"></div>
                            </div>
                        </div>
                        <div class="table-row" ng-show="hasLineWidth || hasLineStyle">
                            <div class="table-cell"><label><nobr><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("THICKNESS")) %></nobr></label></div>
                            <div class="table-cell annotationPropertiesRow">
                                <span ng-show="annThicknessDiffers" ng-click="initThickness()" lf-localize="DIFFERENT_VALUES_ASSIGNED" class="annotationValuesDiffer"></span>
                                <input ng-show="!annThicknessDiffers" name="annThickness" type="text" ng-model="annThickness" constraint-validator ng-pattern="/^([0-9]|[1-9][0-9]|[1][0-9][0-9]|[2][0-4][0-9]|[2][5][0-5])$/"
                                 ng-required="hasLineWidth || hasLineStyle" ng-disabled="isreadonly" on-blur-validator
                                 ng-class="{invalidAppearanceInput: !appearanceForm.annThickness.$valid}" />
                            </div>
                        </div>
                        <div class="table-row" ng-show="(hasLineWidth || hasLineStyle) && !appearanceForm.annThickness.$valid">
                            <div class="table-cell"></div>
                            <div class="table-cell">
                                <div class="alert alert-warning"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("THICKNESS_VALUE_INVALID_2")) %></div>
                            </div>
                        </div>
                        <div class="table-row" ng-show="hasLineStyle">
                            <div class="table-cell"><label><nobr><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("STYLE")) %></nobr></label></div>
                            <div class="table-cell annotationPropertiesRow">
                                <span ng-show="annLineStyleDiffers" ng-click="initLineStyle()" lf-localize="DIFFERENT_VALUES_ASSIGNED" class="annotationValuesDiffer"></span>
                                <div ng-show="!annLineStyleDiffers" class="btn-group">
                                    <button data-toggle="dropdown" class="btn dropdown-toggle" ng-disabled="isreadonly">
                                        <span style="width:210px">{{selectedLineStyle.name}} </span><span class="caret"></span>
                                    </button>
                                    <ul class="dropdown-menu">
                                        <li ng-repeat="item in availableLineStyles"><a ng-click="selectLineStyle($index)">{{item.name}}</a></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                        <div class="table-row" ng-show="hasOpacity">
                            <div class="table-cell"><label><nobr><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("OPACITY")) %></nobr></label></div>
                            <div class="table-cell annotationPropertiesRow">
                                <span ng-show="annOpacityDiffers" ng-click="initOpacity()" lf-localize="DIFFERENT_VALUES_ASSIGNED" class="annotationValuesDiffer"></span>
                                <span ng-show="!annOpacityDiffers">
                                    <input name="annOpacity" type="text" ng-model="annOpacity" constraint-validator
                                         ng-pattern="/^([0-9]|[1-9][0-9]|[1][0][0])$/" ng-required="hasOpacity" ng-disabled="isreadonly" on-blur-validator
                                         ng-class="{invalidAppearanceInput: !appearanceForm.annOpacity.$valid}" />&nbsp;%
                                </span>
                            </div>
                        </div>
                        <div class="table-row" ng-show="hasOpacity && !appearanceForm.annOpacity.$valid">
                            <div class="table-cell"></div>
                            <div class="table-cell">
                                <div class="alert alert-warning"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("OPACITY_VALUE_INVALID_2")) %></div>
                            </div>
                        </div>
                        <div class="table-row" ng-show="hasTextSize">
                            <div class="table-cell"><label><nobr><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("TEXT_SIZE")) %></nobr></label></div>
                            <div class="table-cell annotationPropertiesRow">
                                <span ng-show="textSizeDiffers" ng-click="initTextSize()" lf-localize="DIFFERENT_VALUES_ASSIGNED" class="annotationValuesDiffer"></span>
                                <span ng-show="!textSizeDiffers">
                                    <input name="textSize" type="text" ng-model="textSize" constraint-validator ng-pattern="/^[1-9][0-9]*$/"
                                     ng-required="hasTextSize" ng-disabled="isreadonly" on-blur-validator
                                    ng-class="{invalidAppearanceInput: !appearanceForm.textSize.$valid}" />&nbsp;pt
                                </span>
                            </div>
                        </div>
                        <div class="table-row" ng-show="hasTextSize && !appearanceForm.textSize.$valid">
                            <div class="table-cell"></div>
                            <div class="table-cell">
                                <div class="alert alert-warning"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("TEXT_SIZE_VALUE_INVALID_2")) %></div>
                            </div>
                        </div>
                        <div class="table-row" ng-show="hasRotation && !appearanceForm.annRotation.$valid">
                            <div class="table-cell"><label><nobr><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ROTATION")) %></nobr></label></div>
                            <div class="table-cell annotationPropertiesRow">
                                <span ng-show="annRotationDiffers" ng-click="initRotation()" lf-localize="DIFFERENT_VALUES_ASSIGNED" class="annotationValuesDiffer"></span>
                                <span ng-show="!annRotationDiffers">
                                    <input name="annRotation" type="text" ng-model="annRotation" constraint-validator ng-pattern="/^([0-9]|[1-9][0-9]|[2][0-9][0-9]|[3][0-5][0-9]|[3][6][0])$/" ng-required="hasRotation" ng-disabled="isreadonly" on-blur-validator />&nbsp;&#176;
                                </span>
                            </div>
                        </div>
                        <div class="table-row" ng-show="hasRotation">
                            <div class="table-cell"></div>
                            <div class="table-cell">
                                <div><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ROTATION_ANGLE_INVALID")) %></div>
                            </div>
                        </div>
                        <div class="table-row" ng-show="hasDirectionProp">
                            <div class="table-cell"><label><nobr><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ROTATION")) %></nobr></label></div>
                            <div class="table-cell annotationPropertiesRow">
                                <span ng-show="annDirectionDiffers" ng-click="initDirection()" lf-localize="DIFFERENT_VALUES_ASSIGNED" class="annotationValuesDiffer"></span>
                                <span ng-show="!annDirectionDiffers">
                                    <div class="btn-group dropup">
                                        <button data-toggle="dropdown" class="btn dropdown-toggle" ng-disabled="isreadonly">{{annDirection}}<span class="caret"></span></button>
                                        <ul class="dropdown-menu">
                                            <li><a ng-click="annDirection = 0">0</a></li>
                                            <li><a ng-click="annDirection = 90">90</a></li>
                                            <li><a ng-click="annDirection = 180">180</a></li>
                                            <li><a ng-click="annDirection = 270">270</a></li>
                                        </ul>
                                    </div>&nbsp;&#176;
                                </span>
                            </div>
                        </div>
                        <div class="table-row" ng-show="hasShape">
                            <div class="table-cell"><label><nobr><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("SHAPE")) %></nobr></label></div>
                            <div class="table-cell annotationPropertiesRow">
                                <span ng-show="annShapeDiffers" ng-click="initShape()" lf-localize="DIFFERENT_VALUES_ASSIGNED" class="annotationValuesDiffer"></span>
                                <div class="btn-group dropup" ng-show="!annShapeDiffers">
                                    <button data-toggle="dropdown" class="btn dropdown-toggle" ng-disabled="isreadonly">
                                        <span class="{{selectedShape.className}}"></span>{{selectedShape.name}} <span class="caret"></span>
                                    </button>
                                    <ul class="dropdown-menu">
                                        <li ng-repeat="item in availableShapes"><a ng-click="selectShape($index)"><span class="{{item.className}}"></span><span>{{item.name}}</span></a></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                        <div class="table-row" ng-show="hasArrow">
                            <div class="table-cell"><label><nobr><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("HEAD_STYLE")) %></nobr></label></div>
                            <div class="table-cell annotationPropertiesRow">
                                <span ng-show="annEndArrowDiffers" ng-click="initEndArrow()" lf-localize="DIFFERENT_VALUES_ASSIGNED" class="annotationValuesDiffer"></span>
                                <div class="btn-group dropup" ng-show="!annEndArrowDiffers">
                                    <button data-toggle="dropdown" class="btn dropdown-toggle" ng-disabled="isreadonly">
                                        <span class="{{selectedEndArrow.className}}"></span>{{selectedEndArrow.name}} <span class="caret"></span>
                                    </button>
                                    <ul class="dropdown-menu">
                                        <li ng-repeat="item in availableEndArrows"><a ng-click="selectEndArrow($index)"><span class="{{item.className}}"></span><span>{{item.name}}</span></a></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                        <div class="table-row" ng-show="hasArrow && hasTailArrow">
                            <div class="table-cell"><label><nobr><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("TAIL_STYLE")) %></nobr></label></div>
                            <div class="table-cell annotationPropertiesRow">
                                <span ng-show="annBeginArrowDiffers" ng-click="initBeginArrow()" lf-localize="DIFFERENT_VALUES_ASSIGNED" class="annotationValuesDiffer"></span>
                                <div class="btn-group dropup" ng-show="!annBeginArrowDiffers">
                                    <button data-toggle="dropdown" class="btn dropdown-toggle" ng-disabled="isreadonly">
                                        <span class="{{selectedBeginArrow.className}}"></span>{{selectedBeginArrow.name}} <span class="caret"></span>
                                    </button>
                                    <ul class="dropdown-menu">
                                        <li ng-repeat="item in availableBeginArrows"><a ng-click="selectBeginArrow($index)"><span class="{{item.className}}"></span><span>{{item.name}}</span></a></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                    <label ng-show="hasSaveDefault" class="block" style="margin-top: 20px; margin-bottom: 4px;">
                        <input type="checkbox" id="saveDefault" ng-model="saveDefault" ng-disabled="isreadonly" ng-keydown="checkboxKeydown($event)" /><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("SAVE_AS_DEFAULT")) %>
                    </label>
                    <label ng-show="hasSaveDefault" ng-class="{ 'hidden-label': !saveDefault }" style="font-size: 12px"><span style="color:red">*</span><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("REFRESH_FOR_DEFAULT")) %></label>
                </div>
            </form>
        </div>
        <div class="tab-pane annMetadataTab" id="metadata" ng-class="{'active': showMetadataTab}"  ng-show="showMetadataTab" role="tabpanel">
            <div class="section noFocusOutline" role="document" tabindex="0">
                <table>
                    <tr ng-show="creatorName">
                        <td><label><nobr><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("CREATOR_PROMPT")) %></nobr></label></td>
                        <td><label>{{creatorName}}</label></td>
                    </tr>
                    <tr ng-show="created">
                        <td><label><nobr><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("DATE_CREATED_PROMPT")) %></nobr></label></td>
                        <td><label>{{created}}</label></td>
                    </tr>
                    <tr ng-show="lastModified">
                        <td><label><nobr><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("LAST_MODIFIED_PROMPT")) %></nobr></label></td>
                        <td><label>{{lastModified}}</label></td>
                    </tr>
                    <tr class="table-row" ng-show="hasFile">
                        <td><label><nobr><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("FILE_NAME_PROMPT")) %></nobr></label></td>
                        <td><label>{{fileName}}</label></td>
                    </tr>
                    <tr ng-show="hasFile">
                        <td></td>
                        <td>
                            <button class="btn btn-default" ng-click="downloadFile()"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("DOWNLOAD")) %></button>
                        </td>
                    </tr>
                    <tr ng-show="hasFile">
                        <td><label><nobr><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("FILE_TYPE_PROMPT")) %></nobr></label></td>
                        <td><label>{{fileType}}</label></td>
                    </tr>
                    <tr ng-show="hasReason && !creation">
                        <td><label><nobr><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("REASON")) %></nobr></label></td>
                        <td class="annotationPropertiesRow">
                            <select ng-model="AnnotationReason" ng-disabled="isreadonly" ng-options="reason.redactionId as reason.redactionReason for reason in reasons">
                            </select>
                        </td>
                    </tr>   
                    <tr ng-show="hasReason && !creation">
                        <td colspan="2">
                            <span class="explanation" lf-localize="ANNOTATION_REASON_EXPLAINATION_TEXT" style="white-space:pre-wrap;"></span>
                        </td>
                    </tr>
                    <tr>
                        <td><label><nobr><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("COMMENTS_PROMPT")) %></nobr></label></td>
                        <td class="annotationPropertiesRow">
                            <span ng-show="annCommentDiffers" ng-click="initComment()" lf-localize="DIFFERENT_VALUES_ASSIGNED" class="annotationValuesDiffer"></span>
                            <textarea ng-show="!annCommentDiffers" ng-model="annComment" ng-disabled="isreadonly" style="height: 5em;"></textarea>
                        </td>
                    </tr>
                    <tr>
                        <td><label><nobr><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("RESTRICTION_PROMPT")) %></nobr></label></td>
                        <td class="annotationPropertiesRow">
                            <span ng-show="restrictionDiffers" ng-click="initRestriction()" lf-localize="DIFFERENT_VALUES_ASSIGNED" class="annotationValuesDiffer"></span>
                            <div class="table-container restrictionTable" ng-show="!restrictionDiffers">
                                <div class="table-row">
                                    <div class="table-cell">
                                        <input type="radio" id="isNone" value="none" ng-model="restriction" ng-disabled="isreadonly || lockedDown" />
                                    </div>
                                    <div class="table-cell">
                                        <label for="isNone"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("NONE")) %></label>
                                    </div>
                                </div>
                                <div class="table-row">
                                    <div class="table-cell">
                                        <input type="radio" id="isPrivate" value="private" ng-model="restriction" ng-disabled="isPrivateDisabled || isreadonly || lockedDown" />
                                    </div>
                                    <div class="table-cell">
                                        <label for="isPrivate">
                                            <span><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ANN_TYPE_PRIVATE")) %></span><br />
                                            <span class="explanation"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ANNOTATION_VISIBLE_TO_CREATOR_ONLY")) %></span>
                                        </label>
                                    </div>
                                </div>
                                <div class="table-row">
                                    <div class="table-cell">
                                        <input type="radio" id="isProtected" value="protected" ng-model="restriction" ng-disabled="isProtectedDisabled || isreadonly || lockedDown" />
                                        <!--<input type="checkbox" id="isProtected" ng-model="isProtected" ng-disabled="isProtectedDisabled || isreadonly || lockedDown" />-->
                                    </div>
                                    <div class="table-cell">
                                        <label for="isProtected">
                                            <span><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ANN_TYPE_PROTECTED")) %></span><br />
                                            <span class="explanation"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ANNOTATION_MODIFIED_BY_CREATOR_ONLY")) %></span>
                                        </label>
                                    </div>
                                </div>
                            </div>
                        </td>
                    </tr>
                </table>
            </div>
        </div>
        <%--<div class="tab-pane annTextTab" id="annText" ng-show="hasText" role="tabpanel">
            <table>
                <tr>
                    <td><label><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("TEXT")) %></label><br /></td>
                    <td><textarea ng-model="annText" cols="50" rows="4"  style="resize: none;"></textarea><br /></td>
                </tr>
            </table>
        </div>--%>
        <div class="tab-pane annHistoryTab" id="history"  ng-class="{'active': showHistoryTab}" ng-show="hasHistory && showHistoryTab" role="tabpanel">
            <div role="document" tabindex="0" class="noFocusOutline">
                <div class="section">
                    <label class="block"><input type="checkbox" ng-model="keepHistory" ng-disabled="saveStickyNoteHistory || isreadonly" /><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("KEEP_HISTORY")) %></label>
                </div>

                <div class="stickyNoteHistory" ng-show="stickyNoteHistories.length">
                    <div ng-repeat="history in stickyNoteHistories">
                        <div class="name" ng-show="history.user">{{history.user}}</div>
                        <div ng-show="history.date"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("MODIFIED_PROMPT")) %>: {{history.date}}</div>
                        <div text-clamp ng-show="history.text">{{history.text}}</div>
                    </div>
                </div>
            </div>
        </div>
        <div class="tab-pane annReasonsTab" id="reason"  ng-class="{'active': showReasonTab}" ng-show="hasReason && showReasonTab" role="tabpanel">
            <div role="document" tabindex="0" class="noFocusOutline">
                <div class="section">
                    <span lf-localize="ANNOTATION_REASON_EXPLAINATION_TEXT"></span>
                </div>
               <div class="section">
                    <select ng-model="AnnotationReason" ng-disabled="isreadonly" ng-options="reason.redactionId as reason.redactionReason for reason in reasons">

                    </select>
               </div>   
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">    
    <button ng-disabled="okDisabled || isreadonly" ng-hide="isreadonly" lf-default ng-click="okClick()" class="btn btn-primary"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("OK")) %></button>
    <button ng-click="close()" ng-show="!creation" class="btn btn-default"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("CANCEL")) %></button>
</asp:Content>