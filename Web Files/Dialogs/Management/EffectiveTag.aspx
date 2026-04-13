<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="EffectiveTag.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.EffectiveTag" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content3" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <label><Lf:Localizer runat="server" Key="MANAGEMENT_EFFECTIVE_TAGS" /></label>
    <div id="effectiveTagList" >
        <div class="effective-tag" ng-repeat="tag in EffectiveTags" ng-click="selectTag(tag)" ng-class="{ 'selected': selectedTag.ID == tag.ID }">
            <span class="effective-tag-icon"><svg class="waicon18" wa-icon="tag-security" /></span>
            <span>{{tag.Name}}</span>
        </div>
         <div class="no-tag-prompt" ng-show="EffectiveTags.length == 0">
            <span><Lf:Localizer runat="server" Key="NO_TAGS_ASSIGNED" /></span>
        </div>
    </div>

    <label><Lf:Localizer runat="server" Key="MANAGEMENT_TAG_TRUSTEE_PROMPT" /></label>
    <div id="effectiveTagTrusteeList">
        <div class="granted-trustee" ng-repeat="trustee in selectedTag.Trustees">
            <span class="granted-trustee-icon"><svg class="waicon24" wa-dynamic-icon="getIconClass(trustee)" /></span>
            <span>{{trustee.Name}}</span>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
    <button class="btn btn-primary" ng-click="okClick()" lf-localize="OK" lf-default></button>
</asp:Content>

