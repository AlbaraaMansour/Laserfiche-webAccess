<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MergeField.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.MergeField" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>
<asp:Content ID="Content1" ContentPlaceHolderID="BodyHeaderPlaceHolder" Runat="Server">
         <ul class="dialogTab nav nav-tabs" id="fieldDetails" role="tablist">
             <li ng-class="{active: selectedTab=='General'}" id="GeneralTabLi" role="tab" aria-selected="{{selectedTab=='General'}}">
                 <a ng-click="selectedTab='General'" href="javascript:void(0)" tabindex="0"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("GENERAL")) %></a>
             </li>
             <!--
              <li ng-show="showRightsTab" ng-class="{active: selectedTab=='Rights'}" id="RightsTabLi" role="tab" aria-selected="{{selectedTab=='Rights'}}">
                 <a ng-click="selectedTab='Rights'" ng-show="showRightsTab" href="javascript:void(0)" tabindex="0"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("SECURITY")) %></a>
             </li>
                 -->
             <li ng-class="{active: selectedTab=='Info'}" id="InfoTabLi" role="tab" aria-selected="{{selectedTab=='Info'}}">
                 <a ng-click="selectedTab='Info'" href="javascript:void(0)" tabindex="0"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("TEMPLATES")) %></a>
             </li>
         </ul>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="dialog-tab-content">
        <div class="generalTab dialog-tab-pane" ng-class="{ 'active': selectedTab=='General' }" role="tabpanel">  
            <form name="MergeFieldForm" class="MergeFieldForm">
                <div class="mergeFieldRow">
                    <div class="management-command-bar">{{::getString("FIELDS_BEING_MERGED")}} {{numberOfFields}}</div>
                    <div class="management-grid" ui-grid="gridOptions" ui-grid-selection ui-grid-auto-resize  ui-grid-resize-columns role="grid">
                        <div class="gridLoadingState" ng-show="loadingFieldGrid">
                            <span class="gridLoadingStateSpinner">
                                <i class="icon-spinner icon-spin"></i>
                            </span>
                        </div>
                    </div>
                </div>
                <div>
                    <label lf-localize="NAME"></label>
                    <span class="requiredStar">*</span>
                </div>
                <div>
                    <input type="text" ng-model="mergedField.Name" maxlength="63" ng-maxlength="63" required/>
                </div>
                <div class="block management-line" ng-if="loginInfo.SmartFieldsEnabled">
                    <input type="checkbox" ng-model="mergedField.AutoExtract" id="autoExtract" ng-change="autoExtractChecked()"/>
                    <label for="autoExtract" lf-localize="AUTO_EXTRACT_FIELD_PROMPT"></label>
                    <svg class="waicon22 label-icon" wa-icon="smart-field"></svg>
                </div>
                <div>
                    <label lf-localize="DESCRIPTION"></label>
                    <div class="threeColumn" ng-hide="!loginInfo.SmartFieldsEnabled ||!mergedField.AutoExtract">
                        <span class="requiredStar">*</span>
                    </div>
                </div>
                <div>
                    <textarea type="text" ng-model="mergedField.Description" maxlength="{{fieldDescriptionMaxLength}}" ng-maxlength="fieldDescriptionMaxLength" rows="2" ng-required="loginInfo.SmartFieldsEnabled && mergedField.AutoExtract"></textarea>
                </div>
                <div>
                    <div class="threeColumn">
                        <div>
                            <label lf-localize="TYPE"></label>
                        </div>
                        <div>
                            <select ng-model="mergedField.Type" ng-change="typeChange()" ng-options="option.key as option.value for option in fieldTypeOptions"></select>
                        </div>
                    </div>
                    <div class="threeColumn" ng-show="mergedField.Type == 83 || mergedField.Type == 76">
                        <div>
                            <label lf-localize="WIDTH"></label>
                        </div>
                        <div><input type="text" ng-model="mergedField.Width" disabled="disabled" /></div>
                    </div>
                    <div class="threeColumn" ng-hide="mergedField.Type == 66" ng-style="{width: getWidthDependsOnType()}">
                        <div>
                            <label lf-localize="DEFAULT_VALUE"></label>
                        </div>
                        <div class="dropdown token-picker-wrapper">
                                <div id="defaultInput"  ng-if="mergedField.Type == 72 && constraintChange" int-field value="mergedField.DefaultValue" definition="definition" is-conflicted="false" field-read-only="false"label=""></div>
                                <div id="defaultInput"  ng-if="mergedField.Type == 72 && !constraintChange" int-field value="mergedField.DefaultValue" definition="definition" is-conflicted="false" field-read-only="false"  label=""></div>
                                <div id="defaultInput"  ng-if="mergedField.Type == 73 && constraintChange" int-field value="mergedField.DefaultValue" definition="definition" is-conflicted="false" field-read-only="false"  label=""></div>    
                                <div id="defaultInput"  ng-if="mergedField.Type == 73 && !constraintChange" int-field value="mergedField.DefaultValue" definition="definition" is-conflicted="false" field-read-only="false"  label=""></div>                  
                                <div ng-if="mergedField.Type == 83 && constraintChange" style="display:inline-block" id="defaultInput"><div string-field value="mergedField.DefaultValue" definition="definition" is-conflicted="false" field-read-only="false"  label="" always-show-counter="true" always-edit="true"></div></div>  
                                <div ng-if="mergedField.Type == 83 && !constraintChange" style="display:inline-block" id="defaultInput"><div string-field value="mergedField.DefaultValue" definition="definition" is-conflicted="false" field-read-only="false" label="" always-show-counter="true" always-edit="true"></div></div>                                              
                                <div style="display:inline-block" id="defaultInput" ng-if="mergedField.Type == 65 && mergedField.Format==21" date-time-field-metadata value="mergedField.DefaultValue" str-value="" definition="definition" field-read-only="false" ></div> 
                                <div style="display:inline-block" id="defaultInput" ng-if="mergedField.Type == 65 && mergedField.Format==20" date-time-field-metadata value="mergedField.DefaultValue" str-value="" definition="definition" field-read-only="false"></div> 
                                <div style="display:inline-block" id="defaultInput" ng-if="mergedField.Type == 65 && mergedField.Format==9999" date-time-field-metadata value="mergedField.DefaultValue" str-value="" definition="definition" field-read-only="false"></div> 
                                <div  style="display:inline-block" id="defaultInput" ng-if="mergedField.Type == 68 && mergedField.Format==11" date-time-field-metadata value="mergedField.DefaultValue" str-value="" definition="definition" field-read-only="false"></div>
                                <div style="display:inline-block" id="defaultInput" ng-if="mergedField.Type == 68 && mergedField.Format==10" date-time-field-metadata value="mergedField.DefaultValue" str-value="" definition="definition" field-read-only="false"></div>
                                <div style="display:inline-block" id="defaultInput" ng-if="mergedField.Type == 68 && mergedField.Format==9999" date-time-field-metadata value="mergedField.DefaultValue" str-value="" definition="definition" field-read-only="false"></div>
                                <div style="display:inline-block" id="defaultInput" ng-if="mergedField.Type == 84 && mergedField.Format==31" date-time-field-metadata value="mergedField.DefaultValue" str-value="" definition="definition" field-read-only="false"></div>
                                <div style="display:inline-block" id="defaultInput" ng-if="mergedField.Type == 84 && mergedField.Format==30" date-time-field-metadata value="mergedField.DefaultValue" str-value="" definition="definition" field-read-only="false"></div>
                                <div style="display:inline-block" id="defaultInput" ng-if="mergedField.Type == 84 && mergedField.Format==9999" date-time-field-metadata value="mergedField.DefaultValue" str-value="" definition="definition" field-read-only="false"></div>
                                <div id="defaultInput" ng-if="mergedField.Type == 78 && mergedField.Format==40 && constraintChange" number-field-metadata value="mergedField.DefaultValue" str-value="" definition="definition" field-read-only="false"></div>
                                <div id="defaultInput" ng-if="mergedField.Type == 78 && mergedField.Format==40 && !constraintChange" number-field-metadata value="mergedField.DefaultValue" str-value="" definition="definition" field-read-only="false"></div>
                                <div id="defaultInput" ng-if="mergedField.Type == 78 && mergedField.Format==42 && constraintChange" number-field-metadata value="mergedField.DefaultValue" str-value="" definition="definition"field-read-only="false"></div>
                                <div id="defaultInput" ng-if="mergedField.Type == 78 && mergedField.Format==42 && !constraintChange" number-field-metadata value="mergedField.DefaultValue" str-value="" definition="definition"field-read-only="false"></div>
                                <div id="defaultInput" ng-if="mergedField.Type == 78 && mergedField.Format==43 && constraintChange" number-field-metadata value="mergedField.DefaultValue" str-value="" definition="definition"field-read-only="false"></div>
                                <div id="defaultInput" ng-if="mergedField.Type == 78 && mergedField.Format==43 && !constraintChange" number-field-metadata value="mergedField.DefaultValue" str-value="" definition="definition"field-read-only="false"></div>
                                <div  id="defaultInput" ng-if="mergedField.Type == 78 && mergedField.Format==41 && constraintChange" number-field-metadata value="mergedField.DefaultValue" str-value="" definition="definition"field-read-only="false"></div>
                                <div  id="defaultInput" ng-if="mergedField.Type == 78 && mergedField.Format==41 && !constraintChange" number-field-metadata value="mergedField.DefaultValue" str-value="" definition="definition"field-read-only="false"></div>
                                <div  id="defaultInput" ng-if="mergedField.Type == 78 && mergedField.Format==9999 && constraintChange" number-field-metadata value="mergedField.DefaultValue" str-value="" definition="definition"field-read-only="false"></div>
                                <div  id="defaultInput" ng-if="mergedField.Type == 78 && mergedField.Format==9999 && !constraintChange" number-field-metadata value="mergedField.DefaultValue" str-value="" definition="definition"field-read-only="false"></div>
                                <!-- <div  id="listDefaultInput" style="display:inline-block" ng-if="mergedField.Type==76" ><input type="text" ng-model="mergedField.DefaultValue"/> </div>   -->
                                 <div ng-show ="mergedField.Type == 76">
                                    <input class="width100percent" ng-model="mergedField.DefaultValue" type="text" data-toggle="dropdown" href="javascript:void(0)" tabindex="0"/>          
                                            <ul class="dropdown-menu pull-right" role="menu" style="margin-top:-15px;">
                                                <li role="presentation" ng-repeat="item in fullDefaultValueDropdown track by $index">
                                                    <a role="menuitem" href="javascript:void(0)" tabindex="0" ng-click="setDefaultList(item.name)" ng-style="item.name ==' ' && {'height':'28px'}">
                                                        {{item.name}}
                                                    </a>
                                                </li>
                                           </ul>
                                       </div>
                            <!--
                            <div  class="btn-group multiple fieldTokenButton" style="margin-left:-3px; margin-top:-2px">      
                                     <button class="btn btn-default dropdown-toggle" role="button" data-toggle="dropdown" href="javascript:void(0)" id="listList" tabindex="0"> 
                                        <svg wa-icon="arrow-right" class="waicon22" />
                                    </button>            
                                    <ul class="dropdown-menu pull-right" role="menu" aria-labelledby="listList">
                                        <li role="presentation" ng-repeat="item in fullDefaultValueDropdown track by $index">
                                            <a role="menuitem" href="javascript:void(0)" tabindex="0" ng-click="setDefaultList(item.name)" ng-style="item.name =='' && {'height':'28px'}">
                                                {{item.name}}
                                            </a>
                                        </li>
                                    </ul>
                                </div>
                            -->
                                <div  class="btn-group fieldTokenButton">                                           
                                    <button class="btn btn-default dropdown-toggle" role="button" data-toggle="dropdown" href="javascript:void(0)" id="defaultList" tabindex="0" ng-hide ="mergedField.Type == 76"> 
                                        <svg wa-icon="arrow-right" class="waicon22"></svg>
                                    </button>           
                                    <ul class="dropdown-menu pull-right" role="menu" aria-labelledby="defaultList">
                                        <li role="presentation" ng-repeat="item in tokenMenu track by $index">
                                            <a role="menuitem" href="javascript:void(0)" tabindex="0" ng-click="setDefaultOption(item.token)">{{getString(item.key)}}
                                            </a>
                                        </li>
                                    </ul>
                                </div>
                            </div>
                    </div>
                </div>
                <div ng-if="mergedField.Type == 76" class="listItem">
                    <div class="section" role="document">
                        <!-- Textbox for inserting new items -->
                        <div style="margin-bottom: 5px;">
                            <textarea title="{{temp.getString('INSERT_TO_LIST')}}" ng-model="option.newItems" class="newItemsBox" lf-localize-placeholder="NEW_ITEMS_PLACEHOLDER"></textarea>          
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
                                    <label><span lf-localize="LIST_ITEMS_SORT_OPTIONS_PROMPT"></span></label>
                                </div>
                                <div class="table-cell sortOptionsDiv">
                                    <select ng-model="option.sortType" ng-change="updateSorting()" ng-options="item.value as item.name for item in sortOptions"></select>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="section" role="document">
                        <div class="management-line">
                            <input type="checkbox" ng-model="option.addBlank" id="addBlank"/>
                            <label for="addBlank" lf-localize="ADD_BLANK_TO_THE_LIST"></label>
                        </div>
                    </div>            
                </div>
                <div style="margin-bottom: 20px; margin-top: 5px;">
                    <div class="twoColumn">
                        <div class="block management-line">
                            <input ng-disabled="anyMultiple" type="checkbox" ng-model="mergedField.IsMultiple" id="isMultiple"/>
                            <label for="isMultiple" lf-localize="ALLOW_MULTIPLE_VALUES"></label>
                        </div>
                        <div class="block management-line">
                            <input type="checkbox" ng-model="mergedField.IsRequiredForAllTemplate" id="isRequired" ng-change="requiredCheckboxChange()"/>
                            <label for="isRequired" lf-localize="REQUIRED_FOR_ALL_TEMPLATES"></label>
                        </div>
                    </div>
                    <div class="twoColumn">
                        <div class="block management-line" ng-show="mergedField.Type != 66">
                            <input type="checkbox" ng-model="mergedField.IsIndexed" id="isIndexed"/>
                            <label for="isIndexed" lf-localize="INDEXED_PROMPT"></label>
                            <a class="btn-link" uib-tooltip="{{::getString('TOOLTIP_OPEN_HELP_DOC_IN_NEW_TAB')}}" wa-help-link="content/meta-create-modify-fields-templates.htm" target="_blank">
                                <svg wa-icon="question-mark" class="waicon18"></svg>
                            </a>
                        </div>
                        <%--<div class="block" ng-show="mergedField.Type != 66"><input type="checkbox" ng-model="mergedField.WarnIfBlankForAllTemplate" id="WarnIfBlankForAllTemplate"/><label for="WarnIfBlank" lf-localize="WARN_IF_BLANK_PROMPT"></label></div>--%>
                    </div>
                </div> 
                <div style="overflow: hidden; margin-bottom: 20px;" ng-if="mergedField.Type==65 || mergedField.Type == 68 || mergedField.Type == 78 || mergedField.Type == 84">
                    <label lf-localize="FORMAT"></label>

                    <table class="formatTable" id="numberTable" ng-if="mergedField.Type == 78">
                        <col span="1" class="FormatFixedWidth" />
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input id="numberGeneral" name="numberRadio" type="radio" ng-model="mergedField.Format" ng-value="40"/>
                                    <label for="numberGeneral" lf-localize="GENERAL"></label>
                                </div>
                            </td>
                            <td>
                                <span class="management-line" ng-if="mergedField.Format == '40'">{{sampleNumber}}</span>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input id="numberPercent" name="numberRadio" type="radio" ng-model="mergedField.Format" ng-value="42" />
                                    <label for="numberPercent" lf-localize="FORMAT_TYPE_PERCENT"></label>
                                </div>
                            </td>
                            <td>
                                <span class="management-line" ng-if="mergedField.Format == '42'">{{sampleNumber}}</span>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input id="numberScientific" name="numberRadio" type="radio" ng-model="mergedField.Format" ng-value="43" />
                                    <label for="numberScientific" lf-localize="FORMAT_TYPE_SCIENTIFIC"></label>
                                </div>
                            </td>
                            <td>
                                <span class="management-line" ng-if="mergedField.Format == '43'">{{sampleNumber}}</span>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input id="numberCurrency" name="numberRadio" type="radio" ng-model="mergedField.Format" ng-value="41" />
                                    <label for="numberCurrency" lf-localize="FORMAT_TYPE_CURRENCY"></label>
                                </div>
                            </td>
                            <td>
                                <div class="management-line">
                                    <select class="selectInFormat" ng-if="mergedField.Format == '41'" ng-model="mergedField.Currency" ng-options="option.key as option.value for option in currencyOptions" ></select>
                                    <span class="FormatSpanAfter" ng-if="mergedField.Format == '41'">{{sampleNumber}}</span>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input id="numberCustom" name="numberRadio" type="radio" ng-model="mergedField.Format" ng-value="9999"/>
                                    <label for="numberCustom" lf-localize="FORMAT_TYPE_CUSTOM"></label>
                                </div>
                            </td>
                            <td>
                                <input class="selectInFormat" ng-if="mergedField.Format == '9999'" type="text" ng-model="mergedField.FormatPattern" />
                            </td>
                        </tr>
                        <tr>
                            <td></td>
                            <td>
                                <div class="formatPattern" ng-if="mergedField.Format == '9999'">{{sampleNumber}}</div>
                            </td>
                        </tr>
                    </table>

                    <table class="formatTable" id="dateTable" ng-if="mergedField.Type == 68">
                        <col span="1" class="FormatFixedWidth" />
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input id="shortDate" name="dateRadio" type="radio" ng-model="mergedField.Format" ng-value="10" />
                                    <label for="shortDate" lf-localize="FORMAT_TYPE_SHORTDATE"></label>
                                </div>
                            </td>
                            <td>
                                <span class="management-line" ng-if="mergedField.Format == '10'">{{sampleNumber}}</span>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input  id="longDate" name="dateRadio" type="radio" ng-model="mergedField.Format" ng-value="11" />
                                    <label for="longDate" lf-localize="FORMAT_TYPE_LONGDATE"></label>
                                </div>
                            </td>
                            <td>
                                <span class="management-line" ng-if="mergedField.Format== '11'">{{sampleNumber}}</span>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input id="dateCustom" name="dateRadio" type="radio" ng-model="mergedField.Format" ng-value="9999" />
                                    <label for="dateCustom" lf-localize="FORMAT_TYPE_CUSTOM"></label>
                                </div>
                            </td>
                            <td>
                                <input class="selectInFormat" ng-if="mergedField.Format == '9999'" type="text" ng-model="mergedField.FormatPattern" ng-change="checkDateYM()" />
                            </td>
                        </tr>
                        <tr>
                            <td></td>
                            <td>
                                <div class="formatPattern" ng-if="mergedField.Format == '9999'">{{sampleNumber}}</div>
                            </td>
                        </tr>
                    </table>

                    <table class="formatTable" id="dateTimeTable" ng-if="mergedField.Type == 65">
                        <col span="1" class="FormatFixedWidth" />
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input id="shortDateTime" name="dateTimeRadio" type="radio" ng-model="mergedField.Format" ng-value="20" />
                                    <label for="shortDateTime" lf-localize="FORMAT_TYPE_SHORTDATETIME"></label>
                                </div>
                            </td>
                            <td>
                                <span class="management-line" ng-if="mergedField.Format == '20'">{{sampleNumber}}</span>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input id="longDateTime" name="dateTimeRadio" type="radio" ng-model="mergedField.Format" ng-value="21" />
                                    <label for="longDateTime" lf-localize="FORMAT_TYPE_LONGDATETIME"></label>
                                </div>
                            </td>
                            <td>
                                <span class="management-line" ng-if="mergedField.Format == '21'">{{sampleNumber}}</span>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input id="dateTimeCustom" name="dateTimeRadio" type="radio" ng-model="mergedField.Format" ng-value="9999" />
                                    <label for="dateTimeCustom" lf-localize="FORMAT_TYPE_CUSTOM"></label>
                                </div>
                            </td>
                            <td>
                                <input class="selectInFormat" ng-if="mergedField.Format == '9999'" type="text" ng-model="mergedField.FormatPattern" ng-change="checkDateTimeY()" />                                    
                            </td>
                        </tr>
                        <tr>
                            <td></td>
                            <td>
                                <div class="formatPattern" ng-if="mergedField.Format == '9999'">{{sampleNumber}}</div>
                            </td>
                        </tr>
                    </table>

                    <table class="formatTable" id="timeTable" ng-if="mergedField.Type == 84">
                        <col span="1" class="FormatFixedWidth" />
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input id="shortTime" name="timeRadio" type="radio" ng-model="mergedField.Format" ng-value="30" />
                                    <label for="shortTime" lf-localize="FORMAT_TYPE_SHORTTIME"></label>
                                </div>
                            </td>
                            <td>
                                <span class="management-line" ng-if="mergedField.Format == '30'">{{sampleNumber}}</span>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input id="longTime" name="timeRadio" type="radio" ng-model="mergedField.Format" ng-value="31" />
                                    <label for="longTime" lf-localize="FORMAT_TYPE_LONGTIME"></label>
                                </div>
                            </td>
                            <td>
                                <span class="management-line" ng-if="mergedField.Format == '31'">{{sampleNumber}}</span>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="management-line">
                                    <input id="timeCustom" name="timeRadio" type="radio" ng-model="mergedField.Format" ng-value="9999" />
                                    <label for="timeCustom" lf-localize="FORMAT_TYPE_CUSTOM"></label>
                                </div>
                            </td>
                            <td>
                                <input class="selectInFormat" ng-if="mergedField.Format == '9999'" type="text" ng-model="mergedField.FormatPattern" ng-change="checkTimeM()" />                               
                            </td>
                        </tr>    
                        <tr>
                            <td></td>
                            <td>
                                <div class="formatPattern" ng-if="mergedField.Format == '9999'">{{sampleNumber}}</div>
                            </td>
                        </tr>                      
                    </table>
                </div>
                <div ng-if="(mergedField.Type == 83 || mergedField.Type == 72 || mergedField.Type == 73 || mergedField.Type == 78) && !isConstraintEmpty()">
                    <label lf-localize="CONSTRAINT"></label>
                </div>
                <div ng-if="(mergedField.Type == 83 || mergedField.Type == 72 || mergedField.Type == 73 || mergedField.Type == 78) && !isConstraintEmpty()">
                    <select ng-model="constraintIndexed" ng-change="constraintChanged(constraintIndexed)" ng-options="option.key as option.value.constraint for option in constraintOptionsMap[mergedField.Type]"></select>
                </div>
                <div ng-if="(mergedField.Type == 83 || mergedField.Type == 72 || mergedField.Type == 73 || mergedField.Type == 78) && !isConstraintEmpty()">
                    <label lf-localize="CONSTRAINT_VIOLATION_MESSAGE"></label>
                </div>
                <div ng-if="(mergedField.Type == 83 || mergedField.Type == 72 || mergedField.Type == 73 || mergedField.Type == 78) && !isConstraintEmpty()">
                    <input type="text" ng-model="mergedField.ConstraintError" disabled="disabled" />
                </div>

                 <div>
                    <label lf-localize="CONFLICT_RESOLUTION"></label>
                    <label lf-localize="CONFLICT_RESOLUTION_EXPLANATION" class="subText grey">
                        <!--<a id="conflictAnchor" class ="anchorFloatRight" ng-href="{{conflictHelpLink}}" target="_blank">{{::getString("LEARN_MORE")}}</a>-->
                    </label>
                </div>
                <div>
                    <select ng-model="mergedField.Strategy" ng-options="option.key as option.value for option in conflictOptions"></select>
                </div>                    
            </form>
        </div>
        <div class="InfoTab dialog-tab-pane" ng-class="{ 'active': selectedTab=='Info' }" role="tabpanel">
            <div class="fillSpaceSection">
                <div class="management-command-bar" lf-localize="TEMPLATE_THAT_FIELD_BELONG_TO"></div>
                <div class="management-grid" ui-grid="templateBelongToGrid" ui-grid-auto-resize ui-grid-resize-columns role="grid">
                    <div class="gridEmptyState" ng-show="option.templateBelongTo.length == 0">
                        <div class="gridEmptyStateDiv" lf-localize="MANAGEMENT_EMPTY_STATE"></div>
                    </div>
                </div>
            </div>
        </div>        
    </div>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="!mergedField.Name || (loginInfo.SmartFieldsEnabled && mergedField.AutoExtract && !mergedField.Description)" lf-localize="OK" lf-default></button> 
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
