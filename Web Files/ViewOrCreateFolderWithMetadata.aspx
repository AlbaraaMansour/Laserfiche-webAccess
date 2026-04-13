<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="ViewOrCreateFolderWithMetadata.aspx.cs" Inherits="Laserfiche.WebAccess.ViewOrCreateFolderWithMetadata" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml" lang="<%= UICultureName %>">
<head runat="server">
    <title></title>
    <style type="text/css">
        .rendering {
            background-image: url(Viewer/web/images/loading-icon.gif);
            background-repeat: no-repeat;
            background-attachment: fixed;
            background-position: center;
        }
    </style>
    

    <script type="text/javascript"><%= WalkMeScript %></script>
</head>
<body class="rendering">
    <form id="form1" runat="server">
        <asp:ScriptManager ID="smMain" runat="server" EnablePageMethods="true" />
        <script type="text/javascript">
            var iframeIntegration = (function () {
                var redirectUrl, needGetMetadata, folderId, repoName, useNewRoot, metadataSource, needPath, initErrorCode, initErrorMessage, loginInfo, trackingOptions;

                function receiveMessage(e) {
                    window.PageMethods.ValidateHost(e.origin, validateHostSuccessCallBack, validateHostFailCallBack, e);
                }

                function validateHostSuccessCallBack(result, e) {
                    if (result) {
                        if (verifyMessageComplete(e.data)) {
                            try {
                                trackEvent(e.data.metadata, e.data.folderName);
                            }
                            catch(e) {}
                            window.PageMethods.HandleMessage(repoName, e.data.path, e.data.metadata.template, e.data.metadata.fields, e.data.shortcuts, e.data.folderName, folderId, handleMessageSuccessCallBack, handleMessageFailedCallBack);
                        }
                        else {
                            sendError(0, "MISSING_PARAMETER");
                        }
                    }
                }

                function getBaseTrackingProperty() {
                    trackingProperties = {
                        accountId: loginInfo.cloudAccountID,
                        module: "Repository",
                        repositoryId: repoName,
                        userId: loginInfo.cloudUserID
                    };
                    return trackingProperties;
                }

                function trackPage() {
                    if (window.analytics != null) {
                        properties = getBaseTrackingProperty();
                        properties.sourceHost = extractHostname(metadataSource);
                        properties.title = "";
			            properties.search = "";
			            properties.referrer = "";
			            properties.url = "";
                        window.analytics.page('repository', 'IframeIntegration', properties, trackingOptions);
                    }
                }

                function trackEvent(metadata, folderName) {
                    if (window.analytics != null) {
                        var isCreate = folderId == 0;
                        var hasFolderName = folderName != null && folderName.length > 0;
                        var hasTemplate = metadata.template != null && metadata.template.length > 0;
                        var hasFieldMapping = metadata.fields != null && metadata.fields.length > 0 && metadata.fields != "{}";
                        var hasMetadata = hasTemplate || hasFieldMapping;
                        properties = getBaseTrackingProperty();
                        properties.isCreate = isCreate;
                        properties.hasFolderName = hasFolderName;
                        properties.hasMetadata = hasMetadata;
                        window.analytics.track('CreatedOrUpdatedFolderUsingIframeIntegration', properties, trackingOptions);
                    }
                }

                function verifyMessageComplete(msg) {
                    return (typeof msg.metadata != "undefined")
                        && (typeof msg.path != "undefined")
                        && (typeof msg.shortcuts != "undefined")
                        && (typeof msg.folderName != "undefined")
                        && (typeof msg.metadata.template != "undefined")
                        && (typeof msg.metadata.fields != "undefined");
                }

                function validateHostFailCallBack() {}

                function handleMessageSuccessCallBack(resultJson) {
                    var result = JSON.parse(resultJson);
                    var folderId = parseInt(result.FolderId);
                    if (result.ErrorMessage.length > 0) {
                        sendError(0, result.ErrorMessage);
                    }
                    else {
                        if (hasErrorToSend(result)) {
                            var respond = {
                                method: "set",
                                item: "error",
                                value: {
                                    code: 3,
                                    info: {
                                        invalidTemplateId: result.InvalidTemplateId,
                                        invalidFieldIds: result.InvalidFieldIds,
                                        invalidFieldValues: result.InvalidFieldValues,
                                        isMetadataFailed: (result.IsMetadataFailed == "true")
                                    }
                                }
                            };
                            window.parent.postMessage(respond, metadataSource);
                        }
                        if (folderId != 0) {
                            if (needPath) {
                                var respond = {
                                    method: "set",
                                    item: "folderId",
                                    value: folderId.toString()
                                };
                                window.parent.postMessage(respond, metadataSource);
                            }
                            window.PageMethods.GetUrl(repoName, folderId, useNewRoot, getUrlSuccessCallBack, getUrlFailedCallBack);
                        }
                    }
                }

                function hasErrorToSend(result) {
                    return (result.InvalidTemplateId != null && result.InvalidTemplateId.length > 0)
                        || (result.InvalidFieldIds != null && result.InvalidFieldIds.length > 0)
                        || (result.InvalidFieldValues != null && result.InvalidFieldValues.length > 0)
                        || (result.IsMetadataFailed == "true");
                }

                function handleMessageFailedCallBack() {
                    sendError(0, "REQUEST_FAIL");
                }

                function getUrlSuccessCallBack(url) {
                    if (url) {
                        window.location = finalizeRedirectUrl(url);
                    }
                }

                function getUrlFailedCallBack(error) {
                    sendError(0, "GET_URL_FAIL");
                }

                function finalizeRedirectUrl(url) {
                    var hash = window.location.hash;
                    if (hash && hash[0] == '#')
                        hash = hash.substr(1);
                    if (hash)
                        url += '&' + hash;

                    return url;
                }

                function getMetadata() {
                    var request = {
                        method: "get",
                        item: "info",
                        type: needPath ? "create" : "update"
                    };
                    window.parent.postMessage(request, metadataSource);
                }

                function sendError(errCode, msg) {
                    var respond = {
                        method: "set",
                        item: "error",
                        value: {
                            code: errCode,
                            info: {
                                message: msg
                            }
                        }
                    };
                    window.parent.postMessage(respond, metadataSource);
                }

                function initAnalytics() {
	                // Create a queue, but don't obliterate an existing one!
	                analytics = window.analytics = window.analytics || [];

	                // If the real analytics.js is already on the page return.
	                if (analytics.initialize) return;

	                // If the snippet was invoked already show an error.
	                if (analytics.invoked) {
		                if (window.console && console.error) {
			                console.log('BI snippet included twice.');
		                }
		                return;
	                }

	                // Invoked flag, to make sure the snippet
	                // is never invoked twice.
	                analytics.invoked = true;

	                // A list of the methods in Analytics.js to stub.
	                analytics.methods = [
	                  'trackSubmit',
	                  'trackClick',
	                  'trackLink',
	                  'trackForm',
	                  'pageview',
	                  'identify',
	                  'reset',
	                  'group',
	                  'track',
	                  'ready',
	                  'alias',
	                  'debug',
	                  'page',
	                  'once',
	                  'off',
	                  'on'
	                ];

	                // Define a factory to create stubs. These are placeholders
	                // for methods in Analytics.js so that you never have to wait
	                // for it to load to actually record data. The `method` is
	                // stored as the first argument, so we can replay the data.
	                analytics.factory = function (method) {
		                return function () {
			                var args = Array.prototype.slice.call(arguments);
			                args.unshift(method);
			                analytics.push(args);
			                return analytics;
		                };
	                };

	                // For each of our methods, generate a queueing stub.
	                for (var i = 0; i < analytics.methods.length; i++) {
		                var key = analytics.methods[i];
		                analytics[key] = analytics.factory(key);
	                }

	                // Define a method to load Analytics.js from our CDN,
	                // and that will be sure to only ever load it once.
                    analytics.load = function (key, env, options) {
                        // Create an async script element based on your key.
                        var script = document.createElement('script');
                        script.type = 'text/javascript';
                        script.async = true;
                        script.src = "https://lfxstatic.com/lib/LaserficheUsageTracking/latest/analytics.min.js";

                        // Insert our script next to the first script element.
                        var first = document.getElementsByTagName('script')[0];
                        first.parentNode.insertBefore(script, first);
                        analytics._loadOptions = options;
                        analytics._writeKey = key;
                        analytics._environment = env;
                    };

	                // Add a version to keep track of what's in the wild.
	                analytics.SNIPPET_VERSION = '4.1.0';

	                var apiInfo = <%= BusinessIntelligenceInfoJson %>;
                    if (apiInfo && apiInfo.apiKey && apiInfo.environment) {
                        // Load Analytics.js with your key, which will automatically
                        // load the tools you've enabled for your account. Boosh!
                        analytics.load(apiInfo.apiKey, apiInfo.environment);

		                // Make the first page call to load the integrations. If
		                // you'd like to manually name or tag the page, edit or
		                // move this call however you'd like.
		                //analytics.page();
	                }
                }

                function extractHostname(fullUrl) {
                    var location = document.createElement("a");
                    location.href = fullUrl;
                    return location.hostname;
                }

                return {
                    handleInitResult: function (redirectUrlInput, needGetMetadataInput, folderIdInput, repoNameInput, useNewRootInput, metadataSourceInput,
                        needPathInput, initErrorCodeInput, initErrorMessageInput, loginInfoInput) {
                        redirectUrl = redirectUrlInput;
                        needGetMetadata = needGetMetadataInput;
                        folderId = folderIdInput;
                        repoName = repoNameInput;
                        useNewRoot = useNewRootInput;
                        metadataSource = metadataSourceInput;
                        needPath = needPathInput;
                        initErrorCode = initErrorCodeInput;
                        initErrorMessage = initErrorMessageInput;
                        loginInfo = loginInfoInput;
                        trackingOptions = {
                            context: {
                                page: {
                                    title: '',
                                    search: '',
                                    referrer: '',
                                    url: ''
                                }
                            }
                        };

                        if (loginInfo.cloudMode && loginInfo.enableActivityTracking && window.analytics == null) {
                            try {
                                initAnalytics();
                            }
                            catch(e) {}
                        }

                        try {
                            trackPage();
                        }
                        catch(e) {}
                        
                        if (redirectUrl.length > 0) {
                            window.location = finalizeRedirectUrl(redirectUrl);
                        } else if (needGetMetadata) {
                            window.addEventListener("message", receiveMessage);
                            getMetadata();
                        } else {
                            sendError(initErrorCode, initErrorMessage);
                        }
                    }
                }
            })();

            window.onload = iframeIntegration.handleInitResult(
                "<%= HttpUtility.JavaScriptStringEncode(RedirectTo) %>",
                <%= NeedGetMetadata ? "true" : "false" %>,
                <%= FolderId %>,
                "<%= HttpUtility.JavaScriptStringEncode(RepoName) %>", 
                <%= HttpUtility.JavaScriptStringEncode(NewRoot.ToString().ToLower()) %>,
                "<%= HttpUtility.JavaScriptStringEncode(MetadataSource) %>",
                <%= HttpUtility.JavaScriptStringEncode(NeedPath.ToString().ToLower()) %>,
                <%= (int)InitError %>,
                "<%= HttpUtility.JavaScriptStringEncode(InitErrorMessage) %>",
                {
                    "cloudMode": <%= CloudMode.ToString().ToLower() %>,
                    "enableActivityTracking": <%= EnableActivityTracking.ToString().ToLower() %>,
                    "cloudAccountID": "<%= HttpUtility.JavaScriptStringEncode(CloudAccountID) %>",
                    "cloudUserID": "<%= HttpUtility.JavaScriptStringEncode(CloudUserID) %>"
                }
            );
        </script>
    </form>
</body>
</html>
