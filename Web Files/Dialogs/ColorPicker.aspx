<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ColorPicker.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.ColorPicker" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <link href="assets/spectrum-colorpicker/css/spectrum.css" rel="stylesheet" />

    <div class="colorPickerSpectrumPane">
        <div class="colorPickerDialog">
            <input id="colorPicker" type="text" style="display:none;">
        </div>
    
        <div ng-show="allowCustom" class="customColorDiv">
            <div class="customColorTitle">
                <%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("CUSTOM_COLOR_PROMPT")) %>
                <button class="btn btn-default" ng-disabled="isCustomColor()" ng-click="addCustomColor()"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ADD_TO_CUSTOM_COLOR")) %></button>
            </div>
            <div style="position:relative;" class="colorPalette">   
                <div title="{{item.title}}" ng-click="customColorClick($index, item.rgbString)" ng-repeat="item in customColors" class="customColorBox" ng-class="{ selectedCustomColorBox : (selectedColor == $index) }" ng-style="{ backgroundColor: item.rgbString, cursor: (item.rgbString == 'transparent') && 'default' || 'pointer' }"></div>
            </div>
        </div>
    </div>

    <div class="colorPickerInputPane">
        <div class="colorPreview section" ng-style='{ backgroundColor: "#" + hex }'></div>
        <div class="section">
            <div class="table-container">
                <div class="table-row">
                    <div class="table-cell"><label><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("RED")) %></label></div>
                    <div class="table-cell"><input ng-model="r" type="number" required min="0" max="255" ng-click="type = 'r'" onfocus="this.click();" /></div>
                </div>
                <div class="table-row">
                    <div class="table-cell"><label><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("GREEN")) %></label></div>
                    <div class="table-cell"><input ng-model="g" type="number" required min="0" max="255" ng-click="type = 'g'" onfocus="this.click();" /></div>
                </div>
                <div class="table-row">
                    <div class="table-cell"><label><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("BLUE")) %></label></div>
                    <div class="table-cell"><input ng-model="b" type="number" required min="0" max="255" ng-click="type = 'b'" onfocus="this.click();" /></div>
                </div>
                <div class="table-row">
                    <div class="table-cell"><label>&nbsp;</label></div>
                    <div class="table-cell"></div>
                </div>
                <div class="table-row">
                    <div class="table-cell"><label><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("COLOR_PICKER_HUE")) %></label></div>
                    <div class="table-cell"><input ng-model="h" type="number" required min="0" max="360" ng-click="type = 'h'" onfocus="this.click();" /> &#176;</div>
                </div>
                <div class="table-row">
                    <div class="table-cell"><label><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("COLOR_PICKER_SATURATION")) %></label></div>
                    <div class="table-cell"><input ng-model="s" type="number" required min="0" max="100" ng-click="type = 's'" onfocus="this.click();" /> %</div>
                </div>
                <div class="table-row">
                    <div class="table-cell"><label><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("VALUE")) %></label></div>
                    <div class="table-cell"><input ng-model="v" type="number" required min="0" max="100" ng-click="type = 'v'" onfocus="this.click();" /> %</div>
                </div>
            </div>
            <div><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("COLOR_PICKER_HEX")) %> # <input ng-model="hex" type="text" ng-pattern="hexRegex" required  ng-click="type = 'hex'" onfocus="this.click();" /></div>
        </div>
    </div>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">    
    <button ng-click="close(hex)" ng-disabled="!isValid()" class="btn btn-primary"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("SELECT")) %></button>
    <button ng-click="close()" class="btn btn-default"><%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("CANCEL")) %></button>
</asp:Content>