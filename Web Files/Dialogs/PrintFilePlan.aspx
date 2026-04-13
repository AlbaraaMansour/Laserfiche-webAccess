<%@ Page Title="" Language="C#" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" AutoEventWireup="true" CodeBehind="PrintFilePlan.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.PrintFilePlan" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>
<asp:Content ID="Content1" ContentPlaceHolderID="StylePlaceHolder" runat="server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="BodyPlaceHolder" runat="server">
    <div class="printContainer">
        <div class="printContent">
            <div ng-repeat="rsInfo in recordFolderInfo">
                <h2>{{rsInfo.record.Name}}: {{rsInfo.record.Value}}
                </h2>
                <ul class='NoBullet'>
                    <p>
                        <li ng-repeat="attr in rsInfo.basicAttributes"><b>{{attr.Name}}</b>: {{attr.Value}}
                        </li>
                        <li ng-if="rsInfo.freeze.Value">
                            <ul class="SolidCircle">
                                <li ng-repeat="freeze in rsInfo.freezeList">{{freeze.method.Name}} {{freeze.method.Value}}
                                    <ul class="Circle">
                                        <li ng-repeat="location in freeze.location">{{location.Name}}: {{location.Value}}
                                        </li>
                                    </ul>
                                </li>
                            </ul>
                        </li>
                    </p>

                    <p>
                        <li ng-if="rsInfo.cutoffCriterion.Value"><b>{{rsInfo.cutoffCriterion.Name}}</b>: {{rsInfo.cutoffCriterion.Value}}
                        </li>
                        <li>
                            <ul class="SolidCircle">
                                <li ng-repeat="cutoffAttr in rsInfo.cutoffAttributes">{{cutoffAttr.Name}}: {{cutoffAttr.Value}}
                                </li>
                                <li ng-if="rsInfo.cutoffEvents">
                                    <span lf-localize="EVENTS"></span>
                                    <ul class="Circle">
                                        <li ng-repeat="event in rsInfo.cutoffEvents">
                                            <span lf-localize="EVENT"></span>: {{event}}
                                        </li>
                                    </ul>
                                </li>
                            </ul>
                        </li>
                    </p>
                        
                    <p>
                        <li ng-if="rsInfo.retentionSchedule.Value"><b>{{rsInfo.retentionSchedule.Name}}</b>: {{rsInfo.retentionSchedule.Value}}
                        </li>
                        <li>
                            <ul class="SolidCircle">
                                <li ng-repeat="retentionAttr in rsInfo.retentionAttributes">{{retentionAttr.Name}}: {{retentionAttr.Value}}
                                </li>
                                <li ng-repeat="transfer in rsInfo.transfer"><b>{{transfer.method.Name}} {{transfer.method.Value}}</b>
                                    <ul class="Circle">
                                        <li ng-repeat="location in transfer.location">{{location.Name}}: {{location.Value}}
                                        </li>
                                    </ul>
                                </li>
                                <li ng-if="rsInfo.disposition.method.Value"><b>{{rsInfo.disposition.method.Name}}</b>: {{rsInfo.disposition.method.Value}}
                                    <ul class="Circle">
                                        <li ng-repeat="location in rsInfo.disposition.location">{{location.Name}}: {{location.Value}}
                                        </li>
                                    </ul>
                                </li>
                                <li ng-repeat="alterRetentionAttr in rsInfo.alterRetentionAttributes">{{alterRetentionAttr.Name}}: {{alterRetentionAttr.Value}}
                                </li>
                            </ul>
                        </li>
                    
                        <li ng-if="rsInfo.retroRetentionSchedule.Value"><b>{{rsInfo.retroRetentionSchedule.Name}}</b>: {{rsInfo.retroRetentionSchedule.Value}}</li>
                    </p>
                </ul>
            </div>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="FooterPlaceHolder" runat="server">
</asp:Content>
