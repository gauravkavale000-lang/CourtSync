/* CourtSync: keep every editable/displayed time in strict 24-hour HH:mm format. */
(function () {
  'use strict';

  function pad(n) { return String(n).padStart(2, '0'); }

  function format24(value) {
    if (value == null) return value;
    var s = String(value).trim();
    if (!s) return s;

    var hm = s.match(/^(\d{1,2}):(\d{2})(?::(\d{2}))?$/);
    if (hm) {
      var hh = parseInt(hm[1], 10);
      return (hh <= 23 ? pad(hh) : hm[1]) + ':' + hm[2] + (hm[3] ? ':' + hm[3] : '');
    }

    var dt = s.match(/^(\d{4}-\d{2}-\d{2})[T ](\d{1,2}):(\d{2})(?::(\d{2}))?/);
    if (dt) {
      return dt[1] + ' ' + pad(parseInt(dt[2], 10)) + ':' + dt[3] + (dt[4] ? ':' + dt[4] : '');
    }

    var ap = s.match(/^(\d{1,2}):(\d{2})(?::(\d{2}))?\s*([AP]M)$/i);
    if (ap) {
      var h = parseInt(ap[1], 10) % 12;
      if (ap[4].toUpperCase() === 'PM') h += 12;
      return pad(h) + ':' + ap[2] + (ap[3] ? ':' + ap[3] : '');
    }
    return s;
  }

  function valid24(v) {
    var m = String(v || '').match(/^(\d{2}):(\d{2})$/);
    return !!m && +m[1] <= 23 && +m[2] <= 59;
  }

  function buildPicker(input) {
    if (input.dataset.cs24Converted === '1') return;

    var wrapper = document.createElement('div');
    wrapper.className = 'cs-time-picker-wrap';

    var replacement = document.createElement('input');
    Array.from(input.attributes).forEach(function (a) {
      if (a.name !== 'type') replacement.setAttribute(a.name, a.value);
    });
    replacement.type = 'text';
    replacement.inputMode = 'numeric';
    replacement.autocomplete = 'off';
    replacement.placeholder = 'HH:mm';
    replacement.maxLength = 5;
    replacement.pattern = '[0-2][0-9]:[0-5][0-9]';
    replacement.dataset.cs24Converted = '1';
    replacement.value = format24(input.value || '');

    var button = document.createElement('button');
    button.type = 'button';
    button.className = 'cs-time-picker-button';
    button.setAttribute('aria-label', 'Select time');
    button.innerHTML = '<span aria-hidden="true">◷</span>';

    var panel = document.createElement('div');
    panel.className = 'cs-time-picker-panel';
    panel.setAttribute('role', 'listbox');

    for (var h = 0; h < 24; h++) {
      for (var min = 0; min < 60; min += 30) {
        var value = pad(h) + ':' + pad(min);
        var option = document.createElement('button');
        option.type = 'button';
        option.className = 'cs-time-option';
        option.textContent = value;
        option.dataset.time = value;
        option.addEventListener('click', function () {
          replacement.value = this.dataset.time;
          replacement.dispatchEvent(new Event('input', { bubbles: true }));
          replacement.dispatchEvent(new Event('change', { bubbles: true }));
          panel.classList.remove('open');
          replacement.focus();
        });
        panel.appendChild(option);
      }
    }

    function normalize() {
      var digits = replacement.value.replace(/[^0-9]/g, '').slice(0, 4);
      if (digits.length >= 3) digits = digits.slice(0, 2) + ':' + digits.slice(2);
      replacement.value = digits;
    }

    replacement.addEventListener('input', normalize);
    replacement.addEventListener('blur', function () {
      var m = replacement.value.match(/^(\d{1,2}):(\d{2})$/);
      if (m && +m[1] <= 23 && +m[2] <= 59) {
        replacement.value = pad(+m[1]) + ':' + m[2];
        replacement.setCustomValidity('');
      } else if (replacement.value) {
        replacement.setCustomValidity('Enter time in 24-hour format HH:mm, for example 14:30.');
      } else if (replacement.required) {
        replacement.setCustomValidity('Please enter a time.');
      } else {
        replacement.setCustomValidity('');
      }
    });

    button.addEventListener('click', function () {
      document.querySelectorAll('.cs-time-picker-panel.open').forEach(function (p) {
        if (p !== panel) p.classList.remove('open');
      });
      panel.classList.toggle('open');
    });

    wrapper.appendChild(replacement);
    wrapper.appendChild(button);
    wrapper.appendChild(panel);
    input.replaceWith(wrapper);

    var css = document.getElementById('cs24-time-style');
    if (!css) {
      css = document.createElement('style');
      css.id = 'cs24-time-style';
      css.textContent =
        '.cs-time-picker-wrap{position:relative;display:flex;align-items:stretch;width:100%}' +
        '.cs-time-picker-wrap>input{min-width:0;flex:1 1 auto}' +
        '.cs-time-picker-button{width:44px;border:1px solid #ced4da;border-left:0;border-radius:0 .375rem .375rem 0;background:#fff;color:#495057;font-size:20px;line-height:1;cursor:pointer}' +
        '.cs-time-picker-button:hover{background:#f8f9fa}' +
        '.cs-time-picker-panel{display:none;position:absolute;z-index:2000;top:calc(100% + 4px);right:0;width:150px;max-height:260px;overflow:auto;padding:6px;background:#fff;border:1px solid #dee2e6;border-radius:8px;box-shadow:0 8px 24px rgba(0,0,0,.15)}' +
        '.cs-time-picker-panel.open{display:grid;grid-template-columns:1fr 1fr;gap:3px}' +
        '.cs-time-option{border:0;background:#fff;padding:6px 4px;border-radius:5px;font:inherit;cursor:pointer}' +
        '.cs-time-option:hover{background:#f1f3f5}' +
        '.cs-time-option:focus{outline:2px solid #86b7fe}';
      document.head.appendChild(css);
    }
  }

  function convertTextNode(node) {
    var original = node.nodeValue;
    if (!original || !/\b\d{1,2}:\d{2}(?::\d{2})?(?:\s*[AP]M)?\b|\b\d{4}-\d{2}-\d{2}[T ]\d{1,2}:\d{2}/i.test(original)) return;
    var replaced = original
      .replace(/\b(\d{1,2}:\d{2}(?::\d{2})?\s*[AP]M)\b/gi, format24)
      .replace(/\b(\d{4}-\d{2}-\d{2})[T ](\d{1,2}):(\d{2})(?::(\d{2}))?/g, function (_, d, h, m, sec) {
        return d + ' ' + pad(parseInt(h, 10)) + ':' + m + (sec ? ':' + sec : '');
      });
    if (replaced !== original) node.nodeValue = replaced;
  }

  function apply24HourFormat(root) {
    root = root || document;
    root.querySelectorAll('input[type="time"]').forEach(buildPicker);

    root.querySelectorAll('.cs-time-picker-wrap input').forEach(function (input) {
      if (input.value) input.value = format24(input.value);
    });

    root.querySelectorAll('[data-datetime], .cs-hearing-datetime, .cs-case-hearing-datetime').forEach(function (el) {
      var source = el.getAttribute('data-datetime') || el.textContent;
      if (source) el.textContent = format24(source);
    });

    var walker = document.createTreeWalker(root, NodeFilter.SHOW_TEXT, {
      acceptNode: function (node) {
        var p = node.parentElement;
        if (!p || /^(SCRIPT|STYLE|TEXTAREA|INPUT|SELECT|OPTION|BUTTON)$/.test(p.tagName)) return NodeFilter.FILTER_REJECT;
        return NodeFilter.FILTER_ACCEPT;
      }
    });
    var nodes = [];
    while (walker.nextNode()) nodes.push(walker.currentNode);
    nodes.forEach(convertTextNode);
  }

  function start() {
    apply24HourFormat(document);
    var observer = new MutationObserver(function (records) {
      var needsApply = records.some(function (record) {
        return Array.from(record.addedNodes).some(function (node) {
          return node.nodeType === 1 && (
            node.matches && (node.matches('input[type="time"]') || node.querySelector('input[type="time"]'))
          );
        });
      });
      if (needsApply) apply24HourFormat(document);
    });
    observer.observe(document.body, { childList: true, subtree: true });

    document.addEventListener('click', function (e) {
      if (!e.target.closest('.cs-time-picker-wrap')) {
        document.querySelectorAll('.cs-time-picker-panel.open').forEach(function (p) {
          p.classList.remove('open');
        });
      }
    });
  }

  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', start);
  else start();

  window.CourtSync24Hour = { format: format24, apply: apply24HourFormat, valid: valid24 };
})();
