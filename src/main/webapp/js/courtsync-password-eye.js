/* CourtSync password/passkey visibility control.
 * Only handles password/passkey eye buttons. Fast, delegated and touch-friendly.
 */
(function () {
  'use strict';

  function iconHtml(showing) {
    return showing
      ? '<i class="bi bi-eye-slash" aria-hidden="true"></i>'
      : '<i class="bi bi-eye" aria-hidden="true"></i>';
  }

  function updateButton(button, showing) {
    button.innerHTML = iconHtml(showing);
    button.setAttribute('aria-label', showing ? 'Hide password' : 'Show password');
    button.setAttribute('title', showing ? 'Hide password' : 'Show password');
  }

  function findInput(button) {
    var targetId = button.getAttribute('data-target');
    if (targetId) {
      var byId = document.getElementById(targetId);
      if (byId) return byId;
    }

    var wrap = button.closest('.password-wrap, .cs-password-wrap, .cs-auto-password-wrap, .cs-lawyer-passkey-wrap');
    if (wrap) {
      var inside = wrap.querySelector('input[type="password"], input[type="text"]');
      if (inside) return inside;
    }

    var parent = button.parentElement;
    return parent ? parent.querySelector('input[type="password"], input[type="text"]') : null;
  }

  function isPasswordEyeButton(button) {
    if (!button || button.tagName !== 'BUTTON') return false;
    var cls = String(button.className || '').toLowerCase();
    var label = String(button.getAttribute('aria-label') || '').toLowerCase();
    var title = String(button.getAttribute('title') || '').toLowerCase();

    return !!button.getAttribute('data-target') ||
      cls.indexOf('password-eye') >= 0 ||
      cls.indexOf('passkey-eye') >= 0 ||
      cls.indexOf('toggle-pass') >= 0 ||
      cls.indexOf('pass-eye') >= 0 ||
      cls.indexOf('auto-password-eye') >= 0 ||
      label.indexOf('show password') >= 0 ||
      label.indexOf('hide password') >= 0 ||
      label.indexOf('show passkey') >= 0 ||
      label.indexOf('hide passkey') >= 0 ||
      title.indexOf('show password') >= 0 ||
      title.indexOf('hide password') >= 0 ||
      title.indexOf('show passkey') >= 0 ||
      title.indexOf('hide passkey') >= 0;
  }

  function toggle(button) {
    var input = findInput(button);
    if (!input) return false;

    var showing = input.type === 'password';
    input.type = showing ? 'text' : 'password';
    updateButton(button, showing);
    return true;
  }

  // Pointer events make the eye respond immediately on mouse/touch/pen.
  // Capture prevents older inline onclick handlers from toggling a second time.
  document.addEventListener('pointerdown', function (event) {
    var button = event.target.closest ? event.target.closest('button') : null;
    if (!isPasswordEyeButton(button)) return;

    event.preventDefault();
    event.stopPropagation();
    event.stopImmediatePropagation();
    if (toggle(button)) {
      button.dataset.csEyePointerHandled = '1';
    }
  }, true);

  // Keyboard accessibility: Enter/Space should work exactly like a click.
  document.addEventListener('keydown', function (event) {
    if (event.key !== 'Enter' && event.key !== ' ') return;
    var button = event.target.closest ? event.target.closest('button') : null;
    if (!isPasswordEyeButton(button)) return;

    event.preventDefault();
    event.stopPropagation();
    event.stopImmediatePropagation();
    toggle(button);
  }, true);

  // Fallback for browsers/environments without pointer events and for programmatic clicks.
  document.addEventListener('click', function (event) {
    var button = event.target.closest ? event.target.closest('button') : null;
    if (!isPasswordEyeButton(button)) return;

    if (button.dataset.csEyePointerHandled === '1') {
      delete button.dataset.csEyePointerHandled;
      event.preventDefault();
      event.stopPropagation();
      event.stopImmediatePropagation();
      return;
    }

    event.preventDefault();
    event.stopPropagation();
    event.stopImmediatePropagation();
    toggle(button);
  }, true);

  function addMissingEyes() {
    document.querySelectorAll('input[type="password"]').forEach(function (input) {
      if (input.dataset.csVisibilityReady === '1') return;

      var parent = input.parentElement;
      if (!parent) return;

      var id = input.id || '';
      var existing = parent.querySelector(
        'button[data-target="' + id + '"], .cs-password-eye, .cs-change-pass-eye, .cs-profile-passkey-eye, .cs-lawyer-passkey-eye, .toggle-pass, .passkey-eye, .cs-auto-password-eye'
      );

      if (existing || parent.classList.contains('password-wrap') || parent.classList.contains('cs-lawyer-passkey-wrap')) {
        input.dataset.csVisibilityReady = '1';
        return;
      }

      input.dataset.csVisibilityReady = '1';
      var wrap = document.createElement('span');
      wrap.className = 'cs-auto-password-wrap';
      wrap.style.cssText = 'position:relative;display:block;width:100%;';
      input.parentNode.insertBefore(wrap, input);
      wrap.appendChild(input);
      input.style.paddingRight = '46px';

      var button = document.createElement('button');
      button.type = 'button';
      button.className = 'cs-auto-password-eye';
      button.setAttribute('aria-label', 'Show password');
      button.setAttribute('title', 'Show password');
      button.innerHTML = iconHtml(false);
      button.style.cssText = 'position:absolute;right:8px;top:50%;transform:translateY(-50%);width:36px;height:36px;border:0;background:transparent;color:#64748b;display:flex;align-items:center;justify-content:center;cursor:pointer;border-radius:8px;z-index:5;padding:0;';
      wrap.appendChild(button);
    });
  }

  function init() {
    addMissingEyes();
    // Catch forms/fields inserted dynamically without changing any page logic.
    if (window.MutationObserver) {
      var observer = new MutationObserver(function () { addMissingEyes(); });
      observer.observe(document.documentElement, { childList: true, subtree: true });
    }
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init, { once: true });
  } else {
    init();
  }
})();
