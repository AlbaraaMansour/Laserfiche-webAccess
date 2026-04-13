<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="Transfer.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Transfer" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">

    <div class="section">
        <div>{{description}}</div>
        <div role="grid" class="table-container" aria-readonly="true">
            <div role="rowgroup">
                <div role="row" class="table-row" ng-if="locationName">
                    <div role="rowheader" class="table-cell"><Lf:Localizer runat="server" Key="CURRENT_LOCATION" /></div>
                    <div role="gridcell" class="table-cell">{{locationName}}</div>
                </div>
                <div role="row" class="table-row" ng-if="instruction">
                    <div role="rowheader" class="table-cell"><Lf:Localizer runat="server" Key="TRANSFER_INSTRUCTION" /></div>
                    <div role="gridcell" class="table-cell">{{instruction}}</div>
                </div>
                <div role="row" class="table-row">
                    <label for="transferLocation" role="rowheader" class="table-cell"><Lf:Localizer runat="server" Key="TRANSFER_LOCATION" /></label>
                    <div role="gridcell" class="table-cell">
                        <select ng-options="getTransferLabel(t) for t in transferLocations" ng-model="transferLocation" ng-disabled="transferLocations.length == 0" style="width: initial; max-width: 220px;"></select>
                        <div>{{getTransferInstruction(transferLocation)}}</div>
                        <div>{{getTransferDuration(transferLocation)}}</div>
                    </div>
                </div>                
            </div>
        </div>
    </div>

</asp:Content>    

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="exportClick()" ng-disabled="transferLocations.length == 0 || !transferLocation" class="btn btn-link pull-left" LabelKey="DOWNLOAD" />
    <Lf:LocalizedButton runat="server" ng-click="confirmClick()" ng-disabled="transferLocations.length == 0 || !transferLocation || confirming" class="btn btn-primary" LabelKey="CONFIRM" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="cancelClick()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>