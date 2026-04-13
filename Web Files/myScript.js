function runCustomAction() {
    var entries = window.top.WebAccess.GetSelectedEntries();

    if (entries.length > 0) {
        var entryId = entries[0].Id;
        alert("Entry ID: " + entryId);
    } else {
        alert("No selection");
    }
}