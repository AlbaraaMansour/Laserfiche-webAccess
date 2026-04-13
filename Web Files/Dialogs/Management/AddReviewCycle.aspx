<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddReviewCycle.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.AddReviewCycle" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="addReviewCycleForm">
        <div class="section" role="document">
            <div>
                <label><Lf:Localizer runat="server" Key="CODE" /></label>
                <span class="requiredStar">*</span>
            </div>
            <div>
                <input type="text" ng-model="Cycle.Code" style="width: 72px;" maxlength="3" required on-blur-validator override-default="false" />
            </div>

            <div>
                <label><Lf:Localizer runat="server" Key="DESCRIPTION" /></label>
            </div>
            <div>
                <input type="text" ng-model="Cycle.Description" style="width: 100%;"/>
            </div>

            <div style="margin-top: 24px;">
                <label lf-localize="MANAGEMENT_SET_CYCLE_BY"></label>
            </div>
            <div id="reviewCycleButtonGroup">
                <label>
                    <input type="radio" name="gender" value="{{CycleType.DAY}}" ng-model="Cycle.Type" />
                    <span lf-localize="DAY_UPPER"></span>
                </label>
                <label>
                    <input type="radio" name="gender" value="{{CycleType.MONTH}}" ng-model="Cycle.Type" />
                    <span lf-localize="MONTH_UPPER"></span>
                </label>
            </div>
            
            <div ng-show="Cycle.Type == CycleType.DAY">
                <div ng-repeat="dayDefinition in dayDefinitions" class="cycleDefinitionRow">
                    <div class="cycleDefinitionCheckbox">
                        <label class="noselect">
                            <input type="checkbox" ng-model="dayDefinition.Checked"/>
                            {{dayDefinition.Name}}
                        </label>
                    </div>
                    <div class="cycleDefinitionDescription">
                        <input type="text" ng-model="dayDefinition.Description" placeholder="{{::getString('DESCRIPTION')}}" style="width: 100%;"/>
                    </div>
                </div>
            </div>

            <div ng-show="Cycle.Type == CycleType.MONTH">
                <div ng-repeat="monthDefinition in monthDefinitions" class="cycleDefinitionRow">
                    <div class="cycleDefinitionCheckbox">
                        <label class="noselect">
                            <input type="checkbox" ng-model="monthDefinition.Checked"/>
                            {{monthDefinition.Name}}
                        </label>
                    </div>
                    <div class="cycleDefinitionDescription">
                        <input type="text" ng-model="monthDefinition.Description" placeholder="{{::getString('DESCRIPTION')}}" style="width: 100%;"/>
                    </div>
                </div>
            </div>

        </div>
    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="okClick()" ng-disabled="addReviewCycleForm.$invalid || !loginInfo.ManageRM" lf-localize="OK" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
