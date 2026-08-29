<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CourtSync Pro - Forgot Password</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        *{box-sizing:border-box} body{margin:0;min-height:100vh;display:flex;align-items:center;justify-content:center;background:#f8fafc;font-family:Inter,Arial,sans-serif;color:#0f172a;padding:20px}
        .reset-box{width:min(500px,100%);background:#fff;border:1px solid #e2e8f0;border-radius:20px;box-shadow:0 20px 55px rgba(15,23,42,.10);overflow:hidden}
        .reset-head{background:#0f172a;color:#fff;padding:28px 30px}.logo{display:flex;align-items:center;gap:12px}.logo-box{width:44px;height:44px;border-radius:12px;background:#f59e0b;color:#111827;display:flex;align-items:center;justify-content:center;font-size:22px}.reset-head h2{font-size:22px;margin:0}.reset-head p{margin:5px 0 0;color:#cbd5e1;font-size:13px}
        .body{padding:28px}.step{display:none}.step.active{display:block}.step-title{font-size:18px;font-weight:700;margin-bottom:7px}.step-note{font-size:13px;color:#64748b;margin-bottom:20px;line-height:1.5}
        label{font-weight:600;font-size:14px;margin-bottom:7px}.form-control{height:48px;border-radius:10px;border:1px solid #cbd5e1}.form-control:focus{border-color:#f59e0b;box-shadow:0 0 0 3px rgba(245,158,11,.15)}
        .btn-main{width:100%;border:0;background:#f59e0b;color:#111827;font-weight:700;border-radius:10px;padding:13px 16px;margin-top:16px;transition:.2s}.btn-main:hover{background:#d97706;transform:translateY(-1px)}
        .btn-back{border:0;background:transparent;color:#475569;font-weight:600;margin-top:16px;padding:6px 0}.btn-back:hover{color:#b45309}.alert-box{display:none;border-radius:10px;padding:11px 13px;margin-bottom:18px;font-size:13px}.alert-box.show{display:block}.alert-success{background:#dcfce7;color:#166534}.alert-error{background:#fee2e2;color:#991b1b}.destination{background:#f8fafc;border:1px solid #e2e8f0;border-radius:10px;padding:12px;margin-bottom:16px;font-size:13px;color:#475569}.timer{font-size:12px;color:#64748b;margin-top:8px}.password-wrap{position:relative}.password-wrap .form-control{padding-right:46px}.toggle-pass{position:absolute;right:12px;top:50%;transform:translateY(-50%);border:0;background:none;color:#64748b}.footer-note{text-align:center;color:#94a3b8;font-size:12px;padding:0 28px 24px}.spinner-border{width:16px;height:16px;border-width:2px}
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/courtsync-responsive.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/courtsync-confirm.css">
    <script src="${pageContext.request.contextPath}/js/courtsync-24h.js"></script>
</head>
<body>
<div class="reset-box">
    <div class="reset-head">
        <div class="logo"><div class="logo-box"><i class="bi bi-bank"></i></div><div><h2>Forgot Password</h2><p>Securely recover your CourtSync Pro account</p></div></div>
    </div>
    <div class="body">
        <div id="alertBox" class="alert-box"></div>

        <div id="step1" class="step active">
            <div class="step-title">1. Find your account</div>
            <div class="step-note">Enter the email address or mobile number registered with your <b>Lawyer</b> or <b>Client</b> account.</div>
            <label for="identifier">Email or Mobile Number</label>
            <input id="identifier" class="form-control" type="text" autocomplete="email" placeholder="example@gmail.com or 9876543210">
            <button id="sendOtpBtn" class="btn-main" type="button" onclick="sendOtp()"><i class="bi bi-send me-1"></i> Send OTP</button>
        </div>

        <div id="step2" class="step">
            <div class="step-title">2. Verify OTP</div>
            <div class="step-note">Enter the 6-digit OTP sent to your registered contact.</div>
            <div id="destination" class="destination"></div>
            <label for="otp">6-Digit OTP</label>
            <input id="otp" class="form-control" type="text" inputmode="numeric" maxlength="6" autocomplete="one-time-code" placeholder="Enter OTP">
            <div id="timer" class="timer">OTP is valid for 10 minutes.</div>
            <button id="verifyOtpBtn" class="btn-main" type="button" onclick="verifyOtp()"><i class="bi bi-shield-check me-1"></i> Verify OTP</button>
            <button class="btn-back" type="button" onclick="goStep(1)"><i class="bi bi-arrow-left me-1"></i> Change email/mobile</button>
            <button class="btn-back float-end" type="button" onclick="sendOtp()">Resend OTP</button>
        </div>

        <div id="step3" class="step">
            <div class="step-title">3. Create New Password</div>
            <div class="step-note">OTP verified successfully. Create a new password with at least 6 characters.</div>
            <label for="newPassword">New Password</label>
            <div class="password-wrap"><input id="newPassword" class="form-control" type="password" placeholder="Enter new password"><button class="toggle-pass" type="button" onclick="togglePassword('newPassword',this)"><i class="bi bi-eye"></i></button></div>
            <label for="confirmPassword" class="mt-3">Confirm New Password</label>
            <div class="password-wrap"><input id="confirmPassword" class="form-control" type="password" placeholder="Re-enter new password"><button class="toggle-pass" type="button" onclick="togglePassword('confirmPassword',this)"><i class="bi bi-eye"></i></button></div>
            <button id="createPasswordBtn" class="btn-main" type="button" onclick="createPassword()"><i class="bi bi-check2-circle me-1"></i> Create New Password</button>
        </div>
    </div>
    <div class="footer-note"><a href="${pageContext.request.contextPath}/loginr" style="color:#b45309;text-decoration:none;font-weight:600"><i class="bi bi-arrow-left"></i> Back to Login</a></div>
</div>
<script>
const ctx='${pageContext.request.contextPath}';
let otpSeconds=600, timerHandle=null;
function showAlert(text,type){const el=document.getElementById('alertBox');el.className='alert-box show '+(type==='error'?'alert-error':'alert-success');el.textContent=text;}
function clearAlert(){document.getElementById('alertBox').className='alert-box';}
function goStep(n){clearAlert();document.querySelectorAll('.step').forEach(x=>x.classList.remove('active'));document.getElementById('step'+n).classList.add('active');}
function startTimer(){clearInterval(timerHandle);otpSeconds=600;const el=document.getElementById('timer');timerHandle=setInterval(()=>{otpSeconds--;const m=Math.floor(otpSeconds/60),s=String(otpSeconds%60).padStart(2,'0');el.textContent='OTP expires in '+m+':'+s;if(otpSeconds<=0){clearInterval(timerHandle);el.textContent='OTP expired. Request a new OTP.';}},1000);}
async function sendOtp(){
 clearAlert();
 const identifier=document.getElementById('identifier').value.trim();
 if(!identifier){showAlert('Enter your registered email or mobile number.','error');return;}
 const btn=document.getElementById('sendOtpBtn');
 btn.disabled=true; btn.innerHTML='<span class=\"spinner-border spinner-border-sm me-2\"></span> Sending OTP...';
 try{
   const r=await fetch(ctx+'/password-reset/request',{method:'POST',headers:{'Content-Type':'application/x-www-form-urlencoded'},body:new URLSearchParams({identifier})});
   const d=await r.json();
   if(!d.ok){showAlert(d.message||'Unable to send OTP.','error');return;}
   document.getElementById('destination').textContent=d.message+' '+(d.maskedEmail?'Email: '+d.maskedEmail+'. ':'')+(d.smsSent?'Mobile: '+d.maskedPhone+'.':'');
   goStep(2); startTimer();
   showAlert('OTP sent successfully. Check your registered email/mobile.','success');
 }catch(e){showAlert('Unable to contact the server. Please try again.','error');}
 finally{btn.disabled=false;btn.innerHTML='<i class=\"bi bi-send me-1\"></i> Send OTP';}
}
async function verifyOtp(){
 clearAlert();
 const otp=document.getElementById('otp').value.trim();
 if(!/^\d{6}$/.test(otp)){showAlert('Enter the 6-digit OTP.','error');return;}
 const btn=document.getElementById('verifyOtpBtn'); btn.disabled=true; btn.innerHTML='<span class=\"spinner-border spinner-border-sm me-2\"></span> Verifying...';
 try{
   const r=await fetch(ctx+'/password-reset/verify',{method:'POST',headers:{'Content-Type':'application/x-www-form-urlencoded'},body:new URLSearchParams({otp})});
   const d=await r.json();
   if(!d.ok){showAlert(d.message||'Invalid OTP.','error');return;}
   clearInterval(timerHandle); goStep(3); showAlert('OTP verified. Create your new password.','success');
 }catch(e){showAlert('Unable to verify OTP. Please try again.','error');}
 finally{btn.disabled=false;btn.innerHTML='<i class=\"bi bi-shield-check me-1\"></i> Verify OTP';}
}
async function createPassword(){
 clearAlert();
 const np=document.getElementById('newPassword').value,cp=document.getElementById('confirmPassword').value;
 if(np.length<6){showAlert('New password must contain at least 6 characters.','error');return;}
 if(np!==cp){showAlert('Passwords do not match.','error');return;}
 const btn=document.getElementById('createPasswordBtn'); btn.disabled=true; btn.innerHTML='<span class=\"spinner-border spinner-border-sm me-2\"></span> Saving Password...';
 try{
   const r=await fetch(ctx+'/password-reset/complete',{method:'POST',headers:{'Content-Type':'application/x-www-form-urlencoded'},body:new URLSearchParams({newPassword:np,confirmPassword:cp})});
   const d=await r.json();
   if(!d.ok){showAlert(d.message||'Password reset failed.','error');return;}
   showAlert('Password created successfully. Opening login page...','success');
   setTimeout(()=>{window.location.href=ctx+(d.redirect||'/loginr?reset=success');},1200);
 }catch(e){showAlert('Unable to create password. Please try again.','error');}
 finally{btn.disabled=false;btn.innerHTML='<i class=\"bi bi-check2-circle me-1\"></i> Create New Password';}
}
function togglePassword(id,btn){const input=document.getElementById(id);input.type=input.type==='password'?'text':'password';btn.innerHTML=input.type==='password'?'<i class="bi bi-eye"></i>':'<i class="bi bi-eye-slash"></i>';}
document.getElementById('otp').addEventListener('input',e=>e.target.value=e.target.value.replace(/\D/g,'').slice(0,6));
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
</body>
</html>
