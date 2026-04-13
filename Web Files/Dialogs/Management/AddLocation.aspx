<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddLocation.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.AddLocation" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="addLocationForm">
        <label ng-show="false" lf-localize="REQUIRED" id="required"></label>
        <div class="section" role="document">
            <div>
                <label id="name"><Lf:Localizer runat="server" Key="NAME" /></label>
                <span class="requiredStar">*</span>
            </div>
            <div>
                <input aria-labelledby="name required" type="text" ng-model="Location.Name" style="width: 100%;" required on-blur-validator override-default="false" />
            </div>

            <div>
                <label for="description"><Lf:Localizer runat="server" Key="DESCRIPTION" /></label>
            </div>
            <div>
                <input id="description" type="text" ng-model="Location.Description" style="width: 100%;"/>
            </div>

            <div>
                <label for="fax"><Lf:Localizer runat="server" Key="FAX" /></label>
            </div>
            <div>
                <input id="fax" type="text" ng-model="Location.Fax" style="width: 100%;"/>
            </div>

            <div>
                <label for="address" lf-localize="ADDRESS"></label>
            </div>
            <div>
                <textarea id="address" style="resize:none; width: 100%; height: 5em" ng-model="Location.Address" maxlength="1000" ng-maxlength="1000"></textarea>
            </div>

            <div class="subTitle">
                <label id="contact1"><Lf:Localizer runat="server" Key="CONTACT1" /></label>
            </div>
            <div class="subSection">
                <div>
                    <label id="contact1Name"><Lf:Localizer runat="server" Key="NAME" /></label>
                </div>
                <div>
                    <input aria-labelledby="contact1 contact1Name" type="text" ng-model="Location.Contact1" style="width: 100%;"/>
                </div>

                <div>
                    <label id="contact1Phone"><Lf:Localizer runat="server" Key="PHONE" /></label>
                </div>
                <div>
                    <input aria-labelledby="contact1 contact1Phone" type="text" ng-model="Location.Phone1" style="width: 100%;"/>
                </div>

                <div>
                    <label id="contact1Email"><Lf:Localizer runat="server" Key="EMAIL_PROMPT" /></label>
                </div>
                <div>
                    <input aria-labelledby="contact1 contact1Email" type="text" ng-model="Location.Email1" style="width: 100%;"/>
                </div>
            </div>

            <div class="subTitle">
                <label id="contact2"><Lf:Localizer runat="server" Key="CONTACT2" /></label>
            </div>
            <div class="subSection">
                <div>
                    <label id="contact2Name"><Lf:Localizer runat="server" Key="NAME" /></label>
                </div>
                <div>
                    <input aria-labelledby="contact2 contact2Name" type="text" ng-model="Location.Contact2" style="width: 100%;"/>
                </div>

                <div>
                    <label id="contact2Phone"><Lf:Localizer runat="server" Key="PHONE" /></label>
                </div>
                <div>
                    <input aria-labelledby="contact2 contact2Phone" type="text" ng-model="Location.Phone2" style="width: 100%;"/>
                </div>

                <div>
                    <label id="contact2Email"><Lf:Localizer runat="server" Key="EMAIL_PROMPT" /></label>
                </div>
                <div>
                    <input aria-labelledby="contact2 contact2Email" type="text" ng-model="Location.Email2" style="width: 100%;"/>
                </div>
            </div>
        </div>
    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="addLocationForm.$invalid || !loginInfo.ManageRM" lf-localize="OK" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
