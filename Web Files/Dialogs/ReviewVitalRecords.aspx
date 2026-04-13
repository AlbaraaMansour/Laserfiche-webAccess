<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="false" CodeBehind="ReviewVitalRecords.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ReviewVitalRecords" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <div class="section">
        <div class="container">
            <div class="event" title="{{reviewType}}">{{reviewType}}</div>
            <div class="description" title="{{reviewDescription}}">{{reviewDescription}}</div>
        </div>
        <div class="container">
            <div class="event" lf-localize-title="REVIEWED" lf-localize="REVIEWED"></div>
            <div class="date">
                <input class="input" id="filingDatePicker" type="text" datetime-picker ng-model="reviewedDate" on-blur-validator />
            </div>
        </div>
        <div class="container">
            <div class="event" lf-localize="NEXT_REVIEW_DATE" lf-localize-title="NEXT_REVIEW_DATE"></div>
            <div class="description">{{nextReviewDate}}</div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <button ng-click="start();" class="btn btn-primary" style="margin-right: 5px" lf-default lf-localize="REVIEWED"></button>
    <button ng-click="close();" class="btn btn-default" lf-localize="CANCEL"></button>
</asp:Content>
