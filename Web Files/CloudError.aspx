<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CloudError.aspx.cs" Inherits="Laserfiche.WebAccess.CloudError" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" lang="<%= UICultureName %>">
<head runat="server">
    <title><%= Laserfiche.WebAccess.Resources.StringTable.GetString("ERROR_PAGE_TITLE")%></title>
    <script type="text/javascript"><%= WalkMeScript %></script>
</head>
<body dir="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>" class="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>">
    <Lf:CssIncluder id="CssIncluder" runat="server" CompFile="Error" />
    <div class="logoBar">
        <div class="brand">
            <div style="opacity: 0; user-select: none; font-size: 18px">Laserfiche</div>
        </div>
    </div>
    <div class="mainContent">
        <div class="primaryMessage">
            <span id="ErrMsg" runat="server"></span>
        </div>
        <div class="secondaryMessage">
            <span id="OriginalMessage" runat="server"></span>
        </div>
        <div class="copyright"><Lf:Localizer runat="server" Key="VERSIONNUMBER" /> <span title="<%= WAProductVersion %>"><%= WAProductFriendlyVersion %></span> | &copy; <%= Laserfiche.WebAccess.Resources.StringTable.GetString("_COPYRIGHT_YEAR")%> <a href="http://laserfiche.com" target="_blank">Laserfiche</a></div> 
    </div>  
</body>
</html>
