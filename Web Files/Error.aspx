<% // Laserfiche  - Copyright(c) 2009-2013 Compulink Management Center, Inc. %>
<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="Error.aspx.cs" Inherits="Laserfiche.WebAccess.Error" %>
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
                <div style="display: <%= GENERIC_MSG_DISPLAY %>" class="primaryMessage">
                    <Lf:Localizer runat="server" Key="ERROR_GENERIC" />
                </div>
            </div>
            <div class="flex-center-container">
                <div class="primaryMessage">
                    <span id="ErrMsg" runat=server></span>
                    <div style="display: <%= RETURN_LINK_DISPLAY %>">
                        <a href="Browse.aspx">
                            <Lf:Localizer runat="server" Key="RETURN_TO_WEB_ACCESS" />
                        </a>
                    </div>
                    <br />
                    <a id="LogoutLink" visible="false" runat="server"><Lf:Localizer runat="server" Key="SIGN_OUT_LFDS" /></a>
                </div>
            </div>
            <div style="display:<%= CONTACT_ADMIN_DISPLAY %>" class="secondaryMessage">
                <div>
                    <Lf:Localizer runat="server" Key="ERROR_CONTACT_ADMIN_HELP" />
                </div>
            </div>
            <div style="display:<%= DETAILS_MSG_DISPLAY %>" class="secondaryMessage">
                <div>
                    <%= Server.HtmlEncode(errorDetails)%>
                </div>
            </div>
        </div>
        <div class="copyright"><Lf:Localizer runat="server" Key="VERSIONNUMBER" /> <span title="<%= WAProductVersion %>"><%= WAProductFriendlyVersion %></span> | &copy; <%= Laserfiche.WebAccess.Resources.StringTable.GetString("_COPYRIGHT_YEAR")%> <a href="http://laserfiche.com" target="_blank">Laserfiche</a></div> 
    </div>  
</body>
</html>
