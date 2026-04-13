<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CreateVolume.aspx.cs" Inherits="Laserfiche.WebAccess.Dialogs.Management.CreateVolume" MasterPageFile="~/Dialogs/AngularMasterDialog.Master" %>
<%@ MasterType VirtualPath="~/Dialogs/AngularMasterDialog.Master" %>

<%@ Register TagPrefix="Lf" Namespace="Laserfiche.WebAccess.Common.UtilControls" Assembly="WebAccessCommon"  %>
<%@ Import Namespace="Laserfiche.WebAccess.Resources" %>

<asp:Content ID="Content2" ContentPlaceHolderID="BodyPlaceHolder" Runat="Server">
    <form name="createVolumeForm">
        <div>
            <label lf-localize="VOLUME_NAME"></label>
            <input type="text" ng-model="volumeName" />
        </div>
        <div>
            <label lf-localize="PATH_TO_VOLUME"></label>
            <div>
                <label lf-localize="FIXED_PATH"></label>
                <input type="text" ng-model="fixedPath" />
            </div>
            <div>
                <label lf-localize="REMOVABLE"></label>
                <input type="text" ng-model="removablePath" />
            </div>
        </div>
        <div>
            <label lf-localize="DATA_LOCATION"></label>
            <div>
                <label lf-localize="IMAGES"></label>
                <input type="radio" id="fixedImages" name="imageLocation" value="fixed" ng-model="imageLocation" />
                <label for="fixedImages" lf-localize="FIXED"></label>
                <input type="radio" id="removableImages" name="imageLocation" value="removable" ng-model="imageLocation" />
                <label for="removableImages" lf-localize="REMOVABLE"></label>
            </div>
            <div>
                <label lf-localize="TEXT"></label>
                <input type="radio" id="fixedText" name="textLocation" value="fixed" ng-model="textLocation" />
                <label for="fixedText" lf-localize="FIXED"></label>
                <input type="radio" id="removableText" name="textLocation" value="removable" ng-model="textLocation" />
                <label for="removableText" lf-localize="REMOVABLE"></label>
            </div>
            <div>
                <label lf-localize="ELECTRONIC_FILES"></label>
                <input type="radio" id="fixedElectronicFiles" name="electronicFileLocation" value="fixed" ng-model="electronicFileLocation" />
                <label for="fixedElectronicFiles" lf-localize="FIXED"></label>
                <input type="radio" id="removableElectronicFiles" name="electronicFileLocation" value="removable" ng-model="electronicFileLocation" />
                <label for="removableElectronicFiles" lf-localize="REMOVABLE"></label>
            </div>
        </div>
        <div>
            <label lf-localize="VOLUME_TYPE"></label>
            <div>
                <input type="radio" id="physicalVolumeType" name="volumeType" value="physical" ng-model="volumeType" />
                <label for="physicalVolumeType" lf-localize="PHYSICAL_VOLUME"></label>
                <div>
                    <input type="checkbox" ng-model="setPhysicalVolumeSizeLimit"/>
                    <label lf-localize="SIZE_LIMIT"></label>
                    <input type="text"ng-model="physicalVolumeSizeLimit"/>
                </div>
            </div>
            <div>
                <input type="radio" id="logicalVolumeType" name="volumeType" value="logical" ng-model="volumeType" />
                <label for="logicalVolumeType" lf-localize="LOGICAL_VOLUME"></label>
                <div>
                    <input type="checkbox" ng-model="setRolloverSizeLimit"/>
                    <label lf-localize="ROLLOVER_SIZE_LIMIT"></label>
                    <input type="text"ng-model="rolloverSizeLimit"/>
                </div>
                <div>
                    <input type="checkbox" ng-model="setRolloverEvery"/>
                    <label lf-localize="ROLLOVER_EVERY"></label>
                    <input type="text" ng-model="rolloverEveryValue"/>
                    <select ng-model="rolloverEveryUnitOfMeasure" ng-options="x.name for x in rolloverEveryUnitOfMeasureOptions"></select>
                </div>
            </div>
            <div>
                <div>
                    <input type="checkbox" ng-model="markFilesAsPermanent" />
                    <label lf-localize="MARK_FILES_AS_PERMANENT"></label>
                </div>
                <div>
                    <input type="checkbox" ng-model="validateChecksums" />
                    <label lf-localize="VALIDATE_CHECKSUMS"></label>
                </div>
            </div>
        </div>


    </form>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="FooterPlaceHolder" Runat="Server">
    <button class="btn btn-primary" ng-click="saveClick()" ng-disabled="createVolumeForm.$invalid" lf-localize="SAVE" lf-default></button>
    <button class="btn" ng-click="cancelClick()" lf-localize="CANCEL"></button>
</asp:Content>
