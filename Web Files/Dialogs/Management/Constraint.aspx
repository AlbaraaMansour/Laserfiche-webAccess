<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Constraint.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.Constraint" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="ConstraintForm">
        <table width="100%">
            <tr>
                <td><span lf-localize="CONSTRAINT_WITH_COLON"></span></td>
            </tr>
            <tr>
                <td style ="padding-top:10px; padding-bottom:10px">
                    <span lf-localize="EXAMPLE_WITH_COLON"></span> <a href="" ng-click="populateConstraintExample1()">{{Style1}}</a> |  <a href="" ng-click="populateConstraintExample2()">{{Style2}}</a>
                </td>
            </tr>
            <tr>
                <td><span lf-localize="REGULAR_EXPRESSION_CONSTRAINT"></span></td>
            </tr>
            <tr>
                <td class="constraintRow">
                    <input type="text" ng-model="Constraint" />
                </td>
            </tr>
            <tr>
                <td><span lf-localize="CONSTRAINT_VIOLATION_MESSAGE"></span></td>
            </tr>
            <tr>
                <td class="constraintRow">
                    <textarea ng-model="ConstraintError"></textarea>
                </td>
            </tr>
        </table>        
    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" lf-localize="OK" lf-default></button> 
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>