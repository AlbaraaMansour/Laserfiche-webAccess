<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ViewOrCreateFolder.aspx.cs" Inherits="Laserfiche.WebAccess.ViewOrCreateFolder" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml" lang="<%= UICultureName %>">
<head runat="server">
    <title></title>
    <link rel="stylesheet" type="text/css" href="assets/bootstrap/bootstrap3.css" />
    <style type="text/css">
        .error{
            color: red;
        }
    </style>
    <script type="text/javascript">
        var url = '<%= redirectUrl %>';
        if (url) {
            var hash = window.location.hash;
            if (hash && hash[0] == '#')
                hash = hash.substr(1);
            if (hash)
                url += '&' + hash;

            window.location = url;
        }
    </script>

    <script type="text/javascript"><%= WalkMeScript %></script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <span class="error" runat="server" id="ErrorMessage"></span>
        <input type="button" onclick="window.refresh();" value="Retry" />
    </div>
    </form>
</body>
</html>
