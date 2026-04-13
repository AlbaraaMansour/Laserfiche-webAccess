// Laserfiche  - Copyright(c) 2018 Compulink Management Center, Inc.
"use strict";

var embeddedMapApp = angular.module('embeddedMapApp', ['ui.bootstrap']);

var debugMessage = function (msg) {
    if (MapGlobalProperties && MapGlobalProperties.DebugMode)
        console.log("EmbeddedMapController: " + msg);
}

embeddedMapApp.controller('EmbeddedMapController', ['$scope', '$timeout', function ($scope, $timeout) {

    $scope.mapId = MapGlobalProperties.MapID;
    $scope.readonly = MapGlobalProperties.ReadOnly;
    $scope.entryLocations = [];

    // Esri/ArcGIS properties
    $scope.ArcGISUsername = "";
    $scope.customLayers = [];
    $scope.visibleCustomLayers = [];
    $scope.customMaps = [];
    $scope.selectedMapId = "";
    $scope.showingMapsToolbar = true;

    $scope.init = function (repositoryName, mapId) {
        debugMessage("EmbeddedMapController initialized with mapId " + mapId);
        $scope.repositoryName = repositoryName;
        $scope.mapId = mapId;
        MapsApp.Application.Init();
    }

    // This page is sometimes not visible until the user clicks on a tab (e.g. import dialog), so we need
    // to dynamically show/hide the tooltip. otherwise it isn't position properly because the input box clientWidth is zero.
    $scope.disableDescriptionTooltip = false;
    $scope.disableDescriptionTooltipTimer = null;

    $scope.showDescriptionTooltip = function () {
        if ($scope.disableDescriptionTooltip || $scope.readonly)
            return false;

        var locationDescriptionInput = document.getElementById("locationDescriptionInput");
        if (!locationDescriptionInput)
            return false;

        if (!locationDescriptionInput.clientWidth) {
            $timeout(function () {
                if (!$scope.$$phase) $scope.$apply();
            }, 50);
            return false;
        }

        if (!$scope.disableDescriptionTooltipTimer) {
            $scope.disableDescriptionTooltipTimer = $timeout(function () {
                $scope.disableDescriptionTooltip = true;
            }, 2500);
        }

        return true;
    }

    $scope.updateEntryLocations = function (entryLocations) {
        debugMessage("updateEntryLocations");
        $scope.entryLocations = entryLocations;
        if (!$scope.$$phase) $scope.$apply();
    }

    $scope.initializeLocationDescription = function (locationDescription) {
        debugMessage("initializeLocationDescription");

        if (!locationDescription || !locationDescription.length)
            return;
        
        $scope.model.locationDescription = locationDescription;
        if (!$scope.$$phase) $scope.$apply();
    }

    $scope.selectAddress = function (addressObj) {

        for (var i = 0; i < $scope.entryLocations.length; i++) {
            $scope.entryLocations[i].selected = false;
        }

        if (addressObj) {
            addressObj.selected = true;
            MapsApp.Application.SelectMarkerByLabel(addressObj.markerLabel, addressObj.locationDescription);
        }
    }

    $scope.selectAddressByIndex = function (index) {
        if (index >= 0 && index < $scope.entryLocations.length)
            $scope.selectAddress($scope.entryLocations[index]);
    }

    $scope.selectAddressByLabel = function (label) {

        $scope.selectAddress(null);

        for (var i = 0; i < $scope.entryLocations.length; i++) {
            var addressObj = $scope.entryLocations[i];
            if (addressObj.markerLabel == label) {
                addressObj.selected = true;

                MapsApp.Application.SelectMarkerByLabel(addressObj.markerLabel, addressObj.locationDescription);
            }
        }

        for (var i = 0; i < $scope.entryLocations.length; i++) {
            if ($scope.entryLocations[i].selected) {
                var thisRow = $("#addressListingRow_" + i);
                var addressListing = $("#addressListingColumn");

                if (thisRow[0].offsetTop + thisRow[0].clientHeight >= addressListing[0].clientHeight)
                    addressListing.scrollTop(thisRow[0].offsetTop);
                else if (thisRow[0].offsetTop < addressListing[0].clientHeight)
                    addressListing.scrollTop(thisRow[0].offsetTop);

                break;
            }
        }

        if (!$scope.$$phase) $scope.$apply();
    }

    $scope.handleAddressRowKeydown = function (e, addressObj, $index) {
        switch (e.keyCode) {
            case 13:
            case 32:
                $scope.selectAddress(addressObj);
                e.preventDefault();
                e.stopPropagation();
                break;
            case 38: // up
                var next = $index - 1;
                if (next < 0)
                    $('#addressListingRow_' + ($scope.entryLocations.length - 1)).focus();
                else
                    $('#addressListingRow_' + next).focus();
                e.preventDefault();
                e.stopPropagation();
                break;
            case 40: // down
                var next = $index + 1;
                if (next > $scope.entryLocations.length - 1)
                    $('#addressListingRow_' + 0).focus();
                else
                    $('#addressListingRow_' + next).focus();
                e.preventDefault();
                e.stopPropagation();
                break;
        }
    }

    $scope.model = {
        locationDescription: "",
        addressSearchText: ""
    }

    $scope.manualLocationDescription = false;

    $scope.userChangeLocationDescription = function () {
        debugMessage("userChangeLocationDescription");

        $scope.manualLocationDescription = true;

        for (var i = 0; i < $scope.entryLocations.length; i++) {
            if ($scope.entryLocations[i].selected)
                $scope.entryLocations[i].locationDescription = $scope.model.locationDescription;
        }

        $scope.sendAddressToParent();

        MapsApp.Application.SaveLocations();
    }

    $scope.dialogId = "";

    $scope.locationDescriptionBlurHandler = function () {
        debugMessage("locationDescriptionBlurHandler");

        if ($scope.manualLocationDescription) {
            var askForApplyToAll = false;
            var locationSelected = false;

            for (var i = 0; i < $scope.entryLocations.length; i++) {
                if ($scope.entryLocations[i].locationDescription != $scope.model.locationDescription)
                    askForApplyToAll = true;

                if ($scope.entryLocations[i].selected)
                    locationSelected = true;
            }

            var curDialogId = new Date().getTime();
            $scope.dialogId = curDialogId;

            if (askForApplyToAll) {

                $scope.showingDialog(true);

                var text = StringTable["APPLY_LOCATION_DESCRIPTION_TO_ALL"];
                $("#dialog-confirm-text").text(text);

                $("#dialog-confirm").dialog({
                    title: StringTable["UPDATE_DESCRIPTION"],
                    resizable: false,
                    draggable: false,
                    height: "auto",
                    width: 500,
                    modal: true,
                    buttons: {
                        "UPDATE_ALL_ENTRIES": {
                            text: StringTable["UPDATE_ALL_ENTRIES"],
                            class: "okButton",
                            click: function () {
                                $scope.showingDialog(false);
                                $(this).dialog("close");

                                if (curDialogId == $scope.dialogId) {
                                    for (var i = 0; i < $scope.entryLocations.length; i++) {
                                        $scope.entryLocations[i].locationDescription = $scope.model.locationDescription;
                                    }

                                    MapsApp.Application.SaveLocations();

                                    if (!$scope.$$phase) $scope.$apply();
                                }
                            }
                        },
                        "CANCEL": {
                            text: locationSelected ? StringTable["UPDATE_THIS_ENTRY"] : StringTable["CANCEL"],
                            class: "cancelButton",
                            click: function () {
                                $scope.showingDialog(false);
                                $(this).dialog("close");
                            }
                        },
                    }
                });
            }
        }
    }

    $scope.newGeocodeFormattedAddress = function (locationDescription) {
        if ($scope.manualLocationDescription)
            return; // don't clobber manual updates

        $scope.model.locationDescription = locationDescription;

        for (var i = 0; i < $scope.entryLocations.length; i++) {
            $scope.entryLocations[i].locationDescription = $scope.model.locationDescription;
        }

        $scope.sendAddressToParent();
        if (!$scope.$$phase) $scope.$apply();
    }

    $scope.newAddressSearchText = function (addressSearchText) {
        $scope.model.addressSearchText = addressSearchText;
        if (!$scope.$$phase) $scope.$apply();
    }

    $scope.markerUpdated = function (oldlabel, newlabel) {
        debugMessage("markerUpdated, " + oldlabel + ", " + newlabel);

        for (var i = 0; i < $scope.entryLocations.length; i++) {
            if ((oldlabel == null) || (oldlabel.length == 0) || $scope.entryLocations[i].markerLabel == oldlabel) {
                $scope.entryLocations[i].markerLabel = newlabel;

                if (!$scope.manualLocationDescription) {
                    $scope.entryLocations[i].locationDescription = "";
                }
            }
        }
    }

    $scope.locationUpdated = function (label, locationDescription) {
        debugMessage("locationUpdated, " + label + ", " + locationDescription);

        if (!$scope.manualLocationDescription) {
            for (var i = 0; i < $scope.entryLocations.length; i++) {
                if ((label == null) || (label.length == 0) || $scope.entryLocations[i].markerLabel == label) {
                    $scope.entryLocations[i].locationDescription = locationDescription;
                }
            }
        }

        $scope.sendAddressToParent();
        if (!$scope.$$phase) $scope.$apply();
    }

    $scope.getEntryInfosByLabel = function (label) {
        var entryInfos = [];

        for (var i = 0; i < $scope.entryLocations.length; i++) {
            if ($scope.entryLocations[i].markerLabel == label) {
                entryInfos.push({
                    entryId: $scope.entryLocations[i].entryId,
                    locationDescription: $scope.entryLocations[i].locationDescription
                });
            }
        }

        return entryInfos;
    }

    $scope.hasEntryWithoutLocation = function () {
        for (var i = 0; i < $scope.entryLocations.length; i++) {
            var label = $scope.entryLocations[i].markerLabel;
            if (!label || (label.length == 0))
                return true;
        }

        return false;
    }

    $scope.getEntryCount = function () {
        return $scope.entryLocations.length;
    }

    $scope.sendAddressToParent = function () {
        debugMessage("sendAddressToParent, " + $scope.model.addressSearchText + ", " + $scope.model.locationDescription);
        sendMessageToParent("MapViewer_SearchTextChanged", {
            AddressSearchText: $scope.model.addressSearchText,
            LocationDescription: $scope.model.locationDescription
        });
    }

    $scope.clearAddressSearchText = function () {
        debugMessage("clearAddressSearchText");
        $scope.model.addressSearchText = "";
        $scope.sendAddressToParent();
    }

    $scope.updateSearchText = function (newSearchText) {
        debugMessage("updateSearchText");
        if (newSearchText != $scope.model.addressSearchText) {
            $scope.model.addressSearchText = newSearchText;
            $scope.sendAddressToParent();

            if (!$scope.$$phase) $scope.$apply();
        }
    }

    $scope.clearLocation = function () {
        debugMessage("clearLocation");
        $scope.selectAddress(null);
        MapsApp.Application.ClearLocation();
        if (!$scope.$$phase) $scope.$apply();
    }

    $scope.showingDialog = function (showing) {
        sendMessageToParent("MapViewer_ShowingDialog", { showing: showing });
    }

    $scope.addCustomLayer = function (layerDef) {
        $scope.customLayers.push(layerDef);

        $scope.customLayers.sort(function (a, b) {
            if (a.sortIndex < b.sortIndex) {
                return -1;
            }
            if (a.sortIndex > b.sortIndex) {
                return 1;
            }

            // names must be equal
            return 0;
        });
    }

    $scope.toggleLayer = function (layerDef, wasVisible, $event) {

        if (wasVisible) {
            MapsApp.Application.HideLayer(layerDef);

            for (var i = 0 ; i < $scope.visibleCustomLayers.length; i++) {
                if ($scope.visibleCustomLayers[i].id == layerDef.id) {
                    $scope.visibleCustomLayers.splice(i, 1);
                    break;
                }
            }

            layerDef.visible = false;
        } else {
            MapsApp.Application.ShowLayer(layerDef);
            $scope.visibleCustomLayers.push(layerDef);
            layerDef.visible = true;
        }

        if ($event)
            $event.stopPropagation();
    }

    $scope.isLayerVisible = function (layerDef) {
        for (var i = 0 ; i < $scope.visibleCustomLayers.length; i++) {

            var visibleLayer = $scope.visibleCustomLayers[i];

            if (visibleLayer.id && visibleLayer.id.length > 0) {
                if (visibleLayer.id == layerDef.id)
                    return true;
            }

            if (visibleLayer.url && visibleLayer.url.length > 0) {
                if (visibleLayer.url == layerDef.url)
                    return true;
            }
        }

        return false;
    }

    $scope.addCustomMap = function (mapDef) {
        $scope.customMaps.push(mapDef);
    }

    $scope.finishedLoadingMaps = function () {
        $scope.loadingMaps = false;
        $scope.finishedLoading = true;

        $('.mapsDropdown').addClass('open'); // Opens the dropdown

        if (!$scope.$$phase) $scope.$apply();
    }

    $scope.canceledSignIn = function () {
        $scope.loadingMaps = false;
        $scope.finishedLoading = false;

        if (!$scope.$$phase) $scope.$apply();
    }

    $scope.finishedLoadingLayers = function () {
        $scope.loadingLayers = false;
        $scope.finishedLoading = true;

        if (!$scope.$$phase) $scope.$apply();
    }

    $scope.showMap = function (mapDef) {
        $scope.customLayers = [];
        $scope.visibleCustomLayers = [];
        $scope.selectedMapId = mapDef.id;
        $scope.loadingLayers = true;
        MapsApp.Application.SelectMap(mapDef);

        if (!$scope.$$phase) $scope.$apply();
    }

    $scope.initSignin = function ($event) {
        if (!$scope.finishedLoading && !$scope.loadingMaps) {
            $scope.loadingMaps = true;
            MapsApp.Application.LoadItems(false);

            if ($event && $event.stopPropagation)
                $event.stopPropagation();
        }

        if (!$scope.$$phase) $scope.$apply();
    }

    $scope.setArcGISUsername = function (arcGISUsername) {

        // Unload maps/layers
        $scope.customMaps = [];
        $scope.customLayers = [];
        $scope.selectedMapId = "";
        $scope.finishedLoading = false;

        $scope.ArcGISUsername = arcGISUsername;
        if (!$scope.$$phase) $scope.$apply();
    }

    $scope.signOut = function () {

        MapsApp.Application.SignOut();

        if (!$scope.$$phase) $scope.$apply();
    }

    $scope.mapInitComplete = function () {

        sendMessageToParent("MapViewer_MapInitialized");

        $scope.initComplete = true;

        if (!$scope.$$phase) $scope.$apply();
    }
}])

window.onmessage = function (e) {
    try {
        if (!e || !e.data || !e.data.config || !e.data.config.target || e.data.config.target != 'mapViewerIframe')
            return;

        if (e.data.config.mapId != MapGlobalProperties.MapID)
            return;

        debugMessage("Map received: " + JSON.stringify(e.data, null, "\t"));

        if (e.data.commandObj) {
            if (e.data.commandObj.command == "MapViewer_UpdateAddress") {
                // When in import mode, we don't want to sync the location description with the search box
                if (MapGlobalProperties.MapContainerType != "import") {
                    var addressBox = document.getElementById('addressSearchBox');
                    if (addressBox)
                        addressBox.value = e.data.commandObj.address;
                }
            } else if (e.data.commandObj.command == "MapViewer_SetMapMarkers") {
                MapsApp.Application.SetMarkers(e.data.commandObj.markers, e.data.commandObj.entryLocations);
            } else if (e.data.commandObj.command == "MapViewer_SetMapBounds") {
                MapsApp.Application.SetBounds(e.data.commandObj.bounds);
            } else if (e.data.commandObj.command == "MapViewer_SetSearchRadius") {
                MapsApp.Application.SetSearchRadius(e.data.commandObj.radiusInMeters);
            } else if (e.data.commandObj.command == "MapViewer_ClearLocation") {
                MapsApp.Application.ClearLocation();
            } else if (e.data.commandObj.command == "MapViewer_SignInResult") {
                MapsApp.Application.SignInResult(e.data.commandObj.success, e.data.commandObj.token, e.data.commandObj.tokenExpires,
                    e.data.commandObj.username, e.data.commandObj.error);
            }
        }
    }
    catch (ex) {
        debugMessage(ex)
    }
};

var NotifyParentOfInitialization = function () {
    sendMessageToParent("MapViewer_MapInitialized");
}

var sendMessageToParent = function (command, data) {

    var cmdObj = {
        msgTarget: "embeddedMapViewer",
        mapId: MapGlobalProperties.MapID,
        command: command
    }

    if (data)
        cmdObj.data = data;

    var cmdString = JSON.stringify(cmdObj, null, "\t");

    debugMessage("Sending to parent: " + cmdString);

    window.parent.postMessage(cmdString, '*');
}

var getControllerScope = function () {
    return angular.element(document.getElementById('body')).scope();
}
