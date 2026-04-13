(function () {
  'use strict';

  var OCR_ENDPOINT_BASE = 'http://194.163.186.244:1001/document/ocr';
  var PROCESSING_MODAL_ID = 'ocr-modal-overlay';
  var RESULT_MODAL_ID = 'ocr-result-overlay';
  var SPINNER_STYLE_ID = 'ocr-modal-spinner-style';

  function ensureSpinnerStyle() {
    if (document.getElementById(SPINNER_STYLE_ID)) {
      return;
    }

    var style = document.createElement('style');
    style.id = SPINNER_STYLE_ID;
    style.textContent =
      '@keyframes ocrSpinnerSpin { to { transform: rotate(360deg); } }';
    document.head.appendChild(style);
  }

  function getSelectedEntryId() {
    try {
      if (window.angular) {
        var injector = window.angular.element(document.body).injector();
        if (injector) {
          var contextService = injector.get('contextService');
          if (contextService && contextService.getSelectedEntriesIds) {
            var selectedIds = contextService.getSelectedEntriesIds();
            if (selectedIds && selectedIds.length > 0) {
              return selectedIds[0];
            }
          }
        }
      }
    } catch (error) {
      // Fall back to webAccessApi below when Angular injector is not available.
    }

    if (window.webAccessApi && window.webAccessApi.getSelectedEntries) {
      var selectedEntries = window.webAccessApi.getSelectedEntries() || [];
      if (selectedEntries.length > 0) {
        return selectedEntries[0].id || selectedEntries[0].Id;
      }
    }

    return null;
  }

  function showProcessingModal() {
    hideProcessingModal();
    ensureSpinnerStyle();

    var overlay = document.createElement('div');
    overlay.id = PROCESSING_MODAL_ID;
    overlay.style.cssText =
      'position:fixed;top:0;left:0;width:100%;height:100%;background:rgba(0,0,0,0.5);z-index:99999;display:flex;align-items:center;justify-content:center;';

    var box = document.createElement('div');
    box.style.cssText =
      'background:#fff;padding:32px 40px;border-radius:8px;text-align:center;font-family:sans-serif;box-shadow:0 4px 24px rgba(0,0,0,0.2);';

    var spinner = document.createElement('div');
    spinner.style.cssText =
      'width:40px;height:40px;border:4px solid #eee;border-top:4px solid #333;border-radius:50%;animation:ocrSpinnerSpin 0.8s linear infinite;margin:0 auto 16px;';

    var text = document.createElement('p');
    text.textContent = 'Processing OCR, please wait...';
    text.style.cssText = 'margin:0;color:#333;font-size:15px;';

    box.appendChild(spinner);
    box.appendChild(text);
    overlay.appendChild(box);
    document.body.appendChild(overlay);
  }

  function hideProcessingModal() {
    var overlay = document.getElementById(PROCESSING_MODAL_ID);
    if (overlay && overlay.parentNode) {
      overlay.parentNode.removeChild(overlay);
    }
  }

  function showResultModal(message) {
    hideResultModal();

    var overlay = document.createElement('div');
    overlay.id = RESULT_MODAL_ID;
    overlay.style.cssText =
      'position:fixed;top:0;left:0;width:100%;height:100%;background:rgba(0,0,0,0.5);z-index:99999;display:flex;align-items:center;justify-content:center;';
    overlay.onclick = function (event) {
      if (event.target === overlay && overlay.parentNode) {
        overlay.parentNode.removeChild(overlay);
      }
    };

    var box = document.createElement('div');
    box.style.cssText =
      'background:#fff;padding:24px 28px;border-radius:8px;font-family:sans-serif;box-shadow:0 4px 24px rgba(0,0,0,0.2);max-width:500px;width:90%;';

    var closeBtn = document.createElement('button');
    closeBtn.type = 'button';
    closeBtn.textContent = 'x';
    closeBtn.style.cssText =
      'float:right;background:none;border:none;font-size:18px;cursor:pointer;color:#999;line-height:1;';
    closeBtn.onclick = function () {
      if (overlay.parentNode) {
        overlay.parentNode.removeChild(overlay);
      }
    };

    var content = document.createElement('p');
    content.textContent = message;
    content.style.cssText =
      'margin:0 0 20px;color:#333;font-size:15px;line-height:1.6;white-space:pre-wrap;';

    var classifyBtn = document.createElement('button');
    classifyBtn.type = 'button';
    classifyBtn.textContent = 'Classify';
    classifyBtn.style.cssText =
      'display:block;width:100%;padding:10px;background:#333;color:#fff;border:none;border-radius:6px;font-size:15px;cursor:pointer;';
    classifyBtn.onclick = function () {
      window.alert('Classify action is not implemented yet.');
    };

    box.appendChild(closeBtn);
    box.appendChild(content);
    box.appendChild(classifyBtn);
    overlay.appendChild(box);
    document.body.appendChild(overlay);
  }

  function hideResultModal() {
    var overlay = document.getElementById(RESULT_MODAL_ID);
    if (overlay && overlay.parentNode) {
      overlay.parentNode.removeChild(overlay);
    }
  }

  function runOCR() {
    var entryId = getSelectedEntryId();
    if (!entryId) {
      showResultModal('Select a document first, then run OCR.');
      return;
    }

    var url = OCR_ENDPOINT_BASE + '?entryId=' + encodeURIComponent(entryId);
    var xhr = new XMLHttpRequest();

    showProcessingModal();
    xhr.open('POST', url, true);
    xhr.timeout = 120000;

    xhr.onreadystatechange = function () {
      if (xhr.readyState !== 4) {
        return;
      }

      hideProcessingModal();
      if (xhr.status >= 200 && xhr.status < 300) {
        showResultModal(xhr.responseText || 'OCR completed.');
      } else {
        showResultModal('OCR request failed. HTTP status: ' + xhr.status);
      }
    };

    xhr.onerror = function () {
      hideProcessingModal();
      showResultModal('OCR request failed due to a network or CORS error.');
    };

    xhr.ontimeout = function () {
      hideProcessingModal();
      showResultModal('OCR request timed out. Please try again.');
    };

    xhr.send();
  }

  window.waOcrButton = {
    runOCR: runOCR,
  };
})();
