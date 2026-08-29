<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Terms of Service | CourtSync</title>
<link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-icons/1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
<style>
body{margin:0;background:#F8FAFC;color:#0F172A;font-family:Inter,Arial,sans-serif}.page{max-width:900px;margin:60px auto;padding:20px}.cardx{background:#fff;border:1px solid #E2E8F0;border-radius:20px;padding:40px;box-shadow:0 12px 30px rgba(15,23,42,.08);animation:in .3s ease}.section{margin-top:28px}.section h5{color:#F59E0B;font-weight:700}.btnx{display:inline-flex;gap:8px;background:#0F172A;color:#fff;padding:11px 18px;border-radius:10px;text-decoration:none}.btnx:hover{background:#F59E0B;color:#0F172A}@keyframes in{from{opacity:0;transform:translateY(10px)}to{opacity:1;transform:none}}
.resource-back{position:fixed;left:24px;top:24px;z-index:1000;display:inline-flex;align-items:center;gap:8px;background:#0F172A;color:#fff;padding:11px 18px;border-radius:10px;text-decoration:none;font-weight:600;box-shadow:0 8px 20px rgba(15,23,42,.15);transition:all .25s ease}.resource-back:hover{background:#F59E0B;color:#0F172A;transform:translateX(3px);box-shadow:0 10px 24px rgba(245,158,11,.22)}.resource-back:active{transform:translateX(1px) scale(.98)}@media(max-width:600px){.resource-back{left:14px;top:14px;padding:9px 13px}.resource-back span{display:none}}</style><link rel="stylesheet" href="${pageContext.request.contextPath}/css/courtsync-responsive.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/courtsync-confirm.css">
    <script src="${pageContext.request.contextPath}/js/courtsync-24h.js"></script>
</head>
<body><a class="resource-back" href="javascript:history.back()" aria-label="Go back"><i class="bi bi-arrow-left"></i><span>Back</span></a><div class="page"><div class="cardx">
<div class="text-warning mb-3"><i class="bi bi-file-earmark-text" style="font-size:34px"></i></div>
<h1>Terms of Service</h1>
<p class="text-secondary" style="font-size:17px;line-height:1.7">These terms describe the basic use of the CourtSync application.</p>
<div class="section"><h5>1. Authorized Use</h5><p>Use CourtSync only with an authorized account and only for legitimate case-management activities.</p></div>
<div class="section"><h5>2. Account Security</h5><p>Users are responsible for keeping their login credentials private and for reporting unauthorized access.</p></div>
<div class="section"><h5>3. Case & Document Data</h5><p>Information entered into the system should be accurate and handled responsibly. Do not upload content that you are not authorized to use.</p></div>
<div class="section"><h5>4. Notifications</h5><p>Notifications and alerts are intended for the users selected="selected" by the sender and should be used responsibly.</p></div>
<div class="section"><h5>5. Service Use</h5><p>CourtSync should not be used to bypass access controls, misuse another user's account, or interfere with the application's operation.</p></div>

</div></div>
<script>
(function(){
  function blankEntryFields(){
    document.querySelectorAll('form').forEach(function(form){
      var action=(form.getAttribute('action')||'').toLowerCase();
      var id=(form.id||'').toLowerCase();
      var cls=(form.className||'').toString().toLowerCase();
      var text=(action+' '+id+' '+cls);
      // Never clear edit/profile forms: those legitimately show existing DB data for editing.
      if(/edit|profile/.test(text)) return;
      form.querySelectorAll('input:not([type="hidden"]):not([type="submit"]):not([type="button"]):not([type="reset"]):not([type="checkbox"]):not([type="radio"]), textarea').forEach(function(el){
        el.value='';
        el.removeAttribute('value');
        el.setAttribute('autocomplete','new-password');
      });
      form.querySelectorAll('select').forEach(function(sel){
        if(sel.multiple) { Array.from(sel.options).forEach(function(o){o.selected=false;}); return; }
        var placeholder=Array.from(sel.options).find(function(o){ return !o.value || /select|choose|search|all/i.test((o.textContent||'').trim()); });
        if(placeholder) sel.value=placeholder.value; else sel.selectedIndex=-1;
      });
    });
  }
  window.addEventListener('DOMContentLoaded', function(){ setTimeout(blankEntryFields, 0); });
  window.addEventListener('pageshow', function(){ setTimeout(blankEntryFields, 0); });
})();
</script>


<script>
(function () {
    function setupCourtSyncResponsive() {
        var sidebar = document.querySelector('.sidebar');
        if (!sidebar) return;

        /* Pages that already have a menu button keep it; pages without one get a mobile button. */
        var toggle = document.querySelector('.menu-toggle');
        if (!toggle) {
            toggle = document.createElement('button');
            toggle.type = 'button';
            toggle.className = 'cs-mobile-menu';
            toggle.setAttribute('aria-label', 'Open navigation menu');
            toggle.setAttribute('aria-expanded', 'false');
            toggle.innerHTML = '<i class="bi bi-list" aria-hidden="true"></i>';
            document.body.appendChild(toggle);
        } else {
            toggle.classList.add('cs-mobile-menu');
        }

        var backdrop = document.querySelector('.cs-mobile-backdrop');
        if (!backdrop) {
            backdrop = document.createElement('div');
            backdrop.className = 'cs-mobile-backdrop';
            backdrop.setAttribute('aria-hidden', 'true');
            document.body.appendChild(backdrop);
        }

        function closeMenu() {
            sidebar.classList.remove('show');
            document.body.classList.remove('cs-sidebar-open');
            toggle.setAttribute('aria-expanded', 'false');
        }
        function openMenu() {
            sidebar.classList.add('show');
            document.body.classList.add('cs-sidebar-open');
            toggle.setAttribute('aria-expanded', 'true');
        }

        /* Only attach behavior to buttons we create or to buttons that do not already
           have an inline click handler, so existing project navigation is not replaced. */
        if (!toggle.dataset.csBound) {
            var hasInline = toggle.hasAttribute('onclick');
            if (!hasInline || toggle.classList.contains('cs-mobile-menu')) {
                toggle.addEventListener('click', function (e) {
                    if (hasInline) return; // existing page handler remains authoritative
                    e.preventDefault();
                    sidebar.classList.contains('show') ? closeMenu() : openMenu();
                });
            }
            toggle.dataset.csBound = '1';
        }

        backdrop.addEventListener('click', closeMenu);

        sidebar.querySelectorAll('a').forEach(function (a) {
            a.addEventListener('click', function () {
                if (window.innerWidth <= 992) closeMenu();
            });
        });

        window.addEventListener('resize', function () {
            if (window.innerWidth > 992) {
                document.body.classList.remove('cs-sidebar-open');
            }
        });

        /* Make every data table safely scrollable on narrow screens without changing
           the table's markup, columns, links, forms or backend behavior. */
        document.querySelectorAll('table').forEach(function (table) {
            if (table.parentElement && table.parentElement.classList.contains('cs-table-scroll')) return;
            var wrap = document.createElement('div');
            wrap.className = 'cs-table-scroll';
            table.parentNode.insertBefore(wrap, table);
            wrap.appendChild(table);
        });
    }

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', setupCourtSyncResponsive);
    } else {
        setupCourtSyncResponsive();
    }
})();
</script>

<script src="${pageContext.request.contextPath}/js/courtsync-confirm.js"></script>
<script src="${pageContext.request.contextPath}/js/courtsync-password-eye.js"></script>
</body></html>
