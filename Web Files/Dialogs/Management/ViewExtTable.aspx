<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewExtTable.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.ViewExtTable" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="ViewExtTableForm">
        <div class="dialog-tab-content" style="height: 447px; position: relative;">
            <div class="management-grid" style="top: 0;"
                ui-grid="extTableGridOptions"
                ui-grid-selection
                ui-grid-auto-resize
                ui-grid-resize-columns
                role="grid">
            </div>   
        </div>
    </form>        
</asp:Content>