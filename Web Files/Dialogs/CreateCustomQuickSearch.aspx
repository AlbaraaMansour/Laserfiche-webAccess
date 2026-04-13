<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="CreateCustomQuickSearch.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.CreateCustomQuickSearch" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section" role="document">
        <div>
            <label class="block sectionTitle" lf-localize="NAME" id="NameLabel"></label>
            <input type="text" ng-model="model.searchName" aria-labelledby="NameLabel" />
        </div>
        <div style="margin-top: 20px;">
            <label class="block sectionTitle" lf-localize="SEARCH_QUERY" id="SearchQueryLabel"></label>
            <div class="searchQueryDescription description" id="QuickSearchDescription" ng-bind-html="customSearchDescription"></div>
            <textarea class="searchQueryInput" ng-model="model.searchQuery" aria-labelledby="SearchQueryLabel" aria-describedby="QuickSearchDescription"></textarea>
        </div>

        <div ng-show="::loginInfo.ManageRepoConfig && !model.isEveryone" style="margin-top: 20px;" >
            <label class="block sectionTitle" id="ApplyToLabel"><Lf:Localizer runat="server" Key="APPLY_TO" /></label>
            <div class="table-container objectOwnerPicker" style="margin-top: 8px; width: 100%">
                <div class="table-row">
                    <div class="table-cell">
                        <input type="radio" id="currentUserType" ng-model="model.searchOwnerType" ng-value="ObjectOwnerType.CURRENT_USER"/>
                    </div>
                    <div class="table-cell">
                        <label class="block" for="currentUserType"><Lf:Localizer runat="server" Key="APPLY_TO_MYSELF" /></label>
                    </div>
                </div>
                <div class="table-row">
                    <div class="table-cell" style="width: 10px">
                        <input type="radio" id="groupType" ng-model="model.searchOwnerType" ng-value="ObjectOwnerType.GROUP"/>
                    </div>
                    <div class="table-cell">
                        <label class="block" for="groupType"><Lf:Localizer runat="server" Key="APPLY_TO_GROUP" /></label>
                        <span trustee-picker style="width: 100%; margin-bottom: 5px;" is-disabled="model.searchOwnerType == ObjectOwnerType.CURRENT_USER"
                              allow-multiple="true" allow-groups="true" allow-user="false" allow-lfds-user="false" allow-domain-user="false" show-arrow="false" skip-everyone-group="false" ng-model="model.searchOwnerGroup" domain="{{curDomain}}"></span>
                    </div>
                </div>
            </div>
        </div>
    </div>    
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <Lf:LocalizedButton runat="server" ng-click="save()" class="btn btn-primary" LabelKey="SAVE" lf-default ng-disabled="!enableSave()" />
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>