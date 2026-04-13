var locationDescription = "";
var searchWidget = null;

var EsriMapsApp = EsriMapsApp || {};

function initMap() {

    EsriMapsApp.Application.Init();

    NotifyParentOfInitialization();
}

var debugMessage = function (msg) {
    if (MapGlobalProperties.DebugMode)
        console.log("EsriMapsApp: " + msg);
}

EsriMapsApp.Application = (function () {

    var _markers = [];
    var _selectedMarkerIdx = -1;
    var _graphicsLayer;
    var _searchGraphicsLayer;
    var _featureLayer;
    var _map = null;
    var _mapView = null;
    var _initialGoTo = null;
    var _initialExtent = null;
    var _markerStartPositions = {};
    var _dialogId = 0;
    var _searchRadiusCircle = null;
    var _searchRadiusInMeters = 0;
    var _draggingGraphic = null;
    var _draggingGraphicOffset = null;
    var _locatorService = null;
    var _boundsChangedTimer = null;
    var _arcGisCredential = null;

    var _setMarkers = null;
    var _createMarker = null;
    var _setBounds = null;
    var _selectMarkerByLabel = null;
    var _selectMarkerByIndex = null;
    var _clearLocation = null;
    var _updateSearchRadius = null;
    var _setSearchRadius = null;
    var _saveLocations = null;
    var _notifyBoundsChanged = null;
    var _showLayer = null;
    var _hideLayer = null;
    var _selectMap = null;
    var _loadItems = null;
    var _signOut = null;
    var _registerCredentials = null;
    var _isTokenExpiredError = null;
    var _handleError = null;
    var _resetMapToDefault = null;

    var _customLayers = [];

    var bwMarker = 'iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAAGXRFWHRTb2Z0d2FyZQBBZG9iZSBJbWFnZVJlYWR5ccllPAAAAyJpVFh0WE1MOmNvbS5hZG9iZS54bXAAAAAAADw/eHBhY2tldCBiZWdpbj0i77u/IiBpZD0iVzVNME1wQ2VoaUh6cmVTek5UY3prYzlkIj8+IDx4OnhtcG1ldGEgeG1sbnM6eD0iYWRvYmU6bnM6bWV0YS8iIHg6eG1wdGs9IkFkb2JlIFhNUCBDb3JlIDUuMC1jMDYwIDYxLjEzNDc3NywgMjAxMC8wMi8xMi0xNzozMjowMCAgICAgICAgIj4gPHJkZjpSREYgeG1sbnM6cmRmPSJodHRwOi8vd3d3LnczLm9yZy8xOTk5LzAyLzIyLXJkZi1zeW50YXgtbnMjIj4gPHJkZjpEZXNjcmlwdGlvbiByZGY6YWJvdXQ9IiIgeG1sbnM6eG1wPSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAvIiB4bWxuczp4bXBNTT0iaHR0cDovL25zLmFkb2JlLmNvbS94YXAvMS4wL21tLyIgeG1sbnM6c3RSZWY9Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC9zVHlwZS9SZXNvdXJjZVJlZiMiIHhtcDpDcmVhdG9yVG9vbD0iQWRvYmUgUGhvdG9zaG9wIENTNSBNYWNpbnRvc2giIHhtcE1NOkluc3RhbmNlSUQ9InhtcC5paWQ6MjI4NkUyMTlEMjcxMTFFMEFFOTVFRTBGMDE2NDc1MDUiIHhtcE1NOkRvY3VtZW50SUQ9InhtcC5kaWQ6MjI4NkUyMUFEMjcxMTFFMEFFOTVFRTBGMDE2NDc1MDUiPiA8eG1wTU06RGVyaXZlZEZyb20gc3RSZWY6aW5zdGFuY2VJRD0ieG1wLmlpZDoyMjg2RTIxN0QyNzExMUUwQUU5NUVFMEYwMTY0NzUwNSIgc3RSZWY6ZG9jdW1lbnRJRD0ieG1wLmRpZDoyMjg2RTIxOEQyNzExMUUwQUU5NUVFMEYwMTY0NzUwNSIvPiA8L3JkZjpEZXNjcmlwdGlvbj4gPC9yZGY6UkRGPiA8L3g6eG1wbWV0YT4gPD94cGFja2V0IGVuZD0iciI/PnmbP0sAAAjSSURBVHja7FtrTBRXFL6zy0ukCtraCFULpGKxP5DgqwZiYw2GYFptiMFGoE2aQBMfVTAxJqXSVkmFWMSWGIk2wUeMbcE2dP3RaEASEAkiFquIUilFQN7gsvKanjM5d3tZF9hlhxHTvcmXeTA7d77vPO65dwZJlmX2f26SUwCnAE4BnAI4BXAK4BTAKYBTAKcATgGcAjgFsPVHkjTtidnKyymAowL4+PgwNzc35uLiomxdXV2Vfb1er2x1Op1yPf9NcXGxP1wTAschIyMj5hsNDg7e7Ovrq5o3b95DOBxBDnh+1qxZ8tDQEEPgsyLgd2aSYz2/ZgLAAyukOXkEJ49bvLaoqMjfw8NjB/S1CY4XjXdvINdgNBoLa2pqsletWvUATg0T8J6ySHpaCODr66uQ517AgeTR2nA+FbwgHqzLDAYDq6ysZOXl5ayzs5MNDw8r1kTrzpw5k61cuZItX76cbd68GS3Penp6zsM9Dm7cuLEOnYSEkOF+8njkNRVg4cKFozyAky8tLd0E25NA3Ds7O5tdvHjR7L5InJPn+ygC3yK2bt3KUlNTmZeXV++tW7c+W7ZsWT50ZwIMcCGmRQ7w9/cf5f43btyQgMgXYKXPS0pKWFpaGlpSISsStgYkjtdAPlCO0QtycnJYVFQUq6+v/y4gIOBr6LIP8BQwRCLIz1WAwMBA5u7urli+urraTB6tfubMmWesbklWPMfJ87Dg+7t372bp6ens9u3bJ5YuXYoidAP6KSysimArL52jww1PdNjgod9H8llZWSwvL2+USyMZjoGBAWX79OlT8z5u+T4/RvJI5PDhwyw5OZkFBwd/cuHChVjoai7AE+CK9niuhVBQUJBi/YqKCsz0lZC0vNFi1izPxeDxzv9uuUXw3/Nkh8jPz2fr1683JiUlJYDAldB9O8AoeIL2IYAC3L17VwJSP8DwFRcdHa3EvEjIkrhlCIj5QSQsjvnYMNQaGhoQxTBa7INT/wA6KBxGJUbNQgA76urq8odQiMvMzGQdHR2KC3O3567NgW5vMpnM+9ztuSCi5UXy2PD6PXv2oOgRkZGRIXDqFYAXwG2yoaBGKSwBgW/7+/t34DjOLcetzTM634peIBY0YmEz0Rj/8OFDTLhFUB98A4f1gBZArzAyaOcBlAjfKygoeCbJ4RYJW3rBWNa2hTy206dPoxegB7yK1biQEO1uDgvQ2toagOVtWVmZ2cKWmZ2TFolbI20LeZpPYI0wOyws7A04nAN4icJAr7UAEhRBofyhRLLidqwYt8ftxXblyhVF7BUrVnABMA94kAB25QIXRz0AZ3a4bWtrUwhYFjxI3hpJy609jYu7ePHihXA420IApqUAWPnp+ENxASzHc2vkHV2JwkQI4uLzzyS4Ux4wTTRPUFMAHReAl61jjeeOWt2y4SwU+tGT5T0oB7hQWI9oFgJARhI9YCxLq0keGyVcHVldJK9tEoRRoAZ3YNpq9gDLDC/uq9Fw1okCwDS5i+JeLyRASUsB2LVr1/7A7dq1a0eRF8VQu61Zs0a5d3l5eaej93JUADk+Pr4BStSmiIiIKSUtNhj+sP7or6+v7xWWzIbHWx+YykpwpLm5+fK2bds0W/GFEhg9r5lK30FaJRqyJ/mpJQB2OJSbm3sKc0BcXJwm5LGvnJycB0TeJCyV2S+CtVJ0IohJkOrw12FKbABPkKEylAVXVBWQ/OSioiL5yJEjOA3+EXAUsB3wDj4DPYtkDy81QgBjz5SRkZED83UjrgRNVTt06BC+ZxgCAe6R1XtpeayPjocnNZ93wAN4LeENePPYsWNfdXd3y0lJSapbPzY2Vq6oqJAhBKrgGFeIcwApgGjsm57BxV5eagjAw+A1wNv5+fkFnZ2dqoqA5K9fvy7v3bsX474QgG52EPAR9kl9e4o1gNYCuNKsDC0Rde7cuUvt7e0yhINDOQFjHkJLIZ+SkoLkDYDzgCzALuyL+pxjuUCqpQB8NEELzAeEAWLggfMaGxtN9+/fl7ds2WI3+ejoaBmmvZj0BmH/JpG/APgegOuBMdTXfOpbN5nQVksAieIPFyYWkVt+GBoamgEh8efjx4/lo0eP2kz+wIEDSryD9R/5+fmVkNufJ/L78d7UxyLq08WyBNZaAC6CGyWjQEA4Pei+mJiYn1paWuSgoKAJyQcEBCjkw8PDcdn7EuAiroKR2++je4ZTH95jLYjaykXt7wP47MyT4hLX7PwwSRUUFHwMZfJb+OJzvHb8+HHW29v7KDk5uZrW/HHC0wZ4BGikpfAWWg7n7wRGJvtmSE0P4F6go8UJb3JRjNONq1ev3t/U1CRDHT+m9UNCQpSEB25fDMc/A3IBXwIS8R50r0V0b3fqS3KE11R8ISIJOcGdlqvwVZYveEGKh4fHuxs2bLD6Qxg9WG1tbUNqaupNsjBa/C9AA6CJ3gSp+nJUbQ+wlhgxHOYBgpcsWfJBXV2dEcLAatYvLi4e9PT0/B21AGQCPgVE4m/pHp7WEp4jvHRs6prMy2RAD8bxnTt36qqqqn7dtWvXMxcnJiaywsJC/Dqkl65/DGgmtNE5E7Ph2wCtp8MTiTBCMzV03Y60tLRTPj4+bdu3bx9FHuYRpuzs7AeU2HCho5XQQb8dYMK3Qy+KAKIQmK2fVFdXN1y9evV0QkKC+aMKnEZD1XhfsH6bQP6Jtbe/ajUtP5PT0eotDo8LQIhfTpw48TKuIEGlaIyIiLhMQx4mvFrC3ySCyd55vq28XJh2TRZCofPs2bMZO3fuTEcBIBzK6HwXxX4rhQF3/SlbY9P6Q0mJvADH8QWlpaX4TcGMdevW/cZfNQLwi7B7ZP0ue190TGcP4G2QJzqDwXCyubl5PlmbWVifV3lT2p7Hp7LinMGXSuW59Ld2KnWbyPqTdv/p/q2wXpgvIPnZdL6bROB1/vCkE840F4B7AYqALzZn0Pl+GvaMjia/F+FrcT3lIDf239cd4hr/sCM3fxEEkITZnF5YYZbVqPhelP8XkMapGZgWAvwrwACIF55pMGldzQAAAABJRU5ErkJggg==';
    var redMarker = 'iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAAGXRFWHRTb2Z0d2FyZQBBZG9iZSBJbWFnZVJlYWR5ccllPAAAAyJpVFh0WE1MOmNvbS5hZG9iZS54bXAAAAAAADw/eHBhY2tldCBiZWdpbj0i77u/IiBpZD0iVzVNME1wQ2VoaUh6cmVTek5UY3prYzlkIj8+IDx4OnhtcG1ldGEgeG1sbnM6eD0iYWRvYmU6bnM6bWV0YS8iIHg6eG1wdGs9IkFkb2JlIFhNUCBDb3JlIDUuMC1jMDYwIDYxLjEzNDc3NywgMjAxMC8wMi8xMi0xNzozMjowMCAgICAgICAgIj4gPHJkZjpSREYgeG1sbnM6cmRmPSJodHRwOi8vd3d3LnczLm9yZy8xOTk5LzAyLzIyLXJkZi1zeW50YXgtbnMjIj4gPHJkZjpEZXNjcmlwdGlvbiByZGY6YWJvdXQ9IiIgeG1sbnM6eG1wPSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAvIiB4bWxuczp4bXBNTT0iaHR0cDovL25zLmFkb2JlLmNvbS94YXAvMS4wL21tLyIgeG1sbnM6c3RSZWY9Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC9zVHlwZS9SZXNvdXJjZVJlZiMiIHhtcDpDcmVhdG9yVG9vbD0iQWRvYmUgUGhvdG9zaG9wIENTNSBNYWNpbnRvc2giIHhtcE1NOkluc3RhbmNlSUQ9InhtcC5paWQ6NTMwODcyNzZEMjdDMTFFMEFFOTVFRTBGMDE2NDc1MDUiIHhtcE1NOkRvY3VtZW50SUQ9InhtcC5kaWQ6NTMwODcyNzdEMjdDMTFFMEFFOTVFRTBGMDE2NDc1MDUiPiA8eG1wTU06RGVyaXZlZEZyb20gc3RSZWY6aW5zdGFuY2VJRD0ieG1wLmlpZDo1MzA4NzI3NEQyN0MxMUUwQUU5NUVFMEYwMTY0NzUwNSIgc3RSZWY6ZG9jdW1lbnRJRD0ieG1wLmRpZDo1MzA4NzI3NUQyN0MxMUUwQUU5NUVFMEYwMTY0NzUwNSIvPiA8L3JkZjpEZXNjcmlwdGlvbj4gPC9yZGY6UkRGPiA8L3g6eG1wbWV0YT4gPD94cGFja2V0IGVuZD0iciI/PpZmvGAAAApoSURBVHja7FsNcFRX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'

    var _init = function () {

        require([
        "esri/Map",
        "esri/views/MapView",
        "esri/geometry/Point",
        "esri/geometry/Circle",
        "esri/Graphic",
        "esri/symbols/SimpleFillSymbol",
        "esri/layers/GraphicsLayer",
        "esri/widgets/Search",
        "esri/tasks/Locator",
        "esri/geometry/support/webMercatorUtils",
        "esri/symbols/TextSymbol",
        "esri/core/watchUtils",
        "esri/Basemap",
        "esri/WebMap",
        "esri/layers/Layer",
        "esri/identity/IdentityManager",
        "esri/identity/OAuthInfo",
        "esri/request",
        "esri/portal/Portal",
        "esri/portal/PortalItem",
        "esri/portal/PortalQueryParams",
        "esri/config",
        "esri/core/urlUtils",
        "esri/widgets/Locate",
        "dojo/domReady!"
        ], function (Map, MapView, Point, Circle, Graphic, SimpleFillSymbol, GraphicsLayer, Search, Locator, webMercatorUtils,
            TextSymbol, watchUtils, Basemap, WebMap, Layer, IdentityManager, OAuthInfo, esriRequest, Portal, PortalItem, PortalQueryParams, esriConfig, urlUtils, Locate) {

            // Set the default token lifetime (default 2 weeks)
            IdentityManager.tokenValidity = MapGlobalProperties.EsriTokenExpirationMinutes;

            // Configure credentials and proxy
            var portalRestUrl = MapGlobalProperties.EsriPortalUrl + "/sharing/rest";
            esriConfig.portalUrl = MapGlobalProperties.EsriPortalUrl;

            _graphicsLayer = new GraphicsLayer();
            _searchGraphicsLayer = new GraphicsLayer();

            // The layers shown on top of the base map
            var baseLayers = [];

            // The order of the layers, to match how they display in the map's configuration
            var layerOrder = [];

            _resetMapToDefault = function () {

                baseLayers.push(_searchGraphicsLayer);
                baseLayers.push(_graphicsLayer);

                _map = new Map({
                    basemap: "streets",
                    center: [0, 0],
                    layers: baseLayers
                });

                if (_mapView)
                    _mapView.map = _map;
            }

            _resetMapToDefault();

            var zoom = 1;

            _mapView = new MapView({
                container: "esriViewDiv",
                map: _map,
                zoom: zoom,
                center: [0, 0]
            });

            //urlUtils.addProxyRule({
            //    urlPrefix: MapGlobalProperties.EsriPortalUrl,
            //    proxyUrl: "./ArcGISProxy/proxy.ashx",
            //    forceProxy: true
            //});

            //urlUtils.addProxyRule({
            //    urlPrefix: MapGlobalProperties.EsriServerUrl,
            //    proxyUrl: "./ArcGISProxy/proxy.ashx",
            //    forceProxy: true
            //});

            // Detext token expiration error
            _isTokenExpiredError = function (error) {
                if (!error)
                    return false;

                var INVALID_TOKEN_ERROR = 498;

                if (error.message == "Invalid token." || (error.details && error.details.httpStatus == INVALID_TOKEN_ERROR))
                    return true;

                if (error.details && error.details.error)
                    if (_isTokenExpiredError(error.details.error))
                        return true;

                return false;
            }

            _handleError = function (ex) {

                if (_isTokenExpiredError(ex)) {
                    // The user really shouldn't ever see this because we use a very long token timeout.
                    // But when they do, sign them out, show the maps toolbar, and attempt to reload the
                    // portal items (which shows the login dialog)

                    _signOut();
                    alert(StringTable['ARCGIS_TOKEN_EXPIRED']);

                    getControllerScope().showMapsToolbar(true);
                    _loadItems();
                    return;
                }

                var msg = "";
                if (ex && ex.message) {
                    msg += ex.message;
                }

                var stack = "";

                if (ex && ex.stack) {
                    stack += "\nCall Stack: " + ex.stack;
                }

                if (msg.length == 0)
                    msg = ex;

                console.error(msg + stack);
                alert("ESRI Maps: " + msg);
            }

            _registerCredentials = function (portalUrl, token, tokenExpires, username, isOriginalPortal) {
                
                if (tokenExpires) {
                    var tokenExpiresMinutes = ((tokenExpires - (new Date).getTime()) / (60 * 1000));
                    console.log("Token expires in " + tokenExpiresMinutes + " minutes");
                }

                if (token && token.length) {

                    IdentityManager.registerToken({
                        token: token,
                        expires: tokenExpires,
                        userId: username,
                        server: portalUrl,
                        //ssl: true // TODO
                    });

                    // The original portal (the one WA is configured to use) can reference secured resources in a DIFFERENT portal,
                    // in which case we just want to register the token and not overwrite the user we are signed in as.
                    if (isOriginalPortal) {
                        _arcGisCredential = IdentityManager.findCredential(portalRestUrl, username);

                        getControllerScope().setArcGISUsername(username);
                    }
                } else {
                    _arcGisCredential = null;
                    getControllerScope().setArcGISUsername("");
                }
            }

            // If the user already signed in and has a valid token, register the credentials immediately. Otherwise wait until they access
            // a secure resource before generating a token or showing the login dialog.
            if (MapGlobalProperties.EsriToken && MapGlobalProperties.EsriToken.length)
                _registerCredentials(MapGlobalProperties.EsriPortalUrl, MapGlobalProperties.EsriToken, MapGlobalProperties.EsriTokenExpires, MapGlobalProperties.EsriUsername, true)

            if (!MapGlobalProperties.ReadOnly && window.location.protocol == 'https:') {
                var locateBtn = new Locate({
                    view: _mapView
                });

                // Add the locate widget
                _mapView.ui.add(locateBtn, {
                    position: "top-left"
                });
            }
            // Wait for map to initialize, then set initial extent
            _mapView.when(function () {
                if (_initialGoTo) {
                    _mapView.goTo(_initialGoTo);
                    _initialGoTo = null;
                }
                if (_initialExtent) {
                    _mapView.extent = _initialExtent;
                    _initialExtent = null;
                }
            });

            _mapView.on("mouse-wheel", function (evt) {
                // prevents zooming with the mouse-wheel event
                evt.stopPropagation();
            });
            
            var showSearchWidget = MapGlobalProperties.MapContainerType != "properties";

            if (showSearchWidget) {
                searchWidget = new Search({
                    view: _mapView,
                    container: "search-container"
                });

                searchWidget.on("search-complete", function (event) {
                    // The results are stored in the event Object[]
                    if (event && event.results && event.results.length == 1) {
                        try {
                            locationDescription = event.searchTerm;
                            var srcIndex = event.results[0].sourceIndex;
                            if (event.results[0].results.length > 0) {
                                var searchResult = event.results[0].results[srcIndex];
                                var lat = searchResult.extent.center.latitude;
                                var lng = searchResult.extent.center.longitude;

                                var resetZoom = true;
                                var centerOnMarker = true;

                                _newLocationSpecified(_getSelectedMarker(), lat, lng, resetZoom, centerOnMarker);
                            }

                        } catch (ex) {
                            _handleError(ex);
                        }
                    }
                });

                searchWidget.on("select-result", function (event) {
                    if (event && event.result && event.result.name) {
                        try {
                            locationDescription = event.result.name;
                            var lat = event.result.extent.center.latitude;
                            var lng = event.result.extent.center.longitude;

                            var resetZoom = true;
                            var centerOnMarker = true;

                            _newLocationSpecified(_getSelectedMarker(), lat, lng, resetZoom, centerOnMarker);
                        } catch (ex) {
                            _handleError(ex);
                        }
                    }
                });
            }

            _mapView.on("click", function (evt) {

                try {
                    if ((MapGlobalProperties.MapContainerType == "properties") || MapGlobalProperties.ReadOnly)
                        return;

                    var screenPoint = {
                        x: evt.x,
                        y: evt.y
                    };

                    _mapView.hitTest(screenPoint).then(function (response) {
                        try {

                            for (var i = 0; i < response.results.length; i++) {
                                var graphic = response.results[i].graphic;
                                if (graphic && graphic.attributes && graphic.attributes['markerType']) {

                                    var markerLabel = graphic.attributes['markerLabel'];

                                    _markerClickHandler(markerLabel);
                                }
                            }
                        } catch (ex) {
                            _handleError(ex);
                        }
                    })
                } catch (ex) {
                    _handleError(ex);
                }
            })

            _mapView.on("drag", function (evt) {

                try {
                    if ((MapGlobalProperties.MapContainerType == "properties") || MapGlobalProperties.ReadOnly)
                        return;

                    var screenPoint = {
                        x: evt.x,
                        y: evt.y
                    };

                    if (evt.action == "start") {

                        // begin a new drag
                        _mapView.hitTest(screenPoint).then(function (response) {

                            // Find the pin being dragged (skipping other graphics like the search radius circle)
                            for (var i = 0; i < response.results.length; i++) {
                                var graphic = response.results[i].graphic;
                                if (graphic && graphic.attributes && graphic.attributes['markerType']) {
                                    _draggingGraphic = graphic;
                                }
                            }

                            if (_draggingGraphic) {

                                evt.stopPropagation();

                                _mapView.popup.close();

                                var markerLabel = _draggingGraphic.attributes['markerLabel'];

                                _removeMarkerByLabel(markerLabel);

                                _markerStartPositions[markerLabel] = {
                                    latitude: _draggingGraphic.attributes.latitude,
                                    longitude: _draggingGraphic.attributes.longitude
                                };

                                var mapPoint = _mapView.toMap({ x: evt.x, y: evt.y });

                                // Store the offset between the marker's geolocation and where the user actually clicked, 
                                // to smoothly repositioning the marker during the drag
                                _draggingGraphicOffset = {
                                    longitude: _draggingGraphic.geometry.longitude - mapPoint.longitude,
                                    latitude: _draggingGraphic.geometry.latitude - mapPoint.latitude
                                }
                            
                                var marker = _createMarker(_draggingGraphic.geometry.latitude, _draggingGraphic.geometry.longitude, markerLabel, true, false, true);
                                _markers.push(marker);
                            }
                        });
                    } else if (evt.action == "update") {

                        // update an in-progress drag
                        if (_draggingGraphic) {

                            evt.stopPropagation();

                            var markerLabel = _draggingGraphic.attributes['markerLabel'];

                            _removeMarkerByLabel(markerLabel);

                            var mapPoint = _mapView.toMap({ x: evt.x, y: evt.y });
                            var latitude = mapPoint.latitude + _draggingGraphicOffset.latitude;
                            var longitude = mapPoint.longitude + _draggingGraphicOffset.longitude;

                            var marker = _createMarker(latitude, longitude, markerLabel, true, false, true);
                            _markers.push(marker);
                        }
                    } else if (evt.action == "end") {

                        // complete a drag operation.
                        if (_draggingGraphic) {

                            evt.stopPropagation();

                            var mapPoint = _mapView.toMap({
                                x: evt.x,
                                y: evt.y
                            });

                            var resetZoom = false;
                            var centerOnMarker = false;

                            var latitude = mapPoint.latitude + _draggingGraphicOffset.latitude;
                            var longitude = mapPoint.longitude + _draggingGraphicOffset.longitude;

                            var markerLabel = _draggingGraphic.attributes['markerLabel'];
                            var marker = null;

                            for (var i = 0; i < _markers.length; i++) {
                                if (markerLabel == _getMarkerLabelText(_markers[i]))
                                    marker = _markers[i];
                            }

                            _newLocationSpecified(marker, latitude, longitude, resetZoom, centerOnMarker);

                            _draggingGraphic = null;
                        }
                    }
                } catch (ex) {
                    _handleError(ex);
                }
            });
            
            _notifyBoundsChanged = function () {

                // only the advanced search dialog cares about the bounds changing
                if (MapGlobalProperties.MapContainerType != "search")
                    return;

                if (_boundsChangedTimer)
                    clearTimeout(_boundsChangedTimer);

                _boundsChangedTimer = setTimeout(function () {
                    sendMessageToParent("MapViewer_BoundsChanged", {
                        GeoBounds: _getMapBounds()
                    });
                }, 500);
            }

            watchUtils.whenTrue(_mapView, "stationary", function () {
                _notifyBoundsChanged();
            });
            
            var _showingDialog = function (showing) {
                sendMessageToParent("MapViewer_ShowingDialog", { showing: showing });
            }

            var _hideDialog = function () {
                _showingDialog(false);
                var dialog = $("#dialog-confirm").dialog();
                if (dialog)
                    $(dialog).dialog('close');
            }

            var _getMarkerLabelText = function (marker) {
                if (marker && marker.label && marker.label.length)
                    return marker.label;

                return "";
            }

            var _getSelectedMarker = function () {
                var selectedMarker = null;
                if (_selectedMarkerIdx >= 0 && _selectedMarkerIdx < _markers.length)
                    selectedMarker = _markers[_selectedMarkerIdx];

                return selectedMarker;
            }

            var _resetMarkerPositions = function () {
                debugMessage("_resetMarkerPositions");

                try {
                    _hideDialog();

                    for (var i = 0; i < _markers.length; i++) {
                        var markerLabel = _getMarkerLabelText(_markers[i]);
                        if (_markerStartPositions[markerLabel]) {
                            _removeMarkerByLabel(markerLabel);
                            var markerGeography = _markerStartPositions[markerLabel];
                            var marker = _createMarker(markerGeography.latitude, markerGeography.longitude, markerLabel, true, false);
                            _markers.push(marker);
                        }
                    }

                    _markerStartPositions = {};
                } catch (ex) {
                    _handleError(ex);
                }
            }

            var _allEntriesMatchLocations = function () {
                if (_markers.length == 0) {
                    return true;
                } else if (_markers.length == 1) {
                    return !getControllerScope().hasEntryWithoutLocation();
                } else {
                    return false;
                }
            }

            var _newLocationSpecified = function (marker, lat, lng, resetZoom, centerOnMarker) {
                debugMessage("_newLocationSpecified");

                if (MapGlobalProperties.MapContainerType != "updateLocationDialog") {

                    if (!marker) {
                        _deleteAllMarkers();

                        marker = _createMarker(lat, lng, "", true);
                        _markers.push(marker);
                    }

                    _updateLocations("", lat, lng, resetZoom, centerOnMarker);
                    return;
                }

                try {
                    if (getControllerScope().getEntryCount() == 1) {
                        _deleteAllMarkers();

                        marker = _createMarker(lat, lng, "1", true);
                        _markers.push(marker);

                        getControllerScope().markerUpdated("", "1");

                        _updateLocations("1", lat, lng, resetZoom, centerOnMarker);
                    } else {

                        var curDialogId = _dialogId;

                        if (marker && marker.label && (marker.label.length > 0) && (!_allEntriesMatchLocations())) {
                            _showingDialog(true);
                            var text = StringTable["APPLY_LOCATION_TO_ONE_OR_ALL"];
                            $("#dialog-confirm-text").text(text);

                            $("#dialog-confirm").dialog({
                                title: StringTable["UPDATE_LOCATION"],
                                resizable: false,
                                height: "auto",
                                width: 600,
                                buttons: {
                                    "UPDATE_THIS_ENTRY": {
                                        text: StringTable["UPDATE_THIS_ENTRY"],
                                        click: function () {
                                            _showingDialog(false);
                                            $(this).dialog("close");

                                            if (curDialogId == _dialogId) {
                                                _updateLocations(marker.label, lat, lng, resetZoom, centerOnMarker);
                                            }
                                        }
                                    },
                                    "UPDATE_ALL_ENTRIES": {
                                        text: StringTable["UPDATE_ALL_ENTRIES"],
                                        click: function () {
                                            _showingDialog(false);
                                            $(this).dialog("close");
                                            if (curDialogId == _dialogId) {

                                                _deleteAllMarkers();

                                                marker = _createMarker(lat, lng, "1", true);
                                                _markers.push(marker);

                                                getControllerScope().markerUpdated("", "1");

                                                _updateLocations("1", lat, lng, resetZoom, centerOnMarker);
                                            }
                                        }
                                    },
                                    "CANCEL": {
                                        text: StringTable["CANCEL"],
                                        click: function () {
                                            _resetMarkerPositions();
                                            _showingDialog(false);
                                            $(this).dialog("close");
                                        }
                                    }
                                }
                            });
                        } else {
                            _showingDialog(true);
                            var text = StringTable["APPLY_LOCATION_TO_ALL"];
                            $("#dialog-confirm-text").text(text);

                            $("#dialog-confirm").dialog({
                                title: StringTable["UPDATE_LOCATION"],
                                resizable: false,
                                height: "auto",
                                width: 600,
                                buttons: {
                                    "UPDATE_THIS_ENTRY": {
                                        text: StringTable["UPDATE_THIS_ENTRY"],
                                        click: function () {
                                            _showingDialog(false);
                                            $(this).dialog("close");
                                            if (curDialogId == _dialogId) {

                                                _deleteAllMarkers();

                                                marker = _createMarker(lat, lng, "1", true);
                                                _markers.push(marker);

                                                getControllerScope().markerUpdated("", "1");

                                                _updateLocations("1", lat, lng, resetZoom, centerOnMarker);
                                            }
                                        }
                                    },
                                    "CANCEL": {
                                        text: StringTable["CANCEL"],
                                        click: function () {
                                            _showingDialog(false);
                                            _resetMarkerPositions();
                                            $(this).dialog("close");
                                        }
                                    }
                                }
                            });
                        }
                    }
                } catch (ex) {
                    _handleError(ex);
                }
            }

            var _updateLocations = function (labelText, lat, lng, resetZoom, centerOnMarker) {
                debugMessage("_updateLocations");

                try {

                    _markerStartPositions = {};

                    var latlng = { lat: lat, lng: lng };

                    if (!_locatorService) {
                        _locatorService = new Locator("http://geocode.arcgis.com/arcgis/rest/services/World/GeocodeServer");
                    }

                    _locatorService.locationToAddress(new Point(lng, lat, _map.spatialReference), 100).then(function (result) {
                        try {
                            locationDescription = result.address;

                            if (searchWidget)
                                searchWidget.searchTerm = result.address;

                            var formatted_address = result.address;

                            getControllerScope().updateSearchText(formatted_address);

                            getControllerScope().locationUpdated(labelText, formatted_address);

                            if (_allEntriesMatchLocations())
                                getControllerScope().newGeocodeFormattedAddress(formatted_address);

                            _updateSearchRadius();

                            if (MapGlobalProperties.MapContainerType != "updateLocationDialog") {
                                var selectedMarkerIndex = _markers.length - 1;
                                _saveGeoLocation(selectedMarkerIndex)
                            }

                            _saveLocations();
                        } catch (ex) {
                            _handleError(ex);
                        }

                    }, function (ex) {
                        window.alert(StringTable["ADDRESS_LOOKUP_FAILED"] + " " + ex);
                    })
                } catch (ex) {
                    _handleError(ex);
                }
            }

            var _removeMarkerByLabel = function (labelText) {
                debugMessage("_removeMarkerByLabel " + labelText);

                for (var i = 0; i < _markers.length; i++) {
                    if (_markers[i].label == labelText) {
                        for (var j = 0; j < _markers[i].graphics.length; j++) {
                            _graphicsLayer.remove(_markers[i].graphics[j]);
                        }
                        _markers.splice(i, 1);
                        break;
                    }
                }
            }

            var _markerClickHandler = function (labelText) {
                debugMessage("_markerClickHandler");

                try {
                    _resetMarkerPositions();

                    getControllerScope().selectAddressByLabel(labelText);

                    for (var i = 0; i < _markers.length; i++) {
                        var selected = _getMarkerLabelText(_markers[i]) == labelText;

                        var draggable = selected && !MapGlobalProperties.ReadOnly;

                        _updateMarker(i, draggable, !selected);
                    }
                } catch (ex) {
                    _handleError(ex);
                }
            }

            _createMarker = function (latitude, longitude, labelText, draggable, disabledIcon) {
                if (!labelText)
                    labelText = "";

                debugMessage("_createMarker " + latitude + "," + longitude + " (" + labelText + ")");

                var inPoint = new Point(longitude, latitude, _map.spatialReference);
                var graphics = [];

                var symbolIconAttrs = {
                    type: "picture-marker",  // autocasts as new PictureMarkerSymbol()
                    url: ("data:image/png;base64," + (disabledIcon ? bwMarker : redMarker) + ""),
                    width: "64px",
                    height: "64px",
                    yoffset: "24px"
                };

                var markerSymbolGraphic = new Graphic(inPoint, symbolIconAttrs);
                markerSymbolGraphic.attributes = {
                    'markerLabel': labelText,
                    markerType: 'LFMapViewerMarker',
                    latitude: latitude,
                    longitude: longitude
                };

                graphics.push(markerSymbolGraphic)
                _graphicsLayer.add(markerSymbolGraphic);

                if (labelText && labelText.length) {
                    var labelTextIconAttrs = {
                        type: "text", // autocasts as new TextSymbol()
                        color: "#ffffff",
                        text: labelText,
                        font: { // autocasts as new Font()
                            size: 16,
                            family: "Arial",

                        },
                        yoffset: "16px"
                    };

                    var labelTextGraphic = new Graphic(inPoint, labelTextIconAttrs);
                    labelTextGraphic.attributes = {
                        'markerLabel': labelText,
                        markerType: 'LFMapViewerMarker',
                        latitude: latitude,
                        longitude: longitude
                    };

                    graphics.push(labelTextGraphic);
                    _graphicsLayer.add(labelTextGraphic);
                }

                return {
                    label: labelText,
                    graphics: graphics,
                    latitude: latitude,
                    longitude: longitude
                };
            }

            var _updateMarker = function (markerIndex, draggable, disabledIcon) {
                debugMessage("_updateMarker");

                try {
                    var markerToUpdate = _markers[markerIndex];
                    _removeMarkerByLabel(markerToUpdate.label);

                    var updatedMarker = _createMarker(markerToUpdate.latitude, markerToUpdate.longitude, markerToUpdate.label, draggable, disabledIcon);
                    _markers.splice(markerIndex, 0, updatedMarker);

                } catch (ex) {
                    _handleError(ex);
                }
            }

            var updateAddress = function(newAddress) {
                locationDescription = newAddress;

                if (searchWidget)
                    searchWidget.searchTerm = newAddress;
            }

            var _deleteAllMarkers = function () {
                debugMessage("_deleteAllMarkers");

                try {
                    _graphicsLayer.removeAll();

                    _markers = [];

                    _updateSearchRadius();

                } catch (ex) {
                    _handleError(ex);
                }
            }

            var _getMapBounds = function () {
                debugMessage("_getMapBounds");

                try {
                    var mapExtent = _mapView.extent;
                    if (!mapExtent)
                        return null;

                    var northEast = webMercatorUtils.xyToLngLat(mapExtent.xmax, mapExtent.ymax);
                    var southWest = webMercatorUtils.xyToLngLat(mapExtent.xmin, mapExtent.ymin);

                    var geoBounds = {
                        east: Math.min(northEast[0], 179),
                        west: Math.max(southWest[0], -179),
                        north: Math.min(northEast[1], 89),
                        south: Math.max(southWest[1], -89)
                    }

                    return geoBounds;

                } catch (ex) {
                    _handleError(ex);
                }
            }

            var _getElementText = function (elementId) {
                try {

                    var elementObj = document.getElementById(elementId);
                    if (elementObj && elementObj.value && elementObj.value.length)
                        return elementObj.value;

                    return "";

                } catch (ex) {
                    _handleError(ex);
                }
            }

            var _saveGeoLocation = function (markerIndex) {
                debugMessage("_saveGeoLocation");

                try {

                    var addressSearchText = _getElementText('addressSearchBox');
                    var locationDescriptionText = _getElementText('locationDescriptionInput');

                    var distance = null;
                    var distanceUnits = "mi";

                    try {
                        var distancePicker = $("#distancePicker");
                        distance = distancePicker.val();
                    } catch (ex) {
                        console.log(ex);
                    }

                    if (!markerIndex)
                        markerIndex = 0;

                    var location = null;
                    if (markerIndex >= 0 && markerIndex < _markers.length)
                        location = { lng: _markers[markerIndex].longitude, lat: _markers[markerIndex].latitude };
                    else
                        location = { lng: 0, lat: 0 };

                    sendMessageToParent("MapViewer_LocationUpdated", {
                        Location: location,
                        AddressSearchText: addressSearchText,
                        LocationDescription: locationDescriptionText,
                        Distance: distance,
                        DistanceUnits: distanceUnits,
                        GeoBounds: _getMapBounds()
                    });
                } catch (ex) {
                    _handleError(ex);
                }
            }

            _saveLocations = function () {
                debugMessage("_saveLocations");

                try {
                    var entryLocations = [];

                    if (_markers.length > 0) {
                        for (var i = 0; i < _markers.length; i++) {
                            var labelText = _getMarkerLabelText(_markers[i]);

                            var entryInfos = getControllerScope().getEntryInfosByLabel(labelText);
                            for (var j = 0; j < entryInfos.length; j++) {
                                entryInfos[j].Location = { lat: _markers[i].latitude, lng: _markers[i].longitude };
                                entryLocations.push(entryInfos[j]);
                            }
                        }
                    } else {
                        var entryInfos = getControllerScope().getEntryInfosByLabel("");
                        for (var j = 0; j < entryInfos.length; j++) {
                            entryInfos[j].Location = { lat: 0, lng: 0 };
                            entryLocations.push(entryInfos[j]);
                        }
                    }

                    if (entryLocations.length > 0)
                        sendMessageToParent("MapViewer_EntryLocationsUpdated", { EntryLocations: entryLocations });
                } catch (ex) {
                    _handleError(ex);
                }
            }

            _setMarkers = function (markers, entryLocations) {
                debugMessage("_setMarkers");

                try {

                    _deleteAllMarkers();

                    if (!markers)
                        markers = [];

                    var locationDescription = null;
                    var locationDescriptionsMatch = true;

                    for (var i = 0; i < markers.length; i++) {

                        var draggable = !MapGlobalProperties.ReadOnly;
                        var markerLabel = markers[i].markerLabel || "";
                        var marker = _createMarker(markers[i].latitude, markers[i].longitude, markerLabel, draggable);
                        _markers.push(marker);
                    }

                    if (entryLocations) {
                        for (var i = 0; i < entryLocations.length; i++) {
                            if (locationDescription == null)
                                locationDescription = entryLocations[i].locationDescription;
                            else if (entryLocations[i].locationDescription != locationDescription)
                                locationDescriptionsMatch = false;
                        }

                        getControllerScope().updateEntryLocations(entryLocations);
                    }

                    if (locationDescription == null) {

                        for (var i = 0; i < markers.length; i++) {
                            if (locationDescription == null)
                                locationDescription = markers[i].locationDescription;
                            else if (markers[i].locationDescription != locationDescription)
                                locationDescriptionsMatch = false;
                        }
                    }

                    if (!MapGlobalProperties.ReadOnly) {
                        if (entryLocations && entryLocations.length == 1)
                            getControllerScope().selectAddressByIndex(0);
                        else if (markers.length == 1)
                            _selectMarkerByIndex(0);
                    }

                    if (locationDescriptionsMatch)
                        getControllerScope().initializeLocationDescription(locationDescription);

                    if (markers.length > 1) {

                        var xMin, yMin, xMax, yMax;

                        for (var i = 0; i < markers.length; i++) {
                            if (i == 0) {
                                xMin = markers[i].longitude;
                                xMax = markers[i].longitude;
                                yMin = markers[i].latitude;
                                yMax = markers[i].latitude;
                            } else {
                                xMin = Math.min(xMin, markers[i].longitude);
                                xMax = Math.max(xMax, markers[i].longitude);
                                yMin = Math.min(yMin, markers[i].latitude);
                                yMax = Math.max(yMax, markers[i].latitude);
                            }
                        }

                        var boundingBoxWidth = 0.05;

                        var extentParams = {
                            xmin: xMin - (boundingBoxWidth / 2),
                            ymin: yMin - (boundingBoxWidth / 2),
                            xmax: xMax + (boundingBoxWidth / 2),
                            ymax: yMax + (boundingBoxWidth / 2)
                        }

                        if (_mapView.ready)
                            _mapView.extent = extentParams;
                        else
                            _initialExtent = extentParams;

                    } else if (markers.length == 1) {
                        var boundingBoxWidth = 0.05;

                        var extentParams = {
                            xmin: markers[0].longitude - (boundingBoxWidth / 2),
                            ymin: markers[0].latitude - (boundingBoxWidth / 2),
                            xmax: markers[0].longitude + (boundingBoxWidth / 2),
                            ymax: markers[0].latitude + (boundingBoxWidth / 2)
                        }

                        if (_mapView.ready)
                            _mapView.extent = extentParams;
                        else
                            _initialExtent = extentParams;

                    } else if (markers.length == 0) {
                        var goToParams = {
                            zoom: 1
                        }

                        if (_mapView.ready)
                            _mapView.goTo(goToParams);
                        else
                            _initialGoTo = goToParams;
                    }

                    _updateSearchRadius();

                } catch (ex) {
                    _handleError(ex);
                }
            }

            _setBounds = function (bounds) {
                debugMessage("_setBounds");

                try {
                    var extentParams = {
                        xmin: bounds.west,
                        ymin: bounds.south,
                        xmax: bounds.east,
                        ymax: bounds.north
                    }

                    if (_mapView.ready)
                        _mapView.extent = extentParams;
                    else
                        _initialExtent = extentParams;
                } catch (ex) {
                    _handleError(ex);
                }
            }

            _selectMarkerByLabel = function (selectedLabel, locationDescription) {
                debugMessage("_selectMarkerByLabel");

                try {
                    for (var i = 0; i < _markers.length; i++) {
                        var selected = _getMarkerLabelText(_markers[i]) == selectedLabel;
                        if (selected) {
                            _selectMarkerByIndex(i, locationDescription);
                            break;
                        }
                    }
                } catch (ex) {
                    _handleError(ex);
                }
            }

            _selectMarkerByIndex = function (markerIndex, locationDescription) {
                debugMessage("_selectMarkerByIndex");

                if (!locationDescription)
                    locationDescription = "";

                try {
                    _selectedMarkerIdx = -1;

                    var selectedMarkerPosition = null;

                    // Update the deselected markers first so they are at the bottom of the graphics list
                    for (var i = 0; i < _markers.length; i++) {
                        var selected = i == markerIndex;
                        var curMarker = _markers[i];

                        if (!selected)
                            _updateMarker(i, draggable, !selected);
                    }

                    // Update the selected marker last so it is on top of the graphics list
                    for (var i = 0; i < _markers.length; i++) {
                        var selected = i == markerIndex;
                        var curMarker = _markers[i];

                        if (selected) {
                            _selectedMarkerIdx = i;

                            var draggable = selected && !MapGlobalProperties.ReadOnly;

                            _updateMarker(i, draggable, !selected);

                            selectedMarkerPosition = { lat: curMarker.latitude, lng: curMarker.longitude };
                        }
                    }

                    var locationDescriptionInput = document.getElementById("locationDescriptionInput");
                    if (locationDescriptionInput)
                        locationDescriptionInput.value = locationDescription;

                    if (_selectedMarkerIdx != -1 && _markers.length > 1)
                        _saveGeoLocation(_selectedMarkerIdx);
                } catch (ex) {
                    _handleError(ex);
                }
            }

            _clearLocation = function () {
                debugMessage("_clearLocation");

                try {

                    _setMarkers(null);

                    getControllerScope().updateSearchText("");

                    var locationDescriptionInput = document.getElementById('locationDescriptionInput');
                    if (locationDescriptionInput)
                        locationDescriptionInput.value = "";

                    getControllerScope().markerUpdated("", "");

                    _saveGeoLocation();
                    _saveLocations();
                } catch (ex) {
                    _handleError(ex);
                }
            }

            _updateSearchRadius = function () {
                debugMessage("_updateSearchRadius");

                try {
                    if (_searchRadiusCircle) {
                        _searchGraphicsLayer.remove(_searchRadiusCircle);
                        _searchRadiusCircle = null;
                    }

                    if (_markers.length == 1 && _searchRadiusInMeters > 0) {
                        debugMessage("_updateSearchRadius " + _searchRadiusInMeters);

                        var fillSymbol = new SimpleFillSymbol({
                            color: [23, 125, 147, 0.15],
                            style: "solid",
                            outline: { color: [23, 125, 147, 0.3], width: 2 }
                        });

                        var inPoint = new Point(_markers[0].longitude, _markers[0].latitude, _map.spatialReference);

                        var searchRadiusCircle = new Circle({ radiusUnit: "meters",
                            radius: _searchRadiusInMeters,
                            center: inPoint,
                        });

                        _searchRadiusCircle = new Graphic(searchRadiusCircle, fillSymbol);
                        _searchGraphicsLayer.add(_searchRadiusCircle);

                        var extentParams = searchRadiusCircle.extent.clone();
                        extentParams.expand(1.5);

                        if (_mapView.ready)
                            _mapView.extent = extentParams;
                        else
                            _initialExtent = extentParams;
                    }
                } catch (ex) {
                    _handleError(ex);
                }
            }

            _setSearchRadius = function (radiusInMeters) {
                debugMessage("_setSearchRadius");

                try {
                    _searchRadiusInMeters = parseInt(radiusInMeters);

                    _updateSearchRadius();
                } catch (ex) {
                    _handleError(ex);
                }
            }

            // Layers can have multiple id properties. the id from the arcgis portal item is the "correct" id but we don't always have access to it
            var getLayerId = function (layerDef) {
                var layerId = layerDef.id;

                if (layerDef.portalItem)
                    layerId = layerDef.portalItem.id;

                return layerId;
            }

            // Compare two layer definitions and return whether they represent the same layer (id and/or url match)
            var layersMatch = function (layer1, layer2) {
                var existingId = getLayerId(layer1);
                var newId = getLayerId(layer2);

                var existingUrl = layer1.url;
                var newUrl = layer2.url;

                // "Parsed url" property takes priority over the normal layer url
                if (layer1.parsedUrl && layer1.parsedUrl.length)
                    existingUrl = layer1.parsedUrl;

                if (layer2.parsedUrl && layer2.parsedUrl.length)
                    newUrl = layer2.parsedUrl;

                var match = false;

                if (existingId && existingId.length && existingId == newId)
                    match = true;
                else if (existingUrl && existingUrl.length && existingUrl == newUrl)
                    match = true;

                return match;
            }

            // Load a layer from its URL. This is less reliable than looking up by ID.
            var _lookupLayerByUrl = function (layerDef, callback) {
                Layer.fromArcGISServerUrl({
                    url: layerDef.url
                }).then(callback, _handleError);
            }

            // Load a layer by ID. if this fails, fall back on looking up by URL.
            var _lookupLayer = function (layerDef, callback) {
                return Layer.fromPortalItem({
                    portalItem: {
                        id: layerDef.id
                    }
                }).then(callback, function (ex) {
                    if (layerDef.url && layerDef.url.length) {
                        // ID failed, try by url
                        _lookupLayerByUrl(layerDef, callback);
                    } else {
                        _handleError(ex);
                    }
                });
            }

            // Displays a layer on the map. For base layers, manually add a layer to the visible map. For sublayers, toggle their visibility on.
            _showLayer = function (layerDef) {

                debugMessage("_showLayer " + layerDef.name);

                if (layerDef.parentLayerDef) {
                    // For sublayers, we need to find the visible ancestor layer and toggle visibility on the child

                    var parentLayerDef = layerDef.parentLayerDef;
                    while (parentLayerDef && parentLayerDef.parentLayerDef)
                        parentLayerDef = parentLayerDef.parentLayerDef;

                    var makeVisible = function () {
                        for (var i = 0; i < _customLayers.length; i++) {
                            if (_customLayers[i].findSublayerById) {
                                var sublayer = _customLayers[i].findSublayerById(layerDef.id);
                                if (sublayer) {
                                    sublayer.visible = true; // This causes the sublayer to display
                                    return true;
                                }
                            }
                        }
                        return false;
                    };

                    // if we can't make ourselves visible now, make our parent visible and try again
                    if (!makeVisible() && parentLayerDef && parentLayerDef !== layerDef) {
                        var promise = _showLayer(parentLayerDef);
                        if (promise && promise.then)
                            promise.then(makeVisible);
                    }

                } else {

                    // After loading the portal item for a base layer, add it to the map view
                    var addLayerToMap = function (newLayer) {
                        try {
                            debugMessage("addLayerToMap " + layerDef.name);

                            var tmpCustomLayers = [];

                            // Filter the existing layer list to avoid adding duplicates
                            for (var i = 0; i < _customLayers.length; i++) {
                                if (!layersMatch(_customLayers[i], newLayer))
                                    tmpCustomLayers.push(_customLayers[i]);
                            }

                            if (layerDef.opacity)
                                newLayer.opacity = layerDef.opacity;

                            tmpCustomLayers.push(newLayer);

                            // Sort the layers as they are in the map definition
                            var newCustomLayers = [];

                            var sortedLayers = [];
                            for (var j = 0; j < layerOrder.length; j++) {
                                for (var i = 0; i < tmpCustomLayers.length; i++) {

                                    var layerSortId = getItemSortId(tmpCustomLayers[i]);

                                    if (layerSortId == layerOrder[j]) {
                                        newCustomLayers.push(tmpCustomLayers[i]);
                                        tmpCustomLayers.splice(i, 1); // remove this item from the temp layer list
                                        break;
                                    }
                                }
                            }

                            // Any leftover layers somehow couldn't be found in the sort order. Note an error in the console and add them to the top of the map.
                            if (tmpCustomLayers.length > 0) {
                                debugMessage("Error sorting the following layers:");
                                for (var i = 0; i < tmpCustomLayers.length; i++) {
                                    var layerSortId = getItemSortId(tmpCustomLayers[i]);
                                    debugMessage("    " + layerSortId);

                                    newCustomLayers.push(tmpCustomLayers[i]);
                                }
                            }

                            _customLayers = newCustomLayers;

                            baseLayers = [];
                            for (var i = 0; i < _customLayers.length; i++) {
                                baseLayers.push(_customLayers[i]);
                            }

                            // the search & graphics layers always go on top. The graphics layer is the marker points.
                            baseLayers.push(_searchGraphicsLayer);
                            baseLayers.push(_graphicsLayer);

                            _map.layers = baseLayers;
                        } catch (ex) {
                            _handleError(ex);
                        }
                    };

                    // For root layers, we need to look them up and manually add them to the list of visible map layers
                    return _lookupLayer(layerDef, addLayerToMap);
                }
            }

            // Removes a layer from the map. For base layers, manually remove a layer from the visible map. For sublayers, toggle their visibility off.
            _hideLayer = function (layerDef) {

                debugMessage("_hideLayer " + layerDef.name);

                if (layerDef.parentLayerDef) {
                    // For sublayers, we need to find the visible ancestor layer and toggle visibility on the child

                    var parentLayerDef = layerDef.parentLayerDef;
                    while (parentLayerDef && parentLayerDef.parentLayerDef)
                        parentLayerDef = parentLayerDef.parentLayerDef;

                    for (var i = 0; i < _customLayers.length; i++) {
                        if (_customLayers[i].findSublayerById) {
                            var sublayer = _customLayers[i].findSublayerById(layerDef.id);
                            if (sublayer)
                                sublayer.visible = false;
                        }
                    }
                } else {

                    // After loading the portal item for a base layer, remove it from the map view
                    var removeLayerFromMap = function (newLayer) {

                        debugMessage("removeLayerFromMap " + layerDef.name);

                        try {
                            var newCustomLayers = [];
                            var foundLayer = false;

                            // Find the layer to hide in the existing layer list. if it isn't visible, abort.
                            for (var i = 0; i < _customLayers.length; i++) {
                                if (!layersMatch(_customLayers[i], newLayer))
                                    newCustomLayers.push(_customLayers[i]);
                                else
                                    foundLayer = true;
                            }

                            if (!foundLayer)
                                return;

                            _customLayers = newCustomLayers;

                            baseLayers = [];
                            for (var i = 0; i < _customLayers.length; i++) {
                                baseLayers.push(_customLayers[i]);
                            }

                            // the search & graphics layers always go on top. The graphics layer is the marker points.
                            baseLayers.push(_searchGraphicsLayer);
                            baseLayers.push(_graphicsLayer);

                            _map.layers = baseLayers;
                        } catch (ex) {
                            _handleError(ex);
                        }
                    };

                    // For root layers, we need to look them up and manually remove them from the list of visible map layers
                    _lookupLayer(layerDef, removeLayerFromMap);
                }
            }

            function pad(num, size) {
                var s = num+"";
                while (s.length < size) s = "0" + s;
                return s;
            }

            _selectMap = function (mapDef) {

                _customLayers = [];

                _map = new WebMap({
                    portalItem: {
                        id: mapDef.id,
                        url: mapDef.url
                    },
                    layers: []
                });

                _map.load().then(function () {
                    try {
                        _mapView.map = _map;

                        baseLayers = [];
                        layerOrder = [];
                        baseLayers.push(_searchGraphicsLayer);
                        baseLayers.push(_graphicsLayer);

                        var sortIndex = 100000; // Go in reverse order to get the sorting correct. ArcGIS returns the layers in reverse order
                        _map.layers.forEach(function (layer) {

                            layerOrder.push(getItemSortId(layer));

                            var baseLayerSortIndex = sortIndex;
                            layer.load().then(function () {
                                var layerDef = itemDefFromQueryResult(layer);
                                layerDef.sortIndex = pad(baseLayerSortIndex, 10);
                                layerDef.indent = 0;

                                if (layer.credential && layer.credential.expires) {
                                    var layerPortalUrl = "";
                                    if (layer.parsedUrl)
                                        layerPortalUrl = layer.parsedUrl.path;

                                    _registerCredentials(layerPortalUrl, layer.credential.token, layer.credential.expires, layer.credential.userId, false);
                                }

                                // Recursively load sublayers
                                var loadSublayers = function (parentLayer, parentLayerDef, depth) {

                                    if (!parentLayer.sublayers)
                                        return;

                                    if (!depth)
                                        depth = 0;

                                    if (depth > 10) {
                                        console.log("Exceeded max layer depth");
                                        return;
                                    }

                                    var subLayerSortIndex = 100000;

                                    parentLayerDef.subLayerDefs = [];

                                    // Add each sublayer to the list, giving it a sort index and indentation that will make it display in the same was as it appears in ArcGIS
                                    parentLayer.sublayers.forEach(function (sublayer) {
                                        var subitemDef = itemDefFromQueryResult(sublayer);

                                        subitemDef.parentLayerDef = parentLayerDef;
                                        getControllerScope().addCustomLayer(subitemDef);

                                        subitemDef.sortIndex = parentLayerDef.sortIndex + "_" + pad(subLayerSortIndex, 10);
                                        subitemDef.indent = parentLayerDef.indent + 1;

                                        parentLayerDef.subLayerDefs.push(subitemDef);

                                        // recurse
                                        loadSublayers(sublayer, subitemDef, depth + 1);

                                        subLayerSortIndex--;
                                    });
                                }

                                loadSublayers(layer, layerDef);

                                getControllerScope().addCustomLayer(layerDef);
                                getControllerScope().finishedLoadingLayers();
                            }, _handleError);

                            sortIndex--;
                        });

                        layerOrder.reverse(); // the layers come from arcgis in reverse order

                        _map.layers = baseLayers;

                        getControllerScope().finishedLoadingLayers();
                    } catch (ex) {
                        _handleError(ex);
                    }
                }, _handleError);
            }

            // Get a reliable ID for each layer, based on the unique ID and/or the url (layers can have one or both)
            var getItemSortId = function (queryResultItem) {
                var id = queryResultItem.id;
                var url = queryResultItem.url;

                // If this is a portal item object, use the id instead of the URL to reference it
                if (queryResultItem.portalItem) {
                    id = queryResultItem.portalItem.id;
                    if (queryResultItem.portalItem.url && queryResultItem.portalItem.url.length)
                        url = queryResultItem.portalItem.url
                }

                if (!url)
                    url = "<null>";

                if (id && id.length == 32)
                    return id;

                return id + "/" + url;
            }

            var itemDefFromQueryResult = function (queryResultItem) {
                var displayName = queryResultItem.name || queryResultItem.title || queryResultItem.id;

                var createdString = "";
                if (queryResultItem.created)
                    createdString = queryResultItem.created.toLocaleDateString();

                var modifiedString = "";
                if (queryResultItem.modified)
                    modifiedString = queryResultItem.modified.toLocaleDateString();

                var id = queryResultItem.id;
                var url = queryResultItem.url;

                // If this is a portal item object, use the id instead of the URL to reference it
                if (queryResultItem.portalItem) {
                    id = queryResultItem.portalItem.id;
                    if (queryResultItem.portalItem.url && queryResultItem.portalItem.url.length)
                        url = queryResultItem.portalItem.url
                }

                var itemDef = {
                    name: displayName,
                    id: id,
                    url: url,
                    access: queryResultItem.access,
                    iconUrl: queryResultItem.iconUrl,
                    created: createdString,
                    modified: modifiedString,
                    owner: queryResultItem.owner,
                    thumbnail: queryResultItem.thumbnail,
                    thumbnailUrl: queryResultItem.thumbnailUrl,
                    opacity: queryResultItem.opacity
                }
                return itemDef;
            }

            _loadItems = function (publicItems) {

                var portalObj;

                var maxResults = 100;
                var processQueryResult = function (data) {
                    for (var i = 0; i < data.results.length; i++) {
                        if (data.results.start + i > maxResults)
                            break;

                        var queryResultItem = data.results[i];
                        
                        var itemDef = itemDefFromQueryResult(queryResultItem);

                        console.log("Query result: " + queryResultItem.type + " " + queryResultItem.id + " " + queryResultItem.url)

                        if (queryResultItem.type == "Web Map") {
                            getControllerScope().addCustomMap(itemDef);
                        }
                    }

                    if (data.nextQueryParams && data.nextQueryParams.start > data.queryParams.start && data.queryParams.start < maxResults) {
                        portalObj.queryItems(data.nextQueryParams).then(processQueryResult, _handleError);
                    } else {
                        console.log("End of query results");

                        getControllerScope().finishedLoadingMaps();
                    }
                }

                var loadPortalItems = function (publicItems) {
                    // Setting authMode to immediate signs the user in once loaded
                    portalObj.authMode = "immediate";
                    portalObj.portalHostname = MapGlobalProperties.EsriPortalUrl;
                    //portalObj.canSignInArcGIS = false;
                    //portalObj.canSignInIDP = false;

                    try {
                        // Once portal is loaded, user signed in
                        portalObj.load().then(function () {
                            try {
                                if (portalObj.credential && portalObj.credential.expires) {

                                    _registerCredentials(MapGlobalProperties.EsriPortalUrl, portalObj.credential.token, portalObj.credential.expires, portalObj.credential.userId, true);

                                    sendMessageToParent("MapViewer_RegisterToken", {
                                        Username: portalObj.credential.userId,
                                        Token: portalObj.credential.token,
                                        TokenExpires: portalObj.credential.expires
                                    });
                                }

                                // Find items belonging to this organization
                                var query = "";
                                if (publicItems)
                                    query += '{owner: esri}';
                                else {
                                    query += 'owner:\"' + portalObj.user.username + '\"';

                                    if (portalObj.user.favGroupId) {
                                        query += ' OR ';
                                        query += ' group:\"' + portalObj.user.favGroupId + '\"';
                                        query += '';
                                    }
                                }

                                // Create query parameters for the portal search
                                // This object autocasts as new PortalQueryParams()
                                var queryParams = new PortalQueryParams({
                                    query: query,
                                    sortField: "title",
                                    sortOrder: "asc",
                                    start: 1,
                                    num: 16
                                });
                                // Query the items based on the queryParams created from portal above
                                portalObj.queryItems(queryParams).then(processQueryResult, _handleError);
                            } catch (ex) {
                                _handleError(ex);
                            }
                        }, function (ex) {

                            if (ex && ex.message == "ABORTED") {
                                _signOut(false);
                                getControllerScope().canceledSignIn();
                                return; // user canceled
                            } else if (ex && ex.name == "identity-manager:not-authorized") {
                                _handleError(ex);
                                _signOut(false);
                                return;
                            }

                            _handleError(ex);
                        });
                    } catch (ex) {
                        _handleError(ex);
                    }
                }

                portalObj = new Portal();

                if (_arcGisCredential) {
                    loadPortalItems();
                } else {
                    IdentityManager.checkSignInStatus(portalRestUrl).then(function (creds) {
                        IdentityManager.getCredential(portalRestUrl).then(function (cred2) {

                            loadPortalItems();

                        }, _handleError);
                    }, function (ex) {
                        if (ex && ex.name == "identity-manager:not-authenticated") {
                            loadPortalItems();
                        } else {
                            _handleError(ex);
                        }
                    });
                }
            }

            _signOut = function (resetMap) {
                sendMessageToParent("MapViewer_ArcGISSignOut");

                getControllerScope().setArcGISUsername("");
                MapGlobalProperties.EsriUsername = "";

                _arcGisCredential = null;

                IdentityManager.destroyCredentials();

                // Clear out the serverinfos because destroyCredentials() invalidates them, causing a silent failure when attempting to sign back in. http://v-dev-tfs/workitems?id=128112
                IdentityManager.serverInfos = [];

                if (resetMap)
                    _resetMapToDefault();
            }
            
            getControllerScope().mapInitComplete();
        })
    };

    return {
        Init: function () {
            return _init();
        },
        SetMarkers: function (markers, entryLocations) {
            return _setMarkers(markers, entryLocations)
        },
        SetBounds: function (bounds) {
            return _setBounds(bounds);
        },
        SelectMarkerByLabel: function (markerLabel, locationDescription) {
            return _selectMarkerByLabel(markerLabel, locationDescription)
        },
        ClearLocation: function () {
            return _clearLocation();
        },
        SetSearchRadius: function (radiusInMeters) {
            return _setSearchRadius(radiusInMeters);
        },
        SaveLocations: function () {
            return _saveLocations();
        },
        ShowLayer: function (layerDef) {
            return _showLayer(layerDef);
        },
        HideLayer: function (layerDef) {
            return _hideLayer(layerDef);
        },
        SelectMap: function (mapDef) {
            return _selectMap(mapDef);
        },
        LoadItems: function (publicItems) {
            return _loadItems(publicItems);
        },
        SignOut: function () {
            return _signOut(true);
        }
    }
})();

var MapsApp = EsriMapsApp;