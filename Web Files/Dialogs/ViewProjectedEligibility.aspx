<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="ViewProjectedEligibility.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ViewProjectedEligibility" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content3" ContentPlaceHolderID="BodyHeaderPlaceHolder" Runat="Server" >
    <ul class="dialogTab nav nav-tabs" id="accessRightsTab" role="tablist" ng-show="hasEvent()">
        <li class="active" role="tab"><a data-toggle="tab" id="eventTab" ng-click="setSelected('event')" role="tab" ><span lf-localize="EVENT"></span></a></li>
        <li role="tab"><a data-toggle="tab" id="cutoffTab" role="tab" ng-click="setSelected('cutoff')" ><span lf-localize="CUTOFF"></span></a></li>
    </ul>
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <div class="section">
        <div class="tab-content">
            <div class="tab-pane" ng-class="{ active: getSelected()=='event' }">
                <div class="tableTitle" lf-localize="EVENTS"></div>
                <table>
                    <tr ng-repeat="event in events" class="datePicker">
                        <td>
                            <div title="{{event.Name}}" class="event">{{event.Name}}</div>
                        </td>
                        <td>
                            <input class="input" id="filingDatePicker" type="text" datetime-picker ng-model="eventDates[$index]" on-blur-validator />
                        </td>
                    </tr>
                </table>

                <div class="tableTitle" lf-localize="PROJECTED_DATE"></div>
                <div class="container">
                    <span class="date">{{cutoffDateForEvent}}</span>
                    <span class="event" lf-localize="CUTOFF_ELIGIBILITY_DATE" lf-localize-title="CUTOFF_ELIGIBILITY_DATE"></span>
                </div>
                <div class="container" ng-repeat="transfer in transferForEvent">
                    <span class="date">{{transfer.date}}</span>
                    <span class="event" title="{{transfer.location}}"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("TRANSFER_TO")) %> "{{transfer.location}}"</span>
                </div>
                <div class="container">
                    <span class="date">{{dispositionDateForEvent}}</span>
                    <span class="event" ng-model="dispositionDescription">{{dispositionDescription}}</span>
                </div>
            </div>

            <div class="tab-pane" ng-class="{ active: getSelected()=='cutoff' }">
                <table>
                    <tr class="datePicker">
                        <td>
                            <div class='event' lf-localize="CUTOFF_DATE"></div>
                        </td>
                        <td>
                            <input class="input"  id="Text7" type="text" datetime-picker ng-model="cutoffDateForCutoff" on-blur-validator/>
                        </td>
                    </tr>
                </table>
                <div class="tableTitle" lf-localize="PROJECTED_DATE"></div>
                <div class="container" ng-repeat="transfer in transferForCutoff">
                    <span class="date">{{transfer.date}}</span>
                    <span class="event" title="{{transfer.location}}"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("TRANSFER_TO")) %> "{{transfer.location}}"</span>
                </div>
                <div class="container">
                    <span class="date">{{dispositionDateForCutoff}}</span>
                    <span class="event" ng-model="dispositionDescription">{{dispositionDescription}}</span>
                </div>
            </div>
        </div>
    </div>    
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <button ng-click="close();" class="btn btn-primary" style="margin-right: 5px" lf-default lf-localize="CLOSE"></button>
</asp:Content>


