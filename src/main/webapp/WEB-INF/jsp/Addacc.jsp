<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Create Account | CourtSync</title>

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
            background: linear-gradient(135deg, #0F172A 0%, #1E293B 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .signup-box {
            background: white;
            border-radius: 24px;
            padding: 48px 40px;
            width: 100%;
            max-width: 520px;
            box-shadow: 0 20px 60px rgba(0,0,0,.3);
        }

        .logo-section {
            text-align: center;
            margin-bottom: 32px;
        }

        .logo-box {
            width: 64px;
            height: 64px;
            background: linear-gradient(135deg,#F59E0B,#FCD34D);
            border-radius: 18px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            color: #0F172A;
            margin: 0 auto 16px;
        }

        .brand-text {
            color: #0F172A;
            font-size: 28px;
            font-weight: 700;
            font-family: 'Space Grotesk';
        }

        .brand-text span {
            color: #F59E0B;
        }

        .role-tabs {
            display: flex;
            gap: 8px;
            margin-bottom: 28px;
            background: #F8FAFC;
            padding: 6px;
            border-radius: 12px;
        }

        .role-tab {
            flex: 1;
            padding: 12px;
            border: none;
            border-radius: 8px;
            background: transparent;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: .3s;
            color: #64748B;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .role-tab.active {
            background: #0F172A;
            color: white;
        }

        .row-input {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-label {
            font-size: 14px;
            font-weight: 600;
            color: #334155;
            margin-bottom: 8px;
            display: block;
        }

        .input-wrapper {
            position: relative;
        }

        .input-wrapper i {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: #64748B;
            font-size: 18px;
        }

        .form-input {
            width: 100%;
            border: 2px solid #E2E8F0;
            border-radius: 12px;
            padding: 14px 16px 14px 48px;
            font-size: 14px;
            background: #F8FAFC;
        }

        .form-input:focus {
            border-color: #F59E0B;
            outline: none;
            background: white;
        }

        .btn-signup {
            width: 100%;
            background: #0F172A;
            color: white;
            border: none;
            padding: 14px;
            border-radius: 12px;
            font-size: 15px;
            font-weight: 600;
            margin-top: 8px;
            transition: .3s;
        }

        .btn-signup:hover {
            background: #F59E0B;
            color: #0F172A;
        }

        .login-link {
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
        }

        .login-link a {
            color: #F59E0B;
            font-weight: 600;
            text-decoration: none;
        }

        .alert-box {
            display: none;
            padding: 12px 16px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-size: 14px;
        }

        .alert-success {
            background: #D1FAE5;
            color: #065F46;
        }

        .alert-error {
            background: #FEE2E2;
            color: #991B1B;
        }

        @media(max-width:576px) {

            .row-input {
                grid-template-columns: 1fr;
            }

            .signup-box {
                padding: 30px 20px;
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

<div class="signup-box">

    <div class="logo-section">

        <div class="logo-box">
            <i class="bi bi-bank"></i>
        </div>

        <div class="brand-text">
            Court<span>Sync</span>
        </div>

        <p style="color:#64748B;font-size:14px;margin-top:8px">
            Create your Account
        </p>

    </div>

    <div id="alertBox" class="alert-box"></div>
<script>window.addEventListener("pageshow",function(){var f=document.getElementById("signupForm");if(f){f.reset();}}); const addAccParams=new URLSearchParams(location.search);if(addAccParams.get("error")==="lawyerExists"){const b=document.getElementById("alertBox");b.textContent="Only one Lawyer account is allowed in CourtSync.";b.style.display="block";}else if(addAccParams.get("error")==="username"){const b=document.getElementById("alertBox");b.textContent="Username already exists. Please choose a different username.";b.style.display="block";}</script>

    <form action="${pageContext.request.contextPath}/create-account"
          method="post"
          id="signupForm"
          autocomplete="off">

        <input type="hidden"
               name="role"
               id="role"
               value="client">

        <div class="role-tabs">

            <button type="button"
                    class="role-tab"
                    data-role="lawyer">

                <i class="bi bi-shield-check"></i>

                Lawyer

            </button>

            <button type="button"
                    class="role-tab active"
                    data-role="client">

                <i class="bi bi-person"></i>

                Client

            </button>

        </div>

        <div class="row-input">

            <div class="form-group">

                <label class="form-label">
                    First Name
                </label>

                <div class="input-wrapper">

                    <i class="bi bi-person"></i>

                    <input type="text"
                           class="form-input"
                           name="firstName"
                           required="required">

                </div>

            </div>

            <div class="form-group">

                <label class="form-label">
                    Last Name
                </label>

                <div class="input-wrapper">

                    <i class="bi bi-person"></i>

                    <input type="text"
                           class="form-input"
                           name="lastName"
                           required="required">

                </div>

            </div>

        </div>

        <div class="form-group">

            <label class="form-label">
                Username
            </label>

            <div class="input-wrapper">

                <i class="bi bi-at"></i>

                <input type="text"
                       class="form-input"
                       name="username"
                       placeholder="johndoe"
                       required="required">

            </div>

        </div>

        <div class="form-group">

            <label class="form-label">
                Email
            </label>

            <div class="input-wrapper">

                <i class="bi bi-envelope"></i>

                <input type="email"
                       class="form-input"
                       name="email"
                       required="required">

            </div>

        </div>

        <div class="form-group">

            <label class="form-label">
                Phone Number
            </label>

            <div class="input-wrapper">

                <i class="bi bi-telephone"></i>

                <input type="tel"
                       class="form-input"
                       name="phone"
                       placeholder="+91 9876543210"
                       required="required">

            </div>

        </div>

        <div class="form-group">

            <label class="form-label">
                Date of Birth
            </label>

            <div class="input-wrapper">

                <i class="bi bi-calendar-date"></i>

                <input type="date"
                       class="form-input"
                       name="dateOfBirth"
                       required="required">

            </div>

        </div>

        <div class="form-group">

            <label class="form-label">
                Address
            </label>

            <div class="input-wrapper">

                <i class="bi bi-geo-alt"></i>

                <input type="text"
                       class="form-input"
                       name="address"
                       placeholder="Enter your address"
                       required="required">

            </div>

        </div>

        <div class="form-group">

            <label class="form-label">
                Password
            </label>

            <div class="input-wrapper">

                <i class="bi bi-lock"></i>

                <input type="password"
                       class="form-input"
                       name="password"
                       required="required">

            </div>

        </div>

        <div class="form-group">
            <label class="form-label">Passkey</label>
            <div class="input-wrapper">
                <i class="bi bi-key"></i>
                <input type="password" class="form-input" name="passkey" placeholder="Create your private passkey" autocomplete="new-password" required="required">
            </div>
        </div>

        <button type="submit"
                class="btn-signup">

            <i class="bi bi-person-plus"></i>

            Create Account

        </button>

    </form>

    <div class="login-link">

        Already have an account?

        <a href="${pageContext.request.contextPath}/loginr">
            Login In
        </a>

    </div>

</div>

<script>

    let selectedRole = "client";

    document.querySelectorAll(".role-tab").forEach(function(button) {

        button.addEventListener("click", function() {

            document.querySelectorAll(".role-tab")
                .forEach(function(btn) {
                    btn.classList.remove("active");
                });

            this.classList.add("active");

            selectedRole = this.dataset.role;

            document.getElementById("role").value = selectedRole;

        });

    });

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
<script>/* window.__blankFormFix_Addacc.jsp */
window.addEventListener("pageshow",function(){['signupForm'].forEach(function(id){var f=document.getElementById(id);if(f)f.reset();});});
</script>
