<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1.0"><title>Edit Case | CourtSync Pro"><link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css" rel="stylesheet"><link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Space+Grotesk:wght@600;700&display=swap" rel="stylesheet"><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-icons/1.11.3/font/bootstrap-icons.min.css"><style>body{font-family:Inter,sans-serif;background:#F8FAFC;color:#334155;min-height:100vh}.page{max-width:980px;margin:35px auto;padding:0 18px}.box{background:#fff;border:1px solid #E2E8F0;border-radius:18px;padding:30px;box-shadow:0 12px 30px rgba(15,23,42,.08)}h2{font-family:'Space Grotesk',sans-serif;color:#0F172A}.form-label{font-weight:600;color:#334155}.form-control,.form-select{border:1px solid #CBD5E1;border-radius:10px;padding:11px}.btn-save{background:#0F172A;color:#fff;border:0;padding:12px 24px;border-radius:12px;font-weight:600}.btn-save:hover{background:#F59E0B;color:#0F172A}.top{display:flex;justify-content:space-between;align-items:center;margin-bottom:18px}.back{color:#0F172A;text-decoration:none;font-weight:600}.back:hover{color:#F59E0B}
        /* CourtSync smooth interaction polish */
        .main-content{animation:csPageIn .35s ease both;}
        .nav-tab,.btn-primary,.btn-secondary,.btn-logout,.btn-action,.btn-upload,.icon-btn,.client-card,.case-card,.stat-card,.report-card,.document-item,.lawyer-card,.profile-card,.calendar-card,.footer a{transition:transform .22s ease,box-shadow .22s ease,background-color .22s ease,opacity .22s ease;}
        .nav-tab:hover,.btn-primary:hover,.btn-action:hover,.btn-upload:hover,.icon-btn:hover,.client-card:hover,.case-card:hover,.stat-card:hover,.report-card:hover,.document-item:hover,.lawyer-card:hover,.profile-card:hover,.calendar-card:hover{transform:translateY(-3px);}
        .btn-primary:active,.btn-action:active,.btn-upload:active,.icon-btn:active,.nav-tab:active{transform:scale(.97);}
        @keyframes csPageIn{from{opacity:0;transform:translateY(8px)}to{opacity:1;transform:none}}
</style><style>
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
</head><body><div class="page"><div class="top"><h2 class="mb-0"><i class="bi bi-pencil-square me-2"></i>Edit Case</h2><a class="back" href="${pageContext.request.contextPath}/admincasesr"><i class="bi bi-arrow-left"></i> Back to Cases</a></div><div class="box"><form autocomplete="off" method="post" action="${pageContext.request.contextPath}/admincase/update"><input type="hidden" name="id" value="${caseItem.id}"><div class="row g-3"><div class="col-md-6"><label class="form-label">Case ID</label><input class="form-control" name="caseNumber" value="${caseItem.caseNumber}" required="required"></div><div class="col-md-6"><label class="form-label">Title</label><input class="form-control" name="title" value="${caseItem.title}" required="required"></div><div class="col-md-6"><label class="form-label">Client</label><select class="form-select" name="clientUsername" required="required"><c:forEach var="client" items="${clients}"><c:choose><c:when test="${client.username eq caseItem.clientUsername}"><option value="${client.username}" selected="selected">${client.firstName} ${client.lastName} (${client.username})</option></c:when><c:otherwise><option value="${client.username}">${client.firstName} ${client.lastName} (${client.username})</option></c:otherwise></c:choose></c:forEach></select></div><div class="col-md-6"><label class="form-label">Court</label><input class="form-control" name="court" value="${caseItem.court}"></div><div class="col-md-4"><label class="form-label">Next Hearing</label><input type="date" class="form-control" name="hearingDate" value="${caseItem.nextHearing}"></div><div class="col-md-4"><label class="form-label">Priority</label><select class="form-select" name="priority">
<option value="High" <c:if test="${caseItem.priority eq 'High'}">selected="selected"</c:if>>High</option>
<option value="Medium" <c:if test="${caseItem.priority eq 'Medium'}">selected="selected"</c:if>>Medium</option>
<option value="Low" <c:if test="${caseItem.priority eq 'Low'}">selected="selected"</c:if>>Low</option>
</select></div><div class="col-md-4"><label class="form-label">Status</label><select class="form-select" name="status">
<option value="Active" <c:if test="${caseItem.status eq 'Active'}">selected="selected"</c:if>>Active</option>
<option value="Pending" <c:if test="${caseItem.status eq 'Pending'}">selected="selected"</c:if>>Pending</option>
<option value="Closed" <c:if test="${caseItem.status eq 'Closed'}">selected="selected"</c:if>>Closed</option>
</select></div><div class="col-md-6"><label class="form-label">Type</label><select class="form-select" name="type">
<option value="Criminal" <c:if test="${caseItem.type eq 'Criminal'}">selected="selected"</c:if>>Criminal</option>
<option value="Civil" <c:if test="${caseItem.type eq 'Civil'}">selected="selected"</c:if>>Civil</option>
<option value="Corporate" <c:if test="${caseItem.type eq 'Corporate'}">selected="selected"</c:if>>Corporate</option>
</select></div><div class="col-12"><label class="form-label">Description</label><textarea class="form-control" name="description" rows="5">${caseItem.description}</textarea></div></div><div class="mt-4 d-flex gap-2"><button type="submit" class="btn-save"><i class="bi bi-check2-circle me-1"></i>Save Changes</button><a class="btn btn-outline-secondary" href="${pageContext.request.contextPath}/admincasesr">Cancel</a></div></form></div></div>
<script>document.addEventListener('DOMContentLoaded',function(){const c='${caseItem.priority}',s='${caseItem.status}',t='${caseItem.type}',u='${caseItem.clientUsername}';['editPriority','editStatus','editType','editClient'].forEach(()=>{});const p=document.querySelector('[name="priority"]');const st=document.querySelector('[name="status"]');const ty=document.querySelector('[name="type"]');const cl=document.querySelector('[name="clientUsername"]');if(p)p.value=c;if(st)st.value=s;if(ty)ty.value=t;if(cl)cl.value=u;});</script>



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