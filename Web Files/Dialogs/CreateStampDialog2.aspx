<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="CreateStampDialog2.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.CreateStampDialog2" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
<div>
    <form name="customStampForm" novalidate>
        <div class="section">
            <div class="table-container">
                <div class="table-row">
                    <div class="table-cell"><label><Lf:Localizer runat="server" Key="STAMP" /></label></div>
                    <div class="table-cell"><select ng-options="mode.name for mode in modes" ng-model="currentMode"></select></div>
                </div>
                <div class="table-row" ng-show="isImport">
                    <div class="table-cell"></div>
                    <div class="table-cell">
                        <label class="uploaderLabel block"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("SELECT_STAMP_FILE_PROMPT") %></label>
                        <div upload class="block" url="uploadUrl" data-max-file-size="0x7ffff" data-auto-upload="true" data-accept-file-types="(\.|\/)(gif|jpe?g|png|bmp|tif?f)$" data-accept="image/bmp,image/gif,image/jpeg,image/png,image/tiff"></div>
                        <span class="uploaderMessage vpad">
                            <nobr><span ng-show="!token && !errorMessage"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("NO_FILE_SELECTED") %></span></nobr>
                            <span class="uploadCompleted" ng-show="token">{{uploadFileName}}<a ng-click="deleteUpload()"><i class="icon-close"></i></a></span>
                            <span class="uploadFailed" ng-show="errorMessage">{{errorMessage}}</span>
                        </span>
                    </div>
                </div>
                <div class="table-row">
                    <div class="table-cell">
                        <label><Lf:Localizer runat="server" Key="STAMP_NAME" /></label>
                    </div>
                    <div class="table-cell">
                        <input type="text" ng-model="stampName" maxlength="63" style="max-width: 100%;" />
                    </div>
                </div>
                <div class="table-row" ng-show="isCreate">
                    <div class="table-cell">
                        <label><Lf:Localizer runat="server" Key="STAMP_TEXT_PROMPT" /></label>
                    </div>
                    <div class="table-cell">
                        <div style="position: relative;">
                            <textarea ng-model="stampText" ng-keydown="$event.stopPropagation()" id="stampText" class="picker-input" ng-required="required" ng-maxlength="500" maxlength="500" rows="2"></textarea>
                            <div token-input force-dropdown="true" style="display: inline;"></div>
                        </div>
                    </div>
                </div>
                <div class="table-row">
                    <div class="table-cell">
                        <label><Lf:Localizer runat="server" Key="STAMP_TYPE_PROMPT" /></label>
                    </div>
                    <div class="table-cell">
                        <select ng-options="t.name for t in stampTypes" ng-model="stampType" ng-disabled="stampTypes.length==1"></select>
                    </div>
                </div>
                <div class="table-row" ng-show="isCreate">
                    <div class="table-cell">
                        <label><Lf:Localizer runat="server" Key="FONT_PROMPT" /></label>
                    </div>
                    <div class="table-cell">
                        <select ng-options="font for font in fonts" ng-model="font" update-on-keydown></select>
                    </div>
                </div>
                <div class="table-row" ng-show="isCreate">
                    <div class="table-cell">
                        <label><Lf:Localizer runat="server" Key="TEXT_STYLE_PROMPT" /></label>
                    </div>
                    <div class="table-cell">
                        <table style="width: 100%;">
                            <tr>
                                <td>
                                    <label><input type="checkbox" ng-model="isBold" ng-true-value="true" ng-false-value="false" /> <Lf:Localizer runat="server" Key="BOLD" /></label>
                                </td>
                                <td>
                                    <label><input type="checkbox" ng-model="isItalic" ng-true-value="true" ng-false-value="false" /> <Lf:Localizer runat="server" Key="ITALICS" /></label>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <label><input type="checkbox" ng-model="isUnderline" ng-true-value="true" ng-false-value="false" /> <Lf:Localizer runat="server" Key="UNDERLINE" /></label>
                                </td>
                                <td>
                                    <label><input type="checkbox" ng-model="isStrikeThrough" ng-true-value="true" ng-false-value="false" /> <Lf:Localizer runat="server" Key="STRIKETHROUGH" /></label>
                                </td>
                            </tr>
                        </table>
                    </div> 
                </div>
                <div class="table-row" ng-show="isCreate">
                    <div class="table-cell">
                        <label><Lf:Localizer runat="server" Key="FONT_HEIGHT_PROMPT" /></label>
                    </div>
                    <div class="table-cell">
                        <input type="text" ng-model="textSize" maxlength="3" ng-required="true" name="textSize" constraint-validator ng-pattern="/^([0-9]|[1-9][0-9]|[1-9][0-9][0-9])$/" on-blur-validator></input>&nbsp;pt                    
                    </div>
                    <div class="table-cell">
                        <div class="error" ng-show="customStampForm.textSize.$invalid">{{messages.ERROR_FONT_SIZE_OUT_OF_RANGE_FORMATTER}}</div>
                    </div>
                </div>
                <div class="table-row" ng-show="isCreate">
                    <div class="table-cell">
                        <label><Lf:Localizer runat="server" Key="BORDER_WIDTH_PROMPT" /></label>
                    </div>
                    <div class="table-cell">
                        <input type="text" maxlength="2" ng-model="borderWidth" ng-required="true" name="borderWidth" constraint-validator ng-pattern="/^([0-9]|[1-9][0-9])$/" on-blur-validator></input>&nbsp;px
                    </div>
                    <div class="table-cell">
                        <div class="error" ng-show="customStampForm.borderWidth.$invalid">{{messages.ERROR_BORDER_WIDTH_OUT_OF_RANGE_FORMATTER}}</div>
                    </div>
                </div>
                <div class="table-row" ng-show="isCreate">
                    <div class="table-cell">
                        <label><Lf:Localizer runat="server" Key="HORIZONTAL_PADDING_PROMPT" /></label>
                    </div>
                    <div class="table-cell">
                        <input type="text" maxlength="2" ng-model="horizontalPadding" ng-required="true" name="horizontalPadding" constraint-validator ng-pattern="/^([0-9]|[1-9][0-9])$/" on-blur-validator></input>&nbsp;px
                    </div>
                    <div class="table-cell">
                        <div class="error" ng-show="customStampForm.horizontalPadding.$invalid">{{messages.ERROR_HORIZONTAL_PADDING_OUT_OF_RANGE_FORMATTER}}</div>
                    </div>
                </div>
                <div class="table-row" ng-show="isCreate">
                    <div class="table-cell">
                        <label><Lf:Localizer runat="server" Key="VERTICAL_PADDING_PROMPT" /></label>
                    </div>
                    <div class="table-cell">
                        <input type="text" maxlength="2" ng-model="verticalPadding" ng-required="true" name="verticalPadding" constraint-validator ng-pattern="/^([0-9]|[1-9][0-9])$/" on-blur-validator />&nbsp;px
                    </div>
                    <div class="table-cell">
                        <div class="error" ng-show="customStampForm.verticalPadding.$invalid">{{messages.ERROR_VERT_PADDING_OUT_OF_RANGE_FORMATTER}}</div>
                    </div>
                </div>
            </div>
        </div>
    </form>

    <!-- Preview area -->
    <div class="preview">
        <div style="width: 360px; height: 250px; border: 1px solid #ddd; vertical-align: middle; display: table-cell; background-color: #fff;">
            <div style="margin: 0 auto; display: table;">
                <img ng-src="{{previewUrl}}" ng-hide="!previewUrl || (isImport && !token)" style="max-width: 360px; max-height: 250px;" /><br />
            </div>
        </div>
    </div>

    <%--<!-- Image import area -->
    <div ng-show="isImport" id="ImportStampDiv" style="height:55px;">
        <iframe id="uploadFile" scrolling="no" frameborder="0" marginwidth="0" marginheight="0" allowtransparency="true" style="height:55px;">
        </iframe>
    </div>--%>
</div>
</asp:Content>
        
<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="createClick()" class="btn btn-primary" LabelKey="CREATE" lf-default ng-disabled="busy || (isImport && !token) || (isCreate && customStampForm.$invalid)" />
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>