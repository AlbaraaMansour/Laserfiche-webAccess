// my-custom-actions.js
window.getEntriesAction = function () {
  alert(webAccessApi.getSelectedEntries()[0].id);
};