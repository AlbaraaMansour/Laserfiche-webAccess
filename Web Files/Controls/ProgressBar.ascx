<% // Laserfiche  - Copyright(c) 2009-2013 Compulink Management Center, Inc. %>
<%@ Control Language="C#" AutoEventWireup="false" CodeBehind="ProgressBar.ascx.cs" Inherits="Laserfiche.WebAccess.ProgressBar" %>

<div id="<%= this.ClientID %>_container" style="border: 1px solid #013658; padding: 0px; background-color: <%= this.BackgroundColor %>; height: <%= this.Height %>px; width: <%= this.Width %>px;display:<%= this.DisplayMode %>; position:relative;">
    <div id="<%= this.ClientID %>_completed" style="padding: 0px; position: absolute; top: 0px; <%= hDirection %>: 0px; background-image: url(../assets/images/progress_tile.gif); background-color: <%= this.ForegroundColor %>; height: <%= this.Height %>px; width: <%= this.Width %>px; border-<%= opposite_hDirection %>: solid 1px #013658; overflow:hidden; margin:0px;">
        <div id="<%= this.ClientID %>_completedNum" style="display: none; z-index:1;position: relative; top: <%= Convert.ToInt32((this.Height / 2)-(this.TextHeight/2)) %>px; <%= hDirection %>: 0px; color: <%= this.TextColor %>; height: <%= this.TextHeight %>px; text-align: center;"></div>
    </div>
</div>
<script type="text/javascript" language=javascript>
<%= this.ClientID %> = new Laserfiche.ProgressBar("<%= this.ClientID %>_container",
    "<%= this.ClientID %>_completed","<%= this.ClientID %>_completedNum");
    
<%= this.ClientID %>.initialize();
</script>