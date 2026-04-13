
//function initMap() {
//    BingMapsApp.Application.Init();

//    var initialAddress = "<%= HttpUtility.JavaScriptStringEncode(AddressText)%>";
//    updateAddress(initialAddress);

//    NotifyParentOfInitialization();
//}

//function updateAddress(newAddress) {
//    document.getElementById('addressSearchBox').value = newAddress;
//}

//var BingMapsApp = BingMapsApp || {};

//BingMapsApp.Utilities = (function () {
//    var _getUserLocation = function (successCallback, failureCallback) {
//        if (navigator.geolocation) {
//            navigator.geolocation.getCurrentPosition(function (position) {
//                successCallback(position);
//            }, function () {
//                failureCallback(true);
//            });
//        } else {
//            failureCallback(false);
//        }
//    };
    
//    return {
//        GetUserLocation: _getUserLocation
//    }
//})();

//BingMapsApp.Application = (function () {
//    var _bingMapObj;
//    var _newLocation;

//    var _initialLat = 0, _initialLng = 0;
//    var _hasInitialLocation = false;
//    var _zoom = 1;
//    var _pushpins = [];
//    var _searchManager;
//    var _infobox = null;

//    <% if (HasGeoLocation) { %>
//    _initialLat = <%= InitialLatitudes[0] %>;
//        _initialLng = <%= InitialLongitudes[0] %>;
//        _hasInitialLocation = true;
//        _zoom = 14;
//        <% } %>

//        var _init = function () {

//            if (_bingMapObj == null) {
//                _bingMapObj = new Microsoft.Maps.Map('#bingMap', {
//                    credentials: '<%= BingMapsApiKey %>',
//                    center: new Microsoft.Maps.Location(_initialLat, _initialLng),
//                    zoom: _zoom,
//                    disableScrollWheelZoom: true,
//                    showLocateMeButton: false
//                });
//            } else {
//                _bingMapObj.setView({center: new Microsoft.Maps.Location(_initialLat, _initialLng)});
//                _bingMapObj.entities.clear();
//                _pushpins = [];
//            }

//            if (_hasInitialLocation) {
//                // Create a pushpin.
//                var centerPosition = _bingMapObj.getCenter();
//                var pushpin = new Microsoft.Maps.Pushpin(centerPosition, { draggable: false });
//                _bingMapObj.entities.push(pushpin);
//                _pushpins.push(pushpin);
//            }

//            <% if (MapContainerType == "search") { %>
//            $( "#distancePicker" ).change(function() {
//                _saveGeoLocation();
//            });
//                <% } %>

//                BingMapsApp.Utilities.GetUserLocation(function (position) {
//                    var latLng = {
//                        lat: position.coords.latitude,
//                        lng: position.coords.longitude
//                    };
//                    _initAutocompletes(latLng);

//                    if (latLng) {
//                        setTimeout(function() {

//                            var mainMap = $(document.getElementById('bingMap'));
//                            var navContainer = mainMap.find('.NavBar_Container');
//                            navContainer.append(
//                                // Add the Custom Button itself
//                                $('<a>').attr('href', '#').addClass('NavBar_Button').addClass('CustomLocateMeButton')
//                                    .click(function () { // <- Method to call during buttons Click event

//                                        _pushpins = [];

//                                        _newLocation = {
//                                            lat: latLng.lat,
//                                            lng: latLng.lng
//                                        };

//                                        _bingMapObj.setView({
//                                            center: new Microsoft.Maps.Location(latLng.lat, latLng.lng),
//                                            zoom: 15
//                                        });

//                                        var pushpin = _configurePushpin(new Microsoft.Maps.Location(latLng.lat, latLng.lng), "", true);
//                                        _bingMapObj.entities.push(pushpin);
//                                        _pushpins.push(pushpin);

//                                        _lookupNewPosition(latLng.lat, latLng.lng);
//                                    })
//                            );
//                        }, 1000); // todo
//                    }

//                }, function (browserHasGeolocation) {
//                    _initAutocompletes();
//                });
//        };


//    <%--//https://www.bing.com/api/maps/sdkrelease/mapcontrol/isdk#autoSuggestUi+JS --%>
    
//    var _initAutocompletes = function (latLng) {
//        Microsoft.Maps.loadModule('Microsoft.Maps.AutoSuggest', function () {
//            var options = {
//                maxResults: 4,
//                map: _bingMapObj
//            };
//            if (latLng)
//                options.userLocation = new Microsoft.Maps.Location(latLng.lat, latLng.lng);

//            var manager = new Microsoft.Maps.AutosuggestManager(options);
//            manager.attachAutosuggest('#addressSearchBox', '#search-container', selectedSuggestion);
//        });

//        function selectedSuggestion(suggestionResult) {
//            _bingMapObj.entities.clear();
//            _pushpins = [];

//            _bingMapObj.setView({ bounds: suggestionResult.bestView });
//            var pushpin = _configurePushpin(suggestionResult.location, "", true);
//            _bingMapObj.entities.push(pushpin);
//            _pushpins.push(pushpin);

//            document.getElementById('addressSearchBox').value = suggestionResult.formattedSuggestion;

//            _newLocation = {
//                lat: suggestionResult.location.latitude,
//                lng: suggestionResult.location.longitude
//            };

//            _saveGeoLocation();

//            _updateMarkers();
//        }
//    }

//    var _configurePushpin = function (position, title, draggable) {
//        var newPushpin = new Microsoft.Maps.Pushpin(position, { draggable: draggable });
//        if (draggable) {
//            var center = _bingMapObj.getCenter();
//            if (_infobox != null) {
//                _infobox.setOptions({
//                    visible: false
//                });
//            }

//            _infobox = new Microsoft.Maps.Infobox(new Microsoft.Maps.Location(position.latitude, position.longitude), {
//                visible: true,
//                description: "Drag marker to new location" // todo: localize
//            });

//            _infobox.setMap(_bingMapObj);

//            Microsoft.Maps.Events.addHandler(newPushpin, 'dragstart', function (evt) {
//                _infobox.setOptions({
//                    visible: false
//                });
//            });
//        }

//        return newPushpin;
//    }

//    var _lookupNewPosition = function(lat, lng, resetZoom) {
//        // If search manager is not defined, load the search module.
//        if (!_searchManager) {
//            // Create an instance of the search manager and call the reverseGeocode function again.
//            Microsoft.Maps.loadModule('Microsoft.Maps.Search', function () {
//                _searchManager = new Microsoft.Maps.Search.SearchManager(_bingMapObj);
//                _lookupNewPosition(lat, lng, resetZoom);
//            });
//        } else {
//            var searchRequest = {
//                location: { latitude: lat, longitude: lng},
//                callback: function (result) {
//                    // Tell the user the name of the result.
//                    document.getElementById('addressSearchBox').value = result.name;
//                    _saveGeoLocation();
//                    _updateMarkers();
//                },
//                errorCallback: function (e) {
//                    // If there is an error, alert the user about it.
//                    window.alert('Geocoder failed due to: ' + e); // todo: localize
//                }
//            };

//            // Make the reverse geocode request.
//            _searchManager.reverseGeocode(searchRequest);
//        }
//    }

//    var _markerUpdated = function(evt) {

//        _lookupNewPosition(evt.location.latitude, evt.location.longitude);

//        _newLocation = {
//            lat: evt.location.latitude,
//            lng: evt.location.longitude
//        };

//        if (_infobox != null) {
//            _infobox.setLocation(new Microsoft.Maps.Location(evt.location.latitude, evt.location.longitude));
//            _infobox.setOptions({
//                visible: true
//            });
//        }

//        _bingMapObj.setView({center: new Microsoft.Maps.Location(evt.location.latitude, evt.location.longitude)});
//    }

//    var _updateMarkers = function() {

//        var draggable = mapMode == "update";

//        var newPushpins = [];

//        if (_infobox != null) {
//            _infobox.setOptions({
//                visible: false
//            });
//        }

//        for (var i = 0; i < _pushpins.length; i++) {
//            var latLng = {
//                latitude: _pushpins[i].geometry.y,
//                longitude: _pushpins[i].geometry.x
//            };

//            var newPushpin = _configurePushpin(latLng, _pushpins[i].title, draggable);
//            if (draggable) {
//                Microsoft.Maps.Events.addHandler(newPushpin, 'dragend', _markerUpdated);
//            }

//            newPushpins.push(newPushpin);
//        }

//        _pushpins = [];
//        _bingMapObj.entities.clear();

//        for (var i = 0; i < newPushpins.length; i++) {
//            _bingMapObj.entities.push(newPushpins[i]);
//            _pushpins.push(newPushpins[i]);
//        }
//    }

//    var _saveGeoLocation = function () {
//        if (mapMode != "update") {
//            console.log("Map not in update mode.");
//            return;
//        }

//        var address = document.getElementById('addressSearchBox').value;

//        var distance = null;
//        var distanceUnits = "miles"; // todo

//        <% if (MapContainerType == "search") { %>
//        try {
//            var distancePicker = $("#distancePicker");
//            distance = distancePicker.val();
//        }
//        catch (ex) {
//            console.error(ex);
//        }
//        <% } %>

//    var cmdString = JSON.stringify({
//        msgTarget: "embeddedMapViewer",
//        command: "MapViewer_LocationUpdated",
//        mapId: "<%= MapID %>",
//        data: {
//            Repository: "<%= RepositoryName %>",
//            EntryIds: [<%= String.Join(",", EntryIds) %>],
//            Location: _newLocation,
//            Address: address,
//            Distance: distance,
//            DistanceUnits: distanceUnits
//        }
//    });

//    _initialLat = _newLocation.lat;
//    _initialLng = _newLocation.lng;

//    window.parent.postMessage(cmdString, '*');
//}

//    var _updateMapMode = function() {

//        var locateMeButton = document.getElementById("LocateMeButton");

//        if (mapMode == "update") {
//            document.getElementById("search-container").style.display="block";

//            if (locateMeButton != null)
//                locateMeButton.style.display = "block";
//        } else {
//            document.getElementById("search-container").style.display="none";

//            if (locateMeButton != null)
//                locateMeButton.style.display = "none";
//        }

//        var cmdString = JSON.stringify({
//            msgTarget: "embeddedMapViewer",
//            command: "UpdateMapMode",
//            mapId: "<%= MapID %>",
//            data: {
//                MapContainerType: mapMode
//            }
//        });

//        window.parent.postMessage(cmdString, '*');

//        _updateMarkers();
//    }
    
//return {
//    Init: _init,
//    LocationUpdated: _saveGeoLocation,
//    UpdateMapMode: _updateMapMode
//}
//})();