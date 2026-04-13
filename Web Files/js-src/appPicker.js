// Copyright (c) Laserfiche.

function AppPickerElement() {
    this.appPickerElement = null;
    this.menuElement = null;
    this.dropdownElement = null;
    this.backgroundTriangle = null;
    this.foregroundTriangle = null;
    this.open = false;
    this.appPickerElementId = "";
    this.appPickerTriggerColor = "#707070";
    this.appPickerTriggerHoverColor = "#ff6305";
    this._retriesToFindElement = 1;
    this._outsideClickHandler = this._checkOutsideClick.bind(this);
    this._keyupHandler = this._escapeKeyup.bind(this);
    this._langCookieName = 'Language';
    this._cookieLanguage = null;
}

AppPickerElement.prototype.init = function () {
    if (!this.settings || !this.settings.enabled) {
        return;
    }

    this.appPickerElementId = "placeForAppPicker";

    if (document.getElementById(this.appPickerElementId) === null) {
        if (this._retriesToFindElement < 4) { window.setTimeout(this.init.bind(this), (250 * this._retriesToFindElement)); }
        else { console.error("Element " + this.appPickerElementId + " was not found. App picker was not created"); }
        this._retriesToFindElement++;
        return;
    }

    if (document.getElementById("appPickerHolder")) {
        return;
    }

    let css = document.createElement('link');
    css.rel = "stylesheet";
    css.type = "text/css";
    css.href = "Assets/app-picker-styles.css";
    document.head.appendChild(css);
    this.createAppPickerElement();
};

AppPickerElement.prototype.registerClickHandler = function () {
    document.addEventListener("click", this._outsideClickHandler);
    document.addEventListener("keyup", this._keyupHandler);
    return;
};

// Used if you want to remove the events associated with the app picker
AppPickerElement.prototype.deregisterClickHandler = function () {
    document.removeEventListener("click", this._outsideClickHandler);
    document.removeEventListener("keyup", this._keyupHandler);
    return;
};

/*
 * Creates all the html that makes up the app picker
 */
AppPickerElement.prototype.createAppPickerElement = function (ready) {
    // Creates a div that is the base for all rest of the app picker
    this.appPickerElement = document.createElement("div");
    this.appPickerElement.id = "appPickerHolder";
    this.appPickerElement.classList.add("boxSizing");

    // Add a event listener for the document that will listen for the user to click
    this.registerClickHandler();

    // Creates the container for the trigger of the app picker
    this.menuElement = document.createElement("button");
    this.menuElement.type = "button";
    this.menuElement.id = "appPickerTrigger";
    this.menuElement.tabIndex = 0;
    this.menuElement.ariaLabel = this._localize("CONFIGURATION_APP_PICKER_SETTING_TITLE");

    // Creates and adds the svg element for the trigger of the app picker
    var appPickerIcon = document.createElementNS("http://www.w3.org/2000/svg", "svg");
    appPickerIcon.setAttributeNS("http://www.w3.org/2000/xmlns/", "xmlns:xlink", "http://www.w3.org/1999/xlink");
    appPickerIcon.setAttribute("version", "1.1");
    appPickerIcon.setAttribute("width", 24);
    appPickerIcon.setAttribute("height", 24);
    appPickerIcon.setAttribute("viewBox", "0 0 24 24");
    appPickerIcon.setAttribute("id", "app-picker-svg-path");
    appPickerIcon.setAttribute("color", this.appPickerTriggerColor);
    appPickerIcon.innerHTML = '<use xlink:href="v' + this.javaScriptVersion + '/assets/images/svg_icons/waicon_all.svg#' + 'app-picker' + '"></use>';

    this.menuElement.onmouseover = function (event) {
        var element = this.menuElement.querySelector("#app-picker-svg-path");
        if (!element) { console.error("No app-picker-svg-path was found"); }
        element.setAttribute('data-mousedover', true);
        element.setAttribute("color", this.appPickerTriggerHoverColor);
    }.bind(this);
    this.menuElement.onmouseout = function (event) {
        var element = this.menuElement.querySelector("#app-picker-svg-path");
        if (!element) { console.error("No app-picker-svg-path was found"); }
        element.removeAttribute('data-mousedover');
        if (!element.getAttribute('data-focused'))
            element.setAttribute("color", this.appPickerTriggerColor);
    }.bind(this);

    this.menuElement.onfocus = function (event) {
        var element = this.menuElement.querySelector("#app-picker-svg-path");
        if (!element) { console.error("No app-picker-svg-path was found"); }
        element.setAttribute('data-focused', true);
        element.setAttribute("color", this.appPickerTriggerHoverColor);
    }.bind(this);
    this.menuElement.onblur = function (event) {
        var element = this.menuElement.querySelector("#app-picker-svg-path");
        if (!element) { console.error("No app-picker-svg-path was found"); }
        element.removeAttribute('data-focused');
        if (!element.getAttribute('data-mousedover'))
            element.setAttribute("color", this.appPickerTriggerColor);
    }.bind(this);

    // Adds the icon to the trigger elements container
    this.menuElement.appendChild(appPickerIcon);

    // Add a click listener for when users click on the app pickers trigger
    this.menuElement.onclick = this.toggleDropdown.bind(this);

    // Adds the app pickers trigger section to the main element.
    this.appPickerElement.appendChild(this.menuElement);

    // Create the main content holder for the dropdown itself
    this.dropdownElement = document.createElement("div");
    this.dropdownElement.id = "app-picker-dropdown";
    this.dropdownElement.hidden = !this.open;

    this.appContentHolderEle = document.createElement("div");
    this.appContentHolderEle.id = "app-picker-content-holder";
    this.appContentHolderEle.classList.add("app-picker-flex-item");

    // Create all the applications and add them to the app picker
    this._createAppCategories(this.appContentHolderEle);
    this.dropdownElement.style.width = "280px";
    this.dropdownElement.appendChild(this.appContentHolderEle);

    this.backgroundTriangle = document.createElement("div");
    this.backgroundTriangle.classList.add("app-picker-background-triangle");
    this.backgroundTriangle.hidden = !this.open;
    this.foregroundTriangle = document.createElement("div");
    this.foregroundTriangle.classList.add("app-picker-foreground-triangle");
    this.foregroundTriangle.hidden = !this.open;

    this.appPickerElement.appendChild(this.backgroundTriangle);
    this.appPickerElement.appendChild(this.foregroundTriangle);

    this.appPickerElement.appendChild(this.dropdownElement);

    // Add the app picker to the place we defined in the UI
    document.getElementById(this.appPickerElementId).appendChild(this.appPickerElement);

    window.addEventListener('resize', this._setDropDownRightPx.bind(this), true);
};

AppPickerElement.prototype._escapeKeyup = function (event) {
    if (event.keyCode == 27) {
        this.close();
    }
};

AppPickerElement.prototype._checkOutsideClick = function (event, detail) {
    var target = event.target;
    while (target) {
        if (target == this.appPickerElement) {
            return;
        }
        target = target.parentElement;
    }
    this.close();
};

AppPickerElement.prototype.toggleDropdown = function () {
    this.open ? this.close() : this.openDropdown();
    return;
};

AppPickerElement.prototype.openDropdown = function () {
    this._setDropDownRightPx();
    this.open = true;
    this.dropdownElement.hidden = !this.open;
    this.backgroundTriangle.hidden = !this.open;
    this.foregroundTriangle.hidden = !this.open;
    this.menuElement.style.backgroundColor = "#237CB3";
};

AppPickerElement.prototype.close = function (event) {
    this.open = false;
    this.dropdownElement.hidden = !this.open;
    this.backgroundTriangle.hidden = !this.open;
    this.foregroundTriangle.hidden = !this.open;
    this.menuElement.style.removeProperty("background-color");
};

AppPickerElement.prototype._getCookies = function () {
    cookieStrings = document.cookie.split('; ');
    cookies = {};
    for (i = 0, len = cookieStrings.length; i < len; i++) {
        var cookie = cookieStrings[i];
        cookies[cookie.slice(0, cookie.indexOf('='))] = cookie.slice(cookie.indexOf('=') + 1);
    }
    return cookies;
};


/*
 * Go through all the apps that the user has and create the Categories
 */
AppPickerElement.prototype._createAppCategories = function (mainContent) {
    let groups = this.settings.groups;
    let userGroup = groups.find(g => g.id === "user");
    if (!!userGroup && !!userGroup["apps"] && !!userGroup["apps"].length) {
        mainContent.appendChild(this._createCategory(userGroup));
    }
    let adminGroup = groups.find(g => g.id === "admin");
    if (!!adminGroup && !!adminGroup["apps"] && !!adminGroup["apps"].length) {
        mainContent.appendChild(this._createCategory(adminGroup));
    }
    mainContent.appendChild(this._createHelpSection());
};

AppPickerElement.prototype._createHelpSection = function () {

    var categoryDiv = document.createElement("div");
    categoryDiv.style.paddingTop = "10px";
    categoryDiv.style.paddingBottom = "12px";
    categoryDiv.classList.add("category-div");

    var categoryMainContentDiv = document.createElement("div");
    categoryMainContentDiv.classList.add("app-picker-item-holder");
    categoryMainContentDiv.classList.add("app-picker-flex");
    categoryMainContentDiv.classList.add("app-picker-flex-wrap");
    categoryMainContentDiv.classList.add('boxSizing');

    var item = this._createHelpItem();
    categoryMainContentDiv.appendChild(item);
    categoryDiv.appendChild(categoryMainContentDiv);
    return categoryDiv;
};

/*
 * Create one category.
 * Creates the large div containing it class = category-div
 * Creates the category title class = app-category-title
 * Creates the content that will hold all the apps in the category
 * Creates all the app links
 */
AppPickerElement.prototype._createCategory = function (category) {

    var categoryDiv = document.createElement("div");
    categoryDiv.style.borderBottom = "2px solid #D8D8D8";
    categoryDiv.style.paddingTop = "10px";
    categoryDiv.style.paddingBottom = "12px";
    categoryDiv.classList.add("category-div");

    for (const app of category["apps"]) {
        var categoryMainContentDiv = document.createElement("div");
        categoryMainContentDiv.classList.add("app-picker-item-holder");
        categoryMainContentDiv.classList.add("app-picker-flex");
        categoryMainContentDiv.classList.add("app-picker-flex-wrap");
        categoryMainContentDiv.classList.add('boxSizing');
        categoryMainContentDiv.appendChild(this._createAppPickerListItem(app));
        categoryDiv.appendChild(categoryMainContentDiv);
    }

    return categoryDiv;
};

AppPickerElement.prototype._createHelpItem = function () {
    var appLink = document.createElement("a");
    appLink.href = window.waWindow && window.waWindow.stringCollection && window.waWindow.stringCollection['_HELP_LINK'] && window.waWindow.stringCollection['_HELP_LINK'].replace('{1}', 'default.htm') || "https://doc.laserfiche.com/laserfiche.documentation/12/userguide/en-us/default.htm";
    appLink.classList.add("appLink");
    appLink.classList.add("boxSizing");
    appLink.title = this._localize("HELP");
    appLink.target = "_blank";

    var appIconHolder = document.createElement("span");
    appIconHolder.classList.add("appIcon");
    appIconHolder.innerHTML = '<svg xmlns="http://www.w3.org/2000/svg" focusable="false" class="waicon50"><use xlink:href="v' + this.javaScriptVersion + '/assets/images/svg_icons/waicon_all.svg#' + 'app-picker-help-org' + '"></use></svg>';

    appLink.appendChild(appIconHolder); 

    var appTitle = document.createElement("span");
    appTitle.classList.add("app-picker-item-title");
    appTitle.innerText = this._localize("HELP");

    appLink.onclick = this._handleAppLinkClick.bind(this, app);
    appLink.appendChild(appTitle);

    return appLink;
};

/*
 * Creates a single app link
 * 1. Creates the container around the link as a link tag
 * 2. Creates the box for the icon
 * 3. Creates the icon
 * 4. Creates the span element to hold the app title
 */
AppPickerElement.prototype._createAppPickerListItem = function (app) {
    var appLink = document.createElement("a");
    appLink.href = app.link;
    appLink.classList.add("appLink");
    appLink.classList.add("boxSizing");
    appLink.title = app.name;
    appLink.target = "_blank";

    var icons = {
        "web_access": "app-picker-repo-orig",
        "forms_inbox": "app-picker-forms-inbox",
        "custom": "app-picker-custom",
        "web_access_management": "app-picker-repo-orig-admin",
        "forms_configuration": "app-picker-forms-orig-admin",
        "custom_configuration": "app-picker-custom-configuration"
    }

    var appIconHolder = document.createElement("span");
    appIconHolder.classList.add("appIcon");
    appIconHolder.innerHTML = '<svg xmlns="http://www.w3.org/2000/svg" focusable="false" class="waicon50"><use xlink:href="v' + this.javaScriptVersion + '/assets/images/svg_icons/waicon_all.svg#' + icons[app.type] + '"></use></svg>';

    appLink.appendChild(appIconHolder);

    var appTitle = document.createElement("span");
    appTitle.classList.add("app-picker-item-title");
    appTitle.innerText = app.name;

    appLink.onclick = this._handleAppLinkClick.bind(this, app);
    appLink.appendChild(appTitle);

    return appLink;
};

AppPickerElement.prototype._handleAppLinkClick = function (app, event) {
    if (event.button !== 2) {
        this.toggleDropdown();
    }
};

AppPickerElement.prototype._getLangFromCookie = function () {
    if (this._cookieLanguage != null) { return this._cookieLanguage; }
    const cookies = this._getCookies();
    if (cookies == null || Object.is(cookies, {})) {
        return null;
    }
    let value = cookies[this._langCookieName];
    if (value != null) {
        value = decodeURIComponent(value);
        // get the language value by finding the left hand side and adding 4 to remove those characters
        value = value.substring(value.indexOf('uic=') + 4);
    }
    this._cookieLanguage = value;
    return value;
};

AppPickerElement.prototype._localize = function (key) {
    let value = this._findStringForLang(key, this.language);

    if (!value) {
        value = this._findStringForLang(key, this._getLangFromCookie());
    }

    // Assuming we set the users pref language in window.LF.lang
    if (!value && window.LF != null && window.LF.lang != null) {
        value = this._findStringForLang(key, window.LF.lang);
    }
    // If the value is not found try and broswer language
    if (!value) {
        value = this._findStringForLang(key, navigator.language);
    }
    // If still not found use the experimental feature languages from the browser
    if (!value && navigator.languages && navigator.languages.length) {
        for (let idx = 0; idx < navigator.languages.length; idx++) {
            value = this._findStringForLang(key, navigator.languages[idx]);
            if (value) {
                break;
            }
        };
    }
    if (!value) {
        value = this._findStringForLang(key, "en");
    }
    if (!value) {
        console.warn("No localize value found for " + key);
    }

    return value || key;
}

AppPickerElement.prototype._findStringForLang = function (key, lang) {
    let value;
    if (lang) {
        value = this._getString(key, lang);
        if (!value && lang.indexOf('-') >= 0) {
            lang = lang.substring(0, lang.indexOf('-'));
            value = this._getString(key, lang);
        }
    }
    return value;
}

AppPickerElement.prototype._getString = function (key, lang) {
    if (this.strings[lang]) {
        return this.strings[lang][key];
    }
    return null;
}

AppPickerElement.prototype._setDropDownRightPx = function () {
    var dropdownRect = this.appPickerElement.getBoundingClientRect();
    var right = (window.innerWidth - dropdownRect.left) + (window.innerWidth - dropdownRect.right) - 280;
    right = Math.max(0, right / 2);
    this.dropdownElement.style.right = right + "px";
}
