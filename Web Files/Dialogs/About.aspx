<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="About.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.About" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section">
        <div class="caption" style="font-weight: bold;"><%= Copyright %></div>
        <div class="caption"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("COPYRIGHT_FULL_TEXT")) %></div>
        <div class="pane-border-top divider"></div>
        <div class="table-container" role="grid">
            <div role="rowgroup">
                <div class="table-row" role="row">
                    <div class="table-cell" role="gridcell" style="font-weight: bold">Laserfiche Repository Web Client</div>
                    <div class="table-cell" role="gridcell" title="<%= Server.HtmlEncode(ExtendedInfo) %>"><%= WAVersion %></div>
                </div>
                <div class="table-row" role="row">
                    <div class="table-cell" role="gridcell" style="font-weight: bold">Laserfiche Repository Access</div>
                    <div class="table-cell" role="gridcell"><%= RAVersion %></div>
                </div>
                <div class="table-row" role="row" runat="server" id="accountID">
                    <div class="table-cell" role="gridcell" style="font-weight: bold"><Lf:Localizer runat="server" Key="MANAGEMENT_ACCOUNT_ID" /></div>
                    <div class="table-cell" role="gridcell"><%= AccountID %></div>
                </div>
                <div class="table-row" role="row" runat="server" id="userName">
                    <div class="table-cell" role="gridcell" style="font-weight: bold"><Lf:Localizer runat="server" Key="TOKEN_USERNAME_FRIENDLYNAME" /></div>
                    <div class="table-cell" role="gridcell"><%= UserName %></div>
                </div>
                <div class="table-row" role="row" runat="server" id="hostName">
                    <div class="table-cell" role="gridcell" style="font-weight: bold"><Lf:Localizer runat="server" Key="HOST_NAME" /></div>
                    <div class="table-cell" role="gridcell"><%= HostName %></div>
                </div>
                <div class="table-row" role="row">
                    <div class="table-cell" role="gridcell" style="font-weight: bold" id="serial"></div>
                    <div class="table-cell" role="gridcell"><%= ServerSerial %></div>
                </div>
            </div>
            <br /><br />
            <button ng-click="submitDebugReport()" ng-show="enableDebugReport()">Generate Angular Profiler Report</button>&nbsp;
            <button ng-click="resetProfilerData()" ng-show="enableDebugReport()">Reset Angular Profiler Data</button>
        </div>
    </div>
    <script>
        var serial = '<%= ServerSerial %>';
        if (serial == '' || serial == null) {
            document.getElementById("serial").innerText = "";
        }
        else {
            document.getElementById("serial").innerText = "Serial";
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button ng-click="close();" class="btn btn-primary" lf-default><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("OK")) %></button>
</asp:Content>