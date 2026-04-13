<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="DownloadWebtoolsAgent.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.DownloadWebtoolsAgent" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="section" style="text-align: center;">
        <div class="alert alert-danger" ng-show="errorMessage.length > 0">{{errorMessage}}</div>
    </div>

    <div>
        <span><%=Laserfiche.WebAccess.Resources.StringTable.GetString("WEBTOOLS_AGENT_NOTE_HEADER") %></span>
        <br />
        <br />
        <div style="padding-left: 30px">
            <ul>
                <li><%=Laserfiche.WebAccess.Resources.StringTable.GetString("WEBTOOLS_AGENT_NOTE_1") %></li>
                <li><%=Laserfiche.WebAccess.Resources.StringTable.GetString("WEBTOOLS_AGENT_NOTE_2") %></li>
                <li><%=Laserfiche.WebAccess.Resources.StringTable.GetString("WEBTOOLS_AGENT_NOTE_3") %></li>
                <li><%=Laserfiche.WebAccess.Resources.StringTable.GetString("WEBTOOLS_AGENT_NOTE_4").Replace("{0}", sizeString) %></li>
            </ul>
        </div>

    </div>
    
    <script type="text/javascript">
        document.getElementById("DownloadButton").focus();
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <a id="DownloadButton" href="<%= installLocation %>" target="_blank" title="{{downloadTitle}}"
        class="btn btn-primary" ng-show="errorMessage.length == 0"><%=Laserfiche.WebAccess.Resources.StringTable.GetString("DOWNLOAD") %></a>
    <Lf:LocalizedButton runat="server" ng-click="close()" class="btn btn-default" LabelKey="CLOSE" />
</asp:Content>