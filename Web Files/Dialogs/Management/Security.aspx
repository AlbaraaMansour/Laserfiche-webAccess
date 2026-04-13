<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Security.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.Security" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyHeaderPlaceHolder" Runat="Server">
    <div>
        <management-navigation tabs="securityTabs" selected="metadataSubSubsection" before-selection-change="beforeTabSelectionChange" dialog-margin="true"></management-navigation>
    </div>
    <!--
     <div class="SecuritySection">
         <ul class="dialogTab nav nav-tabs" id="SecurityDialogTab" role="tablist">
             <li ng-class="{active: selectedTab=='AssignRights'}" id="AssignRightsTabLi" role="tab" aria-selected="{{selectedTab=='AssignRights'}}">
                 <a ng-click="selectedTab='AssignRights'" href="javascript:void(0)" tabindex="0"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ASSIGN_RIGHTS")) %></a>
             </li>
              <li ng-class="{active: selectedTab=='EffectiveRights'}" id="EffectiveRightsTabLi" role="tab" aria-selected="{{selectedTab=='EffectiveRights'}}">
                 <a ng-click="selectedTab='EffectiveRights'" href="javascript:void(0)" tabindex="0"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("EFFECTIVE_RIGHTS")) %></a>
             </li>
         </ul>
     </div>
    -->
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
        <div class="dialog-tab-content">
            <div class="dialog-tab-pane" ng-class="{ 'active': metadataSubSubsection == 0 }" role="tabpanel">
                <div template-security-assign-rights-section
                    general-mode="{{generalMode}}"
                    is-template = "{{isTemplate}}"
                    field-id = "{{fieldId}}"
                    template-id=''
                    reset-section="reset"
                    current-security="currentSecurity"
                    assign-rights-selected-rows="selectedRows"
                    can-change-security="canChangeSecurity"
                    style="height: 100%;">
                </div>
            </div>
            <div class="dialog-tab-pane" ng-class="{ 'active': metadataSubSubsection == 1 }" role="tabpanel">
                <div template-security-effective-rights-section general-mode="{{generalMode}}" is-template = "{{isTemplate}}" field-id = "{{fieldId}}" template-id='' assign-rights-selected-rows="selectedRows"></div>
            </div>
        </div>      
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <!--<button class="btn btn-primary" ng-disabled="!resetEnabled" ng-click="resetClick()" lf-localize="RESET"></button> -->
    <button class="btn btn-primary" ng-click="okClick(true)" lf-localize="OK"></button> 
    <button class="btn btn-primary" ng-disabled="!resetEnabled" ng-click="applyClick()" lf-localize="APPLY"></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>