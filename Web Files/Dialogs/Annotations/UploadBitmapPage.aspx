<% // Laserfiche  - Copyright(c) 2009-2013 Compulink Management Center, Inc. %>
<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="UploadBitmapPage.aspx.cs" Inherits="Laserfiche.WebAccess.UploadBitmapPage" %>

<!DOCTYPE html>

<html lang="<%= UICultureName %>">
<head id="Head1" runat="server">
    <script>try {var  parts = window.location.hostname.split('.'); if(parts.length > 1) { document.domain = parts.splice(parts.length-2,2).join('.'); } } catch(err) { }</script>
    <link href="../../assets/bootstrap/css/bootstrap.css" rel="stylesheet" />
    <script src="../../assets/bootstrap/js/jquery.js" type="text/javascript"></script>
    <script src="../../assets/bootstrap-file-input/bootstrap-file-input.js" type="text/javascript"></script>
    <style type="text/css">
    html, body {
        background-color: transparent;
        color: #999;
    }
    </style>
</head>
<body dir="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>" class="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("_DIRECTION") %>">
    <script>(function() { var a = window; while (a != a.parent) { if (!!a.waWindow) { waWindow = a.waWindow; waDocument = a.waDocument; break } a = a.parent; } if (typeof (waWindow) == 'undefined' || !waWindow) { waWindow = top } })();</script>
    <form id="form1" runat="server" autocomplete="off">
    <div>
        <div>
            <label><%= PromptMessage %></label>
            <asp:FileUpload onchange="onFileUploadChange()" ID="TheFileUpload" runat="server" class="btn btn-default" />
            <asp:Button ID="BttnHiddenUpload" runat="server" Height="22px" OnClick="BttnUpload_Click" style="display:none" Width="40px" CausesValidation="False" />
            <img id="Spinner" runat="server" lf-src="assets/images/loading.gif" style="display:none" />
        </div>        
        <div id="MessageDiv" runat="server" style="text-align: left"></div>
            
        <!-- Force __doPostBack function to be generated -->
        <asp:TextBox id="Dummy1" runat="server" style="display:none" AutoPostBack="true" ></asp:TextBox>
        <!-- -->
        <input id="CurrentImageToken" runat="server" type="hidden"/>
        <input id="UploadHandlerInput" runat="server" type="hidden"/>
    </div>
    <script language="javascript">
    $get = function(s) { return document.getElementById(s); };
    
    function onFileUploadChange()
    {
        var curFileUpload = document.getElementById("<%= this.TheFileUpload.ClientID %>");
        if(curFileUpload && curFileUpload.value != '') 
        {
            $get("<%= this.Spinner.ClientID %>").style.display = "";
            setTimeout(function () {
                __doPostBack('BttnHiddenUpload', '');
            });
        }
    }
    
    var token = document.getElementById("<%= this.CurrentImageToken.ClientID %>").value;
    var fileName = "<%= FileName%>";
    if (token.length > 0)
    {
        <%= UploadHandler %>
    }

    </script>
    </form>    
</body>
</html>
