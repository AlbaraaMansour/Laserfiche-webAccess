<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="PDFPassword.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.PDFPassword" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ENTER_PDF_PASSWORD_PROMPT")) %>
    </div>
    <div class="section">
        <div class="table-container">
            <div class="table-row">
                <div class="table-cell" ng-hide="hideContinue">
                    <input type="radio" name="rbGroup" id="rbPassword" ng-model="hasPass" value="true" checked="checked" />
                </div>
                <div class="table-cell">
                    <label class="block" for="PdfPasswordBox"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ENTER_PASSWORD_PROMPT")) %></label>
                    <div>
                        <input id="PdfPasswordBox" ng-model="password" ng-trim="false" type="password" placeholder="Password" ng-click="hasPass='true'">
                        <span ng-show="showWarning"><i class="icon-red-exclamation"></i><label class="text-danger">{{message}}</label></span>
                    </div>
                </div>
            </div>
            <div class="table-row" ng-hide="hideContinue">
                <div class="table-cell"><input type="radio" name="rbGroup" id="rbNoPassword" ng-model="hasPass" value="false" /></div>
                <div class="table-cell"><label for="rbNoPassword"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("CONTINUE_WITHOUT_PDF_PASSWORD")) %></label></div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button ng-click="okClick()" class="btn btn-primary" ng-disabled="hasPass == 'true' && (password == null || password.length == 0)" lf-default><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("OK")) %></button>
    <button ng-click="close({ proceed: 'No' })" class="btn btn-default"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("CANCEL")) %></button>
</asp:Content>