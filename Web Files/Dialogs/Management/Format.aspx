<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Format.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.Format" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="FormatForm" class="FormatForm">      
        <table width="100%" ng-if="isNumberFormat()">
            <col span="1" class="FormatFixedWidth" />
            <tr>
                <td>
                    <input id="numberGeneral" name="numberRadio" type="radio" ng-model="options.format" value="40" />
                    <label for="numberGeneral" lf-localize="GENERAL"></label>
                </td>
                <td>
                    <span ng-if="options.format == '40'">{{sampleNumber}}</span>
                </td>
            </tr>
            <tr>
                <td>
                    <input id="numberPercent" name="numberRadio" type="radio" ng-model="options.format" value="42" />
                    <label for="numberPercent" lf-localize="FORMAT_TYPE_PERCENT"></label>
                </td>
                <td>
                    <span ng-if="options.format == '42'">{{sampleNumber}}</span>
                </td>
            </tr>
            <tr>
                <td>
                    <input id="numberScientific" name="numberRadio" type="radio" ng-model="options.format" value="43" />
                    <label for="numberScientific" lf-localize="FORMAT_TYPE_SCIENTIFIC"></label>
                </td>
                <td>
                    <span ng-if="options.format == '43'">{{sampleNumber}}</span>
                </td>
            </tr>
            <tr>
                <td>
                    <input id="numberCurrency" name="numberRadio" type="radio" ng-model="options.format" value="41" />
                    <label for="numberCurrency" lf-localize="FORMAT_TYPE_CURRENCY"></label>
                </td>
                <td>
                    <select ng-if="options.format == '41'" ng-model="options.currency" ng-options="option.key as option.value for option in currencyOptions"></select>
                    <span class="FormatSpanAfter" ng-if="options.format == '41'">{{sampleNumber}}</span>
                </td>
            </tr>
             <tr>
                <td>
                    <input id="numberCustom" name="numberRadio" type="radio" ng-model="options.format" value="9999" />
                    <label for="numberCustom" lf-localize="FORMAT_TYPE_CUSTOM"></label>
                </td>
                <td>
                    <input ng-if="options.format == '9999'" type="text" ng-model="options.formatPattern" />
                    <span class="FormatSpanAfter" ng-if="options.format == '9999'">{{sampleNumber}}</span>
                </td>
            </tr>
        </table>  
        <table width="100%" ng-if="isDateFormat()">
            <col span="1" class="FormatFixedWidth" />
            <tr>
                <td>
                    <input id="longDate" name="dateRadio" type="radio" ng-model="options.format" value="11" />
                    <label for="longDate" lf-localize="FORMAT_TYPE_LONGDATE"></label>
                </td>
                <td>
                    <span ng-if="options.format == '11'">{{sampleNumber}}</span>
                </td>
            </tr>
            <tr>
                <td>
                    <input id="shortDate" name="dateRadio" type="radio" ng-model="options.format" value="10" />
                    <label for="shortDate" lf-localize="FORMAT_TYPE_SHORTDATE"></label>
                </td>
                <td>
                    <span ng-if="options.format == '10'">{{sampleNumber}}</span>
                </td>
            </tr>           
             <tr>
                <td>
                    <input id="dateCustom" name="dateRadio" type="radio" ng-model="options.format" value="9999" />
                    <label for="dateCustom" lf-localize="FORMAT_TYPE_CUSTOM"></label>
                </td>
                <td>
                    <input ng-if="options.format == '9999'" type="text" ng-model="options.formatPattern" ng-change="checkDateYM()"/>
                    <span class="FormatSpanAfter" ng-if="options.format == '9999'">{{sampleNumber}}</span>
                </td>
            </tr>
        </table> 
        <table width="100%" ng-if="isDateTimeFormat()">
            <col span="1" class="FormatFixedWidth" />
            <tr>
                <td>
                    <input id="longDateTime" name="dateTimeRadio" type="radio" ng-model="options.format" value="21" />
                    <label for="longDateTime" lf-localize="FORMAT_TYPE_LONGDATETIME"></label>
                </td>
                <td>
                    <span ng-if="options.format == '21'">{{sampleNumber}}</span>
                </td>
            </tr>
            <tr>
                <td>
                    <input id="shortDateTime" name="dateTimeRadio" type="radio" ng-model="options.format" value="20" />
                    <label for="shortDateTime" lf-localize="FORMAT_TYPE_SHORTDATETIME"></label>
                </td>
                <td>
                    <span ng-if="options.format == '20'">{{sampleNumber}}</span>
                </td>
            </tr>           
             <tr>
                <td>
                    <input id="dateTimeCustom" name="dateTimeRadio" type="radio" ng-model="options.format" value="9999" />
                    <label for="dateTimeCustom" lf-localize="FORMAT_TYPE_CUSTOM"></label>
                </td>
                <td>
                    <input ng-if="options.format == '9999'" type="text" ng-model="options.formatPattern" ng-change="checkDateTimeY()"/>
                    <span class="FormatSpanAfter" ng-if="options.format == '9999'">{{sampleNumber}}</span>
                </td>
            </tr>
        </table>   
        <table width="100%" ng-if="isTimeFormat()">
            <col span="1" class="FormatFixedWidth" />
            <tr>
                <td>
                    <input id="longTime" name="timeRadio" type="radio" ng-model="options.format" value="31" />
                    <label for="longTime" lf-localize="FORMAT_TYPE_LONGTIME"></label>
                </td>
                <td>
                    <span ng-if="options.format == '31'">{{sampleNumber}}</span>
                </td>
            </tr>
            <tr>
                <td>
                    <input id="shortTime" name="timeRadio" type="radio" ng-model="options.format" value="30" />
                    <label for="shortTime" lf-localize="FORMAT_TYPE_SHORTTIME"></label>
                </td>
                <td>
                    <span ng-if="options.format == '30'">{{sampleNumber}}</span>
                </td>
            </tr>           
             <tr>
                <td>
                    <input id="timeCustom" name="timeRadio" type="radio" ng-model="options.format" value="9999" />
                    <label for="timeCustom" lf-localize="FORMAT_TYPE_CUSTOM"></label>
                </td>
                <td>
                    <input ng-if="options.format == '9999'" type="text" ng-model="options.formatPattern" ng-change="checkTimeM()"/>
                    <span class="FormatSpanAfter" ng-if="options.format == '9999'">{{sampleNumber}}</span>
                </td>
            </tr>
        </table>                                                      
    </form>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <div style="text-align:left">
        <a ng-show="isDateFormat() || isTimeFormat() || isDateTimeFormat()" ng-href="{{helpLink}}" target="_blank">{{::getString("HELP")}}</a>
        <button style="float:right;" class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
        <button style="float:right;" class="btn btn-primary" ng-click="okClick()" lf-localize="OK" lf-default></button> 
    </div>
</asp:Content>