<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="SaveSearch10.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.SaveSearch10" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="StylePlaceHolder" runat="server">
    <style>
    </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <div class="section">
       <div ng-show="showError">
            <span><i class="icon-red-exclamation"></i><label class="text-danger">{{error}}</label></span>
       </div>
        <div class="table-container">
            <div class="table-row">
                <div class="table-cell">
                    <input type="radio" id="NewSearch" ng-model="model.overwrite" ng-value="false" />
                </div>
                <div class="table-cell">
                    <label class="block" for="NewSearch"><Lf:Localizer runat="server" Key="SAVE_AS_A_NEW_SEARCH" /></label>
                    <input class="block" type="text" ng-model="model.newSearchName" ng-disabled="model.overwrite" style="margin-bottom: 5px" />

                    <div class="table-container objectOwnerPicker" ng-show="!model.overwrite && loginInfo.ManageRepoConfig" >
                        <div class="table-row">
                            <div class="table-cell">
                                <input type="radio" id="currentUserType" ng-model="model.searchOwnerType" ng-value="ObjectOwnerType.CURRENT_USER"/>
                            </div>
                            <div class="table-cell">
                                <label class="block" for="currentUserType"><Lf:Localizer runat="server" Key="APPLY_TO_MYSELF" /></label>
                            </div>
                        </div>
                        <div class="table-row">
                            <div class="table-cell">
                                <input type="radio" id="groupType" ng-model="model.searchOwnerType" ng-value="ObjectOwnerType.GROUP"/>
                            </div>
                            <div class="table-cell">
                                <label class="block" for="groupType"><Lf:Localizer runat="server" Key="APPLY_TO_GROUP" /></label>
                                <span trustee-picker style="width: 313px; margin-bottom: 5px;" is-disabled="model.searchOwnerType != ObjectOwnerType.GROUP"
                                      allow-multiple="true" allow-groups="true" allow-user="false" allow-lfds-user="false" allow-domain-user="false" show-arrow="false" ng-model="model.searchOwnerGroup" domain="{{curDomain}}"></span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="table-row">
                <div class="table-cell">
                    <input type="radio" id="OverwriteSearch" ng-disabled="savedSearches.length == 0"
                        ng-model="model.overwrite" ng-value="true" />
                </div>
                <div class="table-cell">
                    <label class="block" for="OverwriteSearch"><Lf:Localizer runat="server" Key="REPLACE_AS_EXISTING_SEARCH" /></label>
                    <select class="block" ng-model="model.existingSearch" ng-options="savedSearch as savedSearch.DisplayName for savedSearch in savedSearches" ng-disabled="!model.overwrite"></select>
                </div>
            </div>
        </div>

        
    </div>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <Lf:LocalizedButton runat="server" ng-click="save()" class="btn btn-primary" LabelKey="SAVE" lf-default ng-disabled="!hasName(model) || !hasTarget(model)" />
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>
