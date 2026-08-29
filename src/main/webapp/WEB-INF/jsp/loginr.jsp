<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>CourtSync Pro | Login</title>

    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Space+Grotesk:wght@600;700&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-icons/1.11.3/font/bootstrap-icons.min.css">

    <style>

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: #F8FAFC;
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;

            background-image:
                    linear-gradient(
                            rgba(15, 23, 42, 0.95),
                            rgba(15, 23, 42, 0.95)
                    ),
                    url('https://images.unsplash.com/photo-1589829545856-d10d557cf95f?w=1920&q=80');

            background-size: cover;
            background-position: center;
        }

        .login-card {
            background: rgba(255, 255, 255, 0.98);
            backdrop-filter: blur(20px);
            border-radius: 20px;
            padding: 48px 40px;
            width: 100%;
            max-width: 420px;

            box-shadow:
                    0 25px 50px rgba(0, 0, 0, 0.25);
        }

        .brand {
            text-align: center;
            margin-bottom: 32px;
        }

        .logo-box {
            width: 56px;
            height: 56px;

            background:
                    linear-gradient(
                            135deg,
                            #F59E0B,
                            #FCD34D
                    );

            border-radius: 14px;

            display: inline-flex;
            align-items: center;
            justify-content: center;

            font-size: 24px;
            color: #0F172A;

            margin-bottom: 12px;

            box-shadow:
                    0 8px 20px rgba(245, 158, 11, 0.4);
        }

        .brand h1 {
            font-family: 'Space Grotesk', sans-serif;
            font-weight: 700;
            font-size: 26px;
            color: #0F172A;
            margin: 0;
        }

        .brand h1 span {
            color: #F59E0B;
        }

        .brand p {
            font-size: 13px;
            color: #64748B;
            margin-top: 8px;
        }

        .role-toggle {
            display: flex;
            gap: 8px;
            margin-bottom: 24px;
            background: #F1F5F9;
            padding: 4px;
            border-radius: 12px;
        }

        .role-option {
            flex: 1;
        }

        .role-option input {
            display: none;
        }

        .role-option label {
            display: block;
            text-align: center;
            padding: 10px;

            border-radius: 8px;
            background: transparent;

            font-size: 13px;
            font-weight: 600;

            cursor: pointer;
            color: #64748B;

            transition: 0.2s;
        }

        .role-option input:checked + label {
            background: white;
            color: #0F172A;

            box-shadow:
                    0 2px 8px rgba(0, 0, 0, 0.08);
        }

        .form-label {
            font-size: 13px;
            font-weight: 600;
            color: #0F172A;
            margin-bottom: 8px;
        }

        .form-control {
            border: 2px solid #E2E8F0;
            border-radius: 12px;
            padding: 12px 16px;
            font-size: 14px;
        }

        .form-control:focus {
            border-color: #F59E0B;

            box-shadow:
                    0 0 0 4px rgba(245, 158, 11, 0.1);

            outline: none;
        }

        .btn-login {
            background: #F59E0B;
            color: white;

            border: none;
            border-radius: 12px;

            padding: 14px;
            font-weight: 600;

            width: 100%;

            transition: 0.3s;
            margin-top: 8px;
        }

        .btn-login:hover {
            background: #F59E0B;
            color: #0F172A;
            transform: translateY(-2px);
        }

        .bottom-links {
            display: flex;
            justify-content: space-between;
            align-items: center;

            margin-top: 16px;
            font-size: 13px;
        }

        .bottom-links a {
            color: #F59E0B;
            font-weight: 600;
            text-decoration: none;
        }

        .bottom-links a:hover {
            text-decoration: underline;
        }

        .error-box {
            background: #FEE2E2;
            color: #991B1B;

            border: 1px solid #FCA5A5;

            border-radius: 10px;

            padding: 12px 14px;

            margin-top: 18px;

            font-size: 13px;
            text-align: center;
        }

        @media(max-width:576px) {

            .login-card {
                margin: 20px;
                padding: 35px 25px;
            }

        }

    
        /* CourtSync smooth interaction polish */
        .main-content{animation:csPageIn .35s ease both;}
        .nav-tab,.btn-primary,.btn-secondary,.btn-logout,.btn-action,.btn-upload,.icon-btn,.client-card,.case-card,.stat-card,.report-card,.document-item,.lawyer-card,.profile-card,.calendar-card,.footer a{transition:transform .22s ease,box-shadow .22s ease,background-color .22s ease,opacity .22s ease;}
        .nav-tab:hover,.btn-primary:hover,.btn-action:hover,.btn-upload:hover,.icon-btn:hover,.client-card:hover,.case-card:hover,.stat-card:hover,.report-card:hover,.document-item:hover,.lawyer-card:hover,.profile-card:hover,.calendar-card:hover{transform:translateY(-3px);}
        .btn-primary:active,.btn-action:active,.btn-upload:active,.icon-btn:active,.nav-tab:active{transform:scale(.97);}
        @keyframes csPageIn{from{opacity:0;transform:translateY(8px)}to{opacity:1;transform:none}}
</style>

<style>
/* CourtSync global UX polish */
.main-content{min-height:100vh;display:flex;flex-direction:column;}
.main-wrapper{flex:1;width:100%;}
.footer{width:100%;margin-top:auto;}
@keyframes csFadeUp{from{opacity:0;transform:translateY(10px)}to{opacity:1;transform:none}}
.main-wrapper,.page{animation:csFadeUp .32s ease both;}
.card,.client-card,.case-card,.report-card,.document-item,.doc-card,.calendar-card,.profile-card,.chart-card,.stat-card,.lawyer-card{transition:transform .22s ease,box-shadow .22s ease;}
.card:hover,.client-card:hover,.case-card:hover,.report-card:hover,.document-item:hover,.doc-card:hover,.calendar-card:hover,.profile-card:hover,.chart-card:hover,.stat-card:hover,.lawyer-card:hover{transform:translateY(-3px);box-shadow:0 14px 32px rgba(15,23,42,.09);}
button,a,.nav-tab,input,select,textarea{transition:transform .18s ease,box-shadow .18s ease,background-color .18s ease;}
button:active,a:active{transform:scale(.98);}
</style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/courtsync-responsive.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/courtsync-confirm.css">
    <script src="${pageContext.request.contextPath}/js/courtsync-24h.js"></script>
</head>


<body>


<div class="login-card">


    <!-- BRAND -->

    <div class="brand">

        <div class="logo-box">
            <i class="bi bi-bank"></i>
        </div>

        <h1>
            Court<span>Sync</span>
        </h1>

        <p>
            Legal Management System
        </p>

    </div>


    <!-- LOGIN FORM -->

    <form autocomplete="new-password" action="${pageContext.request.contextPath}/loginr"
          method="post">


        <!-- ROLE -->

        <div class="role-toggle">


            <!-- LAWYER -->

            <div class="role-option">

                <input type="radio"
                       name="role"
                       value="lawyer"
                       id="lawyer"
                       checked>

                <label for="lawyer">

                    <i class="bi bi-shield-check"></i>

                    Lawyer

                </label>

            </div>


            <!-- CLIENT -->

            <div class="role-option">

                <input type="radio"
                       name="role"
                       value="client"
                       id="client">

                <label for="client">

                    <i class="bi bi-person"></i>

                    Client

                </label>

            </div>


        </div>


        <!-- USERNAME -->

        <div class="mb-3">

            <label class="form-label">
                Username
            </label>

            <input type="text"
                   class="form-control"
                   name="username"
                   placeholder="Enter username"
                   autocomplete="username"
                   required="required">

        </div>


        <!-- PASSWORD -->

        <div class="mb-4">

            <label class="form-label">
                Password
            </label>

            <input type="password"
                   class="form-control"
                   name="password"
                   placeholder="Enter password"
                   autocomplete="current-password"
                   required="required">

        </div>


        <!-- LOGIN BUTTON -->

        <button type="submit"
                class="btn-login">

            <i class="bi bi-box-arrow-in-right"></i>

            Login

        </button>


        <!-- LINKS -->

        <div class="bottom-links">

            <a id="forgotLink" href="${pageContext.request.contextPath}/admin-forgot">
                Forgot Password?
            </a>

            <a href="${pageContext.request.contextPath}/Addacc">
                Create Account
            </a>

        </div>


    </form>


    <%
        String reset = request.getParameter("reset");
        if ("success".equals(reset)) {
    %>
    <div class="success-box" style="display:flex;align-items:center;gap:8px;background:#DCFCE7;color:#166534;border:1px solid #86EFAC;border-radius:10px;padding:11px 13px;margin-top:14px;font-size:13px;">
        <i class="bi bi-check-circle"></i> Password created successfully. Please login with your new password.
    </div>
    <% } %>


    <!-- ERROR MESSAGE -->

    <%

        String error = request.getParameter("error");

        if ("true".equals(error)) {

    %>

    <div class="error-box">

        <i class="bi bi-exclamation-circle"></i>

        Invalid username or password.

    </div>

    <%

        }

    %>


</div>



<script>
(function(){
  const ctx='${pageContext.request.contextPath}';
  const link=document.getElementById('forgotLink');
  const lawyer=document.getElementById('lawyer');
  const client=document.getElementById('client');
  function updateForgot(){ link.href=ctx+(client && client.checked ? '/client-forgot' : '/admin-forgot'); }
  if(lawyer) lawyer.addEventListener('change',updateForgot);
  if(client) client.addEventListener('change',updateForgot);
  updateForgot();
})();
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

<script>(function(){function clear(){var f=document.querySelector('form[action$="/loginr"]');if(f)f.reset();}window.addEventListener("pageshow",clear);document.addEventListener("DOMContentLoaded",clear);})();</script>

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
/* CourtSync: prevent browser/previous-form autofill on entry forms. */
(function(){
  function protectEntryForms(){
    document.querySelectorAll('form').forEach(function(form){
      var marker=((form.getAttribute('action')||'')+' '+(form.id||'')+' '+(form.className||'')).toLowerCase();
      if(/edit|profile/.test(marker)) return;
      form.setAttribute('autocomplete','off');
      form.querySelectorAll('input:not([type="hidden"]):not([type="submit"]):not([type="button"]):not([type="reset"]):not([type="checkbox"]):not([type="radio"]), textarea').forEach(function(el){
        if(el.dataset.csProtected==='1') return;
        el.dataset.csProtected='1';
        el.setAttribute('autocomplete','off');
        el.setAttribute('readonly','readonly');
        el.addEventListener('focus',function(){
          el.removeAttribute('readonly');
        },{once:true});
      });
      // Clear values after the browser has had a chance to restore its form state.
      setTimeout(function(){
        form.querySelectorAll('input:not([type="hidden"]):not([type="submit"]):not([type="button"]):not([type="reset"]):not([type="checkbox"]):not([type="radio"]), textarea').forEach(function(el){
          if(!el.matches(':focus')) el.value='';
        });
        form.querySelectorAll('select').forEach(function(sel){
          if(sel.multiple){Array.from(sel.options).forEach(function(o){o.selected=false;});return;}
          var p=Array.from(sel.options).find(function(o){return !o.value || /select|choose|search/i.test((o.textContent||'').trim());});
          if(p) sel.value=p.value;
        });
      },250);
      setTimeout(function(){
        form.querySelectorAll('input:not([type="hidden"]):not([type="submit"]):not([type="button"]):not([type="reset"]):not([type="checkbox"]):not([type="radio"]), textarea').forEach(function(el){
          if(!el.matches(':focus')) el.value='';
        });
      },800);
    });
  }
  if(document.readyState==='loading') document.addEventListener('DOMContentLoaded',protectEntryForms); else protectEntryForms();
  window.addEventListener('pageshow',function(){setTimeout(protectEntryForms,50);});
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
</body>

</html>