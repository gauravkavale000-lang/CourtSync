<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="java.util.List" %>
<%@ page import="com.example.home.model.LegalCase" %>
<%@ page import="com.example.home.model.Client" %>
<%
    List<LegalCase> cases = (List<LegalCase>) request.getAttribute("cases");
    List<Client> clients = (List<Client>) request.getAttribute("clients");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width,initial-scale=1.0">
    <title>Add Hearing | CourtSync Pro</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Space+Grotesk:wght@600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-icons/1.11.3/font/bootstrap-icons.min.css">
    <style>
        *{box-sizing:border-box}body{margin:0;background:#f8fafc;color:#334155;font-family:Inter,sans-serif}.sidebar{width:260px;background:#0f172a;position:fixed;left:0;top:0;height:100vh;padding:24px 16px;display:flex;flex-direction:column}.logo{display:flex;gap:12px;align-items:center;color:white;font-weight:700;font-size:20px;margin:0 8px 32px}.logo i{background:#f59e0b;color:#0f172a;padding:10px;border-radius:12px}.logo span{color:#f59e0b}.nav{display:flex;flex-direction:column;gap:6px;flex:1}.nav a{color:#cbd5e1;text-decoration:none;padding:12px 16px;border-radius:12px}.nav a:hover,.nav a.active{background:#f59e0b;color:#0f172a}.footer{border-top:1px solid #1e293b;padding-top:16px}.user{color:white;padding:10px;display:flex;align-items:center;gap:10px}.user-avatar{width:42px;height:42px;border-radius:50%;overflow:hidden;border:2px solid #f59e0b;flex:0 0 42px;background:#1e293b;display:flex;align-items:center;justify-content:center}.user-avatar img{width:100%;height:100%;object-fit:cover}.user-avatar i{color:#f59e0b;font-size:20px}.logout{display:block;text-align:center;text-decoration:none;background:rgba(239,68,68,.15);color:#ef4444;padding:10px;border-radius:12px}.main{margin-left:260px;min-height:100vh}.top{height:72px;background:white;border-bottom:1px solid #e2e8f0;padding:0 32px;display:flex;align-items:center;justify-content:space-between}.wrap{max-width:1000px;margin:32px auto;padding:0 24px}.card{background:white;border:1px solid #e2e8f0;border-radius:18px;padding:28px;box-shadow:0 8px 30px rgba(15,23,42,.06)}.btn-main{background:#f59e0b;color:#0f172a;border:0;border-radius:10px;padding:12px 20px;font-weight:700}.form-control,.form-select{border-radius:10px;padding:12px}.menu{display:none}@media(max-width:800px){.sidebar{transform:translateX(-100%)}.main{margin-left:0}.menu{display:block}.wrap{padding:0 14px}}
    
        /* CourtSync smooth interaction polish */
        .main-content{animation:csPageIn .35s ease both;}
        .nav-tab,.btn-primary,.btn-secondary,.btn-logout,.btn-action,.btn-upload,.icon-btn,.client-card,.case-card,.stat-card,.report-card,.document-item,.lawyer-card,.profile-card,.calendar-card,.footer a{transition:transform .22s ease,box-shadow .22s ease,background-color .22s ease,opacity .22s ease;}
        .nav-tab:hover,.btn-primary:hover,.btn-action:hover,.btn-upload:hover,.icon-btn:hover,.client-card:hover,.case-card:hover,.stat-card:hover,.report-card:hover,.document-item:hover,.lawyer-card:hover,.profile-card:hover,.calendar-card:hover{transform:translateY(-3px);}
        .btn-primary:active,.btn-action:active,.btn-upload:active,.icon-btn:active,.nav-tab:active{transform:scale(.97);}
        @keyframes csPageIn{from{opacity:0;transform:translateY(8px)}to{opacity:1;transform:none}}

/* CourtSync ADMIN USER FOOTER - unified on every admin page */
.sidebar-footer .user-profile, .footer .user, .sidebar .user {
    display:flex !important; align-items:center !important; gap:10px !important;
    padding:10px !important; margin-bottom:12px !important;
}
.sidebar-footer .user-avatar, .footer .user-avatar, .sidebar .avatar-sm {
    width:42px !important; height:42px !important; border-radius:12px !important;
    overflow:hidden !important; border:2px solid #F59E0B !important; flex-shrink:0 !important;
    display:flex !important; align-items:center !important; justify-content:center !important;
}
.sidebar-footer .user-avatar img, .footer .user-avatar img, .sidebar .avatar-sm img {
    width:100% !important; height:100% !important; object-fit:cover !important;
}
.sidebar-footer .user-info h6, .footer .user strong, .sidebar .user strong, .sidebar .user-info strong {
    font-size:14px !important; line-height:1.25 !important; margin:0 !important; color:#fff !important; font-weight:600 !important;
}
.sidebar-footer .user-info p, .footer .user small, .sidebar .user > div:last-child > div, .sidebar .user-info p {
    font-size:12px !important; line-height:1.25 !important; margin:0 !important; color:#94A3B8 !important; font-weight:400 !important;
}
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
<aside class="sidebar">
    <div class="logo"><i class="bi bi-bank"></i><span>Court</span>Sync</div>
    <nav class="nav">
        <a href="${pageContext.request.contextPath}/admindashr"><i class="bi bi-grid-1x2-fill me-2"></i>Dashboard</a>
        <a href="${pageContext.request.contextPath}/admincasesr"><i class="bi bi-briefcase-fill me-2"></i>Cases</a>
        <a href="${pageContext.request.contextPath}/adminclientr"><i class="bi bi-people-fill me-2"></i>Clients</a>
        <a class="active" href="${pageContext.request.contextPath}/admincalendarr"><i class="bi bi-calendar-week-fill me-2"></i>Calendar</a>
        <a href="${pageContext.request.contextPath}/adminreportr"><i class="bi bi-bar-chart-fill me-2"></i>Reports</a>
        <a href="${pageContext.request.contextPath}/Adminprofile"><i class="bi bi-person-gear me-2"></i>Profile Settings</a>
    </nav>
    <div class="footer">
        <div class="user">
            <div class="user-avatar">
                <c:choose>
                    <c:when test="${not empty sessionScope.loggedInLawyer.profileImageUrl}"><img src="${sessionScope.loggedInLawyer.profileImageUrl}" alt="Admin"></c:when>
                    <c:otherwise><i class="bi bi-person-fill"></i></c:otherwise>
                </c:choose>
            </div>
            <div><strong>${sessionScope.loggedInLawyer.firstName} ${sessionScope.loggedInLawyer.lastName}</strong><br><small>Lawyer / Admin</small></div>
        </div>
        <a class="logout cs-logout" href="${pageContext.request.contextPath}/logout"><i class="bi bi-box-arrow-right"></i> Logout</a>
    </div>
</aside>
<main class="main">
    <header class="top"><h4 class="m-0">Add Hearing</h4><a class="btn btn-outline-secondary" href="${pageContext.request.contextPath}/admincalendarr">Back</a></header>
    <div class="wrap">
        <div class="card">
            <h2 class="mb-1">Schedule New Hearing</h2><p class="text-muted mb-4">Save the hearing directly into MySQL.</p>
            <form method="post" action="${pageContext.request.contextPath}/adminhearing/save" id="addHearingForm" autocomplete="off">
                <div class="row g-3">
                    <div class="col-md-6"><label class="form-label">Client</label><select name="clientUsername" id="clientUsername" class="form-select" required="required" onchange="filterCasesForClient()"><option value="">Select Client</option><% if(clients!=null) for(Client c:clients){ %><option value="<%= c.getUsername() %>"><%= c.getFirstName() %> <%= c.getLastName() %> (<%= c.getUsername() %>)</option><% } %></select></div>
                    <div class="col-md-6"><label class="form-label">Case</label><select name="caseNumber" id="caseNumber" class="form-select" required="required"><option value="">Select Case</option><% if(cases!=null) for(LegalCase c:cases){ %><option value="<%= c.getCaseNumber() %>" data-client="<%= c.getClientUsername() == null ? "" : c.getClientUsername() %>"><%= c.getCaseNumber() %> - <%= c.getTitle() %></option><% } %></select></div>
                    <div class="col-md-6"><label class="form-label">Court</label><input name="court" class="form-control" required="required" placeholder="District Court"></div>
                    <div class="col-md-6"><label class="form-label">Judge</label><input name="judge" class="form-control" placeholder="Hon. Judge Name"></div>
                    <div class="col-md-6"><label class="form-label">Courtroom</label><input name="courtroom" class="form-control" placeholder="Room 3B"></div>
                    <div class="col-md-3"><label class="form-label">Date</label><input name="hearingDate" type="date" class="form-control" required="required"></div>
                    <div class="col-md-3"><label class="form-label">Time</label><input name="hearingTime" type="time" class="form-control" required="required"></div>
                    <div class="col-md-6"><label class="form-label">Status</label><select name="status" class="form-select"><option>Scheduled</option><option>Completed</option><option>Postponed</option><option>Cancelled</option></select></div>
                    <div class="col-12"><label class="form-label">Notes</label><textarea name="notes" rows="4" class="form-control" placeholder="Hearing notes..."></textarea></div>
                </div>
                <button class="btn-main mt-4"><i class="bi bi-calendar-plus me-1"></i> Save Hearing</button>
            </form>
        </div>
    </div>
</main>
<script>
function filterCasesForClient(){
  const client=document.getElementById('clientUsername');
  const cases=document.getElementById('caseNumber');
  if(!client||!cases)return;
  const username=(client.value||'').trim().toLowerCase();
  Array.from(cases.options).forEach(function(option,index){
    if(index===0){option.hidden=false;option.disabled=false;return;}
    const owner=(option.getAttribute('data-client')||'').trim().toLowerCase();
    const show=!!username && owner===username;
    option.hidden=!show;
    option.disabled=!show;
  });
  if(!username || cases.selectedOptions.length===0 || cases.selectedOptions[0].disabled) cases.value='';
  else if(cases.value){
    const selected=cases.options[cases.selectedIndex];
    if(!selected || selected.disabled) cases.value='';
  }
}
window.addEventListener('DOMContentLoaded',filterCasesForClient);
</script>
<script>(function(){function clear(){var f=document.getElementById("addHearingForm");if(f)f.reset();}window.addEventListener("pageshow",clear);document.addEventListener("DOMContentLoaded",clear);})();</script>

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
