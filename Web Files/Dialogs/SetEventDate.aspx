<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="false" CodeBehind="SetEventDate.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.SetEventDate" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <div class="section">
        <div lf-localize="{{descriptionKey}}"></div>
        <form name="eventDatesForm">
            <div class="container" ng-repeat="event in events">
                <div class="event">{{event.Name}}</div>
                <div class="date">
                    <input id="Text1" class="input" type="text" datetime-picker ng-model="event.Date" upper-bound="upperBound" conflict-validator="event.Conflicted" on-blur-validator />
                </div>
            </div>
        </form>
    </div>    
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <button ng-click="start();" class="btn btn-primary" lf-default lf-localize="OK" ng-disabled="eventDatesForm.$invalid"></button>
    <button ng-click="close();" class="btn btn-default" lf-localize="CANCEL"></button>
</asp:Content>

