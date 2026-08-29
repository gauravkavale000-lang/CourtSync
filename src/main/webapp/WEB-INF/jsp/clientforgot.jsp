<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1.0">
<title>Client Forgot Password | CourtSync Pro</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
<style>
body{min-height:100vh;background:#f5f7fb;display:flex;align-items:center;justify-content:center;font-family:Inter,Arial,sans-serif}.box{width:min(440px,94vw);background:#fff;border-radius:20px;box-shadow:0 18px 55px #0001;overflow:hidden}.head{padding:30px;background:#fff7ed;border-bottom:1px solid #fed7aa}.head h2{margin:0;color:#111827}.body{padding:28px}.step{display:none}.step.active{display:block;animation:fade .25s ease}.note{color:#64748b;font-size:14px;margin-bottom:18px;line-height:1.55}.btn-main{width:100%;border:0;border-radius:11px;padding:12px;background:#f59e0b;color:#111827;font-weight:700;margin-top:18px}.btn-main:hover{background:#d97706}.alert{display:none}.alert.show{display:block}.back{display:block;text-align:center;margin-top:18px;color:#64748b;text-decoration:none}.back:hover{color:#d97706}@keyframes fade{from{opacity:0;transform:translateY(8px)}to{opacity:1;transform:none}}
</style><link rel="stylesheet" href="${pageContext.request.contextPath}/css/courtsync-responsive.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/courtsync-confirm.css">
    <script src="${pageContext.request.contextPath}/js/courtsync-24h.js"></script>
</head>
<body>
<div class="box"><div class="head"><h2><i class="bi bi-shield-lock"></i> Client Forgot Password</h2><div class="text-muted mt-1">Verify your Client account securely</div></div>
<div class="body"><div id="msg" class="alert"></div>
<div id="s1" class="step active">
<div class="note">Enter the <b>Username and Passkey</b> saved in your Client profile.</div>
<label class="form-label">Username</label><input id="username" class="form-control" type="text" placeholder="Enter your username" autocomplete="username">
<label class="form-label mt-3">Passkey</label><input id="passkey" class="form-control" type="text" placeholder="Enter your passkey" autocomplete="off">
<button class="btn-main" onclick="verifyDetails()">Verify Username &amp; Passkey</button>
</div>
<div id="s2" class="step">
<div class="note">Username and Passkey matched. Create your new password. You can use letters, numbers and symbols.</div>
<label class="form-label">New Password</label><input id="np" class="form-control" type="password" placeholder="New password" autocomplete="new-password">
<label class="form-label mt-3">Confirm Password</label><input id="cp" class="form-control" type="password" placeholder="Confirm password" autocomplete="new-password">
<button class="btn-main" onclick="createPassword()">Create New Password</button>
</div>
<a class="back" href="${pageContext.request.contextPath}/loginr"><i class="bi bi-arrow-left"></i> Back to Login</a>
</div></div>
<script>
const ctx='${pageContext.request.contextPath}';
function msg(t,e){const m=document.getElementById('msg');m.className='alert alert-'+(e?'danger':'success')+' show';m.textContent=t;}
function go(n){document.querySelectorAll('.step').forEach(x=>x.classList.remove('active'));document.getElementById('s'+n).classList.add('active');}
async function post(url,data){const r=await fetch(ctx+url,{method:'POST',headers:{'Content-Type':'application/x-www-form-urlencoded'},body:new URLSearchParams(data)});return r.json();}
async function verifyDetails(){const username=document.getElementById('username').value.trim();const passkey=document.getElementById('passkey').value.trim();if(!username)return msg('Enter your username.','e');if(!passkey)return msg('Enter your passkey.','e');try{const d=await post('/client-forgot/verify-details',{username,passkey});if(!d.ok)return msg(d.message,'e');go(2);msg('Verified. Create your new password.');}catch(e){msg('Unable to verify details. Please try again.','e');}}
async function createPassword(){const np=document.getElementById('np').value;const cp=document.getElementById('cp').value;if(!np)return msg('Enter a new password.','e');if(np!==cp)return msg('Passwords do not match.','e');try{const d=await post('/client-forgot/create-password',{newPassword:np,confirmPassword:cp});if(!d.ok)return msg(d.message,'e');msg('Password created successfully. Redirecting to login...');setTimeout(()=>location.href=ctx+d.redirect,1000);}catch(e){msg('Unable to create password. Please try again.','e');}}
</script>
<style>
/* CourtSync password visibility control */
.cs-password-wrap{position:relative;display:block;width:100%;}
.cs-password-wrap > input[type="password"],
.cs-password-wrap > input[type="text"]{padding-right:46px !important;}
.cs-password-eye{position:absolute;right:10px;top:50%;transform:translateY(-50%);width:34px;height:34px;border:0;background:transparent!important;color:#64748b;display:flex;align-items:center;justify-content:center;cursor:pointer;border-radius:8px;z-index:5;padding:0;}
.cs-password-eye:hover{color:#b45309;background:rgba(245,158,11,.08)!important;}
.cs-password-eye:focus{outline:2px solid rgba(245,158,11,.3);outline-offset:1px;}
.cs-password-eye i{font-size:18px;line-height:1;pointer-events:none;}
</style>
<script>
(function(){
  function addPasswordEyes(){
    document.querySelectorAll('input[type="password"]').forEach(function(input){
      if(input.closest('.password-wrap') || input.dataset.csEyeAdded==='1') return;
      input.dataset.csEyeAdded='1';
      var wrap=document.createElement('span');
      wrap.className='cs-password-wrap';
      input.parentNode.insertBefore(wrap,input);
      wrap.appendChild(input);
      var btn=document.createElement('button');
      btn.type='button';
      btn.className='cs-password-eye';
      btn.setAttribute('aria-label','Show password');
      btn.setAttribute('title','Show password');
      btn.innerHTML='<i class="bi bi-eye"></i>';
      btn.addEventListener('click',function(){
        var show=input.type==='password';
        input.type=show?'text':'password';
        btn.innerHTML=show?'<i class="bi bi-eye-slash"></i>':'<i class="bi bi-eye"></i>';
        btn.setAttribute('aria-label',show?'Hide password':'Show password');
        btn.setAttribute('title',show?'Hide password':'Show password');
      });
      wrap.appendChild(btn);
    });
  }
  if(document.readyState==='loading') document.addEventListener('DOMContentLoaded',addPasswordEyes); else addPasswordEyes();
})();
</script>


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
