<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="LoginDialog.aspx.cs" Inherits="Laserfiche.WebAccess.LoginDialog" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="loginFrame" id="LoginDialogController" runat="server" ng-class="{ changePassword: expired || willExpired }">
        <div class="loginPane">
            <div class="loginHeader" ng-show="expired || willExpired"><Lf:Localizer runat="server" Key="CHANGE_PASSWORD" /></div>
            <div ng-show="message" class="alert alert-info">{{message}}</div>
            <div ng-show="errorMessage" class="alert alert-danger">{{errorMessage}}</div>
            <div ng-show="!expired && !willExpired">
                <form method="post" target="remember" autocomplete="on" ng-submit="loginClick()">
                <div>
                    <span class="labelText"><Lf:Localizer runat="server" Key="USERNAME" />:</span> <input id="UserNameBox" type=text ng-model="username" ng-disabled="loginOption != 'lfAuth' || processing">
                </div>
                <div>
                    <span class="labelText"><Lf:Localizer runat="server" Key="PASSWORD" />:</span> <input id="PasswordBox" type="password" ng-trim="false" ng-model="password"  ng-disabled="loginOption != 'lfAuth' || processing">
                </div>

                <div ng-show="allowWindows || repositoryInfo.autoLoginProfile">
                    <div>
                        <Lf:Localizer runat="server" Key="OPTIONS" />
                    </div>

                    <div ng-show="allowWindows || repositoryInfo.autoLoginProfile" id="loginOptionPane">
                        <div ng-show="allowWindows">
                            <label><input type="checkbox" ng-model="loginOption" ng-true-value="'winAuth'" ng-false-value="'lfAuth'" ng-disabled="loggingIn" /> <Lf:Localizer runat="server" Key="WINDOWS_AUTH_SC" /></label>
                        </div>
                        <div ng-show="repositoryInfo.autoLoginProfile">
                            <label><input type="checkbox" ng-model="loginOption" ng-true-value="'auto'" ng-false-value="'lfAuth'" ng-disabled="loggingIn" /> <Lf:Localizer runat="server" Key="AUTO_LOGIN" /></label>
                        </div>
                    </div>
                </div>

                <div class="buttonPane">
                    <label uib-tooltip="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("STAY_SIGNED_IN_WARNING")%>" uib-tooltip-placement="right" uib-tooltip-popup-delay="1000" ng-show="allowCookieAuthentication">
                        <input type="checkbox" class="cookieAuthentication" ng-model="model.staySignedIn" ng-disabled="processing" style="margin-right: 5px !important" /> <%= Laserfiche.WebAccess.Resources.StringTable.GetString("REMEMBER_ME")%>
                    </label>
                </div>
                <div ng-show="allowLFDSAuthentication" class="lfdsLinkPane">
                    <div class="divider" style="border-top: 1px solid #bbb; position: relative;">
                        <div style="position: absolute; width: 100%; top: -10px;">
                            <span class="background-primary" style="padding: 0 20px;"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("OR_UPPERCASE") %></span>
                        </div>
                    </div>
                    <div>
                        <a href="javascript:void(0)" class="btn btn-link" tabindex="0" ng-click="loginWithLFDS()"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("LFDS_LOGIN")%></a>
                    </div>
                </div>
                </form>
                <iframe style="display: none;" src="about:blank" name="remember"></iframe>
            </div>
            <div ng-show="expired || willExpired">                    
                <div>
                    <label><Lf:Localizer runat="server" Key="OLD_PASSWORD" /></label><br />
                    <input type="password" ng-trim="false" ng-model="oldPassword" />
                </div>
                <div>
                    <label><Lf:Localizer runat="server" Key="NEW_PASSWORD" /></label><br />
                    <input type="password" ng-trim="false" ng-model="newPassword" />
                </div>
                <div>
                    <label><Lf:Localizer runat="server" Key="RETYPE_NEW_PASSWORD" /></label><br />
                    <input type="password" ng-trim="false" ng-model="confirmNewPassword" />
                </div>
                <div style="padding-top: 20px;">
                    <button class="btn btn-primary" ng-click="changePasswordClick()" ng-show="expired || willExpired" ng-disabled="!enableChangePasswordButton() || processing"> <Lf:Localizer runat="server" Key="CHANGE_PASSWORD" /></button>
                    <span class="changePasswordSeparator" ng-show="willExpired"><Lf:Localizer runat="server" Key="OR_LOWERCASE" /></span>
                    <button class="btn btn-link" ng-click="changeLaterClick()" ng-show="willExpired" ng-disabled="processing"> <Lf:Localizer runat="server" Key="CHANGE_LATER" /></button>
                </div>
            </div>
        </div>
    </div>

    <script type="text/javascript">

        var app = angular.module('app', ['loginApp', 'ui.bootstrap']);

        angular.module('localization', [])
        .service('localizationService', function () {
            return {
                GetString: function (key) {
                    return waWindow.GetString(key);
                }
            };
        });

    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <div class="pull-left loginPane-confirm">
        <Lf:LocalizedButton id="LoginButton" runat="server" ng-click="loginClick();" class="btn btn-primary" LabelKey="LOGIN" ng-disabled="invalid()" lf-default />
        <i class="icon-spinner-small icon-spin" ng-show="processing"></i>
    </div>
</asp:Content>