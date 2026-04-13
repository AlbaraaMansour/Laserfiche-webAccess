<%@ page language="C#" autoeventwireup="true" codebehind="EmbeddedMap.aspx.cs" inherits="Laserfiche.WebAccess.EmbeddedMap" %>
<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>

<!DOCTYPE html>
<html>
<head>
    <title>Update Location</title>
    <meta name="viewport" content="initial-scale=1.0, user-scalable=no">
    <meta charset="utf-8">

    <Lf:CssIncluder id="CssIncluder" runat="server" CompFile="EmbeddedMap" basepath="../"/>
    <Lf:FontCss id="FontCss" runat="server" basepath="../"/>
    
    <% if (ReleaseMode == "false") { %>
        <script type="text/javascript" src="../assets/bootstrap/js/jquery.debug.js"></script>
        <script type="text/javascript" src="../js-src/angularjs/angular-1.8.2.js"></script>
    <% } else { %>
        <Lf:Script runat="server" type="text/javascript" useCdn="true" src="assets/bootstrap/js/jquery.js" basePath="../"></Lf:Script>
        <Lf:Script runat="server" type="text/javascript" useCdn="true" src="js-src/angularjs/angular-1.8.2.min.js" basePath="../"></Lf:Script>
    <% } %>

    <Lf:Script runat="server" type="text/javascript" useCdn="true" src="assets/bootstrap/js/ui-bootstrap-tpls-1.1.1.js" basePath="../"></Lf:Script>

    <Lf:Script runat="server" type="text/javascript" useCdn="true" src="js-src/jquery/jqueryui.1.14.0.min.js" basePath="../"></Lf:Script>

    <Lf:Script runat="server" type="text/javascript" useCdn="true" src="Maps/js/EmbeddedMapController.js" basePath="../"></Lf:Script>

    <% if (MapService == "google") { %>
        <Lf:Script runat="server" type="text/javascript" useCdn="true" src="Maps/js/GoogleMapsViewer.js" basePath="../"></Lf:Script>
    <% } else if (MapService == "bing") { %>
        <Lf:Script runat="server" type="text/javascript" useCdn="true" src="Maps/js/BingMapsViewer.js" basePath="../"></Lf:Script>
    <% } else if (MapService == "esri") { %>
        <Lf:Script runat="server" type="text/javascript" useCdn="true" src="Maps/js/EsriMapsViewer.js" basePath="../"></Lf:Script>
    <% } %>

    <style type="text/css">
        [ng\:cloak], [ng-cloak], .ng-cloak { display: none; }
        [class*=" icon-"], [class^="icon-"] {
            background-image: url('<%= GetStaticResourceUrl("/assets/images/newdoc_sprite.png") %>');
        }
    </style>

    <style>
        
    .ui-dialog {
        padding: 0px;
    }

    .ui-dialog-content {
        padding-top: 20px !important;
        padding-bottom: 20px !important;
    }

    .ui-dialog,
    .ui-widget,
    .ui-widget-content,
    .ui-corner-all,
    .ui-draggable,
    .ui-resizable {
        background: #fafafa !important;
    }

    .ui-corner-all, .ui-corner-bottom, .ui-corner-right, .ui-corner-br {
        border-bottom-left-radius: unset;
        border-top-left-radius: unset;
        border-bottom-right-radius: unset;
        border-top-right-radius: unset;
    }

    .ui-dialog .ui-dialog-titlebar-close span {
        margin-left: -8px !important;
        margin-top: -8px !important;
    }

    .ui-dialog .ui-dialog-titlebar-close {
        border: 0px transparent !important;
        background-color: transparent !important;
        box-shadow: unset;
    }

    .ui-dialog .ui-dialog-title {
        font-weight: 600;
        font-size: 20px;
        color: #606060;
    }

    .ui-widget-header {
        border-left: none;
        border-top: none;
        border-right: none;
        border-bottom: 1px solid #e0e0e0;
        border-bottom-right-radius: unset;
        border-bottom-left-radius: unset;
        background: none;
    }

    .ui-dialog-buttonpane  {
        border-top: 1px solid #e0e0e0;
    }

    .ui-button {
        background-color: #ddd !important;
        font-weight: 600 !important;
        font-size: 14px !important;
        border-bottom-left-radius: 2px;
        border-top-left-radius: 2px;
        border-bottom-right-radius: 2px;
        border-top-right-radius: 2px;
        box-shadow: rgba(0, 0, 0, 0.15) 0 1px 0 0, rgba(0, 0, 0, 0.12) 0 2px 2px 0, rgba(0, 0, 0, 0.05) 0 1px 5px 0;
    }

    .okButton {
        background-color: #0069ba !important;
        color: white !important;
    }

    .ui-widget {
        font-family: "Open Sans" !important;
    }

    .overflow-wrap-custom-content{
        word-wrap: break-word; /*old browsers*/
        overflow-wrap: break-word;
    }

    table{
        width: 100%; /*must be set (to any value)*/
    }

    .overflow-wrap-custom{
        max-width: 1px;
    }

    .tooltip-inner {
        min-width: 350px; /* the minimum width */
    }
    </style>

    <style>
        html, body {
            height: 100%;
            margin: 0;
            padding: 0;
            font-family: "Open Sans" !important;
        }

        .addressListingRow a,
        .clearLocationLink {
            color: #005bae !important; /* --lfLink */
            cursor: pointer;
        }
        
        .addressListingRow a:hover,
        .clearLocationLink:hover {
            color: #005bae !important; /* --lfLinkHover */
        }

        .addressListingRow {
            padding: 5px;
            cursor: pointer;
        }

        #addressSearchBox{
            width: 90%;
            padding-right: 20px;
        }
        
        .addressListingColumn {
           overflow-y: auto;
           display: block;
           height: 440px;
           padding: 0;
           border-right: 1px solid #e0e0e0;
        }

        .descriptionDiv {
            padding: 5px;
            position: relative;
        }

        .selectedAddress {
            background-color: #ddd;
        }

    </style>
    <% if (MapContainerType == "import" && MapService == "google") { %>
    <style>
       .mapAndDescriptionRow {
            width: 70%;
            vertical-align: top;
            padding-top: 0;
            padding-right: 5px;
            padding-left: 5px;
            padding-bottom: 0;
            border-top: #e0e0e0;
        }

       .searchContainerCell {
            width: 100%;
            vertical-align: top;
            padding: 0px;
            display: block;
            padding-left: 2px;
        }
    </style>
    <% } else  { %>
    <style>
       .mapAndDescriptionRow {
            width: 70%;
            vertical-align: top;
            padding-top: 0;
            padding-right: 0;
            padding-left: 0;
            padding-bottom: 0;
            border-top: #e0e0e0;
        }

       .searchContainerCell {
            width: 100%;
            vertical-align: top;
            padding: 0px;
            display: block;
            border-right: 1px solid #e0e0e0;
            border-top: 1px solid #e0e0e0;
        }
    </style>
    <% } %>

    <% if (MapService == "google") { %>
        <style>
            /* Always set the map height explicitly to define the size of the div
           * element that contains the map. */
            #googleMap {
                position: inherit;
                bottom: 0px;
                height: 100%
            }
            #search-container {
                display: none;
                position: absolute;
                top: 8px;
                left: 190px;
                z-index: 5;
                background-color: #fff;
                padding: 0px;
                border: 1px solid #999;
                text-align: center;
                font-family: 'Roboto','sans-serif';
                line-height: 30px;
                padding-left: 10px;
                right: 50px;
            }

            .markerIcon {
                background-image: url(data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABsAAAArCAYAAACJrvP4AAACuklEQVR4AbWXA8ykSRCG+xCeffFZ8VnB2be27WBt27ZtI95gbdve3//HwTddO8+a466kU6muqveZdKo736hkJiLPi0hFse2l2io9qX2/RGKxKJ6YffLUqQwNyMsxzxsukbAX3b+nxBreX4qa1pKCSn9K3h/fCZ6YffLUUU9fuqAKOuRboQ2rvfyKcfFfvkq6qKOePvpTgTwlvt9XFxc5RU1qIJL2oo9+dBLCKAjOnbLzy/9GY8aLfnTQe+LR8YseAGUJRA/dR4aBs058dJkdKboPDA1T5G9Y5VGQ68XQoH/3HjG2TJMJGLrowwFWkXtCwtRCH47iBeBimoShD0fx5PASmIShD0fxxvH0mIShD0dJEETz/vzeKAx9OEq7zvWCmmWNwtCHo3RpyY7i9i2NwtCHo2K+O8GZNj4wCXOmTwjgcM++iBXk2yZh6MNRmLatU8VtmhkBoRvXPwkHYyIbRY4cdEzA0BWRhvdgIs9q171c0r1dTkHoieddQh/O/cC/42fr5OrOoYMeuupxph1nvbdwdjgXMHTieusSfYO8rUO+XdiwalYg+tFBTyUwhqVBcOaUlQ2MfnRUKqZde4szdmg0ExB99Kfz3fiu9j27oMo/aYGop49+lY5JNNoxsmtbWsdJPX0qXRPunueeLOnZPiUQddTTl+n3/o+6tMTN++vHhCDy1FGvsjFx3RXOtPEJh4U8dSpbE5GPJBTy88v8/FgQ++SpU7kwbdsr3dlTgsfB2CevcmUi8pl2LCfvt28fABGzT17l0rRtbSzt0+kBGDH7KtcmIvXC2zfbD9yrnVts9k3A3tDxQcj79WtAgidmX5kwbVkHilrVByZ4YmXKYrY91xoxAJjgiY3BJBbrHR91DQxPbA4m0jT+584Fhic2Cfs1uHShpKDyX4InNgl7WnvuEgmiPp44nf4b3dbLiEDDNwQAAAAASUVORK5CYII=);
                background-repeat: no-repeat;
                width: 27px;
                height: 43px;
                position: absolute;
                top: 0;
                left: 0;
            }

            .markerIconLabel {
                text-align: center;
                position: absolute;
                margin-top: 5px;
                top: 2px;
                width: 27px;
                color: white;
            }

            .markerIconRow {
                width: 32px;
                height: 43px;
                display: grid;
                position: relative;
            }
        </style>
        <% if (MapContainerType == "search") { %>
            <style>
                #search-container {
                    display: block;
                    right: 10px;
                    padding-top: 5px;
                    padding-bottom: 5px;
                }

                .places-autocomplete {
                    margin-bottom: 0 !important;
                }
            </style>
        <% } else if (MapContainerType == "updateLocationDialog" || MapContainerType == "import") { %>
            <% if (MapContainerType == "updateLocationDialog") { %>
                <style>
                    #googleMap{
                        width: 100%;
                        height: 453px;
                        top: 0;
                    }
                    #addressSearchBox{
                        width: 100%;
                        margin-bottom: 5px;
                        margin-top: 5px;
                    }
                </style>
            <% } else { %>
                <style>
                    #googleMap{
                        width: 100%;
                        height: 400px;
                        top: 0;
                    }
                    #addressSearchBox{
                        width: 90%;
                        margin-bottom: 5px;
                        margin-top: 5px;
                    }
                </style>
            <% } %>
            <style>
                #search-container {
                    position: relative;
                    top: inherit;
                    left: inherit;
                    z-index: 5;
                    background-color: #fff;
                    padding: 5px;
                    border: none;
                    border-bottom: none;
                    text-align: center;
                    font-family: 'Roboto','sans-serif';
                    line-height: 30px;
                    padding-left: inherit;
                    right: inherit;
                    background-color: transparent;
                }

                #addressListing {
                    width: 100%;
                    margin-top: 0;
                    left: 0;
                    right: 0;
                }


                <% if (ReadOnly) { %>
                    #search-container
                    {
                        display: none !important;
                    }
                <% } %>
            </style>
        <% } %>

        <% if (LeftPane) { %>
            <style>
                #search-container {
                    top: 94px;
                    left: 10px;
                }
            </style>
        <% } %>


        <style>

        <% if (MapHeight > 0) { %>
            #googleMap
            {
                height: <%= MapHeight %>px !important;
            }
        <% } %>

        </style>
    <% } else if (MapService == "esri") { %>
        <meta name="viewport" content="initial-scale=1, maximum-scale=1, user-scalable=no">

        <style>
            html, body, #esriViewDiv {
                padding: 0;
                margin: 0;
                height: 100%;
                width: 100%;
            }

            <% if (MapContainerType == "import") { %>
            body {
                overflow-y: auto
            }
            <% } %>

            #esriViewDiv
            {
                width: 100%;
                height: 453px;
                top: 0;
            }

            #search-container {
                display: none;
                position: absolute;
                top: 15px;
                left: 50px;
                z-index: 5;
                background-color: #fff;
                padding: 5px 10px 15px 20px;
                border: 1px solid #999;
                text-align: center;
                font-family: 'Roboto','sans-serif';
                line-height: 30px;
                padding-left: 10px !important;
                padding-top: 12px !important;
                right: 50px;
            }

            #search {
                display: block;
                position: absolute;
                z-index: 2;
                top: 20px;
                left: 74px;
            }

            .esri-search__submit-button {
                border-left: transparent !important;
                align-items: flex-start !important;
                align-self: flex-start !important;
                height: 23px !important;
                margin-top: 7px !important;
                background-color: #FAFAFA !important;
            }

             .esri-search__clear-button {
                border-left: transparent !important;
                align-items: flex-start !important;
                align-self: flex-start !important;
                width: 25px !important;
                height: 23px !important;
                margin-top: 7px !important;
                background-color: #FAFAFA !important;
            }

            .markerIconRow {
                width: 40px;
                height: 45px;
                display: grid;
                position: relative;
            }

            .markerIcon {
                background-image: url(data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAAGXRFWHRTb2Z0d2FyZQBBZG9iZSBJbWFnZVJlYWR5ccllPAAAAyJpVFh0WE1MOmNvbS5hZG9iZS54bXAAAAAAADw/eHBhY2tldCBiZWdpbj0i77u/IiBpZD0iVzVNME1wQ2VoaUh6cmVTek5UY3prYzlkIj8+IDx4OnhtcG1ldGEgeG1sbnM6eD0iYWRvYmU6bnM6bWV0YS8iIHg6eG1wdGs9IkFkb2JlIFhNUCBDb3JlIDUuMC1jMDYwIDYxLjEzNDc3NywgMjAxMC8wMi8xMi0xNzozMjowMCAgICAgICAgIj4gPHJkZjpSREYgeG1sbnM6cmRmPSJodHRwOi8vd3d3LnczLm9yZy8xOTk5LzAyLzIyLXJkZi1zeW50YXgtbnMjIj4gPHJkZjpEZXNjcmlwdGlvbiByZGY6YWJvdXQ9IiIgeG1sbnM6eG1wPSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAvIiB4bWxuczp4bXBNTT0iaHR0cDovL25zLmFkb2JlLmNvbS94YXAvMS4wL21tLyIgeG1sbnM6c3RSZWY9Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC9zVHlwZS9SZXNvdXJjZVJlZiMiIHhtcDpDcmVhdG9yVG9vbD0iQWRvYmUgUGhvdG9zaG9wIENTNSBNYWNpbnRvc2giIHhtcE1NOkluc3RhbmNlSUQ9InhtcC5paWQ6NTMwODcyNzZEMjdDMTFFMEFFOTVFRTBGMDE2NDc1MDUiIHhtcE1NOkRvY3VtZW50SUQ9InhtcC5kaWQ6NTMwODcyNzdEMjdDMTFFMEFFOTVFRTBGMDE2NDc1MDUiPiA8eG1wTU06RGVyaXZlZEZyb20gc3RSZWY6aW5zdGFuY2VJRD0ieG1wLmlpZDo1MzA4NzI3NEQyN0MxMUUwQUU5NUVFMEYwMTY0NzUwNSIgc3RSZWY6ZG9jdW1lbnRJRD0ieG1wLmRpZDo1MzA4NzI3NUQyN0MxMUUwQUU5NUVFMEYwMTY0NzUwNSIvPiA8L3JkZjpEZXNjcmlwdGlvbj4gPC9yZGY6UkRGPiA8L3g6eG1wbWV0YT4gPD94cGFja2V0IGVuZD0iciI/PpZmvGAAAApoSURBVHja7FsNcFRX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);
                background-repeat: no-repeat;
                background-position: -16px -16px;
                width: 40px;
                height: 45px;
                position: absolute;
                top: 0;
                left: 0;
            }

            .markerIconLabel {
                text-align: center;
                position: absolute;
                margin-top: 5px;
                top: 2px;
                width: 32px;
                color: white;
            }

            .mapsDropdown {
                padding-bottom: 3px;
            }

            .mapsDropdownMenu {
                margin-left: -7px !important;
            }

            .mapsDropdownText {
                color: #202020 !important;
            }

            .mapsDropdownItemText {
                color: #202020 !important;
                white-space: nowrap;
            }

            .lastModifiedText {
                font-size: 12px;
            }

            .layersDropdown {
                padding-bottom: 3px;
            }

            .selectedMap {
                font-family: "Open Sans Semibold";
            }

            .nav > li > a:hover, .nav > li > a:focus, .nav .open > a {
                 background-color: transparent !important;
            }

            .navbar-nav > li > a {
                padding-top: 2px !important;
                padding-bottom: 2px !important;
            }

            .navbar-nav {
                margin-top: 0 !important;
            }

            .navbar {
                min-height:32px !important
            }

            .nav .caret {
                border-top-color: #202020 !important;
                border-bottom-color: #202020 !important;
            }

            .mapsToolbar {
                position: absolute;
                height: 30px;
                padding-left: 5px;
                border: 1px solid #bbb;
                background-color: #fff;
                z-index: 1000;
                min-width: 300px;
            }

            .layersDropdownMenu {
                 max-width: 300px;
            }

        </style>

        <% if (MapContainerType == "search") { %>
            <style>
                #search-container {
                    display: block;
                    right: 10px;
                }

                .places-autocomplete {
                    margin-bottom: 0 !important;
                }

                .toggleMapsButton {
                    bottom: 15px;
                }

                #esriViewDiv {
                    min-width: 400px;
                }

                .mapsToolbar {
                    bottom: 15px;
                    left: 15px;
                    right: 15px;
                    min-width: 400px;
                }
            </style>
        <% } else if (MapContainerType == "updateLocationDialog" || MapContainerType == "import") { %>
            <style>


                #search-container {
                    position: relative;
                    top: inherit;
                    left: inherit;
                    z-index: 5;
                    background-color: #fff;
                    padding: 5px;
                    border: none;
                    border-bottom: none;
                    text-align: center;
                    font-family: 'Roboto','sans-serif';
                    line-height: 30px;
                    padding-left: inherit;
                    right: inherit;
                    background-color: transparent;
                    width: 260px;
                }

                #addressSearchBox{
                    width: 90%;
                    margin-bottom: 5px;
                    margin-top: 5px;
                }

                #addressListing {
                    width: 100%;
                    margin-top: 0;
                    left: 0;
                    right: 0;
                }

                .toggleMapsButton {
                    top: 355px;
                }

                .mapsToolbar {
                    top: 15px;
                    left: 320px;
                    right: 15px;
                }

                #esriViewDiv {
                    min-width: 500px;
                }

                .mapsToolbar {
                    min-width: 400px;
                }

                <% if (ReadOnly) { %>
                    #search-container
                    {
                        display: none !important;
                    }
                <% } %>
            </style>
        <% } else if (MapContainerType == "properties") { %>
            <style>
                .toggleMapsButton {
                    bottom: 55px;
                }
                
                .mapsToolbar {
                    top: 15px;
                    left: 50px;
                    right: 15px;
                }

                .layersDropdownMenu {
                    max-width: 200px;
                }
            </style>

        <% } %>

        <script>
        var locationPath = location.pathname.replace(/\/[^\/]+$/, "");
        window.dojoConfig = {
          packages: [
            {
                name: "customWidgets",
                location: locationPath + "/customWidgets"
            }
          ]
        };
        </script>

        <link rel="stylesheet" href="https://js.arcgis.com/4.8/esri/css/main.css">
        <link rel="stylesheet" type="text/css" href="<%= GetStaticResourceUrl("/assets/bootstrap/css/bootstrap3.css") %>" />
        <Lf:Script runat="server" type="text/javascript" useCdn="true" src="assets/bootstrap/js/bootstrap.min.js" basePath="../"></Lf:Script>
        <script src="https://js.arcgis.com/4.8/"></script>
    <% } %>

    <script>
    var MapGlobalProperties = {
        MapID: '<%= MapID %>',
        ReadOnly: <%= (ReadOnly ? "true" : "false") %>,
        DebugMode: <%= (DebugMode ? "true" : "false") %>,
        MapContainerType: '<%= MapContainerType %>',
    };

    <% if (MapService == "esri") { %>
        MapGlobalProperties.EsriToken = '<%= EsriToken %>';
        MapGlobalProperties.EsriTokenExpires = <%= EsriTokenExpires %>;
        MapGlobalProperties.EsriPortalUrl = '<%= EsriPortalUrl %>';
        MapGlobalProperties.EsriUsername = '<%= EsriUsername %>';
        MapGlobalProperties.EsriTokenExpirationMinutes = <%= EsriTokenExpirationMinutes %>;
    <% } %>

    var StringTable = {
        "YOUR_LOCATION": '<%= HttpUtility.JavaScriptStringEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("YOUR_LOCATION")) %>',
        "NO_RESULTS_FOUND": '<%= HttpUtility.JavaScriptStringEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("NO_RESULTS_FOUND")) %>',
        "DRAG_TO_NEW_LOCATION": '<%= HttpUtility.JavaScriptStringEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("DRAG_TO_NEW_LOCATION")) %>',
        "GEOCODE_FAILED": '<%= HttpUtility.JavaScriptStringEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("GEOCODE_FAILED")) %>',
        "APPLY_LOCATION_TO_ONE_OR_ALL": '<%= HttpUtility.JavaScriptStringEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("APPLY_LOCATION_TO_ONE_OR_ALL")) %>',
        "APPLY_LOCATION_TO_ALL": '<%= HttpUtility.JavaScriptStringEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("APPLY_LOCATION_TO_ALL")) %>',
        "UPDATE_THIS_ENTRY": '<%= HttpUtility.JavaScriptStringEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("UPDATE_THIS_ENTRY")) %>',
        "UPDATE_ALL_ENTRIES": '<%= HttpUtility.JavaScriptStringEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("UPDATE_ALL_ENTRIES")) %>',
        "APPLY_LOCATION_DESCRIPTION_TO_ALL": '<%= HttpUtility.JavaScriptStringEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("APPLY_LOCATION_DESCRIPTION_TO_ALL")) %>',
        "YES": '<%= HttpUtility.JavaScriptStringEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("YES")) %>',
        "NO": '<%= HttpUtility.JavaScriptStringEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("NO")) %>',
        "OK": '<%= HttpUtility.JavaScriptStringEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("OK")) %>',
        "CANCEL": '<%= HttpUtility.JavaScriptStringEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("CANCEL")) %>',
        "ADDRESS_LOOKUP_FAILED": '<%= HttpUtility.JavaScriptStringEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ADDRESS_LOOKUP_FAILED")) %>',
        "UNKNOWN_LOCATION": '<%= HttpUtility.JavaScriptStringEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("UNKNOWN_LOCATION")) %>',
        "UPDATE_DESCRIPTION": '<%= HttpUtility.JavaScriptStringEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("UPDATE_DESCRIPTION")) %>',
        "UPDATE_LOCATION": '<%= HttpUtility.JavaScriptStringEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("UPDATE_LOCATION")) %>',

        "ARCGIS_SIGN_IN_TITLE": '<%= HttpUtility.JavaScriptStringEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ARCGIS_SIGN_IN_TITLE")) %>',
        "ARCGIS_SIGN_IN": '<%= HttpUtility.JavaScriptStringEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ARCGIS_SIGN_IN")) %>',
        "USERNAME": '<%= HttpUtility.JavaScriptStringEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("USERNAME")) %>',
        "PASSWORD": '<%= HttpUtility.JavaScriptStringEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("PASSWORD")) %>',
        "ARCGIS_TOKEN_EXPIRED": '<%= HttpUtility.JavaScriptStringEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ARCGIS_TOKEN_EXPIRED")) %>',
    }

    </script>
</head>
<body id="body" ng-cloak ng-controller="EmbeddedMapController" ng-app="embeddedMapApp" ng-init="init('<%= RepositoryName %>', '<%= MapID %>')">
    <% if (!String.IsNullOrEmpty(ErrorString)) { %>
        <div id="error"><%= ErrorString %></div>
    <% } %>

    <div id="dialog-confirm" style="display: none">
      <span id="dialog-confirm-text"></span>
    </div>

    <%------------------------------------------------------------- GOOGLE MAPS -------------------------------------------------------------%>
    <%-- https://cpratt.co/address-autocomplete-with-google-maps-and-places-javascript-api/ --%>
    <% if (MapService == "google") { %>

        <% if (MapContainerType == "import") { %>
            <table style="width: 100%; height: 100%; vertical-align: top;">
                <tr class="searchContainerCell">
                    <td id="search-container" style="display: block;">
                        <input class="places-autocomplete" type="text" id="addressSearchBox" style="width: 100%;" name="Street" placeholder="<%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ADDRESS_SEARCH_PLACEHOLDER")) %>" value="" autocomplete="address-line"
                             ng-model="model.addressSearchText" ng-change="sendAddressToParent()">
                        <div ng-show="model.addressSearchText.length > 0" tabindex="0" class="icon-clear input-icon-end" id="cancelSearchInput" style="cursor: pointer; right: 17px; top: 12px" ng-enter="clearAddressSearchText()" ng-click="clearAddressSearchText()"></div>
                    </td>
                </tr>
                <tr>
                    <td rowspan="2" class="mapAndDescriptionRow">
                        <div id="googleMap"></div>
                        <div class="descriptionDiv" >
                            <label for="locationDescriptionInput"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("DESCRIPTION") %>:</label>
                            <input type="text" id="locationDescriptionInput" style="width: 350px; margin-top: 5px" ng-model="model.locationDescription" ng-disabled="readonly"  placeholder="<%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ADDRESS_DESCRIPTION_PLACEHOLDER")) %>"
                                ng-change="userChangeLocationDescription()" ng-blur="locationDescriptionBlurHandler()" uib-tooltip="<%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("MANUALLY_ENTER_LOCATION_DESCRIPTION")) %>" uib-tooltip-animation="false"
                                uib-tooltip-placement="top" uib-tooltip-append-to-body="false" tooltip-trigger="none" tooltip-is-open="showDescriptionTooltip()"/>
                            <span style="float: right; padding-top: 10px;">
                                <a class="clearLocationLink" ng-click="clearLocation()" ng-if="!readonly" tabindex="0"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("CLEAR_LOCATION") %></a>
                            </span>
                        </div>
                    </td>
                </tr>
            </table>
        <% } else if (MapContainerType == "updateLocationDialog") { %>
                <table style="width: 100%; height: 100%; vertical-align: top;">
                <tr>
                    <td class="searchContainerCell">
                        <div id="search-container" style="display: block;">
                            <input class="places-autocomplete" type="text" id="addressSearchBox" name="Street" placeholder="<%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ADDRESS_SEARCH_PLACEHOLDER")) %>" value="" autocomplete="address-line"
                                 ng-model="model.addressSearchText" ng-change="sendAddressToParent()">
                            <div ng-show="model.addressSearchText.length > 0" tabindex="0" class="icon-clear input-icon-end" id="cancelSearchInput" style="cursor: pointer; right: 17px; top: 12px" ng-enter="clearAddressSearchText()" ng-click="clearAddressSearchText()"></div>
                        </div>
                    </td>
                    <td rowspan="2" class="mapAndDescriptionRow">
                        <div id="googleMap"></div>
                        <div class="descriptionDiv" >
                            <label for="locationDescriptionInput"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("DESCRIPTION") %>:</label>
                            <input type="text" id="locationDescriptionInput" style="width: 350px; margin-top: 5px" ng-model="model.locationDescription" ng-disabled="readonly"  placeholder="<%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ADDRESS_DESCRIPTION_PLACEHOLDER")) %>"
                                ng-change="userChangeLocationDescription()" ng-blur="locationDescriptionBlurHandler()" uib-tooltip="<%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("MANUALLY_ENTER_LOCATION_DESCRIPTION")) %>" uib-tooltip-animation="false"
                                uib-tooltip-placement="top" uib-tooltip-append-to-body="false" tooltip-trigger="none" tooltip-is-open="showDescriptionTooltip()"/>
                            <span style="float: right; padding-top: 10px;">
                                <a class="clearLocationLink" ng-click="clearLocation()" ng-if="!readonly" tabindex="0"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("CLEAR_LOCATION") %></a>
                            </span>
                        </div>
                    </td>
                </tr>
                <% if (MapContainerType == "updateLocationDialog") { %>
                    <tr>
                        <td id="addressListingColumn" class="addressListingColumn">
                            <div id="addressListing" ng-if="entryLocations.length > 0">
                                <div tabindex="0" ng-repeat="addressObj in entryLocations" class="addressListingRow" id="addressListingRow_{{$index}}"
                                     ng-click="_hideDialog(); selectAddress(addressObj, $index)"
                                     ng-keydown="handleAddressRowKeydown($event, addressObj, $index)"
                                     ng-class="{'selectedAddress': addressObj.selected}">
                                    <table style="width: 100%">
                                        <tr>
                                            <td ng-if="addressObj.markerLabel && addressObj.markerLabel.length" class="markerIconRow">
                                                &nbsp;
                                                <div class="markerIcon"></div>
                                                <div class="markerIconLabel">{{addressObj.markerLabel}}</div>
                                            </td>
                                            <td style="width: 100%;" class="overflow-wrap-custom">
                                                <div class="overflow-wrap-custom-content">
                                                    <span ng-if="addressObj.entryName && addressObj.entryName.length">
                                                        <a>{{:: addressObj.entryName}}<br /></a>
                                                    </span>
                                                    <span ng-if="addressObj.locationDescription.length > 0">{{addressObj.locationDescription}}</span>
                                                    <span ng-if="addressObj.locationDescription.length == 0" style="font-style: italic"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("NO_LOCATION_DESCRIPTION") %></span>
                                                </div>
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                            </div>
                        </td>
                    </tr>
                <% } %>
            </table>
        <% } else { %>

            <div id="search-container">
                <input class="places-autocomplete" type="text" id="addressSearchBox" name="Street" placeholder="" value="" autocomplete="address-line" ng-model="model.addressSearchText" ng-change="sendAddressToParent()">

            </div>

            <div id="googleMap"></div>
        <% } %>

        <script async defer src="https://maps.googleapis.com/maps/api/js?key=<%= GoogleMapsJavaScriptApiKey %>&libraries=places&callback=initMap">
        </script>
    
    <%------------------------------------------------------------- ESRI (aka ArcGIS) MAPS -------------------------------------------------------------%>
    <% } else if (MapService == "esri") { %>

    <div class="mapsToolbar" ng-show="showingMapsToolbar">
        
        <div class="navbar">
            <div id="chooseMapDropdown">

       <% if (MapContainerType == "search") { %>
              <ul class="nav navbar-nav dropup">
        <% } else { %>
              <ul class="nav navbar-nav">
        <% } %>

                <li class="dropdown mapsDropdown">
                  <a href="javascript:void(0)" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false" ng-click="initSignin($event)">
                      <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 32 32" class="svg-icon" fill="#777"><path d="M0 0v14h13.99V0H0zm11.99 11.92V12H7.16c.471-.879 1.043-2.027 1.676-2.792.789 1.11 1.676 2.053 3.154 2.712zM5.951 2.336c.119.233.234.475.311.754.361 1.308.857 3.078 1.738 4.752C7.021 8.943 6.15 10.401 5.504 12H1.99V6.225c2.49-.862 3.445-2.79 3.961-3.889zM31.99 0H18v14h13.99V0zm-5.73 12c.01-.25.037-.561.084-.805.029-.761.309-1.917.752-2.108.242-.106.461-.163.644-.214.412-.111.877-.239 1.137-.714.266-.486.143-1.063-.053-1.684.088-.142.445-.284 1.166-.345v5.869h-3.73zm3.73-7.397c-.848.051-1.834.245-2.373.964-.301.402-.377.909-.215 1.429.055.173.084.294.1.376-.053.016-.111.031-.16.045a6.036 6.036 0 0 0-.846.284c-1.486.643-1.646 2.978-1.648 3.311-.033.161-.105.432-.102.989h-2.045c.096-.496.098-.65.08-.83.059-.568.252-3.403-1.559-4.344a2.35 2.35 0 0 1 .383-.109c2.705-.127 3.348-2.492 3.57-3.697.102-.549.672-.849 1.262-1.02h3.553v2.603zm2 13.397H18v14h13.99V18zm-10.084 8.633L23.599 30H19.99V20h.338l4.371 2.661-2.691 3.142a.754.754 0 0 0-.102.83zM23.234 20h6.756v4.113L23.234 20zM0 18v14h13.99V18H0zm11.715 3.108a2.161 2.161 0 0 1-1.689 1.367c-1.225.204-1.838 1.017-2.068 1.849-1.502-.482-2.896-.236-3.859.721-1.141 1.139-1.377 3.014-.57 4.562.045.086.096.253.133.393h-1.67V20h10.01v.127c-.365.515-.27.933-.285.981z"/></svg>
                      <span ng-show="!loadingMaps" class="mapsDropdownText"><%= HttpUtility.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ARCGIS_CHOOSE_MAP")) %></span>
                      <span ng-show="loadingMaps" class="mapsDropdownText"><%= HttpUtility.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("LOADING")) %></span>
                      <span class="caret"></span>
                  </a>
                  <ul class="dropdown-menu pre-scrollable mapsDropdownMenu" style="max-height: 75vh;">
                      <li ng-repeat="customMap in customMaps">
                          <a ng-click="showMap(customMap)" style="cursor: pointer" ng-class="{ 'selectedMap': selectedMapId == customMap.id }"><span class="mapsDropdownItemText">{{customMap.name}}</span>
                              <br />
                              <span class="mapsDropdownItemText lastModifiedText">{{customMap.modified}}</span>&nbsp;
                              <span ng-if="customMap.access == 'private'">
                                  <svg xmlns="http://www.w3.org/2000/svg" width="12" height="12" viewBox="0 0 32 32" class="svg-icon" fill="#646464"><path d="M26 14H6c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h20c1.1 0 2-.9 2-2V16c0-1.1-.9-2-2-2zm0 16H6V16h20v14zM12 10c0-2.205 1.794-4 4-4s4 1.795 4 4v4h2v-4c0-3.309-2.691-6-6-6s-6 2.691-6 6v4h2v-4zm-4 0c0-4.4 3.6-8 8-8s8 3.6 8 8v4h2v-4c0-5.514-4.486-10-10-10S6 4.486 6 10v4h2v-4zm10 12v-2h-2v-2h-2v10h2v-2h2v-2h-2v-2z"/></svg>
                              </span>
                              <span ng-if="customMap.access == 'public'">
                                  <svg xmlns="http://www.w3.org/2000/svg" width="12" height="12" viewBox="0 0 32 32" class="svg-icon" fill="#646464"><path d="M13.643 5.549c-.824.044-.711-.867-.756-1.155 0 0 .31-.222.488-.288.178-.067.756-.067.867.288.109.355.223 1.11-.6 1.155zm2.019 1.798c.488-.354 1.045.023 1.445 0 .398-.021.486-.533.666-.799.178-.268.953-.622.576-.999-.379-.377-2.199-.644-2.664-.045-.238.308-.979 1.156-1.356 1.332s-.178.866.066.91c.246.045.777-.044 1.266-.399zm2.223 2.2c-.133.156.068.49.51.49 0 .333.09.866.533.754s.49-.756-.066-1.111c-.26-.165-.531-.91-.977-.133zm13.412 6.5c0 8.423-6.828 15.25-15.25 15.25S.797 24.47.797 16.047c0-8.422 6.828-15.25 15.25-15.25s15.25 6.828 15.25 15.25zm-15.25 12.81c1.311 0 2.574-.199 3.766-.566a1.616 1.616 0 0 0-.131-.313c-.353-.644-.512-1.954-.156-2.287.354-.334.51-1.199.244-1.422-.266-.221.18-.601.223-.843.246-.912-.244-.955-.998-1.179-.756-.221-1.51.09-2.486.112-.98.021-1.379-1.378-1.49-1.62-.354-.223-.842-.558-.775-1.045.066-.49.51-.91.531-1-.088-.289 0-.82.135-.999.221-.844 1.309-1.399 1.666-1.556.133-.577 1.266-1.132 1.531-1.019.266.11.512.532.934 0 .42-.534.688-.378 1.332-.378.643 0 .842.312 1.043.91.199.6 1.6.687 1.621.556.287-.954 1.088-.223 1.244-.223.934-.065 1.043-.466.934-1.022-.111-.555-1.045-.267-1.156-.51-.086-.192-.289-.622-.4-.4-.109.222-.486.688-.732.065-.244-.621-.932-1.331-1.109-1.221-.268.379-.602.377-.756.267-.621-.467-1.086.023-1.355.289-.266.267-.668.706-1.246.863-.576.154-.955-.245-1.021-.822-.066-.578.447-1.062.959-.797.512.267.953.045.732-.177s-.377-.845-.088-.954c.287-.111.488 0 .977-.667s1.043-.444 1.688-.333c.644.111.467-.955.422-1.155s-.822-.644-.889-.489c-.065.155.111.866-.266 1.045-.379.179-.756-.424-1.067-.778-.312-.354.289-.687.356-.866.178-.644.912-1.177 1.6-.82s.82.089.777-.024c-.358-.422-.346-1.183 0-1.554.215-.231.418-.379.607-.469a12.742 12.742 0 0 0-7.197-2.221c-2.697 0-5.197.842-7.264 2.271.664-.297 2.156-.422 2.195-.115.043.356.043 1.288.353 1.11.266-.134.578-.889 1.289-.355.709.532-.135 1.198-.355 1.554-.223.357-.312.933-1.066.666-.756-.267-.889.089-.934.355s-.531.488-1.154.312c-.623-.178-1.641.797-2.131 1.287-.268.267-2.371.923-2.064-.467.018-.08.037-.141.055-.215a12.738 12.738 0 0 0-1.596 4.625c.594.18 1.832.518 2.051 1.475.266.399.797 1.644 1.332 2.31.857 1.073.27 1.593.355 2.443.443.222 1.109.71 1.775 1.067.666.354 1.156 1.287.135 1.643-.223.178.043 1.022-.4 1.199-.367.146-.869.754-1.334.968 2.293 2.155 5.369 3.487 8.758 3.487zm12.81-12.81c0-.194-.021-.383-.029-.575a4.99 4.99 0 0 1-.975-.151c-.42-.112-.733.332-.533.488.199.154.668.331.711.621.045.289-.443 1.599-.711 2.086-.266.49-.576.533-.733.313-.154-.223-.443-1.31-.777-1.933-.334-.621-.377-.134-.266.267.111.399.621 1.932.777 2.376.645.134.732.2.934.4.197.199-.045.467-.4.976-.355.512-1.621 2.844-1.687 3.265-.031.203.006.516-.014.863a12.765 12.765 0 0 0 3.703-8.996z"/></svg>
                              </span>
                              <span ng-if="customMap.access == 'org'">
                                  <svg xmlns="http://www.w3.org/2000/svg" width="12" height="12" viewBox="0 0 32 32" class="svg-icon" fill="#646464"><path d="M30 28V4H18V2H6v2H2v24H0v2h14v-6h4v6h14v-2h-2zm-20-8H6v-4h4v4zm0-8H6V8h4v4zm8 8h-4v-4h4v4zm0-8h-4V8h4v4zm8 8h-4v-4h4v4zm0-8h-4V8h4v4z"/></svg>
                              </span>
                              <span ng-if="customMap.access == 'shared'">
                                  <svg xmlns="http://www.w3.org/2000/svg" width="12" height="12" viewBox="0 0 32 32" class="svg-icon" fill="#646464"><path d="M16 4a4 4 0 1 1-8 0 4 4 0 0 1 8 0zm-2 8c0-1.543.601-2.936 1.561-4H8c-2.209 0-4 1.793-4 4v8a2 2 0 0 0 2 2h2a2 2 0 0 0 2 2v-4c0-2.766 1.891-5.076 4.44-5.77A5.95 5.95 0 0 1 14 12zm10 0a4 4 0 1 1-8 0 4 4 0 0 1 8 0zm0 4h-8c-2.209 0-4 1.793-4 4v8a2 2 0 0 0 2 2h2a2 2 0 0 0 2 2h4a2 2 0 0 0 2-2h2a2 2 0 0 0 2-2v-8c0-2.207-1.791-4-4-4z"/></svg>
                              </span>
                          </a>
                      </li>
                  </ul>
                </li>
              </ul>
            </div>

            <div ng-show="!loadingMaps && selectedMapId.length > 0">
       <% if (MapContainerType == "search") { %>
              <ul class="nav navbar-nav dropup">
        <% } else { %>
              <ul class="nav navbar-nav">
        <% } %>
                <li class="dropdown layersDropdown">
                  <a href="javascript:void(0)" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false">
                      <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 32 32" class="svg-icon" fill="#777"><path d="M32.047 9.047l-16 9-16-9 16-9zm-16 13.015L1.922 14.117.047 15.172l16 9 16-9-1.875-1.055zm0 5.93L1.922 20.047.047 21.102l16 9 16-9-1.875-1.055z"/></svg>
                      <span class="mapsDropdownText"><%= HttpUtility.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ARCGIS_CHOOSE_LAYERS")) %></span>
                      <span class="caret"></span>
                  </a>
                  <ul class="dropdown-menu layersDropdownMenu" style="max-height: 75vh" ng-class="{'pre-scrollable': customLayers.length > 10}">
                      <li ng-repeat="customLayer in customLayers" ng-style="{'margin-left': (customLayer.indent * 10) + 'px'}">
                          <a ng-click="toggleLayer(customLayer, customLayer.visible, $event);" style="cursor: pointer" title="{{::customLayer.name}}">
                              <input type="checkbox" ng-model="customLayer.visible" ng-click="toggleLayer(customLayer, !customLayer.visible, $event);" >&nbsp;<span class="mapsDropdownItemText">{{customLayer.name}}</span>
                              <span class="mapsDropdownItemText" ng-show="customLayer.modified.length > 0"><br />{{customLayer.modified}}!</span>&nbsp;
                              <span ng-if="customLayer.access == 'private'">
                                  <svg xmlns="http://www.w3.org/2000/svg" width="12" height="12" viewBox="0 0 32 32" class="svg-icon" fill="#646464"><path d="M26 14H6c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h20c1.1 0 2-.9 2-2V16c0-1.1-.9-2-2-2zm0 16H6V16h20v14zM12 10c0-2.205 1.794-4 4-4s4 1.795 4 4v4h2v-4c0-3.309-2.691-6-6-6s-6 2.691-6 6v4h2v-4zm-4 0c0-4.4 3.6-8 8-8s8 3.6 8 8v4h2v-4c0-5.514-4.486-10-10-10S6 4.486 6 10v4h2v-4zm10 12v-2h-2v-2h-2v10h2v-2h2v-2h-2v-2z"/></svg>
                              </span>
                              <span ng-if="customLayer.access == 'public'">
                                  <svg xmlns="http://www.w3.org/2000/svg" width="12" height="12" viewBox="0 0 32 32" class="svg-icon" fill="#646464"><path d="M13.643 5.549c-.824.044-.711-.867-.756-1.155 0 0 .31-.222.488-.288.178-.067.756-.067.867.288.109.355.223 1.11-.6 1.155zm2.019 1.798c.488-.354 1.045.023 1.445 0 .398-.021.486-.533.666-.799.178-.268.953-.622.576-.999-.379-.377-2.199-.644-2.664-.045-.238.308-.979 1.156-1.356 1.332s-.178.866.066.91c.246.045.777-.044 1.266-.399zm2.223 2.2c-.133.156.068.49.51.49 0 .333.09.866.533.754s.49-.756-.066-1.111c-.26-.165-.531-.91-.977-.133zm13.412 6.5c0 8.423-6.828 15.25-15.25 15.25S.797 24.47.797 16.047c0-8.422 6.828-15.25 15.25-15.25s15.25 6.828 15.25 15.25zm-15.25 12.81c1.311 0 2.574-.199 3.766-.566a1.616 1.616 0 0 0-.131-.313c-.353-.644-.512-1.954-.156-2.287.354-.334.51-1.199.244-1.422-.266-.221.18-.601.223-.843.246-.912-.244-.955-.998-1.179-.756-.221-1.51.09-2.486.112-.98.021-1.379-1.378-1.49-1.62-.354-.223-.842-.558-.775-1.045.066-.49.51-.91.531-1-.088-.289 0-.82.135-.999.221-.844 1.309-1.399 1.666-1.556.133-.577 1.266-1.132 1.531-1.019.266.11.512.532.934 0 .42-.534.688-.378 1.332-.378.643 0 .842.312 1.043.91.199.6 1.6.687 1.621.556.287-.954 1.088-.223 1.244-.223.934-.065 1.043-.466.934-1.022-.111-.555-1.045-.267-1.156-.51-.086-.192-.289-.622-.4-.4-.109.222-.486.688-.732.065-.244-.621-.932-1.331-1.109-1.221-.268.379-.602.377-.756.267-.621-.467-1.086.023-1.355.289-.266.267-.668.706-1.246.863-.576.154-.955-.245-1.021-.822-.066-.578.447-1.062.959-.797.512.267.953.045.732-.177s-.377-.845-.088-.954c.287-.111.488 0 .977-.667s1.043-.444 1.688-.333c.644.111.467-.955.422-1.155s-.822-.644-.889-.489c-.065.155.111.866-.266 1.045-.379.179-.756-.424-1.067-.778-.312-.354.289-.687.356-.866.178-.644.912-1.177 1.6-.82s.82.089.777-.024c-.358-.422-.346-1.183 0-1.554.215-.231.418-.379.607-.469a12.742 12.742 0 0 0-7.197-2.221c-2.697 0-5.197.842-7.264 2.271.664-.297 2.156-.422 2.195-.115.043.356.043 1.288.353 1.11.266-.134.578-.889 1.289-.355.709.532-.135 1.198-.355 1.554-.223.357-.312.933-1.066.666-.756-.267-.889.089-.934.355s-.531.488-1.154.312c-.623-.178-1.641.797-2.131 1.287-.268.267-2.371.923-2.064-.467.018-.08.037-.141.055-.215a12.738 12.738 0 0 0-1.596 4.625c.594.18 1.832.518 2.051 1.475.266.399.797 1.644 1.332 2.31.857 1.073.27 1.593.355 2.443.443.222 1.109.71 1.775 1.067.666.354 1.156 1.287.135 1.643-.223.178.043 1.022-.4 1.199-.367.146-.869.754-1.334.968 2.293 2.155 5.369 3.487 8.758 3.487zm12.81-12.81c0-.194-.021-.383-.029-.575a4.99 4.99 0 0 1-.975-.151c-.42-.112-.733.332-.533.488.199.154.668.331.711.621.045.289-.443 1.599-.711 2.086-.266.49-.576.533-.733.313-.154-.223-.443-1.31-.777-1.933-.334-.621-.377-.134-.266.267.111.399.621 1.932.777 2.376.645.134.732.2.934.4.197.199-.045.467-.4.976-.355.512-1.621 2.844-1.687 3.265-.031.203.006.516-.014.863a12.765 12.765 0 0 0 3.703-8.996z"/></svg>
                              </span>
                              <span ng-if="customLayer.access == 'org'">
                                  <svg xmlns="http://www.w3.org/2000/svg" width="12" height="12" viewBox="0 0 32 32" class="svg-icon" fill="#646464"><path d="M30 28V4H18V2H6v2H2v24H0v2h14v-6h4v6h14v-2h-2zm-20-8H6v-4h4v4zm0-8H6V8h4v4zm8 8h-4v-4h4v4zm0-8h-4V8h4v4zm8 8h-4v-4h4v4zm0-8h-4V8h4v4z"/></svg>
                              </span>
                              <span ng-if="customLayer.access == 'shared'">
                                  <svg xmlns="http://www.w3.org/2000/svg" width="12" height="12" viewBox="0 0 32 32" class="svg-icon" fill="#646464"><path d="M16 4a4 4 0 1 1-8 0 4 4 0 0 1 8 0zm-2 8c0-1.543.601-2.936 1.561-4H8c-2.209 0-4 1.793-4 4v8a2 2 0 0 0 2 2h2a2 2 0 0 0 2 2v-4c0-2.766 1.891-5.076 4.44-5.77A5.95 5.95 0 0 1 14 12zm10 0a4 4 0 1 1-8 0 4 4 0 0 1 8 0zm0 4h-8c-2.209 0-4 1.793-4 4v8a2 2 0 0 0 2 2h2a2 2 0 0 0 2 2h4a2 2 0 0 0 2-2h2a2 2 0 0 0 2-2v-8c0-2.207-1.791-4-4-4z"/></svg>
                              </span>
                          </a>
                      </li>
                      <li>
                          <span class="mapsDropdownItemText" ng-show="loadingLayers && customLayers.length == 0">
                              <%= HttpUtility.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("LOADING")) %>
                          </span>
                          <span class="mapsDropdownItemText" ng-show="!loadingLayers && customLayers.length == 0">
                              <%= HttpUtility.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ARCGIS_NO_LAYERS_DEFINED")) %>
                          </span>
                      </li>
                  </ul>
                </li>
              </ul>
            </div>

    <% if (MapContainerType != "properties") { %>

       <% if (MapContainerType == "search") { %>
              <ul class="nav navbar-nav dropup pull-right" id="chooseLayersNavbar" ng-show="ArcGISUsername.length > 0">
        <% } else { %>
              <ul class="nav navbar-nav pull-right" id="chooseLayersNavbar" ng-show="ArcGISUsername.length > 0">
        <% } %>
                <li class="dropdown">
                  <a href="javascript:void(0)" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false">
                      <span class="mapsDropdownText">{{ArcGISUsername}}</span>
                      <span class="caret"></span>
                  </a>
                  <ul class="dropdown-menu">
                      <li>
                          <a ng-click="signOut()" style="cursor: pointer">
                              <span class="mapsDropdownItemText"><%= HttpUtility.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ARCGIS_LOGOUT")) %></span>
                          </a>
                      </li>
                  </ul>
                </li>
              </ul>
        <% } %>
        </div>
    </div>


        <% if (MapContainerType == "updateLocationDialog" || MapContainerType == "import") { %>
            <table style="width: 100%; height: 100%; vertical-align: top; background-color: #FAFAFA">
                <tr>
                    <td class="searchContainerCell">
                        <div id="search-container" style="display: block;"></div>
                    </td>
                    <td rowspan="2" class="mapAndDescriptionRow">

                        <div id="search-container"></div>
                        <div id="esriViewDiv"></div>
                        <div class="descriptionDiv" >
                            <label for="locationDescriptionInput"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("DESCRIPTION") %>:</label>
                            <input type="text" id="locationDescriptionInput" style="width: 350px; margin-top: 5px" ng-model="model.locationDescription" ng-disabled="readonly"  placeholder="<%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("ADDRESS_DESCRIPTION_PLACEHOLDER")) %>"
                                ng-change="userChangeLocationDescription()" ng-blur="locationDescriptionBlurHandler()" uib-tooltip="<%= Server.HtmlEncode(Laserfiche.WebAccess.Resources.StringTable.GetString("MANUALLY_ENTER_LOCATION_DESCRIPTION")) %>" uib-tooltip-animation="false"
                                uib-tooltip-placement="top" uib-tooltip-append-to-body="false" tooltip-trigger="none" tooltip-is-open="showDescriptionTooltip()"/>
                            <span style="float: right; padding-top: 10px;">
                                <a class="clearLocationLink" ng-click="clearLocation()" ng-if="!readonly" tabindex="0"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("CLEAR_LOCATION") %></a>
                            </span>
                        </div>
                    </td>
                </tr>
                <% if (MapContainerType == "updateLocationDialog") { %>
                    <tr>
                        <td id="addressListingColumn" class="addressListingColumn">
                            <div id="addressListing" ng-if="entryLocations.length > 0">
                                <div tabindex="0" ng-repeat="addressObj in entryLocations" class="addressListingRow" id="addressListingRow_{{$index}}"
                                     ng-click="_hideDialog(); selectAddress(addressObj, $index)"
                                     ng-keydown="handleAddressRowKeydown($event, addressObj, $index)"
                                     ng-class="{'selectedAddress': addressObj.selected}">
                                    <table style="width: 100%">
                                        <tr>
                                            <td ng-if="addressObj.markerLabel && addressObj.markerLabel.length" class="markerIconRow">
                                                &nbsp;
                                                <div class="markerIcon"></div>
                                                <div class="markerIconLabel">{{addressObj.markerLabel}}</div>
                                            </td>
                                            <td style="width: 100%;" class="overflow-wrap-custom">
                                                <div class="overflow-wrap-custom-content">
                                                    <span ng-if="addressObj.entryName && addressObj.entryName.length">
                                                        <a>{{:: addressObj.entryName}}<br /></a>
                                                    </span>
                                                    <span ng-if="addressObj.locationDescription.length > 0">{{addressObj.locationDescription}}</span>
                                                    <span ng-if="addressObj.locationDescription.length == 0" style="font-style: italic"><%= Laserfiche.WebAccess.Resources.StringTable.GetString("NO_LOCATION_DESCRIPTION") %></span>
                                                </div>
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                            </div>
                        </td>
                    </tr>
                <% } %>
            </table>
            <% } else { %>

                <div id="search-container"></div>

                <div id="esriViewDiv"></div>
        <% } %>

    <% } %>
</body>
</html>
