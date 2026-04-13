<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="ExportBriefcaseDialog.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Export.ExportBriefcaseDialog" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="StylePlaceHolder" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" runat="server">

    <form name="exportBriefcaseForm">
        <div class="section">
            <div class="table-container">
                 <div class="table-row"> 
                     <div class="table-cell briefcaseOptionCol1">
                         <label for="briefcaseBox"><Lf:Localizer runat="server" Key="BRIEFCASE_NAME" /></label>
                     </div>
                     <div class="table-cell briefcaseOptionCol2">
                         <input type="text" ng-model="briefcaseName" id="briefcaseBox"/>
                     </div>
                 </div>
               
                 <div class="table-row"> 
                     <div class="table-cell briefcaseOptionCol1">
                         <label id="IncludeSubfoldersLabel"><Lf:Localizer runat="server" Key="INCLUDE_SUBFOLDER" /></label>
                     </div>
                     <div class="table-cell briefcaseOptionCol2">
                         <div>
                            <input type="checkbox" data-size="small" ng-model="includeSubfolders" id="includeSubfoldersSwitch" aria-labelledby="IncludeSubfoldersLabel" bootstrap-switch/>
                            <span role="alert" aria-relevant="all" class="hiddenDescription" aria-live="assertive" aria-atomic="true">{{includeSubfolders ? getString("ON") : getString("OFF")}}</span>
                         </div>
                     </div>
                 </div>
            </div>
               
            <div>
                <input type="checkbox" ng-model="encryptBriefcase" aria-labelledby="EncryptLabel">
                <Lf:Localizer ID="EncryptLabel" runat="server" Key="ENCRYPT" />
            </div>
            <div class="table-container" ng-show="encryptBriefcase">
                 <div class="table-row"> 
                     <div class="table-cell briefcaseOptionCol1">
                         <label for="exportBriefPasswordBox"><Lf:Localizer runat="server" Key="PASSWORD" /></label>
                     </div>
                     <div class="table-cell briefcaseOptionCol2">
                         <input type="password" id="exportBriefPasswordBox" ng-trim="false" ng-model="password1" ng-disabled="!encryptBriefcase" autocomplete="off">
                     </div>
                 </div>
               
                 <div class="table-row" ng-show="encryptBriefcase"> 
                     <div class="table-cell briefcaseOptionCol1">
                         <label for="exportBriefPasswordBox2"><Lf:Localizer runat="server" Key="VERIFY" /></label>
                     </div>
                     <div class="table-cell briefcaseOptionCol2">
                         <input type="password" id="exportBriefPasswordBox2" ng-trim="false" ng-model="password2" ng-disabled="!encryptBriefcase" autocomplete="off">
                     </div>
                 </div>
            </div>      
            <div ng-hide="loginInfo.CloudMode">
                <input type="checkbox" ng-model="signBriefcase" aria-labelledby="SignLabel">
                <Lf:Localizer ID="SignLabel" runat="server" Key="SIGN_BRIEFCASE" />
            </div>

            <div class="section" ng-hide="true">
                <button class="btn btn-link" ng-click="BriefcaseExportSettings();"><Lf:Localizer ID="Localizer1" runat="server" Key="MORE_EXPORT_PROMPT" /></button>
            </div>
        </div>
    </form>
    
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" runat="server">    
    <Lf:LocalizedButton runat="server" ng-click="ok()" class="btn btn-primary" LabelKey="DOWNLOAD" lf-default />
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CANCEL" />
</asp:Content>
