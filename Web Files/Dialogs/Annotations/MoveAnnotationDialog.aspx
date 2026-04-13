<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="MoveAnnotationDialog.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.MoveAnnotationDialog" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register Assembly="WebAccessCommon" Namespace="Laserfiche.WebAccess.Common.Controls" TagPrefix="WebAccess" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <div class="tab-content">
        <div class="section">
            <div class="table-container">
                <div class="table-row">
                    <div class="table-cell"><label><nobr><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("PAGE_NUMBER")) %></nobr></label></div>
                    <div class="table-cell">
                        <input name="destPageNum" type="text" ng-model="destPageNum" constraint-validator ng-pattern="/^([1-9][0-9]*)$/" on-blur-validator trimmer="/^0+(?!$)/"
                            ng-required="true" on-blur-validator />
                        <br />
                        {{helpMessage}}
                        
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">    
    <Lf:LocalizedButton runat="server" ng-click="okClick()" class="btn btn-primary" LabelKey="OK" lf-default ng-disabled="!isValidPageNum()"/>
    <Lf:LocalizedButton runat="server" ng-click="cancel()" class="btn btn-default" LabelKey="CANCEL"/>
</asp:Content>