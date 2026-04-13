<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewCertificate.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.ViewCertificate" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section" role="document">
        <div class="subTitle">
            <label><Lf:Localizer runat="server" Key="ISSUED_TO_PROMPT" /></label>
        </div>
        <div class="subSection">
            <div>
                <label><Lf:Localizer runat="server" Key="ORGANIZATION" /></label>
            </div>
            <div>
                <input type="text" ng-model="Certificate.Subject" style="width: 100%;" readonly/>
            </div>
        </div>

        <div class="subTitle">
            <label><Lf:Localizer runat="server" Key="ISSUED_BY_PROMPT" /></label>
        </div>
        <div class="subSection">
            <div>
                <label><Lf:Localizer runat="server" Key="ORGANIZATION" /></label>
            </div>
            <div>
                <input type="text" ng-model="Certificate.IssuedBy" style="width: 100%;" readonly/>
            </div>
        </div>

        <div class="subTitle">
            <label><Lf:Localizer runat="server" Key="VALIDITY" /></label>
        </div>
        <div class="subSection">
            <div>
                <label><Lf:Localizer runat="server" Key="MANAGEMENT_VALID_FROM" /></label>
            </div>
            <div>
                <input type="text" ng-model="Certificate.ValidFrom.LocaleFormatedTicks" style="width: 100%;" readonly/>
            </div>

            <div>
                <label><Lf:Localizer runat="server" Key="MANAGEMENT_VALID_TO" /></label>
            </div>
            <div>
                <input type="text" ng-model="Certificate.ValidTo.LocaleFormatedTicks" style="width: 100%;" readonly/>
            </div>

            <div>
                <label><Lf:Localizer runat="server" Key="MANAGEMENT_ALGORITHM" /></label>
            </div>
            <div>
                <input type="text" ng-model="Certificate.SignatureAlgorithm" style="width: 100%;" readonly/>
            </div>

            <div>
                <label><Lf:Localizer runat="server" Key="MANAGEMENT_KEY_SIZE" /></label>
            </div>
            <div>
                <input type="text" ng-model="Certificate.KeySize" style="width: 100%;" readonly/>
            </div>

            <div>
                <label><Lf:Localizer runat="server" Key="MANAGEMENT_THUMBPRINT" /></label>
            </div>
            <div>
                <input type="text" ng-model="Certificate.Thumbprint" style="width: 100%;" readonly/>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
