<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Client Details | CourtSync</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-icons/1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <style>
        *{box-sizing:border-box}
        body{margin:0;font-family:Inter,Arial,sans-serif;background:#F8FAFC;color:#334155}
        .sidebar{width:260px;background:#0F172A;position:fixed;left:0;top:0;height:100vh;padding:24px 16px;z-index:10;display:flex;flex-direction:column}
        .brand{display:flex;align-items:center;gap:12px;color:#fff;font-size:20px;font-weight:700;margin:0 8px 32px}
        .logo{width:42px;height:42px;border-radius:12px;background:#F59E0B;color:#0F172A;display:flex;align-items:center;justify-content:center}
        .nav{display:flex;flex-direction:column;gap:6px;flex:1}
        .nav a{color:#CBD5E1;text-decoration:none;padding:12px 16px;border-radius:12px}
        .nav a:hover,.nav a.active{background:#F59E0B;color:#0F172A}
        .user{border-top:1px solid #1E293B;padding-top:16px;display:flex;gap:10px;align-items:center;color:#fff}
        .avatar-sm{width:42px;height:42px;border-radius:12px;overflow:hidden;border:2px solid #F59E0B;background:#F59E0B;display:flex;align-items:center;justify-content:center}
        .avatar-sm img{width:100%;height:100%;object-fit:cover}
        .logout{margin-top:12px;width:100%;border:1px solid rgba(239,68,68,.3);background:rgba(239,68,68,.15);color:#EF4444;border-radius:10px;padding:10px;text-decoration:none;text-align:center;display:block}
        .main{margin-left:260px;min-height:100vh;display:flex;flex-direction:column}
        .top{background:#fff;border-bottom:1px solid #E2E8F0;padding:16px 32px}
        .wrap{width:100%;max-width:1200px;margin:auto;padding:32px;flex:1}
        .back{display:inline-flex;gap:8px;align-items:center;text-decoration:none;color:#475569;margin-bottom:20px}
        .profile-card,.docs-card{background:#fff;border:1px solid #E2E8F0;border-radius:18px;box-shadow:0 4px 15px rgba(15,23,42,.05)}
        .profile-head{padding:24px;display:flex;gap:18px;align-items:center;background:#0F172A;color:#fff;border-radius:18px 18px 0 0}
        .avatar-lg{width:88px;height:88px;border-radius:20px;overflow:hidden;border:3px solid #F59E0B;background:#F59E0B;display:flex;align-items:center;justify-content:center;font-size:30px}
        .avatar-lg img{width:100%;height:100%;object-fit:cover}
        .profile-head h1{margin:0;font-size:25px}
        .profile-head p{margin:5px 0 0;color:#CBD5E1}
        .details{padding:24px;display:grid;grid-template-columns:repeat(2,1fr);gap:14px}
        .detail{border:1px solid #E2E8F0;border-radius:12px;padding:14px;background:#F8FAFC}
        .detail small{display:block;color:#64748B;margin-bottom:4px}
        .detail strong{color:#0F172A;word-break:break-word}
        .docs-card{padding:24px;margin-top:24px}
        .doc{border:1px solid #E2E8F0;border-radius:14px;padding:16px;background:#F8FAFC;height:100%;display:flex;flex-direction:column}
        .doc-title{font-weight:700;color:#0F172A;word-break:break-word}
        .meta{font-size:12px;color:#64748B;line-height:1.7;margin-top:8px}
        .actions{display:flex;gap:8px;margin-top:auto;padding-top:14px}
        .actions a{flex:1}
        .empty{padding:30px;text-align:center;border:1px dashed #CBD5E1;border-radius:12px;color:#64748B}
        footer{background:#000;color:#CBD5E1;padding:35px 24px 20px;margin-top:30px}
        .foot{max-width:1200px;margin:auto;display:grid;grid-template-columns:repeat(4,1fr);gap:28px}
        footer h5{color:#fff;font-size:16px;margin-bottom:14px}
        footer a{display:block;color:#94A3B8;text-decoration:none;margin-bottom:9px;font-size:14px}
        footer a:hover{color:#F59E0B}
        @media(max-width:992px){.sidebar{position:relative;width:100%;height:auto}.main{margin-left:0}.nav{flex-direction:row;flex-wrap:wrap}.user{margin-top:12px}.wrap{padding:22px}.foot{grid-template-columns:repeat(2,1fr)}}
        @media(max-width:600px){.details{grid-template-columns:1fr}.foot{grid-template-columns:1fr}.profile-head{align-items:flex-start;flex-direction:column}}
    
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
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/courtsync-responsive.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/courtsync-confirm.css">
    <script src="${pageContext.request.contextPath}/js/courtsync-24h.js"></script>
</head>
<body>
<aside class="sidebar">
    <div class="brand"><div class="logo"><i class="bi bi-bank"></i></div>Court<span style="color:#F59E0B">Sync</span></div>
    <nav class="nav">
        <a href="${pageContext.request.contextPath}/admindashr"><i class="bi bi-grid-1x2-fill me-2"></i>Dashboard</a>
        <a href="${pageContext.request.contextPath}/admincasesr"><i class="bi bi-briefcase-fill me-2"></i>Cases</a>
        <a href="${pageContext.request.contextPath}/adminclientr" class="active"><i class="bi bi-people-fill me-2"></i>Clients</a>
        <a href="${pageContext.request.contextPath}/admincalendarr"><i class="bi bi-calendar-week-fill me-2"></i>Calendar</a>
        <a href="${pageContext.request.contextPath}/adminreportr"><i class="bi bi-bar-chart-fill me-2"></i>Reports</a>
        <a href="${pageContext.request.contextPath}/Adminprofile"><i class="bi bi-person-gear me-2"></i>Profile Settings</a>
    </nav>
    <div class="user">
        <div class="avatar-sm">
            <c:choose><c:when test="${not empty lawyer.profileImageUrl}"><img src="${lawyer.profileImageUrl}" alt="Admin"></c:when><c:otherwise><i class="bi bi-person"></i></c:otherwise></c:choose>
        </div>
        <div><strong>${lawyer.firstName} ${lawyer.lastName}</strong><div style="font-size:12px;color:#94A3B8">Lawyer / Admin</div></div>
    </div>
    <a class="logout cs-logout" href="${pageContext.request.contextPath}/logout"><i class="bi bi-box-arrow-right me-2"></i>Logout</a>
</aside>

<main class="main">
    <div class="top"><strong>Client Details</strong></div>
    <div class="wrap">
        <a class="back" href="${pageContext.request.contextPath}/adminclientr"><i class="bi bi-arrow-left"></i> Back to Clients</a>

        <section class="profile-card">
            <div class="profile-head">
                <div class="avatar-lg">
                    <c:choose>
                        <c:when test="${not empty client.profileImageUrl}"><img src="${client.profileImageUrl}" alt="Client"></c:when>
                        <c:otherwise><i class="bi bi-person-fill"></i></c:otherwise>
                    </c:choose>
                </div>
                <div>
                    <h1>${client.firstName} ${client.lastName}</h1>
                    <p><i class="bi bi-person-badge me-1"></i>Client · ${client.username}</p>
                </div>
            </div>
            <div class="details">
                <div class="detail"><small>Full Name</small><strong>${client.firstName} ${client.lastName}</strong></div>
                <div class="detail"><small>Username</small><strong>${client.username}</strong></div>
                <div class="detail"><small>Email</small><strong>${client.email}</strong></div>
                <div class="detail"><small>Phone</small><strong>${client.phone}</strong></div>
                <div class="detail"><small>Date of Birth</small><strong>${client.dateOfBirth}</strong></div>
                <div class="detail"><small>Address</small><strong>${client.address}</strong></div>
            </div>
        </section>

        <section class="docs-card">
            <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-3">
                <div>
                    <h3 class="mb-1">Client Documents</h3>
                    <p class="text-muted mb-0" style="font-size:13px">Only documents belonging to ${client.username} are shown here.</p>
                </div>
                <span class="badge text-bg-warning">${fn:length(clientDocuments)} Documents</span>
            </div>

            <div class="row g-3">
                <c:forEach var="doc" items="${clientDocuments}">
                    <div class="col-md-6 col-xl-4">
                        <div class="doc" style="position:relative">
                            <form method="post" action="${pageContext.request.contextPath}/admin/document/delete" style="position:absolute;top:8px;right:8px;margin:0;z-index:2" data-delete-message="Are you sure you want to delete this document?">
                                <input type="hidden" name="id" value="${doc.id}">
                                <input type="hidden" name="clientUsername" value="${client.username}">
                                <button type="submit" class="btn btn-sm btn-outline-danger" style="width:32px;height:32px;padding:0;border-radius:50%;display:flex;align-items:center;justify-content:center" aria-label="Delete document" title="Delete document">
                                    <i class="bi bi-x-lg"></i>
                                </button>
                            </form>
                            <div class="d-flex gap-2 align-items-start" style="padding-right:38px">
                                <div style="width:42px;height:42px;border-radius:12px;background:#FEF3C7;color:#D97706;display:flex;align-items:center;justify-content:center;flex:0 0 42px">
                                    <i class="bi bi-file-earmark-text"></i>
                                </div>
                                <div class="doc-title">${empty doc.title ? doc.fileName : doc.title}</div>
                            </div>
                            <div class="meta">
                                ${empty doc.documentType ? 'Document' : doc.documentType}<br>
                                ${doc.fileName}<br>
                                ${empty doc.caseNumber ? 'All Cases' : doc.caseNumber}
                            </div>
                            <div class="actions">
                                <a class="btn btn-sm btn-outline-dark" href="${pageContext.request.contextPath}/document/view/${doc.id}"><i class="bi bi-eye"></i> View</a>
                                <a class="btn btn-sm btn-warning" href="${pageContext.request.contextPath}/document/download/${doc.id}"><i class="bi bi-download"></i> Download</a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
                <c:if test="${empty clientDocuments}">
                    <div class="col-12"><div class="empty"><i class="bi bi-folder2-open fs-2 d-block mb-2"></i>No documents uploaded for this client yet.</div></div>
                </c:if>
            </div>
        </section>
    </div>

    <footer>
        <div class="foot">
            <div><h5><i class="bi bi-bank me-2"></i>CourtSync</h5><div style="font-size:13px;color:#94A3B8">Legal case management solution</div></div>
            <div><h5>Quick Links</h5>
                <a href="${pageContext.request.contextPath}/admindashr">Dashboard</a>
                <a href="${pageContext.request.contextPath}/admincasesr">Cases</a>
                <a href="${pageContext.request.contextPath}/adminreportr">Reports</a>
                <a href="${pageContext.request.contextPath}/admincalendarr">Calendar</a>
                <a href="${pageContext.request.contextPath}/adminclientr">Clients</a>
            </div>
            <div><h5>Support</h5>
                <a href="${pageContext.request.contextPath}/admin-help">Help Center</a>
                <a href="${pageContext.request.contextPath}/admin-privacy">Privacy Policy</a>
            </div>
            <div><h5>Contact</h5>
                <a href="${pageContext.request.contextPath}/support-email"><i class="bi bi-envelope me-1"></i>${empty footerLawyer.email ? 'Not available' : footerLawyer.email}</a>
                <div style="font-size:13px;color:#94A3B8"><a href="tel:${footerLawyer.phone}" style="color:inherit;text-decoration:none;"><i class="bi bi-telephone-fill me-1"></i>${empty footerLawyer.phone ? 'Not available' : footerLawyer.phone}</a></div>
            </div>
        </div>
    </footer>
</main>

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
