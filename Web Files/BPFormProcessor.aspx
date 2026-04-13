<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="BPFormProcessor.aspx.cs" Inherits="Laserfiche.WebAccess.BPFormProcessor" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" lang="<%= UICulture %>">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    
    </div>
    </form>
    <script type="text/javascript">
        var err = <%= ErrorMessage %>;
        if (err)
            alert(err);
        else
            window.close();
    </script>
</body>
</html>
