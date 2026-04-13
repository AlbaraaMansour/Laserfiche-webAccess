<%@ Page Language="C#" AutoEventWireup="false" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    
    </div>
    </form>
</body>
<script>
    var loc = window.location;
    window.location = loc.protocol + "//" + loc.host + loc.pathname.replace(/^\/laserfiche8/i, "/laserfiche") + loc.search + loc.hash;
</script>
</html>
