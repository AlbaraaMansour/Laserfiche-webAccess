<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddField.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.AddField" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyHeaderPlaceHolder" Runat="Server">
     <div>
         <ul class="dialogTab nav nav-tabs" id="fieldDetails" role="tablist">
             <li ng-class="{active: selectedTab=='General'}" id="GeneralTabLi" role="tab" aria-selected="{{selectedTab=='General'}}">
                 <a ng-click="selectedTab='General'" href="javascript:void(0)" tabindex="0"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("GENERAL")) %></a>
             </li>
             <!--
              <li ng-show="showRightsTab" ng-class="{active: selectedTab=='Rights'}" id="RightsTabLi" role="tab" aria-selected="{{selectedTab=='Rights'}}">
                 <a ng-click="selectedTab='Rights'" ng-show="showRightsTab" href="javascript:void(0)" tabindex="0"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("SECURITY")) %></a>
             </li>
                 -->
             <li ng-class="{active: selectedTab=='Info'}" id="InfoTabLi" role="tab" aria-selected="{{selectedTab=='Info'}}" ng-show="editMode">
                 <a ng-click="selectedTab='Info'" href="javascript:void(0)" tabindex="0"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("TEMPLATES")) %></a>
             </li>
              <li ng-class="{active: selectedTab=='Properties'}" id="PropertiesTabLi" role="tab" aria-selected="{{selectedTab=='Properties'}}" ng-show="editMode">
                 <a ng-click="selectedTab='Properties'" href="javascript:void(0)" tabindex="0"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("LANGUAGE_PROMPT")) %></a>
             </li>
         </ul>
     </div>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="addFieldForm">
        <div class="dialog-tab-content">
            <div class="generalTab dialog-tab-pane" ng-class="{ 'active': selectedTab=='General' }" role="tabpanel">    
                <div>
                    <label for="name" lf-localize="NAME"></label>
                    <span class="requiredStar">*</span>
                </div>
                <div>
                    <input id="name" ng-disabled="!field.CanChange" type="text" ng-model="field.Name" maxlength="63" ng-maxlength="63" required on-blur-validator override-default="false" />
                </div>
                <div class="block management-line" ng-if="loginInfo.SmartFieldsEnabled">
                    <input ng-disabled="!field.CanChange" type="checkbox" ng-model="field.AutoExtract" id="autoExtract" ng-change="autoExtractChecked()"/>
                    <label for="autoExtract" lf-localize="AUTO_EXTRACT_FIELD_PROMPT"></label>
                    <svg class="waicon22 label-icon" wa-icon="smart-field"></svg>
                </div>
                <div>
                    <label for="description" lf-localize="DESCRIPTION"></label>
                    <div class="threeColumn" ng-hide="!loginInfo.SmartFieldsEnabled || !field.AutoExtract">
                        <span class="requiredStar">*</span>
                    </div>
                </div>
                <div>
                    <textarea id="description" ng-disabled="!field.CanChange" type="text" ng-model="field.Description" maxlength="{{fieldDescriptionMaxLength}}" ng-maxlength="fieldDescriptionMaxLength" rows="2" ng-required="loginInfo.SmartFieldsEnabled && field.AutoExtract" on-blur-validator></textarea>
                </div>

                <div>
                    <div class="threeColumn">
                        <div>
                            <label for="type" lf-localize="TYPE"></label>
                        </div>
                        <div>
                            <select id="type" ng-disabled="!field.CanChange" ng-model="field.Type" ng-change="typeChange()" ng-options="option.key as option.value for option in fieldTypeOptions"></select>
                        </div>
                    </div>
                    <div class="threeColumn" ng-if="field.Type == 83 || field.Type == 76">
                        <div>
                            <label for="width" lf-localize="WIDTH"></label>
                        </div>
                        <div id="width" int-field ng-focus= "rememberOldWidth()" ng-blur="checkWidthForDefaultValue()" value="field.Width" definition="widthProperty" is-conflicted="isConflicted" field-read-only="!field.CanChange" label=""></div>
                    </div>
                    <!-- TODO TOKEN -->
                    <div class="threeColumn" ng-hide="field.Type == 66" ng-style="{width: getWidthDependsOnType()}">
                        <div>
                            <label id="defaultLabel"  lf-localize="DEFAULT_VALUE"></label>
                        </div>
  
                        <div class="dropdown token-picker-wrapper">
                            <div id="defaultInput"  ng-if="field.Type == 72 && constraintChange" int-field value="field.DefaultValue" definition="definition" is-conflicted="isConflicted" field-read-only="!field.CanChange"label=""></div>
                            <div id="defaultInput"  ng-if="field.Type == 72 && !constraintChange" int-field value="field.DefaultValue" definition="definition" is-conflicted="isConflicted" field-read-only="!field.CanChange"  label=""></div>
                            <div id="defaultInput"  ng-if="field.Type == 73 && constraintChange" int-field value="field.DefaultValue" definition="definition" is-conflicted="isConflicted" field-read-only="!field.CanChange"  label=""></div>    
                            <div id="defaultInput"  ng-if="field.Type == 73 && !constraintChange" int-field value="field.DefaultValue" definition="definition" is-conflicted="isConflicted" field-read-only="!field.CanChange"  label=""></div>                  
                            <div ng-if="field.Type == 83 && constraintChange && widthChange" style="display:inline-block" id="defaultInput"><div string-field value="field.DefaultValue" definition="definition" is-conflicted="isConflicted" field-read-only="!field.CanChange" label="" always-show-counter="true" always-edit="true"></div></div>  
                            <div ng-if="field.Type == 83 && !constraintChange && !widthChange" style="display:inline-block" id="defaultInput"><div string-field value="field.DefaultValue" definition="definition" is-conflicted="isConflicted" field-read-only="!field.CanChange" label="" always-show-counter="true" always-edit="true"></div></div>    
                            <div ng-if="field.Type == 83 && constraintChange && !widthChange" style="display:inline-block" id="defaultInput"><div string-field value="field.DefaultValue" definition="definition" is-conflicted="isConflicted" field-read-only="!field.CanChange" label="" always-show-counter="true" always-edit="true"></div></div>  
                            <div ng-if="field.Type == 83 && !constraintChange && widthChange" style="display:inline-block" id="defaultInput"><div string-field value="field.DefaultValue" definition="definition" is-conflicted="isConflicted" field-read-only="!field.CanChange" label="" always-show-counter="true" always-edit="true"></div></div>                                
                            <div style="display:inline-block" id="defaultInput" ng-if="field.Type == 65 && field.Format==21" date-time-field-metadata value="field.DefaultValue" definition="definition" field-read-only="!field.CanChange" ></div> 
                            <div style="display:inline-block" id="defaultInput" ng-if="field.Type == 65 && field.Format==20" date-time-field-metadata value="field.DefaultValue" definition="definition" field-read-only="!field.CanChange"></div> 
                            <div style="display:inline-block" id="defaultInput" ng-if="field.Type == 65 && field.Format==9999" date-time-field-metadata value="field.DefaultValue" definition="definition" field-read-only="!field.CanChange"></div> 
                            <div style="display:inline-block" id="defaultInput" ng-if="field.Type == 68 && field.Format==11" date-time-field-metadata value="field.DefaultValue" definition="definition" field-read-only="!field.CanChange"></div>
                            <div style="display:inline-block" id="defaultInput" ng-if="field.Type == 68 && field.Format==10" date-time-field-metadata value="field.DefaultValue" definition="definition" field-read-only="!field.CanChange"></div>
                            <div style="display:inline-block" id="defaultInput" ng-if="field.Type == 68 && field.Format==9999" date-time-field-metadata value="field.DefaultValue" definition="definition" field-read-only="!field.CanChange"></div>
                            <div style="display:inline-block" id="defaultInput" ng-if="field.Type == 84 && field.Format==31" date-time-field-metadata value="field.DefaultValue" definition="definition" field-read-only="!field.CanChange"></div>
                            <div style="display:inline-block" id="defaultInput" ng-if="field.Type == 84 && field.Format==30" date-time-field-metadata value="field.DefaultValue" definition="definition" field-read-only="!field.CanChange"></div>
                            <div style="display:inline-block" id="defaultInput" ng-if="field.Type == 84 && field.Format==9999" date-time-field-metadata value="field.DefaultValue" definition="definition" field-read-only="!field.CanChange"></div>
                            <div id="defaultInput" ng-if="field.Type == 78 && field.Format==40 && constraintChange" number-field-metadata value="field.DefaultValue" definition="definition" field-read-only="!field.CanChange"></div>
                            <div id="defaultInput" ng-if="field.Type == 78 && field.Format==40 && !constraintChange" number-field-metadata value="field.DefaultValue" definition="definition" field-read-only="!field.CanChange"></div>
                            <div id="defaultInput" ng-if="field.Type == 78 && field.Format==42 && constraintChange" number-field-metadata value="field.DefaultValue" definition="definition" field-read-only="!field.CanChange"></div>
                            <div id="defaultInput" ng-if="field.Type == 78 && field.Format==42 && !constraintChange" number-field-metadata value="field.DefaultValue" definition="definition" field-read-only="!field.CanChange"></div>
                            <div id="defaultInput" ng-if="field.Type == 78 && field.Format==43 && constraintChange" number-field-metadata value="field.DefaultValue" definition="definition" field-read-only="!field.CanChange"></div>
                            <div id="defaultInput" ng-if="field.Type == 78 && field.Format==43 && !constraintChange" number-field-metadata value="field.DefaultValue" definition="definition" field-read-only="!field.CanChange"></div>
                            <div id="defaultInput" ng-if="field.Type == 78 && field.Format==41 && constraintChange" number-field-metadata value="field.DefaultValue" definition="definition" field-read-only="!field.CanChange"></div>
                            <div id="defaultInput" ng-if="field.Type == 78 && field.Format==41 && !constraintChange" number-field-metadata value="field.DefaultValue" definition="definition" field-read-only="!field.CanChange"></div>
                            <div id="defaultInput" ng-if="field.Type == 78 && field.Format==9999 && constraintChange" number-field-metadata value="field.DefaultValue" definition="definition" field-read-only="!field.CanChange"></div>
                            <div id="defaultInput" ng-if="field.Type == 78 && field.Format==9999 && !constraintChange" number-field-metadata value="field.DefaultValue" definition="definition" field-read-only="!field.CanChange"></div>
                            <div ng-if ="field.Type == 76">
                                <input ng-disabled="!field.CanChange" class="width100percent" ng-model="field.DefaultValue" type="text" data-toggle="dropdown" href="javascript:void(0)" tabindex="0"/>          
                                <ul ng-if="field.CanChange" class="dropdown-menu pull-right" role="menu" style="margin-top:-15px;">
                                    <li role="presentation" ng-repeat="item in listDropdown track by $index">
                                        <a role="menuitem" href="javascript:void(0)" tabindex="0" ng-click="setDefaultList(item.name)" ng-style="item.name ==' ' && {'height':'28px'}">
                                            {{item.name}}
                                        </a>
                                    </li>
                                </ul>
                            </div>

                            <div class="btn-group fieldTokenButton">                                           
                                <button lf-localize-aria-label="TOKEN_PICKER_FOR_DEFAULT_VALUE" class="btn btn-default dropdown-toggle" role="button" data-toggle="dropdown" href="javascript:void(0)" id="defaultList" tabindex="0" ng-hide ="field.Type == 76"> 
                                    <svg wa-icon="arrow-right" class="waicon22"></svg>
                                </button>           
                                <ul ng-if="field.CanChange" class="dropdown-menu pull-right" role="menu" aria-labelledby="defaultList">
                                    <li role="presentation" ng-repeat="item in temp.tokenMenu track by $index">
                                        <a role="menuitem" href="javascript:void(0)" tabindex="0" ng-click="setDefaultOption(item.token)">{{temp.getString(item.key)}}</a>
                                    </li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
                <div ng-if="field.Type == 76" class="listItem">
                    <div class="section">
                        <!-- Textbox for inserting new items -->
                        <div style="margin-bottom: 5px;">
                            <textarea ng-disabled="!field.CanChange" title="{{temp.getString('INSERT_TO_LIST')}}" ng-model="option.newItems" class="newItemsBox" lf-localize-placeholder="NEW_ITEMS_PLACEHOLDER"></textarea>    
                        </div>

                        <div style="height: 163px; position: relative;">
                            <!-- Actions -->
                            <div class="management-command-bar">
                                <div management-toolbar tools="editListTools"></div>
                            </div>
                            <!-- Grid -->
                            <div class="management-grid" ui-grid="editListItemGridOptions" ui-grid-selection role="grid"></div>
                        </div>
                    </div>
                    <div class="section" role="document">
                        <div class="table-container">
                            <div class="table-row">
                                <div class="table-cell sortOptionsPrompt">
                                    <label for="sortOption" lf-localize="LIST_ITEMS_SORT_OPTIONS_PROMPT"></label>
                                </div>
                                <div class="table-cell sortOptionsDiv">
                                    <select id="sortOption" ng-disabled="!field.CanChange" ng-model="option.sortType" ng-change="updateSorting()" ng-options="item.value as item.name for item in sortOptions"></select>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="section" role="document">
                        <div class="management-line">
                            <input ng-disabled="!field.CanChange" type="checkbox" ng-model="option.addBlank" id="addBlank"/>
                            <label for="addBlank" lf-localize="ADD_BLANK_TO_THE_LIST"></label>
                        </div>
                    </div>            
                </div>
                <div style="margin-bottom: 20px; margin-top: 5px;">
                    <div class="twoColumn">
                        <div class="block management-line">
                            <input ng-disabled="!field.CanChange" type="checkbox" ng-model="field.IsMultiple" id="isMultiple"/>
                            <label for="isMultiple" lf-localize="ALLOW_MULTIPLE_VALUES"></label>
                        </div>
                        <div class="block management-line">
                            <input ng-disabled="!field.CanChange" type="checkbox" ng-model="field.IsRequiredForAllTemplate" id="isRequired" ng-change="requiredCheckboxChange()"/>
                            <label for="isRequired" lf-localize="REQUIRED_FOR_ALL_TEMPLATES"></label>
                        </div>
                    </div>
                    <div class="twoColumn">
                        <div class="block management-line" ng-if="field.Type != 66">
                            <input ng-disabled="!field.CanChange" type="checkbox" ng-model="field.IsIndexed" id="isIndexed"/>
                            <label for="isIndexed" lf-localize="INDEXED_PROMPT"></label>
                            <a class="btn-link" uib-tooltip="{{::temp.getString('TOOLTIP_OPEN_HELP_DOC_IN_NEW_TAB')}}" wa-help-link="content/meta-create-modify-fields-templates.htm" target="_blank">
                                <svg wa-icon="question-mark" class="waicon18"></svg>
                            </a>
                        </div>
                    </div>
                </div>
                <div style="overflow: hidden;" ng-if="field.Type==65 || field.Type == 68 || field.Type == 78 || field.Type == 84">
                    <label lf-localize="FORMAT"></label>
                    <table class="formatTable" style="margin-bottom: 20px;" id="numberTable" ng-if="field.Type == 78">
                        <col span="1" class="FormatFixedWidth" />
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input ng-disabled="!field.CanChange" id="numberGeneral" name="numberRadio" type="radio" ng-model="field.Format" ng-value="40" />
                                    <label for="numberGeneral" lf-localize="GENERAL"></label>
                                </div>
                            </td>
                            <td>
                                <span class="management-line" ng-if="field.Format == '40'">{{sampleNumber}}</span>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input  ng-disabled="!field.CanChange" id="numberPercent" name="numberRadio" type="radio" ng-model="field.Format" ng-value="42" />
                                    <label for="numberPercent" lf-localize="FORMAT_TYPE_PERCENT"></label>
                                </div>
                            </td>
                            <td>
                                <span class="management-line" ng-if="field.Format == '42'">{{sampleNumber}}</span>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input  ng-disabled="!field.CanChange" id="numberScientific" name="numberRadio" type="radio" ng-model="field.Format" ng-value="43" />
                                    <label for="numberScientific" lf-localize="FORMAT_TYPE_SCIENTIFIC"></label>
                                </div>
                            </td>
                            <td>
                                <span class="management-line" ng-if="field.Format == '43'">{{sampleNumber}}</span>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input ng-disabled="!field.CanChange" id="numberCurrency" name="numberRadio" type="radio" ng-model="field.Format" ng-value="41" />
                                    <label for="numberCurrency" lf-localize="FORMAT_TYPE_CURRENCY"></label>
                                </div>
                            </td>
                            <td>
                                <div class="management-line">
                                    <select ng-disabled="!field.CanChange" class="selectInFormat" ng-if="field.Format == '41'" ng-model="field.Currency" ng-options="option.key as option.value for option in currencyOptions"></select>
                                    <span class="FormatSpanAfter" ng-if="field.Format == '41'">{{sampleNumber}}</span>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input ng-disabled="!field.CanChange" id="numberCustom" name="numberRadio" type="radio" ng-model="field.Format" ng-value="9999" />
                                    <label id="numberCustomLabel" for="numberCustom" lf-localize="FORMAT_TYPE_CUSTOM"></label>
                                </div>
                            </td>
                            <td>
                                <input ng-disabled="!field.CanChange" aria-labelledby ="numberCustomLabel" class="selectInFormat" ng-if="field.Format == '9999'" type="text" ng-model="field.FormatPattern" />
                            </td>
                        </tr>
                        <tr>
                            <td></td>
                            <td>
                                <div class="formatPattern" ng-if="field.Format == '9999'">{{sampleNumber}}</div>
                            </td>
                        </tr>
                    </table>
                    <table class="formatTable" id="dateTable" ng-if="field.Type == 68" ng-disabled="!field.CanChange">
                        <col span="1" class="FormatFixedWidth" />
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input ng-disabled="!field.CanChange"id="shortDate" name="dateRadio" type="radio" ng-model="field.Format" ng-value="10" />
                                    <label for="shortDate" lf-localize="FORMAT_TYPE_SHORTDATE"></label>
                                </div>
                            </td>
                            <td>
                                <span class="management-line" ng-if="field.Format == '10'">{{sampleNumber}}</span>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input ng-disabled="!field.CanChange" id="longDate" name="dateRadio" type="radio" ng-model="field.Format" ng-value="11" />
                                    <label for="longDate" lf-localize="FORMAT_TYPE_LONGDATE"></label>
                                </div>
                            </td>
                            <td>
                                <span class="management-line" ng-if="field.Format== '11'">{{sampleNumber}}</span>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input ng-disabled="!field.CanChange" id="dateCustom" name="dateRadio" type="radio" ng-model="field.Format" ng-value="9999" />
                                    <label id="dateCustomLabel" for="dateCustom" lf-localize="FORMAT_TYPE_CUSTOM"></label>
                                </div>
                            </td>
                            <td>
                                <div class="management-line">
                                    <input aria-labelledby="dateCustomLabel" ng-disabled="!field.CanChange" class="selectInFormat" ng-if="field.Format == '9999'" type="text" ng-model="field.FormatPattern" ng-change="checkDateYM()" />
                                    <a ng-if="field.Format == '9999'" class ="anchorFloatRight" ng-href="{{dateTimeHelpLink}}" target="_blank">{{temp.getString("HELP")}}</a>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td></td>
                            <td>
                                <div class="formatPattern" ng-if="field.Format == '9999'">{{sampleNumber}}</div>
                            </td>
                        </tr>
                    </table>
                    <table class="formatTable" id="dateTimeTable" ng-if="field.Type == 65" ng-disabled="!field.CanChange">
                        <col span="1" class="FormatFixedWidth" />
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input ng-disabled="!field.CanChange" id="shortDateTime" name="dateTimeRadio" type="radio" ng-model="field.Format" ng-value="20" />
                                    <label for="shortDateTime" lf-localize="FORMAT_TYPE_SHORTDATETIME"></label>
                                </div>
                            </td>
                            <td>
                                <span class="management-line" ng-if="field.Format == '20'">{{sampleNumber}}</span>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input ng-disabled="!field.CanChange" id="longDateTime" name="dateTimeRadio" type="radio" ng-model="field.Format" ng-value="21" />
                                    <label for="longDateTime" lf-localize="FORMAT_TYPE_LONGDATETIME"></label>
                                </div>
                            </td>
                            <td>
                                <span class="management-line" ng-if="field.Format == '21'">{{sampleNumber}}</span>
                            </td>
                        </tr> 
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input ng-disabled="!field.CanChange" id="dateTimeCustom" name="dateTimeRadio" type="radio" ng-model="field.Format" ng-value="9999" />
                                    <label id="dateTimeCustomLabel" for="dateTimeCustom" lf-localize="FORMAT_TYPE_CUSTOM"></label>
                                </div>
                            </td>
                            <td>
                                <div class="management-line">
                                    <input aria-labelledby="dateTimeCustomLabel" ng-disabled="!field.CanChange" class="selectInFormat" ng-if="field.Format == '9999'" type="text" ng-model="field.FormatPattern" ng-change="checkDateTimeY()" />
                                    <a ng-if="field.Format == '9999'" class ="anchorFloatRight" ng-href="{{dateTimeHelpLink}}" target="_blank">{{temp.getString("HELP")}}</a>
                                </div>
                            </td>
                        </tr>  
                        <tr>
                            <td></td>
                            <td>
                                <span class="formatPattern" ng-if="field.Format == '9999'">{{sampleNumber}}</span>
                            </td>
                        </tr>
                    </table>
                    <table class="formatTable" id="timeTable" ng-if="field.Type == 84" ng-disabled="!field.CanChange">
                        <col span="1" class="FormatFixedWidth" />
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input ng-disabled="!field.CanChange" id="shortTime" name="timeRadio" type="radio" ng-model="field.Format" ng-value="30" />
                                    <label for="shortTime" lf-localize="FORMAT_TYPE_SHORTTIME"></label>
                                </div>
                            </td>
                            <td>
                                <span class="management-line" ng-if="field.Format == '30'">{{sampleNumber}}</span>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input ng-disabled="!field.CanChange" id="longTime" name="timeRadio" type="radio" ng-model="field.Format" ng-value="31" />
                                    <label for="longTime" lf-localize="FORMAT_TYPE_LONGTIME"></label>
                                </div>
                            </td>
                            <td>
                                <span class="management-line" ng-if="field.Format == '31'">{{sampleNumber}}</span>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input ng-disabled="!field.CanChange" id="timeCustom" name="timeRadio" type="radio" ng-model="field.Format" ng-value="9999" />
                                    <label id="timeCustomLabel" for="timeCustom" lf-localize="FORMAT_TYPE_CUSTOM"></label>
                                </div>
                            </td>
                            <td>
                                <div class="management-line">
                                    <input aria-labelledby="timeCustomLabel" ng-disabled="!field.CanChange" class="selectInFormat" ng-if="field.Format == '9999'" type="text" ng-model="field.FormatPattern" ng-change="checkTimeM()" />
                                    <a ng-if="field.Format == '9999'" class ="anchorFloatRight" ng-href="{{dateTimeHelpLink}}" target="_blank">{{temp.getString("HELP")}}</a>
                                </div>
                            </td>
                        </tr>    
                        <tr>
                            <td></td>
                            <td>
                                <span class="formatPattern" ng-if="field.Format == '9999'">{{sampleNumber}}</span>
                            </td>
                        </tr>                      
                    </table>
                </div>
                <div ng-if="field.Type == 83 || field.Type == 72 || field.Type == 73 || field.Type == 78" >
                    <div>
                        <label for="constraintInput" ng-if="field.Type == 83" lf-localize="REGULAR_EXPRESSION_CONSTRAINT"></label>
                        <label for="constraintInput" ng-if="field.Type != 83" lf-localize="NUMERIC_CONSTRAINT"></label>
                        <div style="float: inline-end">
                            <a href="" ng-click="populateConstraintExample1()" ng-if="Style1">{{Style1}}</a>
                            <span ng-show="Style1"> | </span>
                            <a href="" ng-click="populateConstraintExample2()">{{Style2}}</a>
                            |
                            <a ng-href="{{helpLink}}" target="_blank">{{temp.getString("HELP")}}</a>
                        </div>
                    </div>
                    <div>
                        <input id="constraintInput" ng-disabled="!field.CanChange" type="text" ng-model="field.Constraint" maxlength="400" ng-maxlength="400"></input>
                    </div>
    
                    <div>
                        <label for="constraintViolationInput" lf-localize="CONSTRAINT_VIOLATION_MESSAGE"></label>               
                    </div>
                    <div>
                        <textarea id="constraintViolationInput" ng-disabled="!field.CanChange" style="resize: none; height: 5em" ng-model="field.ConstraintError" maxlength="400" ng-maxlength="400"></textarea>
                    </div>
                </div>
            </div> 

            <div class="InfoTab dialog-tab-pane" ng-class="{ 'active': selectedTab=='Info' }" role="tabpanel">
                <div class="fillSpaceSection">
                    <div class="management-command-bar" lf-localize="TEMPLATE_THAT_FIELD_BELONG_TO"></div>
                    <div class="management-grid" ui-grid="templateBelongToGrid" ui-grid-auto-resize ui-grid-resize-columns role="grid">
                        <div class="gridEmptyState" ng-if="option.templateBelongTo.length == 0">
                            <div class="gridEmptyStateDiv" lf-localize="MANAGEMENT_EMPTY_STATE"></div>
                        </div>
                    </div>
                </div>
            </div>   
            <div class="PropertiesTab dialog-tab-pane" ng-class="{ 'active': selectedTab=='Properties' }" role="tabpanel">
                <div localized-field-section field-languages="field.property.languages" edit-mode="editMode"></div>
            </div>          
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">

    <!--<button class="btn btn-primary" ng-show="editMode" ng-disabled="!resetEnabled" ng-click="resetClick()" lf-localize="RESET"></button> -->
        <!--
    <button class="btn btn-primary" ng-click="okClick()" lf-localize="OK" ng-disabled="!field.Name || addFieldForm.$invalid || !field.CanChange"></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
    -->

    <div style="text-align:left; padding-left:16px;">
        
        <button style="float:right;" class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
        <button style="float:right;" class="btn btn-primary" ng-click="okClick()" lf-localize="OK" ng-disabled="!field.Name || (loginInfo.SmartFieldsEnabled && field.AutoExtract && !field.Description) || addFieldForm.$invalid || !field.CanChange" lf-default></button>

    </div>
</asp:Content>
