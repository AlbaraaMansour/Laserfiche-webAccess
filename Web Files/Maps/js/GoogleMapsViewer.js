
var GoogleMapsApp = GoogleMapsApp || {};

function initMap() {

    GoogleMapsApp.Application.Init(true);

    NotifyParentOfInitialization();
}

function handleError(ex) {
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
    alert("Google Maps: " + msg);
}

GoogleMapsApp.Utilities = (function () {
    var _getUserLocation = function (successCallback, failureCallback) {
        debugMessage("_getUserLocation");

        try {
            if (navigator.geolocation) {
                navigator.geolocation.getCurrentPosition(function (position) {
                    successCallback(position);
                }, function () {
                    failureCallback(true);
                });
            } else {
                failureCallback(false);
            }

        } catch (ex) {
            handleError(ex);
        }
    };

    return {
        GetUserLocation: _getUserLocation
    }
})();

var debugMessage = function (msg) {
    if (MapGlobalProperties.DebugMode)
        console.log("GoogleMapsApp: " + msg);
}

GoogleMapsApp.Application = (function () {
    var _googleMapObj;
    var _geocoder;
    var _markers = [];
    var _myLocationButtonDiv = null;
    var _selectedMarkerIdx = -1;
    var _searchRadiusCircle = null;
    var _searchRadiusInMeters = 0;
    var _geocodeRequestId = 0;
    var _geocodeResultCache = {};
    var _dialogId = 0;
    var _markerStartPositions = {};
    var _initialized = false;

    var _zoom = 1;

    var _init = function (fromLoadCallback) {
        if (!fromLoadCallback || _initialized)
            return;

        debugMessage("init");
        try {
            _initialized = true;

            if (!_googleMapObj) {
                _googleMapObj = new google.maps.Map(document.getElementById('googleMap'), {
                    zoom: _zoom,
                    gestureHandling: 'cooperative',
                    fullscreenControl: false,
                    streetViewControl: false,
                });
            }

            _googleMapObj.addListener('zoom_changed', _zoomChanged);
            _googleMapObj.addListener('bounds_changed', _boundsChanged);

            _geocoder = new google.maps.Geocoder;

            _initAutocompletes();

            GoogleMapsApp.Utilities.GetUserLocation(function (position) {
                var latLng = {
                    lat: position.coords.latitude,
                    lng: position.coords.longitude
                };
                _initAutocompletes(latLng);
            }, function (browserHasGeolocation) {
                _initAutocompletes();
            });

            if (!MapGlobalProperties.ReadOnly && window.location.protocol == 'https:')
                _addYourLocationButton();

            var resizeTimeout;
            window.onresize = function () {
                clearTimeout(resizeTimeout);
                resizeTimeout = setTimeout(function () {
                    //_googleMapObj.setCenter(); // todo
                }, 500);
            }

        } catch (ex) {
            handleError(ex);
        }
    };

    var boundsChangedTimer = null;

    var notifyBoundsChanged = function () {

        // only the advanced search dialog cares about the bounds changing
        if (MapGlobalProperties.MapContainerType != "search")
            return;

        if (boundsChangedTimer)
            clearTimeout(boundsChangedTimer);

        boundsChangedTimer = setTimeout(function () {
            sendMessageToParent("MapViewer_BoundsChanged", {
                GeoBounds: _getMapBounds()
            });
        }, 500);
    }

    var _zoomChanged = function () {
        debugMessage("_zoomChanged");
        notifyBoundsChanged();
    }

    var _boundsChanged = function () {
        debugMessage("_boundsChanged");
        notifyBoundsChanged();
    }

    var _showingDialog = function (showing) {
        sendMessageToParent("MapViewer_ShowingDialog", { showing: showing });
    }

    var _hideDialog = function () {
        _showingDialog(false);
        var dialog = $("#dialog-confirm").dialog();
        if (dialog)
            $(dialog).dialog('close');
    }

    var _resetMarkerPositions = function () {
        debugMessage("_resetMarkerPositions");

        try {
            _hideDialog();

            for (var i = 0; i < _markers.length; i++) {
                if (_markerStartPositions[_getMarkerLabelText(_markers[i])])
                    _markers[i].setPosition(_markerStartPositions[_getMarkerLabelText(_markers[i])]);
            }

            _markerStartPositions = {};
        } catch (ex) {
            handleError(ex);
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

        // for import/search/propertiesPane, only one location is chosen so we always clobber any existing markers when a new location is specified
        if (MapGlobalProperties.MapContainerType != "updateLocationDialog") {

            var markerPosition = new google.maps.LatLng(lat, lng);

            _deleteAllMarkers();

            marker = _createMarker(markerPosition, "", true);
            _markers.push(marker);

            _updateLocations("", lat, lng, resetZoom, centerOnMarker);
            return;
        }

        try {
            if (getControllerScope().getEntryCount() == 1) {
                _deleteAllMarkers();

                var markerPosition = new google.maps.LatLng(lat, lng);

                marker = _createMarker(markerPosition, "1", true);
                _markers.push(marker);

                getControllerScope().markerUpdated("", "1");

                _updateLocations("1", lat, lng, resetZoom, centerOnMarker);
            } else {


                var curDialogId = _dialogId;

                if (marker && marker.label.text && (marker.label.text.length > 0) && (!_allEntriesMatchLocations())) {
                    _showingDialog(true);
                    var text = StringTable["APPLY_LOCATION_TO_ONE_OR_ALL"];
                    $("#dialog-confirm-text").text(text);

                    $("#dialog-confirm").dialog({
                        title: StringTable["UPDATE_LOCATION"],
                        resizable: false,
                        draggable: false,
                        height: "auto",
                        width: 600,
                        modal: true,
                        buttons: {
                            "UPDATE_THIS_ENTRY": {
                                text: StringTable["UPDATE_THIS_ENTRY"],
                                class: "okButton",
                                click: function () {
                                    _showingDialog(false);
                                    $(this).dialog("close");

                                    if (curDialogId == _dialogId) {

                                        marker.setPosition(new google.maps.LatLng(lat, lng));

                                        _updateLocations(marker.label.text, lat, lng, resetZoom, centerOnMarker);
                                    }
                                }},
                            "UPDATE_ALL_ENTRIES": {
                                text: StringTable["UPDATE_ALL_ENTRIES"],
                                class: "okButton",
                                click: function () {
                                    _showingDialog(false);
                                    $(this).dialog("close");
                                    if (curDialogId == _dialogId) {

                                        var markerPosition = new google.maps.LatLng(lat, lng);

                                        _deleteAllMarkers();

                                        marker = _createMarker(markerPosition, "1", true);
                                        _markers.push(marker);

                                        getControllerScope().markerUpdated("", "1");

                                        _updateLocations("1", lat, lng, resetZoom, centerOnMarker);
                                    }
                                }
                            },
                            "CANCEL": {
                                text: StringTable["CANCEL"],
                                class: "cancelButton",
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
                        draggable: false,
                        height: "auto",
                        width: 600,
                        modal: true,
                        buttons: {
                            "UPDATE_ALL_ENTRIES": {
                                text: StringTable["UPDATE_ALL_ENTRIES"],
                                class: "okButton",
                                click: function () {
                                    _showingDialog(false);
                                    $(this).dialog("close");
                                    if (curDialogId == _dialogId) {

                                        _deleteAllMarkers();

                                        var markerPosition = new google.maps.LatLng(lat, lng);

                                        marker = _createMarker(markerPosition, "1", true);
                                        _markers.push(marker);

                                        getControllerScope().markerUpdated("", "1");

                                        _updateLocations("1", lat, lng, resetZoom, centerOnMarker);
                                    }
                                }
                            },
                            "CANCEL": {
                                text: StringTable["CANCEL"],
                                class: "cancelButton",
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
            handleError(ex);
        }
    }

    var _updateLocations = function (labelText, lat, lng, resetZoom, centerOnMarker) {
        debugMessage("_updateLocations");

        try {

            _markerStartPositions = {};

            var latlng = { lat: lat, lng: lng };

            if (centerOnMarker)
                _googleMapObj.setCenter(latlng);

            _geocoder.geocode({ 'location': latlng }, function (results, status) {
                debugMessage(status);
                try {
                    if (status === 'OK' || status == "ZERO_RESULTS") {
                        var formatted_address = StringTable["UNKNOWN_LOCATION"];
                        if (results.length > 0 && results[0]) {
                            formatted_address = results[0].formatted_address;
                        }

                        if (resetZoom)
                            _googleMapObj.setZoom(14);

                        getControllerScope().updateSearchText(formatted_address);

                        getControllerScope().locationUpdated(labelText, formatted_address);

                        if (_allEntriesMatchLocations())
                            getControllerScope().newGeocodeFormattedAddress(formatted_address);
                        else {
                            // Update the location description text for the selected address by re-selecting it
                            var selectedMarker = _getSelectedMarker();
                            if (selectedMarker != null && selectedMarker.label && selectedMarker.label.text && selectedMarker.label.text == labelText)
                                getControllerScope().selectAddressByLabel(selectedMarker.label.text);
                        }

                        _updateSearchRadius();
                    } else {
                        _updateSearchRadius();
                        window.alert(StringTable["ADDRESS_LOOKUP_FAILED"] + " " + status);
                    }

                    if (MapGlobalProperties.MapContainerType != "updateLocationDialog") {
                        var selectedMarkerIndex = _markers.length - 1;
                        _saveGeoLocation(selectedMarkerIndex)
                    }

                    _saveLocations();
                } catch (ex) {
                    console.log(ex);
                    alert(ex);
                }
            });
        } catch (ex) {
            handleError(ex);
        }
    }

    var _addYourLocationButton = function () {
        debugMessage("_addYourLocationButton");

        try {
            
            if (_myLocationButtonDiv != null)
                return;

            _myLocationButtonDiv = document.createElement('div');
            _myLocationButtonDiv.id = "my_location_button";

            var firstChild = document.createElement('button');
            firstChild.style.backgroundColor = '#fff';
            firstChild.style.border = 'none';
            firstChild.style.outline = 'none';
            firstChild.style.width = '28px';
            firstChild.style.height = '28px';
            firstChild.style.borderRadius = '2px';
            firstChild.style.boxShadow = '0 1px 4px rgba(0,0,0,0.3)';
            firstChild.style.cursor = 'pointer';
            firstChild.style.marginRight = '10px';
            firstChild.style.padding = '0px';
            firstChild.title = StringTable["YOUR_LOCATION"];
            _myLocationButtonDiv.appendChild(firstChild);

            var secondChild = document.createElement('div');
            secondChild.style.margin = '5px';
            secondChild.style.width = '18px';
            secondChild.style.height = '18px';
            secondChild.style.backgroundImage = 'url(https://maps.gstatic.com/tactile/mylocation/mylocation-sprite-1x.png)';
            secondChild.style.backgroundSize = '180px 18px';
            secondChild.style.backgroundPosition = '0px 0px';
            secondChild.style.backgroundRepeat = 'no-repeat';
            secondChild.id = 'my_location_img';
            firstChild.appendChild(secondChild);

            google.maps.event.addListener(_googleMapObj, 'dragend', function () {
                $('#my_location_img').css('background-position', '0px 0px');
            });

            firstChild.addEventListener('click', function () {

                var imgX = '0';
                var animationInterval = setInterval(function () {

                    if (imgX == '-18')
                        imgX = '0';
                    else
                        imgX = '-18';

                    $('#my_location_img').css('background-position', imgX + 'px 0px');
                }, 500);
                if (navigator.geolocation) {
                    navigator.geolocation.getCurrentPosition(function (position) {
                        var latlng = new google.maps.LatLng(position.coords.latitude, position.coords.longitude);

                        var resetZoom = true;
                        var centerOnMarker = true;
                        _newLocationSpecified(_getSelectedMarker(), position.coords.latitude, position.coords.longitude, resetZoom, centerOnMarker);

                        clearInterval(animationInterval);

                        $('#my_location_img').css('background-position', '-144px 0px');
                    });
                }
                else {
                    clearInterval(animationInterval);
                    $('#my_location_img').css('background-position', '0px 0px');
                }
            });

            _myLocationButtonDiv.index = 1;
            _googleMapObj.controls[google.maps.ControlPosition.RIGHT_BOTTOM].push(_myLocationButtonDiv);

        } catch (ex) {
            handleError(ex);
        }
    }

    var _initAutocompletes = function (latLng) {
        debugMessage("_initAutoCompletes");

        try {

            $('.places-autocomplete').each(function () {
                var input = this;
                var autocomplete = new google.maps.places.Autocomplete(input, {
                    types: ['address']
                });
                if (latLng) {
                    _setBoundsFromLatLng(autocomplete, latLng);
                }

                autocomplete.addListener('place_changed', function () {
                    _selectAutoCompleteLocation(autocomplete, input);
                });

                $(input).on('keydown', function (e) {
                    // Prevent form submit when selecting from autocomplete dropdown with enter key
                    if (e.keyCode === 13 && $('.pac-container:visible').length > 0) {
                        e.preventDefault();
                    }
                });
            });
        } catch (ex) {
            handleError(ex);
        }
    }

    var _setBoundsFromLatLng = function (autocomplete, latLng) {
        debugMessage("_setBoundsFromLatLng");

        try {
            var circle = new google.maps.Circle({
                radius: 40233.6, // 25 mi radius
                center: latLng
            });
            autocomplete.setBounds(circle.getBounds());
        } catch (ex) {
            handleError(ex);
        }
    }

    var _savePlace = function (place) {
        debugMessage("_savePlace");

        try {
            _googleMapObj.setCenter(place.geometry.location);

            _deleteAllMarkers();

            var marker = _createMarker(place.geometry.location, "", true);

            _markers.push(marker);

            _updateSearchRadius();

            getControllerScope().newGeocodeFormattedAddress(place.formatted_address);

            _googleMapObj.setZoom(14);

            _saveGeoLocation();
        } catch (ex) {
            alert(ex);
        }
    }

    var _parseCoordinateString = function (gpstext) {
        debugMessage("_parseCoordinateString");

        try {

            // e.g.  40.7127753, -74.0059728 
            var regex1 = /^(\-?\d+(\.\d+)?),?\s*(\-?\d+(\.\d+)?)$"/;
            var match = regex1.exec(gpstext)
            if (match) {
                var lat = match[1];
                var lng = match[2];
                return new google.maps.LatLng(lat, lng);
            }

            // e.g. 33°49'16.8"N 118°11'23.7"W
            var regex2 = /^(\-?\d+)[^\d](\d+)'([\d\.]+)"([NS]),?\s*(\-?\d+)[^\d](\d+)'([\d\.]+)"([EW])$/;
            var match = regex2.exec(gpstext)
            if (match) {
                var lat0 = parseFloat(match[1]);
                var lat1 = parseFloat(match[2]);
                var lat2 = parseFloat(match[3]);
                var lat3 = match[4];
                var lng0 = parseFloat(match[5]);
                var lng1 = parseFloat(match[6]);
                var lng2 = parseFloat(match[7]);
                var lng3 = match[8];

                var lat = lat0 + (lat1 / 60) + (lat2 / 3600);
                if (lat3 == "S")
                    lat = lat * -1;

                var lng = lng0 + (lng1 / 60) + (lng2 / 3600);
                if (lng3 == "W")
                    lng = lng * -1;

                return new google.maps.LatLng(lat, lng);
            }

            return null;
        } catch (ex) {
            handleError(ex);
        }
    }

    var _getSelectedMarker = function () {
        var selectedMarker = null;
        if (_selectedMarkerIdx >= 0 && _selectedMarkerIdx < _markers.length)
            selectedMarker = _markers[_selectedMarkerIdx];

        return selectedMarker;
    }

    var _selectAutoCompleteLocation = function (autocomplete, input) {
        debugMessage("_selectAutoCompleteLocation");

        try {

            var place = autocomplete.getPlace();

            if (place.geometry) {
                _newLocationSpecified(_getSelectedMarker(), place.geometry.location.lat(), place.geometry.location.lng(), true, true);
            } else if (place.name && place.name.length) {
                _geocoder.geocode({ 'address': place.name }, function (results, status) {
                    if (status == 'OK') {
                        _newLocationSpecified(_getSelectedMarker(), results[0].geometry.location.lat(), results[0].geometry.location.lng(), true, true);
                    } else {
                        // Allow pasting in raw gps coordinates
                        var location = _parseCoordinateString(place.name.trim());
                        if (location) {
                            _newLocationSpecified(_getSelectedMarker(), location.lat(), location.lng(), true, true);
                        } else {
                            alert(StringTable["GEOCODE_FAILED"] + " " + status);
                        }
                    }
                });
            }

        } catch (ex) {
            handleError(ex);
        }
    }

    var _deleteAllMarkers = function () {
        debugMessage("_deleteAllMarkers");

        try {
            for (var i = 0; i < _markers.length; i++) {
                _markers[i].setMap(null);
            }

            _markers = [];

            _updateSearchRadius();

        } catch (ex) {
            handleError(ex);
        }
    }

    var bwMarker = 'iVBORw0KGgoAAAANSUhEUgAAABsAAAArCAYAAACJrvP4AAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAAZdEVYdFNvZnR3YXJlAHBhaW50Lm5ldCA0LjAuMjHxIGmVAAADBklEQVRYR62Xv09TURTHn4aRgcXE1cXB1dXRyVX+AaIm7jTFgUBpZCLtwIDpVEKcqEld7MCAmwmODoQGSDpoiUwvvNffrc/zeZ4OlVP62t5vcnJz7/2ez7m9vfcWvEmKomhRYrnZbH5qNBrnnU7HHwwGPVr6jDOPT1OmlyQvtdvtfK/Xa15eXvqHh4dRPp+PMplMlE6n45Y+48zjw0+eIpJJEl7Kym9OTk6am5ub0erq6sTAh5888hU1XmK6J+b3QRCEuVzOhE4K8siHo1hbGK6uroKNjQ0TlDTIhzO2IB+dFc1baBhw4N3aUhlYYq9n3bpxAQ8ufC3leZwivlwrYd6ACz8uJFUXObZJT920ARc+dSi2zD2xjK4CPnU8XgAupmVyFfCp4/Hk8BJYJlcBnzrcLZ+nxzK5CvjU8fr9fo+3zjK5CvjU8Vqt1u/t7W3T5CrgU8cLw/B7oVAwTa4CPnW40B8qlUrfMrkK+NThnj31fT+wTK4CPnXiV0TuwMXe3p5pnDfgCv88LoTkpLyp1WqhZZ434Mqneq2l4vdxQU7Lr2KxaCbMGvDku/oJX0v9kwy8kL0NXd05OPDgaolRyd5Wjo+PO1bytAFHeF8UfVuyiofyrAQ7OzsmIGmQDweeom3JYXlVr9dvLEjSIB+OIu+WHJZv5XK5Z4EmBXnkK2qy5OM/klMUZLNZEzgu8JNHvqKSSbbhXbVanWo78ZOniOSS1S3IKs/39/dN8P+BDz95iphOkvhMXuvG2tqaWWAYzOPDr6mzSb7ssrzadx4W5vFpyuyS1T7udrut9fV1sxDjzOPTlPkkL8Hno6Mj8zePcebVOr9k1U8EGKZSqZFC9BlnXq1uJNCvBwcHI8XoM64Wd5LVr5yeno78op+dnXGBV9TiTgJ9II9ra7iVtPQZV4tbyV+1P3Z3d+NitPR1yr0E/rFUKsXFaOnrlHsNBoOsHPU/FKOlr1PuJd/PW/nnrkExWvo65V4Cf359fe1vbW1FtPR1yr0Efl9e9pL8jLRo6etUAnneX6RotbQuWtECAAAAAElFTkSuQmCC';
    var infoWindow = null;
    var _closeInfoWindow = function () {
        if (!infoWindow)
            return;

        infoWindow.close();
        infoWindow = null;
    }

    var _updateMarker = function (marker, draggable, disabledIcon) {
        debugMessage("_updateMarker");

        try {

            var icon = null;
            if (disabledIcon)
                icon = ("data:image/png;base64," + bwMarker + "");

            marker.setIcon(icon);
            marker.setDraggable(draggable);
            marker.setZIndex(disabledIcon ? 1 : 5);
            marker.setAnimation(null);

        } catch (ex) {
            handleError(ex);
        }
    }

    var _markerDragStartHandler = function (marker, evt) {
        debugMessage("_markerDragStartHandler");

        try {
            _resetMarkerPositions();

            var labelText = _getMarkerLabelText(marker);

            getControllerScope().selectAddressByLabel(labelText);

            _markerStartPositions[labelText] = new google.maps.LatLng(marker.position.lat(), marker.position.lng());
        } catch (ex) {
            handleError(ex);
        }
    }

    var _markerDragEndHandler = function (marker, evt) {
        debugMessage("_markerDragEndHandler");

        try {
            var resetZoom = false;
            var centerOnMarker = false;

            _newLocationSpecified(marker, evt.latLng.lat(), evt.latLng.lng(), resetZoom, centerOnMarker);
        } catch (ex) {
            handleError(ex);
        }
    }

    var _getMarkerLabelText = function (marker) {
        if (marker && marker.label && marker.label.text && marker.label.text.length)
            return marker.label.text;

        return "";
    }

    var _markerClickHandler = function (marker) {
        debugMessage("_markerClickHandler");

        try {
            _resetMarkerPositions();

            marker.setAnimation(null);

            var labelText = _getMarkerLabelText(marker);

            getControllerScope().selectAddressByLabel(labelText);

            for (var i = 0; i < _markers.length; i++) {
                var selected = _getMarkerLabelText(_markers[i]) == labelText;

                var draggable = selected && !MapGlobalProperties.ReadOnly;

                _updateMarker(_markers[i], draggable, !selected);
            }
        } catch (ex) {
            handleError(ex);
        }
    }

    var _createMarker = function (position, labelText, draggable, disabledIcon) {
        debugMessage("_createMarker");

        try {
            var icon = null;
            if (disabledIcon)
                icon = ("data:image/png;base64," + bwMarker + "");

            var newMarker = new google.maps.Marker({
                map: _googleMapObj,
                position: position,
                label: labelText && labelText.length ? { text: labelText, color: "white" } : null,
                draggable: draggable,
                icon: icon,
                zIndex: disabledIcon ? 1 : 5
            });

            if (draggable) {

                newMarker.addListener('click', function () { _markerClickHandler(newMarker); });
                newMarker.addListener('dragstart', function (evt) { _markerDragStartHandler(newMarker, evt) });
                newMarker.addListener('dragend', function (evt) { _markerDragEndHandler(newMarker, evt); });

                setTimeout(function () {
                    newMarker.setAnimation(null);
                }, 1000);
            }

            return newMarker;

        } catch (ex) {
            handleError(ex);
        }
    }

    var _getMapBounds = function () {
        debugMessage("_getMapBounds");

        try {

            var geoBoundsObj = _googleMapObj.getBounds();
            if (!geoBoundsObj)
                return null;

            var northEast = geoBoundsObj.getNorthEast();
            var southWest = geoBoundsObj.getSouthWest();
            var north = northEast.lat();
            var east = northEast.lng();
            var south = southWest.lat();
            var west = southWest.lng();

            var geoBounds = {
                east: Math.min(east, 179),
                west: Math.max(west, -179),
                north: Math.min(north, 89),
                south: Math.max(south, -89)
            }

            return geoBounds;

        } catch (ex) {
            handleError(ex);
        }
    }

    var _getElementText = function (elementId) {
        try {

            var elementObj = document.getElementById(elementId);
            if (elementObj && elementObj.value && elementObj.value.length)
                return elementObj.value;

            return "";

        } catch (ex) {
            handleError(ex);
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
                location = _markers[markerIndex].position;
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
            handleError(ex);
        }
    }

    var _saveLocations = function () {
        debugMessage("_saveLocations");

        try {

            var entryLocations = [];

            if (_markers.length > 0) {
                for (var i = 0; i < _markers.length; i++) {
                    var labelText = _getMarkerLabelText(_markers[i]);

                    var entryInfos = getControllerScope().getEntryInfosByLabel(labelText);
                    for (var j = 0; j < entryInfos.length; j++) {
                        entryInfos[j].Location = _markers[i].position;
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
            handleError(ex);
        }
    }

    var _setMarkers = function (markers, entryLocations) {
        debugMessage("_setMarkers");

        try {

            _deleteAllMarkers();

            if (!markers)
                markers = [];

            var bounds = new google.maps.LatLngBounds();

            var locationDescription = null;
            var locationDescriptionsMatch = true;

            for (var i = 0; i < markers.length; i++) {
                var markerPosition = new google.maps.LatLng(markers[i].latitude, markers[i].longitude);

                var draggable = !MapGlobalProperties.ReadOnly;
                var markerLabel = markers[i].markerLabel || "";
                var marker = _createMarker(markerPosition, markerLabel, draggable);
                _markers.push(marker);

                bounds.extend(marker.position);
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
                setTimeout(function () {
                    var offset = 0.002;
                    var center = bounds.getCenter();
                    bounds.extend(new google.maps.LatLng(center.lat() + offset, center.lng() + offset));
                    bounds.extend(new google.maps.LatLng(center.lat() - offset, center.lng() - offset));

                    _googleMapObj.fitBounds(bounds);
                }, 200)

            } else if (markers.length == 1) {
                _googleMapObj.setCenter({ lat: markers[0].latitude, lng: markers[0].longitude });
                _googleMapObj.setZoom(14);
            } else if (markers.length == 0) {
                _googleMapObj.setCenter({ lat: 1, lng: 1 });
                _googleMapObj.setZoom(1);
            }

            _updateSearchRadius();

        } catch (ex) {
            handleError(ex);
        }
    }

    var _selectMarkerByLabel = function (selectedLabel, locationDescription) {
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
            handleError(ex);
        }
    }

    var _selectMarkerByIndex = function (markerIndex, locationDescription) {
        debugMessage("_selectMarkerByLabel");

        if (!locationDescription)
            locationDescription = "";

        try {
            _selectedMarkerIdx = -1;

            var selectedMarkerPosition = null;

            for (var i = 0; i < _markers.length; i++) {
                var selected = i == markerIndex;
                var curMarker = _markers[i];

                if (selected)
                    _selectedMarkerIdx = i;

                var draggable = selected && !MapGlobalProperties.ReadOnly;

                _updateMarker(curMarker, draggable, !selected);

                if (selected)
                    selectedMarkerPosition = { lat: curMarker.position.lat(), lng: curMarker.position.lng() };
            }

            if (selectedMarkerPosition) {
                var geoBoundsObj = _googleMapObj.getBounds();
                if (geoBoundsObj && !geoBoundsObj.contains(selectedMarkerPosition)) {
                    _googleMapObj.setCenter(selectedMarkerPosition);
                }

                var key = selectedMarkerPosition.lat + "/" + selectedMarkerPosition.lng;
                if (_geocodeResultCache[key]) {
                    getControllerScope().updateSearchText(_geocodeResultCache[key]);
                } else {

                    _geocodeRequestId++
                    var geocodeRequestId = _geocodeRequestId;

                    _geocoder.geocode({ 'location': selectedMarkerPosition }, function (results, status) {
                        debugMessage(status);
                        if (geocodeRequestId != _geocodeRequestId)
                            return;

                        try {
                            if (status === 'OK') {
                                getControllerScope().updateSearchText(results[0].formatted_address);
                                _geocodeResultCache[key] = results[0].formatted_address;
                            }
                        } catch (ex) {
                            console.log(ex);
                        }
                    });
                }
            }

            var locationDescriptionInput = document.getElementById("locationDescriptionInput");
            if (locationDescriptionInput)
                locationDescriptionInput.value = locationDescription;

            if (_selectedMarkerIdx != -1 && _markers.length > 1)
                _saveGeoLocation(_selectedMarkerIdx);
        } catch (ex) {
            handleError(ex);
        }
    }

    var _setBounds = function (bounds) {
        debugMessage("_setBounds");

        try {

            _googleMapObj.fitBounds(new google.maps.LatLngBounds(
                new google.maps.LatLng(bounds.south, bounds.west),
                new google.maps.LatLng(bounds.north, bounds.east)))
        } catch (ex) {
            handleError(ex);
        }
    }

    var _clearLocation = function () {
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
            handleError(ex);
        }
    }

    var _convertToBounds = function (latLng, radius) {
        return new google.maps.Circle({ center: latLng, radius: radius }).getBounds();
    }

    var _updateSearchRadius = function () {
        debugMessage("_updateSearchRadius");

        try {
            if (_searchRadiusCircle)
                _searchRadiusCircle.setMap(null);

            if (_markers.length == 1 && _searchRadiusInMeters > 0) {
                debugMessage("_updateSearchRadius " + _searchRadiusInMeters);

                _searchRadiusCircle = new google.maps.Circle({
                    strokeColor: '#177D93',
                    strokeOpacity: 0.3,
                    strokeWeight: 2,
                    fillColor: '#177D93',
                    fillOpacity: 0.15,
                    map: _googleMapObj,
                    center: _markers[0].position,
                    radius: _searchRadiusInMeters
                });

                _googleMapObj.fitBounds(_convertToBounds(_markers[0].position, _searchRadiusInMeters));
            }
        } catch (ex) {
            handleError(ex);
        }
    }

    var _setSearchRadius = function (radiusInMeters) {
        debugMessage("_setSearchRadius");

        try {
            _searchRadiusInMeters = parseInt(radiusInMeters);

            _updateSearchRadius();
        } catch (ex) {
            handleError(ex);
        }
    }

    return {
        Init: _init,
        SetMarkers: _setMarkers,
        SetBounds: _setBounds,
        SelectMarkerByLabel: _selectMarkerByLabel,
        ClearLocation: _clearLocation,
        SetSearchRadius: _setSearchRadius,
        SaveLocations: _saveLocations
    }
})();

var MapsApp = GoogleMapsApp;