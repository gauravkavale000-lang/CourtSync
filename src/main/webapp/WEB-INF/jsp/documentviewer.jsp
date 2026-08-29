<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>View Document | CourtSync</title>

    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-icons/1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        html,
        body {
            width: 100%;
            height: 100%;
            margin: 0;
            overflow: hidden;
        }

        body {
            background: #f8fafc;
            font-family: Inter, Arial, sans-serif;
            color: #0f172a;
        }

        .viewer-top {
            height: 74px;
            background: #0f172a;
            color: #fff;
            padding: 12px 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 15px;
            box-shadow: 0 4px 20px rgba(15, 23, 42, .18);
        }

        .viewer-title {
            font-size: 17px;
            font-weight: 700;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            max-width: 55%;
        }

        .viewer-actions {
            display: flex;
            gap: 10px;
            align-items: center;
        }

        .viewer-btn {
            border: 0;
            border-radius: 10px;
            padding: 10px 15px;
            font-weight: 600;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            cursor: pointer;
            transition: .2s ease;
        }

        .viewer-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 18px rgba(0, 0, 0, .18);
        }

        .back-btn {
            background: #f59e0b;
            color: #0f172a;
        }

        .download-btn {
            background: #fff;
            color: #0f172a;
        }

        .viewer-wrap {
            height: calc(100vh - 74px);
            padding: 18px;
            overflow: hidden;
        }

        .viewer-card {
            width: 100%;
            height: 100%;
            background: #fff;
            border-radius: 18px;
            box-shadow: 0 12px 40px rgba(15, 23, 42, .10);
            overflow: hidden;
            display: flex;
            align-items: center;
            justify-content: center;
            animation: viewerIn .35s ease;
        }

        .preview-image {
            display: block;
            max-width: 96%;
            max-height: 94%;
            width: auto;
            height: auto;
            object-fit: contain;
            border-radius: 8px;
        }

        .preview-frame {
            width: 100%;
            height: 100%;
            border: 0;
        }

        .unsupported {
            text-align: center;
            padding: 40px;
        }

        .unsupported i {
            font-size: 65px;
            color: #f59e0b;
        }

        @keyframes viewerIn {
            from {
                opacity: 0;
                transform: translateY(10px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @media (max-width: 768px) {

            html,
            body {
                overflow: hidden;
            }

            .viewer-top {
                height: 110px;
                padding: 10px;
                flex-direction: column;
                align-items: stretch;
                justify-content: center;
            }

            .viewer-title {
                max-width: 100%;
                width: 100%;
                text-align: center;
            }

            .viewer-actions {
                justify-content: center;
                gap: 6px;
            }

            .viewer-btn {
                padding: 8px 10px;
                font-size: 12px;
            }

            .viewer-wrap {
                height: calc(100vh - 110px);
                padding: 10px;
            }

            .viewer-card {
                border-radius: 12px;
            }

            .preview-image {
                max-width: 96%;
                max-height: 94%;
            }
        }
    </style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/courtsync-responsive.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/courtsync-confirm.css">
    <script src="${pageContext.request.contextPath}/js/courtsync-24h.js"></script>
</head>

<body>

<header class="viewer-top">

    <div class="viewer-title">
        <i class="bi bi-file-earmark-text me-2"></i>
        ${document.title}
    </div>

    <div class="viewer-actions">

        <button
                type="button"
                class="viewer-btn back-btn"
                onclick="goBackDocuments()">
            <i class="bi bi-arrow-left"></i>
            Back
        </button>

        <a
                class="viewer-btn download-btn"
                href="${pageContext.request.contextPath}${backUrl}">
            <i class="bi bi-folder2-open"></i>
            Documents
        </a>

        <a
                class="viewer-btn download-btn"
                href="${pageContext.request.contextPath}/document/download/${document.id}">
            <i class="bi bi-download"></i>
            Download
        </a>

    </div>

</header>

<main class="viewer-wrap">

    <div class="viewer-card">

        <c:choose>

            <c:when test="${document.contentType != null && document.contentType.startsWith('image/')}">

                <img
                        class="preview-image"
                        src="${pageContext.request.contextPath}/document/raw/${document.id}"
                        alt="${document.title}">

            </c:when>

            <c:when test="${document.contentType == 'application/pdf'}">

                <iframe
                        class="preview-frame"
                        src="${pageContext.request.contextPath}/document/raw/${document.id}"
                        title="${document.title}">
                </iframe>

            </c:when>

            <c:otherwise>

                <div class="unsupported">

                    <i class="bi bi-file-earmark-richtext"></i>

                    <h2 class="mt-3">
                        Document Ready
                    </h2>

                    <p class="text-muted">
                        This file type cannot be previewed directly in the browser.
                    </p>

                    <a
                            class="viewer-btn back-btn"
                            href="${pageContext.request.contextPath}/document/download/${document.id}">
                        <i class="bi bi-download"></i>
                        Download Document
                    </a>

                </div>

            </c:otherwise>

        </c:choose>

    </div>

</main>

<script>
    function goBackDocuments() {
        if (document.referrer) {
            history.back();
        } else {
            window.location.href =
                "${pageContext.request.contextPath}${backUrl}";
        }
    }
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