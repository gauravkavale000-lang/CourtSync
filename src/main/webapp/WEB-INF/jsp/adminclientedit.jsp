<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Edit Client | CourtSync Pro</title>

    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Space+Grotesk:wght@600;700&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-icons/1.11.3/font/bootstrap-icons.min.css">

    <style>
        :root {
            --primary: #0F172A;
            --accent: #F59E0B;
            --bg: #F8FAFC;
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
            z-index: 1000;
        }

        .brand-text {
            color: white;
            font-size: 20px;
            font-weight: 700;
            margin-bottom: 32px;
        }

        .brand-text span {
            color: var(--accent);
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
        }

        .nav-tab:hover {
            background: rgba(245, 158, 11, 0.15);
            color: var(--accent);
        }

        .nav-tab.active {
            background: var(--accent);
            color: var(--primary);
        }

        .main-content {
            margin-left: 260px;
            min-height: 100vh;
        }

        .topbar {
            background: white;
            padding: 16px 32px;
            border-bottom: 1px solid #E2E8F0;
        }

        .main-wrapper {
            padding: 40px 32px;
            max-width: 950px;
            margin: 0 auto;
        }

        .form-card {
            background: white;
            padding: 32px;
            border-radius: 16px;
            border: 1px solid #E2E8F0;
            box-shadow: 0 8px 20px rgba(15, 23, 42, 0.05);
        }

        .form-label {
            font-weight: 600;
            color: var(--primary);
            font-size: 14px;
            margin-bottom: 7px;
        }

        .form-control {
            border-radius: 10px;
            padding: 11px 14px;
            border: 1px solid #CBD5E1;
        }

        .form-control:focus {
            border-color: var(--accent);
            box-shadow: 0 0 0 3px rgba(245, 158, 11, 0.2);
        }

        .btn-save {
            background: var(--accent);
            color: var(--primary);
            border: none;
            padding: 12px 28px;
            border-radius: 12px;
            font-weight: 700;
            text-decoration: none;
        }

        .btn-save:hover {
            background: var(--primary);
            color: white;
        }

        .btn-cancel {
            background: white;
            color: #64748B;
            border: 1px solid #CBD5E1;
            padding: 12px 28px;
            border-radius: 12px;
            font-weight: 700;
            text-decoration: none;
        }

        .btn-cancel:hover {
            background: #F1F5F9;
            color: var(--primary);
        }

        @media(max-width: 768px) {

            .sidebar {
                width: 220px;
            }

            .main-content {
                margin-left: 220px;
            }

            .main-wrapper {
                padding: 24px 16px;
            }
        }

        @media(max-width: 576px) {

            .sidebar {
                display: none;
            }

            .main-content {
                margin-left: 0;
            }

            .topbar {
                padding: 16px;
            }

            .form-card {
                padding: 22px;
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

    <div class="brand-text">
        Court<span>Sync</span>
    </div>

    <nav>

        <a href="${pageContext.request.contextPath}/adminclientr"
           class="nav-tab active">

            <i class="bi bi-people-fill"></i>

            Clients

        </a>

    </nav>

</aside>


<div class="main-content">

    <div class="topbar">

        <h4 style="margin:0; color:var(--primary);">
            Edit Client
        </h4>

    </div>


    <div class="main-wrapper">

        <div class="form-card">

            <h3>
                Edit Client
            </h3>

            <p class="text-muted mb-4">
                Update client information
            </p>


            <form autocomplete="off" method="post" enctype="multipart/form-data"
                  action="${pageContext.request.contextPath}/adminclient/update">


                <input type="hidden"
                       name="id"
                       value="${client.id}">


                <div class="row">


                    <div class="col-md-6 mb-3">

                        <label class="form-label">
                            First Name
                        </label>

                        <input type="text"
                               name="firstName"
                               class="form-control"
                               value="${client.firstName}"
                               required="required">

                    </div>


                    <div class="col-md-6 mb-3">

                        <label class="form-label">
                            Last Name
                        </label>

                        <input type="text"
                               name="lastName"
                               class="form-control"
                               value="${client.lastName}"
                               required="required">

                    </div>


                    <div class="col-md-6 mb-3">

                        <label class="form-label">
                            Email
                        </label>

                        <input type="email"
                               name="email"
                               class="form-control"
                               value="${client.email}"
                               required="required">

                    </div>


                    <div class="col-md-6 mb-3">

                        <label class="form-label">
                            Date of Birth
                        </label>

                        <input type="date"
                               name="dateOfBirth"
                               class="form-control"
                               value="${client.dateOfBirth}">

                    </div>


                    <div class="col-md-6 mb-3">

                        <label class="form-label">
                            Phone
                        </label>

                        <input type="text"
                               name="phone"
                               class="form-control"
                               value="${client.phone}"
                               required="required">

                    </div>


                    <div class="col-12 mb-3">

                        <label class="form-label">
                            Address
                        </label>

                        <textarea name="address"
                                  class="form-control"
                                  rows="3"
                                  required="required">${client.address}</textarea>

                    </div>

                    <div class="col-12 mb-3">
                        <label class="form-label">Profile Photo</label>
                        <div style="display:flex;align-items:center;gap:16px;flex-wrap:wrap">
                            <img id="clientEditPhoto" src="${empty client.profileImageUrl ? 'https://i.pravatar.cc/100?img=32' : client.profileImageUrl}" alt="Client" style="width:78px;height:78px;border-radius:16px;object-fit:cover;border:2px solid #F59E0B">
                            <div style="flex:1;min-width:240px">
                                <input type="file" name="profileImage" id="clientEditPhotoFile" class="form-control" accept="image/*" onchange="previewClientEditPhoto(event)">
                                <input type="hidden" name="profileImageUrl" value="${client.profileImageUrl}" id="clientEditPhotoUrl">
                                <small class="text-muted">Upload a new photo only if you want to replace the current one.</small>
                            </div>
                        </div>
                    </div>


                </div>


                <div style="display:flex; gap:12px; margin-top:20px;">

                    <button type="submit"
                            class="btn-save">

                        <i class="bi bi-check-circle"></i>

                        Save Changes

                    </button>


                    <a href="${pageContext.request.contextPath}/adminclientr"
                       class="btn-cancel">

                        Cancel

                    </a>

                </div>


            </form>

        </div>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>function previewClientEditPhoto(e){const f=e.target.files&&e.target.files[0];if(!f)return;const r=new FileReader();r.onload=x=>{document.getElementById('clientEditPhoto').src=x.target.result;};r.readAsDataURL(f);}</script>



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
