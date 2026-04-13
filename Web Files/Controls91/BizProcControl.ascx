<%@ Control Language="C#" AutoEventWireup="false" CodeBehind="BizProcControl.ascx.cs" Inherits="Laserfiche.WebAccess.Controls91.BizProcControl" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>
<div style="width: 100%">
    <div ng-show="loading">
        <table>
            <tr>
                <td><i class="icon-spinner icon-spin"></i></td>
                <td><%= Laserfiche.WebAccess.Resources.StringTable.GetString("LOADING") %></td>
            </tr>
        </table>
    </div>
    <div ng-show="!loading && entryId > 0 && !hasBP">
        <table>
            <tr>
                <td><%= Laserfiche.WebAccess.Resources.StringTable.GetString("NO_ENTRY_BP") %></td>
                <td><div title="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("REFRESH") %>" ng-click="refresh()" class="icon-refresh" style="cursor:pointer;"></div></td>
            </tr>
        </table>
    </div>
    <div ng-show="!loading && hasBP">
        <div class="bpSelectOuter">
            <div class="waCol bpSelect">
                <select ng-options="bp.Name for bp in entryBpeList" ng-model="currentBpe" class="ng-pristine ng-valid" style="width:100%; text-overflow: ellipsis"><option value="?" selected="selected"></option></select>&nbsp;
            </div>
            <div class="waCol bpRefresh">
                <div title="<%= Laserfiche.WebAccess.Resources.StringTable.GetString("REFRESH") %>" ng-click="refresh()" class="icon-refresh" style="cursor:pointer;"></div>
            </div>
        </div>
        <div metadata-layout-table data="currentBpeDetails" options="bpProcessDisplayOptions"></div>
        <div ng-show="currentBpeDetails.Instructions.length > 0">
            <hr class="divider" />
            <span class="bpLabel"><Lf:Localizer runat="server" Key="NEXT_STEPS" /></span>
            <div bp-instruction-tree family="currentBpeDetails.Instructions" ></div>

        </div>

        <hr class="divider" />

        <span class="bpLabel"><Lf:Localizer runat="server" Key="HISTORY" /></span>
        <div ng-repeat="bin in historyBins" class="bpHistoryBin" ng-class="{empty: bin.items.length == 0}">
            <span ng-click="collapse = !collapse" class="collapsable">
                <i lf-sprite="assets/images/newdoc_sprite.png" class="icon-bp" ng-class="{bpCollapsed: collapse, bpExpanded: !collapse}"></i>
                <span class="bpLabel" xlf-bind-once="bin.label">{{bin.label}}</span>
            </span>
            <div ng-class="{collapse: collapse}">
                <div ng-repeat="hist in bin.items" class="historyItem">
                    <span class="bpMinorLabel">{{hist.EventTime}}</span>
                    <div ng-switch on="hist.Status.length == 1 && !hist.Status[0].Label">
                        <div ng-switch-when="true">
                            {{hist.Status[0].Details}}
                        </div>
                        <div ng-switch-default metadata-layout-table data="hist.Status" options="bpHistoryDisplayOptions"></div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>