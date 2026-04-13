<script type="text/javascript" src="js-src/dojo/<%= DOJO_FILE %>" 
        djConfig="parseOnLoad: true, dojoIframeHistoryUrl: 'js-src/dojo/resources/iframe_history.cr.html'<%= DJCONFIG %>"></script>
<script type="text/javascript" src="js-src/dojo/back_c.js"></script>
<script type="text/javascript" src="js-src/comp/wa90<%= JS_SUFFIX %>"></script>
<script type="text/javascript">
  waWindow.myDialog = new waWindow.DialogWrapper('myDialog');
  waWindow.Dialogs = waWindow.myDialog;
  waWindow.myDialog2 = new waWindow.DialogWrapper('myDialog2');
  waWindow.Dialogs2 = waWindow.myDialog2;
  waWindow.myDialog3 = new waWindow.DialogWrapper('myDialog3');
  waWindow.Dialogs3 = waWindow.myDialog3;
  waWindow.myDialog4 = new waWindow.DialogWrapper('myDialog4');
  waWindow.Dialogs4 = waWindow.myDialog4;
  dojo.back.init();
</script>