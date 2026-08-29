<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add New Case | CourtSync Pro</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css" rel="stylesheet">
    <link
            href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Space+Grotesk:wght@600;700&display=swap"
            rel="stylesheet">
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-icons/1.11.3/font/bootstrap-icons.min.css">
    <style>
        :root {
            --primary: #0F172A;
            --accent: #F59E0B;
            --bg: #F8FAFC
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: var(--bg);
            color: #334155;
            display: flex;
            min-height: 100vh;
        }

        h1,
        h2,
        h3,
        h4,
        h5 {
            font-family: 'Space Grotesk', sans-serif;
            font-weight: 700;
        }

        .sidebar {
            width: 260px;
            background: var(--primary);
            position: fixed;
            left: 0;
            top: 0;
            height: 100vh;
            padding: 24px 16px;
            transition: .3s;
            z-index: 1000;
            display: flex;
            flex-direction: column;
        }

        .sidebar-header {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 32px;
            padding: 0 8px;
        }

        .logo-box {
            width: 42px;
            height: 42px;
            background: linear-gradient(135deg, var(--accent), #FCD34D);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            color: var(--primary);
        }

        .brand-text {
            color: white;
            font-size: 20px;
            font-weight: 700;
        }

        .brand-text span {
            color: var(--accent);
        }

        .sidebar-nav {
            display: flex;
            flex-direction: column;
            gap: 6px;
            flex: 1;
        }

        .nav-tab {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 16px;
            color: #CBD5E1;
            text-decoration: none;
            border-radius: 12px;
            font-size: 14px;
            font-weight: 500;
            transition: all.25s;
        }

        .nav-tab:hover {
            background: rgba(245, 158, 11, 0.15);
            color: var(--accent);
        }

        .nav-tab.active {
            background: var(--accent);
            color: var(--primary);
        }

        /* NAYA: Sidebar Footer */
        .sidebar-footer {
            border-top: 1px solid #1E293B;
            padding-top: 16px;
            margin-top: auto;
        }

        .user-profile {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 10px;
            border-radius: 12px;
            margin-bottom: 12px;
        }

        .user-avatar {
            width: 42px;
            height: 42px;
            border-radius: 12px;
            overflow: hidden;
            border: 2px solid var(--accent);
        }

        .user-avatar img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .user-info h6 {
            font-size: 14px;
            margin: 0;
            color: white;
        }

        .btn-logout {
            width: 100%;
            padding: 10px;
            background: rgba(239, 68, 68, 0.15);
            color: #EF4444;
            border: 1px solid rgba(239, 68, 68, 0.3);
            border-radius: 10px;
            font-weight: 600;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: .3s;
        }

        .btn-logout:hover {
            background: #EF4444;
            color: white;
        }

        .main-content {
            margin-left: 260px;
            width: calc(100% - 260px);
            padding: 32px;
        }

        .form-card {
            background: white;
            border-radius: 16px;
            border: 1px solid #E2E8F0;
            padding: 32px;
            max-width: 800px;
            margin: 0 auto;
        }

        .form-label {
            font-weight: 600;
            font-size: 13px;
            color: var(--primary);
            margin-bottom: 8px;
        }

        .form-control,
        .form-select {
            border: 2px solid #E2E8F0;
            border-radius: 10px;
            padding: 12px;
            font-size: 14px;
        }

        .form-control:focus,
        .form-select:focus {
            border-color: var(--accent);
            box-shadow: 0 0 0 4px rgba(245, 158, 11, 0.1);
        }

        .btn-save {
            background: var(--primary);
            color: white;
            border: none;
            padding: 14px 28px;
            border-radius: 12px;
            font-weight: 600;
            transition: .3s;
        }

        .btn-save:hover {
            background: var(--accent);
            color: var(--primary);
            transform: translateY(-2px);
        }

        #evidencePreview {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 10px;
        }

        .preview-item {
            width: 80px;
            height: 80px;
            border-radius: 8px;
            object-fit: cover;
            border: 2px solid var(--accent);
        }

        @media(max-width:992px) {
            .sidebar {
                transform: translateX(-100%);
            }

            .main-content {
                margin-left: 0;
                width: 100%;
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
<aside class="sidebar">
    <div class="sidebar-header">
        <div class="logo-box"><i class="bi bi-bank"></i></div>
        <div class="brand-text">Court<span>Sync</span></div>
    </div>
    <nav class="sidebar-nav">
        <a href="admindashr" class="nav-tab"><i class="bi bi-grid-1x2-fill"></i><span>Dashboard</span></a>
        <a href="admincasesr" class="nav-tab active"><i class="bi bi-briefcase-fill"></i><span>Cases</span></a>
        <a href="admincalendarr" class="nav-tab"><i class="bi bi-calendar-week-fill"></i><span>Calendar</span></a>
        <a href="adminclientr" class="nav-tab"><i class="bi bi-people-fill"></i><span>Clients</span></a>
        <a href="adminreportr" class="nav-tab"><i class="bi bi-bar-chart-fill"></i><span>Reports</span></a>
        <a href="Adminprofile" class="nav-tab"><i class="bi bi-person-gear"></i><span>Profile Settings</span></a>
    </nav>

    <!-- NAYA: ADMIN PROFILE FOOTER -->
    <div class="sidebar-footer">
        <div class="user-profile">
            <div class="user-avatar"><img id="sideAdminImg" src="${empty lawyer.profileImageUrl ? 'https://i.pravatar.cc/100?img=12' : lawyer.profileImageUrl}"
                                          alt="Admin"></div>
            <div class="user-info">
                <h6 id="sideAdminName">Adv. ${lawyer.firstName} ${lawyer.lastName}</h6>
            </div>
        </div>
        <a class="btn-logout cs-logout" href="${pageContext.request.contextPath}/logout"><i class="bi bi-box-arrow-right"></i> Logout</a>
    </div>
</aside>

<div class="main-content">
    <div class="form-card">
        <h3 class="mb-4"><i class="bi bi-plus-circle text-warning me-2"></i>Add New Case</h3>
        <form id="addCaseForm" method="post" action="${pageContext.request.contextPath}/admincase/save" enctype="multipart/form-data" autocomplete="off">
            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="form-label">Case ID</label>
                    <input type="text" class="form-control" name="caseNumber" id="caseId" placeholder="CR-2026-0420" required="required">
                </div>
                <div class="col-md-6 mb-3">
                    <label class="form-label">Select Client</label>
                    <select class="form-select" id="clientName" name="clientUsername" required="required">
                        <option value="">Choose Client</option>
                        <c:choose>
                            <c:when test="${not empty clients}">
                                <c:forEach var="client" items="${clients}">
                                    <c:set var="fullName" value="${client.firstName} ${client.lastName}"/>
                                    <option value="${client.username}">
                                        <c:out value="${fullName}"/> (<c:out value="${client.username}"/>)
                                    </option>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <option value="" disabled="disabled">No clients available — add a client first</option>
                            </c:otherwise>
                        </c:choose>
                    </select>
                </div>
                <div class="col-12 mb-3">
                    <label class="form-label">Case Title</label>
                    <input type="text" class="form-control" name="title" id="caseTitle" placeholder="State vs John Doe" required="required">
                </div>
                <div class="col-md-6 mb-3">
                    <label class="form-label">Case Type</label>
                    <select class="form-select" id="caseType" name="type" onchange="toggleCustomCaseType()">
                        <option value="">Select Case Type</option>
                        <option>Criminal</option>
                        <option>Civil</option>
                        <option>Property</option>
                        <option>Corporate</option>
                        <option value="Other">Other / Custom</option>
                    </select>
                    <input type="text" class="form-control mt-2" id="customCaseType" name="customType"
                           placeholder="Type case type" autocomplete="off" style="display:none;">
                </div>
                <div class="col-md-6 mb-3">
                    <label class="form-label">Status</label>
                    <select class="form-select" id="caseStatus" name="status">
                        <option value="">Select Status</option>
                        <option>Active</option>
                        <option>Pending</option>
                        <option>Closed</option>
                    </select>
                </div>
                <div class="col-md-6 mb-3">
                    <label class="form-label">Court Name</label>
                    <input type="text" class="form-control" name="court" id="courtName" placeholder="District Court, Nashik">
                </div>
                <div class="col-md-6 mb-3">
                    <label class="form-label">Next Hearing Date</label>
                    <input type="date" class="form-control" name="hearingDate" id="hearingDate">
                </div>
                <div class="col-md-6 mb-3">
                    <label class="form-label">Next Hearing Time</label>
                    <input type="time" class="form-control" name="hearingTime" id="hearingTime">
                </div>

                <!-- EVIDENCE / DOCUMENT UPLOAD -->
                <div class="col-12 mb-3">
                    <label class="form-label">Upload Evidence / Documents</label>
                    <div class="row g-2">
                        <div class="col-md-6">
                            <input type="text" class="form-control" id="caseDocumentTypeSearch"
                                   placeholder="Search document type..." autocomplete="off"
                                   oninput="filterDocumentTypes('caseDocumentTypeSearch','caseDocumentType')">
                        </div>
                        <div class="col-md-6">
                            <select class="form-select" id="caseDocumentType" name="documentType">
                                <option value="">Select Document Type</option>
                                <option value="Document">Document</option>
                                <option value="Aadhaar Card">Aadhaar Card</option>
                                <option value="PAN Card">PAN Card</option>
                                <option value="Passport">Passport</option>
                                <option value="Driving Licence">Driving Licence</option>
                                <option value="Voter ID">Voter ID</option>
                                <option value="Government ID">Government ID</option>
                                <option value="Identity Proof">Identity Proof</option>
                                <option value="Address Proof">Address Proof</option>
                                <option value="Birth Certificate">Birth Certificate</option>
                                <option value="Marriage Certificate">Marriage Certificate</option>
                                <option value="Photo">Photo</option>
                                <option value="Evidence">Evidence</option>
                                <option value="FIR">FIR</option>
                                <option value="Police Report">Police Report</option>
                                <option value="Charge Sheet">Charge Sheet</option>
                                <option value="Complaint">Complaint</option>
                                <option value="Petition">Petition</option>
                                <option value="Written Statement">Written Statement</option>
                                <option value="Affidavit">Affidavit</option>
                                <option value="Agreement">Agreement</option>
                                <option value="Contract">Contract</option>
                                <option value="Legal Notice">Legal Notice</option>
                                <option value="Court Notice">Court Notice</option>
                                <option value="Summons">Summons</option>
                                <option value="Warrant">Warrant</option>
                                <option value="Bail Application">Bail Application</option>
                                <option value="Bail Order">Bail Order</option>
                                <option value="Court Order">Court Order</option>
                                <option value="Judgment">Judgment</option>
                                <option value="Decree">Decree</option>
                                <option value="Witness Statement">Witness Statement</option>
                                <option value="Medical Report">Medical Report</option>
                                <option value="Forensic Report">Forensic Report</option>
                                <option value="Property Documents">Property Documents</option>
                                <option value="Sale Deed">Sale Deed</option>
                                <option value="Rent Agreement">Rent Agreement</option>
                                <option value="Property Tax Receipt">Property Tax Receipt</option>
                                <option value="Bank Statement">Bank Statement</option>
                                <option value="Income Proof">Income Proof</option>
                                <option value="Salary Slip">Salary Slip</option>
                                <option value="Insurance Document">Insurance Document</option>
                                <option value="Case Correspondence">Case Correspondence</option>
                                <option value="Power of Attorney">Power of Attorney</option>
                                <option value="Authorization Letter">Authorization Letter</option>
                                <option value="Other">Other</option>
                            </select>
                        </div>
                    </div>
                    <small class="text-muted d-block mt-2">Search/type to find a document type, then select it. Multiple files can use the selected="selected" type.</small>
                    <input type="file" class="form-control mt-2" id="caseEvidence" name="evidence" multiple="multiple" accept="image/*,.pdf"
                           onchange="previewEvidence(event)">
                    <small class="text-muted">Image ya PDF upload kar sakte ho. Multiple files allowed</small>
                    <div id="evidencePreview"></div>
                </div>
                <div class="col-12 mb-4">
                    <label class="form-label">Case Description</label>
                    <textarea class="form-control" id="caseDesc" name="description" rows="3"></textarea>
                </div>
            </div>
            <div class="d-flex gap-2">
                <button type="submit" class="btn-save"><i class="bi bi-check-circle"></i> Save Case</button>
                <a href="admincasesr" class="btn btn-outline-secondary">Cancel</a>
            </div>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
function filterDocumentTypes(searchId, selectId){
    const input=document.getElementById(searchId), select=document.getElementById(selectId);
    if(!input || !select) return;
    const q=(input.value||'').trim().toLowerCase();
    Array.from(select.options).forEach((opt,i)=>{
        if(i===0){ opt.hidden=false; return; }
        opt.hidden=!!q && !opt.text.toLowerCase().includes(q);
    });
    if(q){
        const firstVisible=Array.from(select.options).find((o,i)=>i>0 && !o.hidden);
        if(firstVisible && (!select.value || select.selectedOptions[0].hidden)) select.value=firstVisible.value;
    }
}
function previewEvidence(event){
    const box=document.getElementById('evidencePreview'); if(!box)return;
    box.innerHTML='';
    Array.from(event.target.files||[]).forEach(f=>{
        const p=document.createElement('div'); p.className='small text-muted mt-1'; p.textContent=f.name; box.appendChild(p);
    });
}
</script>
<script>
function toggleCustomCaseType(){
  var select=document.getElementById('caseType');
  var custom=document.getElementById('customCaseType');
  if(!select||!custom)return;
  var show=select.value==='Other';
  custom.style.display=show?'block':'none';
  custom.required=show;
  if(!show) custom.value='';
}
</script>
<script>(function(){function clear(){var f=document.getElementById("addCaseForm");if(f){f.reset();["caseType","caseStatus","caseDocumentType","clientName","customCaseType"].forEach(function(id){var e=document.getElementById(id);if(e)e.value="";});}}window.addEventListener("pageshow",clear);document.addEventListener("DOMContentLoaded",clear);})();</script>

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
<script>window.__blankAddCaseForm=true;window.addEventListener("pageshow",function(){var f=document.getElementById("addCaseForm");if(f){f.reset();}});</script>

<script>/* window.__blankFormFix_addnewcases.jsp */
window.addEventListener("pageshow",function(){['addCaseForm'].forEach(function(id){var f=document.getElementById(id);if(f)f.reset();});});
</script>
