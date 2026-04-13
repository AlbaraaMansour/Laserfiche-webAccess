<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="LicenseError.aspx.cs" Inherits="Laserfiche.WebAccess.LicenseError" EnableSessionState="false" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" lang="<%= UICultureName %>">
<head runat="server">
    <title><%= Laserfiche.WebAccess.Resources.StringTable.GetString("ERROR_PAGE_TITLE")%></title>

    <script type="text/javascript"><%= WalkMeScript %></script>
</head>

<body dir="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>" class="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>">
    <Lf:CssIncluder id="CssIncluder" runat="server" CompFile="Error" />
    <div class="logoBar has-bottom-stripe">
        <div class="brand">
            <div style="opacity: 0; user-select: none; font-size: 18px">Laserfiche</div>
        </div>
        <span class="product-name">
            <Lf:Localizer runat="server" Key="_REPOSITORY_WEB_CLIENT_PRODUCT_NAME" />
        </span>
    </div>
    <div class="mainContent">
        <div>
            <div class="flex-center-container">
                <div class="primaryMessage">
                    <asp:Literal ID="LicErrMessage" runat="server" ></asp:Literal><br /><br />
                    <asp:Literal ID="LicErrMessage2" runat="server" ></asp:Literal>
                </div>
            </div>
            <div class="secondaryMessage">
                <%= Laserfiche.WebAccess.Resources.StringTable.GetString("ERROR_CONTACT_ADMIN_HELP")%>
            </div>
        </div>
        <div class="copyright"><Lf:Localizer runat="server" Key="VERSIONNUMBER" /> <span title="<%= WAProductVersion %>"><%= WAProductFriendlyVersion %></span> | &copy; <%= Laserfiche.WebAccess.Resources.StringTable.GetString("_COPYRIGHT_YEAR")%> <a href="http://laserfiche.com" target="_blank">Laserfiche</a></div> 
    </div>  
</body>
</html>
