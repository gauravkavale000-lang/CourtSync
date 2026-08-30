<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CourtSync Pro</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link
            href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Space+Grotesk:wght@600;700&display=swap"
            rel="stylesheet">
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-icons/1.11.3/font/bootstrap-icons.min.css">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', sans-serif;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: #F8FAFC;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            background: #0B1120;
            color: white;
            overflow-x: hidden;
        }


        .navbar {
            background: #0F172A;
            padding: 15px 0;
            box-shadow: 0 4px 20px rgba(0, 0, 0, .4);



        }

        .navbar-brand {
            font-size: 1.6rem;
            font-weight: 700;
            color: #F97316;
        }


        .navbar .container-fluid {
            padding-left: 40px !important;
            padding-right: 40px !important; /* ekdam corner tak */
        }

        .navbar-nav {
            gap: 8px;
        }
        .navlink{
            color:white;
            margin-left: 15px;
            transition:0.03s;
        }
        .nav-link:hover {
            color: #F97316;
            /* transform: scale(1.05); */
            border-radius: 20px;
            box-shadow: 0 0 10px white;

        }

        .navbar-toggler {
            border: 2px solid #F97316;
        }

        .navbar-toggler:focus {
            box-shadow: 0 0 0 3px rgba(249, 115, 22, 0.3);
        }

        .navbar-toggler-icon {
            background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 30 30'%3e%3cpath stroke='rgba%28249, 115, 22, 1%29' stroke-linecap='round' stroke-miterlimit='10' stroke-width='2' d='M4 7h22M4 15h22M4 23h22'/%3e%3c/svg%3e");
        }

        .btn-orange {
            background: #F97316;
            color: white;
            padding: 10px 25px;
            text-decoration: none;
            border-radius: 8px;
            border: none;
            font-weight: 600;
            transition: .3s;
        }

        .btn-orange:hover {
            background: #EA580C;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 0 20px rgba(249, 115, 22, 0.4);
        }

/* Mobile home navigation: hamburger opens the options as a right-side panel. */
@media (max-width: 991.98px) {
    .navbar .container-fluid { padding-left: 16px !important; padding-right: 16px !important; }
    .navbar-toggler { position: relative; z-index: 1401; }
    .navbar-collapse {
        position: fixed !important;
        top: 0 !important;
        right: 0 !important;
        width: min(300px, 82vw) !important;
        height: 100vh !important;
        padding: 88px 22px 28px !important;
        background: #0F172A !important;
        box-shadow: -10px 0 30px rgba(0,0,0,.35) !important;
        transform: translateX(105%) !important;
        transition: transform .28s ease !important;
        display: block !important;
        overflow-y: auto !important;
        z-index: 1400 !important;
    }
    .navbar-collapse.show {
        transform: translateX(0) !important;
    }
    .navbar-collapse.collapsing {
        height: 100vh !important;
        transition: transform .28s ease !important;
    }
    .navbar-nav {
        width: 100%;
        gap: 6px;
        align-items: stretch !important;
    }
    .navbar-nav .nav-item { width: 100%; }
    .navbar-nav .nav-link {
        display: block;
        padding: 14px 12px !important;
        border-radius: 10px;
        margin-left: 0 !important;
    }
    .navbar-nav .nav-link:hover {
        box-shadow: none;
        background: rgba(249,115,22,.12);
    }
    .navbar-nav .nav-item.ms-3 { margin-left: 0 !important; margin-top: 10px; }
    .navbar-nav .btn-orange { width: 100%; text-align: center; }
}


        .hero {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            background: linear-gradient(rgba(0, 0, 0, .75), rgba(0, 0, 0, .75)),
            url('https://images.unsplash.com/photo-1589829545856-d10d557cf95f?auto=format&fit=crop&w=1600&q=80');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            padding: 80px 20px;
        }

        .hero h1 {
            font-size: 4rem;
            font-weight: 800;
            margin-bottom: 20px;
            line-height: 1.2;
        }

        .hero span {
            color: #F97316;
        }

        .hero p {
            font-size: 1.2rem;
            max-width: 700px;
            margin: auto;
            margin-bottom: 30px;
            color: #CBD5E1;
        }

        section {
            padding: 80px 0;
        }

        .section-title {
            text-align: center;
            margin-bottom: 50px;
            color: #F97316;
            font-weight: 700;
            font-size: 2.5rem;
        }
        .features {
            background: #111827;
        }

        .feature-card {
            background: #1E293B;
            border: 1px solid rgba(249, 115, 22, .3);
            padding: 30px;
            border-radius: 15px;
            text-align: center;
            height: 100%;
            transition: .4s;
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 10px 40px rgba(246, 104, 3, 0.3);
            border-color: #F97316;
        }

        .feature-card i {
            font-size: 40px;
            color: #F97316;
            margin-bottom: 15px;
        }

        .feature-card h4 {
            color: #F97316;
            margin-bottom: 15px;

        }

        .feature-card p {
            color: #94A3B8;
        }

        .stats {
            background: #0F172A;
        }

        .stat-box {
            text-align: center;
            padding: 20px;
        }

        .stat-box h2 {
            font-size: 3rem;
            color: #F97316;
            font-weight: 700;
        }

        .stat-box p {
            color: #CBD5E1;
            font-size: 1.1rem;
        }

        .cta {
            background: linear-gradient(135deg, #0F172A, #1E293B);
            text-align: center;
            padding: 100px 20px;
        }

        .cta h2 {

            margin-bottom: 20px;
        }


        footer {
            background: rgb(0, 0, 0);
            padding: 40px 20px 20px;

        }

        .footer-content {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 30px;
            margin-bottom: 30px;
        }

        .footer h5 {
            color: #F97316;
            margin-bottom: 15px;
            font-weight: 600;
        }

        .footer a {
            color: #94A3B8;
            text-decoration: none;
            display: block;
            margin-bottom: 10px;
            transition: .3s;
        }

        .footer a:hover {
            color: #F97316;
            padding-left: 5px;
        }

        .footer-bottom {
            text-align: center;
            padding-top: 20px;
            border-top: 1px solid #1E293B;
            color: #64748B;
        }
        .sa{
            text-decoration: none;
            color: #94A3B8;
        }
        .logo-box {
            width: 42px;
            height: 42px;
            background: linear-gradient(135deg, #F59E0B, #FCD34D);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            color: #0F172A;
            box-shadow: 0 4px 12px rgba(245, 158, 11, 0.3);
            margin-right: 10px;
        }
        .brand-text {
            color: white;
            font-size: 25px;
            font-weight: bolder;
        }

        .brand-text span {
            color: #F59E0B;
        }
        .container{
            justify-content: space-between;
        }
        @media(max-width: 992px) {
            .hero h1 {
                font-size: 2.8rem;
            }

            .hero p {
                font-size: 1rem;
            }

            .section-title {
                font-size: 2rem;
            }

            .footer-content {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media(max-width: 576px) {
            .navbar-brand {
                font-size: 1.3rem;
            }

            .hero {
                min-height: 80vh;
                padding: 60px 15px;
                background-attachment: scroll;
            }

            .hero h1 {
                font-size: 2rem;
            }

            .hero p {
                font-size: 0.95rem;
            }

            section {
                padding: 50px 0;
            }

            .stat-box h2 {
                font-size: 2.2rem;
            }

            .feature-card {
                padding: 20px;
            }

            .footer-content {
                grid-template-columns: 1fr;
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

<nav class="navbar navbar-expand-lg navbar-dark sticky-top">
    <div class="container-fluid px-4">

        <div class="d-flex align-items-center">
            <div class="logo-box"><i class="bi bi-bank"></i></div>
            <div class="brand-text">Court<span>Sync</span></div>
        </div>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto align-items-center">
                <li class="nav-item">
                    <a class="nav-link" href="#home">Home</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="#features">Features</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="#contact">Contact</a>
                </li>
                <li class="nav-item ms-3">
                    <a href="loginr" class="btn btn-orange">
                        Login <i class="bi bi-arrow-right"></i>
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>
<section class="hero" id="home">
    <div class="container">
        <h1>
            Modern <span>Court Management</span><br>
            System
        </h1>
        <p>
            Efficient Case Tracking, Hearing Scheduling,
            Judge Management and Digital Court Operations
            all in one platform.
        </p>
        <a href="loginr" class="btn btn-orange btn-lg">Get Started</a>
    </div>
</section>


<section class="features" id="features">
    <div class="container">
        <h2 class="section-title">Key Features</h2>
        <div class="row g-4">
            <div class="col-md-6 col-lg-4">
                <div class="feature-card">
                    <i class="bi bi-briefcase"></i>
                    <h4>Case Management</h4>
                    <p>Track all court cases efficiently with real-time status updates.</p>
                </div>
            </div>
            <div class="col-md-6 col-lg-4">
                <div class="feature-card">
                    <i class="bi bi-person-badge"></i>
                    <h4>Judge Records</h4>
                    <p>Manage judges and assignments with complete history.</p>
                </div>
            </div>
            <div class="col-md-6 col-lg-4">
                <div class="feature-card">
                    <i class="bi bi-calendar-check"></i>
                    <h4>Hearing Schedule</h4>
                    <p>Organize upcoming hearings with automated reminders.</p>
                </div>
            </div>
            <div class="col-md-6 col-lg-4">
                <div class="feature-card">
                    <i class="bi bi-people"></i>
                    <h4>Lawyer Management</h4>
                    <p>Maintain lawyer records and case associations easily.</p>
                </div>
            </div>
            <div class="col-md-6 col-lg-4">
                <div class="feature-card">
                    <i class="bi bi-folder2-open"></i>
                    <h4>Document Management</h4>
                    <p>Upload, store and manage case documents securely.</p>
                </div>
            </div>
            <div class="col-md-6 col-lg-4">
                <div class="feature-card">
                    <i class="bi bi-bell"></i>
                    <h4>Notifications</h4>
                    <p>Get real-time alerts for hearings and case updates.</p>
                </div>
            </div>
        </div>
    </div>
</section>


<section class="stats" id="stats">
    <div class="container">
        <div class="row">
            <div class="col-12 col-md-3">
                <div class="stat-box">
                    <h2>${caseCount}+</h2>
                    <p>Cases</p>
                </div>
            </div>
            <div class="col-12 col-md-3">
                <div class="stat-box">
                    <h2>50+</h2>
                    <p>Judges</p>
                </div>
            </div>
            <div class="col-12 col-md-3">
                <div class="stat-box">
                    <h2>1</h2>
                    <p>Lawyer</p>
                </div>
            </div>
            <div class="col-12 col-md-3">
                <div class="stat-box">
                    <h2>${clientCount}+</h2>
                    <p>Clients</p>
                </div>
            </div>
        </div>
    </div>
</section>


<section class="cta" id="contact">
    <div class="container">
        <h2>Ready to Digitize Your Court?</h2>
        <p class="mb-4" style="color:#CBD5E1; max-width:600px; margin:0 auto 30px;">Join 1000+ legal professionals
            already using CourtSync Pro</p>
        <a href="loginr" class="btn btn-orange btn-lg">Start Free Trial</a>
    </div>
</section>


<footer>
    <div class="container">
        <div class="footer-content">
            <div>
                <h5><i class="bi bi-bank"></i> CourtSync</h5>
                <p style="color:#94A3B8; font-size:14px;">Legal case management solution</p>
            </div>
            <div>
                <h5>Quick Links</h5>
                <a class="sa" href="#home" class="sa">Home</a><br>
                <a href="#features" class="sa">Features</a><br>
                <a href="#stats" class="sa">Stats</a><br>
                <a href="loginr" class="sa">Login</a><br>
            </div>
            <div>
                <h5>Resources</h5>
                <a href="${pageContext.request.contextPath}/help-center" class="sa">Help Center</a><br>
                <a href="${pageContext.request.contextPath}/documentation" class="sa">Documentation</a><br>
                <a href="${pageContext.request.contextPath}/privacy-policy" class="sa">Privacy Policy</a><br>
                <a href="${pageContext.request.contextPath}/terms-of-service" class="sa">Terms of Service</a><br>
            </div>
            <div>
                <h5>Contact</h5>
                <div class="sa lawyer-footer-name" style="font-weight:700; margin-bottom:8px;">
                    <i class="bi bi-person-badge"></i>
                    ${empty footerLawyer ? 'Lawyer' : 'Adv. '.concat(footerLawyer.firstName).concat(empty footerLawyer.lastName ? '' : ' '.concat(footerLawyer.lastName))}
                </div>
                <a href="tel:${footerLawyer.phone}" class="sa"><i class="bi bi-telephone-fill me-1"></i> ${empty footerLawyer.phone ? 'Not available' : footerLawyer.phone}</a><br>
                <a href="#contact" class="sa"><i class="bi bi-geo-alt"></i> ${empty footerLawyer.officeAddress ? 'Pune, Maharashtra' : footerLawyer.officeAddress}</a><br>
            </div>
        </div>
        <div class="footer-bottom">
            <p class="mb-0">© 2026 CourtSync | All Rights Reserved</p>
        </div>
    </div>
</footer>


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