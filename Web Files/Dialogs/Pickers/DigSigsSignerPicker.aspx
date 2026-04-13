<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="DigSigsSignerPicker.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Pickers.DigSigsSignerPicker" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="StylePlaceHolder" runat="server">
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyHeaderPlaceHolder" runat="server">
    <div ng-show="model.signers.length > 0" style="display:inline-block;" class="pickerFilter">
        <input type="text" ng-model="model.signerFilter.signername" class="searchBox" lf-localize-placeholder="SEARCH_SIGNERS" />
        <div class="icon-search"></div> 
        <div class="icon-clear" ng-click="model.signerFilter.signername=''" ng-show="model.signerFilter.signername && model.signerFilter.signername.length > 0"></div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" runat="server">

    <div ng-show="model.signers.length <= 0">
        <div class="font-color-empty empty">
            <Lf:Localizer runat="server" Key="NO_SIGNERS_AVAILABLE" />
        </div>
    </div>

    <div ng-show="model.signers.length > 0" style="width:100%;">
        <div class="optionsDiv" tabindex="0">
            <div ng-show="model.signers.length > 0 && (model.signers | filter:model.signerFilter.signername).length == 0" class="emptyPicker font-color-secondary" lf-localize="NO_SIGNER_AVAILABLE_WITH_FILTER">
            </div>
            <table ng-hide="model.signers.length > 0 && (model.signers | filter:model.signerFilter.signername).length == 0" class="PickerOptionsTable">
                <tr ng-repeat="signer in model.signers | filter:model.signerFilter">
                    <td>
                        <input type="checkbox" ng-model="signer.selected" id="ext_{{$index}}" class="pickerItemCheckBox" />
                        <label for="ext_{{$index}}" class="pickerItemName" title="signer.signername">{{signer.signername}}</label>
                    </td>
                </tr>
            </table>
        </div>
    </div>


</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <Lf:LocalizedButton runat="server" ng-click="ok()" class="btn btn-primary" LabelKey="OK" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>
