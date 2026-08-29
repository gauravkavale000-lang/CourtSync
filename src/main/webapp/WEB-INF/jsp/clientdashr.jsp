<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Client Dashboard | CourtSync</title>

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
            background: #F8FAFC;
            color: #334155;
            display: flex;
            min-height: 100vh;
        }

        h1,h2,h3,h4,h5 {
            font-family: 'Space Grotesk', sans-serif;
            font-weight: 700;
        }

        .sidebar {
            width: 260px;
            background: #0F172A;
            position: fixed;
            left: 0;
            top: 0;
            height: 100vh;
            padding: 24px 16px;
            transition: .3s;
            z-index: 1000;
            box-shadow: 4px 0 20px rgba(0, 0, 0, .1);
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
            background: linear-gradient(135deg, #F59E0B, #FCD34D);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            color: #0F172A;
            box-shadow: 0 4px 12px rgba(245, 158, 11, .3);
        }

        .brand-text {
            color: white;
            font-size: 20px;
            font-weight: 700;
        }

        .brand-text span {
            color: #F59E0B;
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
            transition: all .25s;
        }

        .nav-tab i {
            font-size: 18px;
        }

        .nav-tab:hover {
            background: rgba(245, 158, 11, .15);
            color: #F59E0B;
        }

        .nav-tab.active {
            background: #F59E0B !important;
            color: #0F172A !important;
            box-shadow: 0 4px 12px rgba(245, 158, 11, .4);
        }

        .sidebar-footer {
            border-top: 1px solid #1E293B;
            padding-top: 16px;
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
            border: 2px solid #F59E0B;
            flex-shrink: 0;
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

        .user-info p {
            font-size: 12px;
            margin: 0;
            color: #94A3B8;
        }

        .btn-logout {
            width: 100%;
            padding: 10px;
            background: rgba(239, 68, 68, .15);
            color: #EF4444;
            border: 1px solid rgba(239, 68, 68, .3);
            border-radius: 10px;
            font-weight: 600;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: .3s;
            cursor: pointer;
        }

        .btn-logout:hover {
            background: #EF4444;
            color: white;
        }

        .main-content {
            margin-left: 260px;
            width: calc(100% - 260px);
        }

        .topbar {
            background: white;
            padding: 16px 32px;
            border-bottom: 1px solid #E2E8F0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .icon-btn {
            width: 46px;
            height: 46px;
            min-width: 46px;
            border-radius: 13px;
            background: #F8FAFC;
            border: 1px solid #CBD5E1;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            cursor: pointer;
            color: #0F172A;
            position: relative;
            z-index: 5;
            outline: none;
            -webkit-tap-highlight-color: transparent;
        }

        .icon-btn:hover {
            background: #FFF7ED;
            border-color: #F59E0B;
            color: #D97706;
            box-shadow: 0 8px 20px rgba(245,158,11,.18);
        }

        .icon-btn:focus-visible {
            box-shadow: 0 0 0 3px rgba(245,158,11,.25);
        }

        .main-wrapper {
            padding: 32px;
            max-width: 1200px;
            margin: auto;
        }

        .content-header {
            margin-bottom: 32px;
        }

        .content-header h1 {
            font-size: 28px;
            color: #0F172A;
        }

        .content-header p {
            color: #64748B;
        }


        .client-stats-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 18px;
            margin: 0 0 24px;
        }

        .client-stat-card {
            background: #fff;
            border: 1px solid #E2E8F0;
            border-radius: 16px;
            padding: 20px;
            display: flex;
            align-items: center;
            gap: 16px;
            box-shadow: 0 6px 18px rgba(15,23,42,.05);
        }

        .client-stat-icon {
            width: 50px;
            height: 50px;
            min-width: 50px;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 21px;
        }

        .client-stat-card.total .client-stat-icon { background:#DBEAFE; color:#2563EB; }
        .client-stat-card.active .client-stat-icon { background:#D1FAE5; color:#059669; }
        .client-stat-card.closed .client-stat-icon { background:#F1F5F9; color:#475569; }

        .client-stat-label {
            font-size: 13px;
            color: #64748B;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: .45px;
        }

        .client-stat-value {
            font-family: 'Space Grotesk', sans-serif;
            font-size: 30px;
            line-height: 1.05;
            font-weight: 700;
            color: #0F172A;
            margin-top: 3px;
        }

        .client-stat-note {
            font-size: 11px;
            color: #94A3B8;
            margin-top: 3px;
        }

        .alert-box {
            background: #DBEAFE;
            border: 1px solid #93C5FD;
            border-radius: 12px;
            padding: 16px;
            margin-bottom: 24px;
            display: flex;
            gap: 12px;
        }

        .case-card {
            background: white;
            border-radius: 16px;
            padding: 24px;
            border: 1px solid #E2E8F0;
            margin-bottom: 20px;
        }

        .case-header {
            display: flex;
            justify-content: space-between;
            margin-bottom: 16px;
        }

        .case-no {
            font-size: 18px;
            font-weight: 700;
            color: #0F172A;
        }

        .badge-status {
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .badge-approved {
            background: #D1FAE5;
            color: #065F46;
        }

        .case-details {
            display: grid;
            grid-template-columns: repeat(auto-fit,minmax(200px,1fr));
            gap: 16px;
        }

        .detail-item {
            padding: 12px;
            background: #F8FAFC;
            border-radius: 10px;
        }

        .detail-label {
            font-size: 11px;
            color: #64748B;
            text-transform: uppercase;
            margin-bottom: 4px;
        }

        .detail-value {
            font-size: 14px;
            font-weight: 600;
            color: #0F172A;
        }

        .btn-contact {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: #0F172A;
            color: white;
            border: none;
            padding: 12px 20px;
            border-radius: 10px;
            margin-top: 16px;
            text-decoration: none;
        }

        .btn-contact:hover {
            background: #F59E0B;
            color: #0F172A;
        }

        .footer{
            background:#000;
            color:#CBD5E1;
            padding:40px 24px 20px;
            margin-top:40px;
        }

        .footer-content{
            max-width:1100px;
            margin:auto;
            display:grid;
            grid-template-columns:repeat(4,1fr);
            gap:30px;
        }

        .footer h5{
            color:white;
            font-size:16px;
            margin-bottom:15px;
        }

        .footer a{
            color:#94A3B8;
            text-decoration:none;
            display:block;
            margin-bottom:10px;
            font-size:13px;
        }

        .footer a:hover{
            color:#F59E0B;
        }

        .footer-bottom{
            text-align:center;
            padding-top:20px;
            margin-top:20px;
            border-top:1px solid #333;
            font-size:12px;
            color:#64748B;
        }

        .menu-toggle {
            display: none;
        }

        @media(max-width:992px) {

            .sidebar {
                transform: translateX(-100%);
            }

            .sidebar.show {
                transform: translateX(0);
            }

            .main-content {
                margin-left: 0;
                width: 100%;
            }

            .menu-toggle {
                display: block;
                position: fixed;
                top: 20px;
                left: 20px;
                z-index: 1100;
                background: #0F172A;
                color: white;
                border: none;
                width: 45px;
                height: 45px;
                border-radius: 12px;
            }

            .footer-content {
                grid-template-columns: repeat(2,1fr);
            }
        }

        @media(max-width:768px) {
            .client-stats-grid {
                grid-template-columns: 1fr;
            }
        }

        @media(max-width:576px) {

            .main-wrapper {
                padding: 16px;
            }

            .footer-content {
                grid-template-columns: 1fr;
            }
        }


        .main-wrapper, .case-card, .calendar-card, .profile-card, .alert-box { animation: smoothPageIn .45s ease both; }
        .nav-tab, .btn-contact, .icon-btn, .btn-logout { transition: transform .22s ease, box-shadow .22s ease, background .22s ease; }
        .nav-tab:hover, .btn-contact:hover, .icon-btn:hover { transform: translateY(-2px); }
        @keyframes smoothPageIn { from { opacity:0; transform:translateY(10px); } to { opacity:1; transform:translateY(0); } }

        /* CourtSync smooth interaction polish */
        .main-content{animation:csPageIn .35s ease both;}
        .nav-tab,.btn-primary,.btn-secondary,.btn-logout,.btn-action,.btn-upload,.icon-btn,.client-card,.case-card,.stat-card,.report-card,.document-item,.lawyer-card,.profile-card,.calendar-card,.footer a{transition:transform .22s ease,box-shadow .22s ease,background-color .22s ease,opacity .22s ease;}
        .nav-tab:hover,.btn-primary:hover,.btn-action:hover,.btn-upload:hover,.icon-btn:hover,.client-card:hover,.case-card:hover,.stat-card:hover,.report-card:hover,.document-item:hover,.lawyer-card:hover,.profile-card:hover,.calendar-card:hover{transform:translateY(-3px);}
        .btn-primary:active,.btn-action:active,.btn-upload:active,.icon-btn:active,.nav-tab:active{transform:scale(.97);}
        @keyframes csPageIn{from{opacity:0;transform:translateY(8px)}to{opacity:1;transform:none}}

/* Client notification bell: white normally, yellow only when unread */
.client-notification-btn{
    background:#fff !important;
    border:1px solid #CBD5E1 !important;
    color:#0F172A !important;
    transition:all .25s ease !important;
}
.client-notification-btn.has-unread{
    background:#F59E0B !important;
    border-color:#F59E0B !important;
    color:#0F172A !important;
    box-shadow:0 0 0 4px rgba(245,158,11,.14),0 8px 22px rgba(245,158,11,.22) !important;
}
.client-notification-btn.has-unread i{animation:clientBellShake .75s ease-in-out infinite;}
.client-notification-btn:hover{background:#FFF7ED !important;border-color:#F59E0B !important;}
@keyframes clientBellShake{0%,100%{transform:rotate(0)}20%{transform:rotate(-10deg)}40%{transform:rotate(8deg)}60%{transform:rotate(-6deg)}80%{transform:rotate(4deg)}}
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

<style id="cs-notif-badge-style">
.cs-notif-badge{background:#F59E0B !important;color:#0F172A !important;font-weight:700;min-width:20px;}
</style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/courtsync-responsive.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/courtsync-confirm.css">
    <script src="${pageContext.request.contextPath}/js/courtsync-24h.js"></script>
</head>

<body>

<div id="dashboardMessage" style="position:fixed;top:20px;left:50%;transform:translateX(-50%);z-index:2000;display:none;background:#0F172A;color:#fff;padding:12px 22px;border-radius:10px;box-shadow:0 10px 25px rgba(15,23,42,.20);font-weight:600;">
    <i class="bi bi-grid-1x2-fill me-2"></i>Dashboard opened
</div>

<button class="menu-toggle"
        onclick="document.querySelector('.sidebar').classList.toggle('show')">
    ☰
</button>


<aside class="sidebar">

    <div class="sidebar-header">

        <div class="logo-box">
            <i class="bi bi-bank"></i>
        </div>

        <div class="brand-text">
            Court<span>Sync</span>
        </div>

    </div>


    <nav class="sidebar-nav">

        <a href="${pageContext.request.contextPath}/clientdashr"
           class="nav-tab active">
            <i class="bi bi-grid-1x2-fill"
               onclick="openDashboardWithMessage(event);"
               style="cursor:pointer;"></i>
            Dashboard
        </a>

        <a href="${pageContext.request.contextPath}/clientcalr"
           class="nav-tab">
            <i class="bi bi-calendar-week-fill"></i>
            Calendar
        </a>

        <a href="${pageContext.request.contextPath}/clientdocumentsr"
           class="nav-tab">
            <i class="bi bi-file-earmark-text"></i>
            Documents
        </a>

        <a href="${pageContext.request.contextPath}/Clientprofile"
           class="nav-tab">
            <i class="bi bi-person-fill"></i>
            My Profile
        </a>

    </nav>


    <div class="sidebar-footer">

        <div class="user-profile">

            <div class="user-avatar">
                <img src="${empty client.profileImageUrl ? 'https://i.pravatar.cc/100?img=32' : client.profileImageUrl}"
                     alt="Client">
            </div>

            <div class="user-info">
                <h6 id="clientName">${client.firstName} ${client.lastName}</h6>
                <p>Client</p>
            </div>

        </div>


        <button class="btn-logout cs-logout"
                type="button" onclick="return false;">

            <i class="bi bi-box-arrow-right"></i>
            Logout

        </button>

    </div>

</aside>


<div class="main-content">


    <div class="topbar">

        <h4 style="margin:0;color:#0F172A;">
            My Cases
        </h4>

        <button type="button" id="clientNotificationBtn" class="icon-btn position-relative client-notification-btn" onclick="openNotifications(); return false;" title="Notifications" aria-label="Open notifications">
            <i class="bi bi-bell-fill"></i>
            <span id="clientNotifBadge" class="position-absolute top-0 start-100 translate-middle badge rounded-pill cs-notif-badge" style="display:none;font-size:10px;">0</span>
        </button>

    </div>


    <div class="main-wrapper">

        <div class="content-header">

            <h1>My Cases</h1>

            <p>
                Track your case status and upcoming hearings
            </p>

        </div>

        <!-- Client-only statistics: these values belong ONLY to the logged-in client. -->
        <div class="client-stats-grid">
            <div class="client-stat-card total">
                <div class="client-stat-icon"><i class="bi bi-briefcase-fill"></i></div>
                <div>
                    <div class="client-stat-label">Cases</div>
                    <div class="client-stat-value">${clientTotalCases}</div>
                    <div class="client-stat-note">Your total cases</div>
                </div>
            </div>

            <div class="client-stat-card active">
                <div class="client-stat-icon"><i class="bi bi-folder2-open"></i></div>
                <div>
                    <div class="client-stat-label">Active</div>
                    <div class="client-stat-value">${clientActiveCases}</div>
                    <div class="client-stat-note">Currently active</div>
                </div>
            </div>

            <div class="client-stat-card closed">
                <div class="client-stat-icon"><i class="bi bi-check2-circle"></i></div>
                <div>
                    <div class="client-stat-label">Closed</div>
                    <div class="client-stat-value">${clientClosedCases}</div>
                    <div class="client-stat-note">Successfully closed</div>
                </div>
            </div>
        </div>


        <c:if test="${not empty lawyer}">
        <div class="case-card lawyer-profile-card" style="margin-bottom:20px;display:flex;align-items:center;gap:18px;">
            <img src="${empty lawyer.profileImageUrl ? 'https://i.pravatar.cc/100?img=12' : lawyer.profileImageUrl}" style="width:64px;height:64px;border-radius:16px;object-fit:cover;border:2px solid #F59E0B;">
            <div style="flex:1"><div style="font-size:12px;color:#64748B;text-transform:uppercase;letter-spacing:.5px">Your Lawyer</div><h3 style="margin:3px 0">Adv. ${lawyer.firstName} ${lawyer.lastName}</h3><div style="color:#64748B">${lawyer.email} · ${lawyer.phone}</div></div>
            <a href="${pageContext.request.contextPath}/Contactlawyer" class="btn-contact">View Updated Profile</a>
        </div>
        </c:if>
        <div class="client-next-hearings-section" style="margin:0 0 24px;">
            <div style="display:flex;align-items:center;justify-content:space-between;gap:12px;margin-bottom:12px;">
                <h3 style="margin:0;color:#0F172A;"><i class="bi bi-calendar-event me-2"></i>Next Hearings</h3>
                <a href="${pageContext.request.contextPath}/clientcalr" class="btn btn-sm btn-outline-dark">View Calendar</a>
            </div>

            <c:choose>
                <c:when test="${not empty nextHearings}">
                    <c:forEach var="h" items="${nextHearings}">
                        <div class="case-card" style="margin-bottom:12px;">
                            <div class="case-header">
                                <div>
                                    <div class="case-no">${h.caseNumber}</div>
                                    <p style="font-size:13px;color:#64748B;margin:3px 0 0;">
                                        ${empty h.court ? 'Court not specified' : h.court}
                                    </p>
                                </div>
                                <span class="badge-status badge-approved">${empty h.status ? 'Scheduled' : h.status}</span>
                            </div>
                            <div class="case-details">
                                <div class="detail-item">
                                    <div class="detail-label">Hearing Date & Time</div>
                                    <div class="detail-value cs-hearing-datetime" data-datetime="${h.hearingDateTime}">${h.hearingDateTime}</div>
                                </div>
                                <div class="detail-item">
                                    <div class="detail-label">Court</div>
                                    <div class="detail-value">${empty h.court ? '-' : h.court}</div>
                                </div>
                                <div class="detail-item">
                                    <div class="detail-label">Status</div>
                                    <div class="detail-value">${empty h.status ? 'Scheduled' : h.status}</div>
                                </div>
                            </div>
                            <a href="${pageContext.request.contextPath}/Contactlawyer" class="btn-contact">
                                <i class="bi bi-chat-dots"></i> Contact Lawyer
                            </a>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="case-card">
                        <h4>No upcoming hearings</h4>
                        <p class="text-muted">Your upcoming hearings will appear here.</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

<c:forEach var="c" items="${cases}">
            <div class="case-card">
                <div class="case-header">
                    <div><div class="case-no">${c.caseNumber}</div><p style="font-size:13px;color:#64748B;">${c.type}</p></div>
                    <span class="badge-status badge-approved">${c.status}</span>
                </div>
                <div class="case-details">
                    <div class="detail-item">
                        <div class="detail-label">Next Hearing</div>
                        <c:set var="caseKey" value="${fn:toLowerCase(c.caseNumber)}" />
                        <c:choose>
                            <c:when test="${not empty caseNextHearingMap[caseKey]}">
                                <div class="detail-value cs-case-hearing-datetime" data-datetime="${caseNextHearingMap[caseKey].hearingDateTime}">
                                    ${caseNextHearingMap[caseKey].hearingDateTime}
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="detail-value">${c.nextHearing}</div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <div class="detail-item"><div class="detail-label">Court</div><div class="detail-value">${c.court}</div></div>
                    <div class="detail-item"><div class="detail-label">Priority</div><div class="detail-value">${c.priority}</div></div>
                    <div class="detail-item"><div class="detail-label">Title</div><div class="detail-value">${c.title}</div></div>
                </div>
                <a href="${pageContext.request.contextPath}/Contactlawyer" class="btn-contact"><i class="bi bi-chat-dots"></i> Contact Lawyer</a>
            </div>
        </c:forEach>
        <c:if test="${empty cases}"><div class="case-card"><h4>No cases assigned yet</h4><p class="text-muted">Your lawyer will add cases here.</p></div></c:if>

    </div>


    <div class="modal fade" id="notifModal" tabindex="-1"><div class="modal-dialog modal-dialog-scrollable"><div class="modal-content"><div class="modal-header" style="background:#0F172A;color:#fff"><h5 class="modal-title"><i class="bi bi-bell-fill me-2" style="color:#F59E0B"></i>Notices</h5><button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button></div><div class="modal-body" id="notifList"><p class="text-muted text-center">No notices yet</p></div></div></div></div>



    <footer class="footer">

        <div class="footer-content">

            <div>
                <h5>
                    <i class="bi bi-bank"></i>
                    CourtSync
                </h5>

                <p style="font-size:13px;color:#94A3B8">
                    Legal case management solution
                </p>
            </div>


            <div>

                <h5>Quick Links</h5>

                <a href="${pageContext.request.contextPath}/clientdashr">
                    Dashboard
                </a>

                <a href="${pageContext.request.contextPath}/clientcalr">
                    Calendar
                </a>

                <a href="${pageContext.request.contextPath}/clientdocumentsr">
                    Documents
                </a>

                <a href="${pageContext.request.contextPath}/Clientprofile">
                    My Profile
                </a>

            </div>


            <div>
                <h5>Support</h5>
                <a href="${pageContext.request.contextPath}/help-center">Help Center</a>
                <a href="${pageContext.request.contextPath}/Contactlawyer">Contact Us</a>
                <a href="${pageContext.request.contextPath}/privacy-policy">Privacy Policy</a>
            </div>

            <div>
                <h5>Contact</h5>

                <a href="${pageContext.request.contextPath}/support-email">
                    <i class="bi bi-envelope"></i>
                    ${empty footerLawyer.email ? 'Not available' : footerLawyer.email}
                    <span style="display:block;margin-top:6px;">
                        <i class="bi bi-telephone-fill me-1"></i>
                        ${empty footerLawyer.phone ? 'Not available' : footerLawyer.phone}
                    </span>
                </a>
            </div>

        </div>


        <div class="footer-bottom">

            © 2026 CourtSync. All rights reserved.

        </div>

    </footer>

</div>


<script>
    }

</script>





<!-- Bootstrap JS is required="required" for the notification modal and automatic popup. -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/js/bootstrap.bundle.min.js"></script>

<script>
(function(){
  const CTX='${pageContext.request.contextPath}';
  let initialized=false;
  let baselineReady=false;
  let lastPopupId=Number(sessionStorage.getItem('courtSyncNotificationLastPopupId')||0);
  let lastKnownId=Number(sessionStorage.getItem('courtSyncNotificationLastKnownId')||0);

  function cleanupModalArtifacts(){
    document.querySelectorAll('.modal-backdrop').forEach(function(e){e.remove();});
    document.body.classList.remove('modal-open');
    document.body.style.removeProperty('overflow');
    document.body.style.removeProperty('padding-right');
  }

  function ensurePopup(){
    if(document.getElementById('clientAlertPopup')) return;
    const wrap=document.createElement('div');
    wrap.innerHTML=`<div class="modal fade" id="clientAlertPopup" tabindex="-1">
      <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content border-0 shadow-lg">
          <div class="modal-header" style="background:#0F172A;color:#fff">
            <h4 class="modal-title"><i class="bi bi-bell-fill me-2" style="color:#F59E0B"></i>New Notice</h4>
            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
          </div>
          <div class="modal-body p-4">
            <div class="small text-uppercase fw-bold text-warning mb-2">CourtSync Notification</div>
            <div id="clientAlertPopupBody" style="font-size:20px;line-height:1.6;white-space:pre-wrap"></div>
            <div id="clientAlertPopupTime" class="text-muted mt-3"></div>
          </div>
          <div class="modal-footer">
            <button type="button" id="clientAlertPopupReadBtn" class="btn btn-warning px-4">View Notice</button>
          </div>
        </div>
      </div>
    </div>`;
    document.body.appendChild(wrap.firstElementChild);
  }

  function updateBadge(list){
    const unread=list.filter(function(n){return !n.read;}).length;
    document.querySelectorAll('#notifBadge,#clientNotifBadge').forEach(function(b){
      b.textContent=unread;
      b.style.display=unread?'inline-block':'none';
    });
    const bell=document.getElementById('clientNotificationBtn');
    if(bell){
      bell.classList.toggle('has-unread', unread > 0);
    }
    return unread;
  }

  function renderList(list){
    const box=document.getElementById('notifList');
    if(!box) return;
    if(!list.length){box.innerHTML='<p class="text-muted text-center">No notifications yet</p>';return;}
    box.innerHTML=list.map(function(n){
      const cls=(n.important?'border-warning ':'')+(n.read?'':'bg-light');
      return '<div class="p-3 mb-2 rounded border '+cls+'" data-notification-id="'+n.id+'">'
        +'<div class="fw-bold">'+(n.important?'Important Alert':'Alert')+(n.read?'':' <span class="badge bg-danger ms-2">New</span>')+'</div>'
        +'<div class="mt-1" style="white-space:pre-wrap">'+escapeHtml(n.message||'')+'</div>'
        +'<small class="text-muted">From: '+escapeHtml(n.senderUsername||'Lawyer')+' • '+escapeHtml(n.createdAt||'')+'</small>'
        +'</div>';
    }).join('');
  }

  function escapeHtml(value){
    return String(value).replace(/[&<>"']/g,function(ch){return {'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[ch];});
  }

  function fetchNotifications(){
    return fetch(CTX+'/client/notifications',{cache:'no-store'}).then(function(r){return r.ok?r.json():[];}).then(function(list){
      if(!Array.isArray(list)) list=[];
      updateBadge(list);
      return list;
    }).catch(function(){return [];});
  }

  function markRead(id){
    if(!id) return Promise.resolve();
    return fetch(CTX+'/client/notifications/'+id+'/read',{method:'POST'}).then(function(){return fetchNotifications();});
  }

  window.openNotifications=function(){
    // Keep the dashboard notification behavior consistent with the other client pages.
    const popup=document.getElementById('clientAlertPopup');
    if(popup && window.bootstrap){
      const pm=bootstrap.Modal.getInstance(popup);
      if(pm) pm.hide();
    }
    cleanupModalArtifacts();
    fetchNotifications().then(function(list){
      renderList(list);
      const unread=list.filter(function(n){return !n.read;});
      // Opening the notification panel counts as viewing the notices.
      Promise.all(unread.map(function(n){return fetch(CTX+'/client/notifications/'+n.id+'/read',{method:'POST'}).catch(function(){});})).then(fetchNotifications);
      const modal=document.getElementById('notifModal');
      if(modal && window.bootstrap){
        cleanupModalArtifacts();
        bootstrap.Modal.getOrCreateInstance(modal,{backdrop:false,keyboard:true,focus:true}).show();
      }
    });
  };

  function showPopup(n){
    ensurePopup();
    const body=document.getElementById('clientAlertPopupBody');
    const time=document.getElementById('clientAlertPopupTime');
    const btn=document.getElementById('clientAlertPopupReadBtn');
    if(body) body.textContent=n.message||'New notification';
    if(time) time.textContent='From: '+(n.senderUsername||'Lawyer')+' • '+(n.createdAt||'');
    if(btn){
      btn.onclick=function(){
        // View Notice also opens the notification bell history, so the
        // notification is visibly marked as viewed in the notification panel.
        markRead(n.id).finally(function(){
          const m=document.getElementById('clientAlertPopup');
          if(m&&window.bootstrap) bootstrap.Modal.getOrCreateInstance(m).hide();
          setTimeout(function(){
            cleanupModalArtifacts();
            if(typeof window.openNotifications==='function') window.openNotifications();
          },100);
        });
      };
    }
    const m=document.getElementById('clientAlertPopup');
    if(m&&window.bootstrap){
      cleanupModalArtifacts();
      bootstrap.Modal.getOrCreateInstance(m,{backdrop:false,keyboard:true,focus:true}).show();
    }
  }

  function checkAlerts(){
    fetchNotifications().then(function(list){
      if(!list.length) return;
      const unread=list.filter(function(n){return !n.read;});
      if(!baselineReady){
        const maxId=list.reduce(function(max,n){return Math.max(max,Number(n.id||0));},0);
        lastKnownId=Math.max(lastKnownId,maxId);
        sessionStorage.setItem('courtSyncNotificationLastKnownId',String(lastKnownId));
        baselineReady=true;

        // If the client opens/reloads any client page while an alert is still
        // unread, show the latest unread alert immediately. The notification
        // remains unread until the client chooses View Notice or opens the list.
        if(unread.length){
          const latestUnread=unread.slice().sort(function(a,b){return Number(b.id||0)-Number(a.id||0);})[0];
          showPopup(latestUnread);
        }
        return;
      }
      const fresh=unread.filter(function(n){return Number(n.id||0)>lastKnownId;}).sort(function(a,b){return Number(a.id||0)-Number(b.id||0);});
      if(fresh.length){
        const latest=fresh[fresh.length-1];
        lastKnownId=Number(latest.id||0);
        lastPopupId=Number(latest.id||0);
        sessionStorage.setItem('courtSyncNotificationLastKnownId',String(lastKnownId));
        sessionStorage.setItem('courtSyncNotificationLastPopupId',String(lastPopupId));
        showPopup(latest);
      }
    });
  }

  document.addEventListener('DOMContentLoaded',function(){
    if(initialized) return; initialized=true;
    ensurePopup();

    // Bootstrap's JS is loaded below, so wait one tick and immediately check
    // for any unread message that was sent before the client logged in.
    setTimeout(function(){
      checkAlerts();
      // Keep the badge and automatic popup synchronized while the client is
      // using the dashboard.
      setInterval(checkAlerts,3000);
    },80);

    document.querySelectorAll('.modal').forEach(function(m){
      m.addEventListener('hidden.bs.modal',function(){setTimeout(cleanupModalArtifacts,80);});
    });
  });
})();
</script>


<script>
function showDashboardMessage(){
    const box=document.getElementById('dashboardMessage');
    if(!box) return;
    box.style.display='block';
    clearTimeout(window.dashboardMessageTimer);
    window.dashboardMessageTimer=setTimeout(function(){
        box.style.display='none';
    },1800);
}

function openDashboardWithMessage(event){
    if(event) event.preventDefault();
    window.location.href='${pageContext.request.contextPath}/clientdashr?dashboardMessage=1';
}

window.addEventListener('load', function(){
    const params = new URLSearchParams(window.location.search);
    if(params.get('dashboardMessage') === '1'){
        showDashboardMessage();
        window.history.replaceState({}, document.title, '${pageContext.request.contextPath}/clientdashr');
    }
});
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
document.addEventListener('DOMContentLoaded',function(){
  document.querySelectorAll('.cs-hearing-datetime,.cs-case-hearing-datetime').forEach(function(el){
    const raw=el.dataset.datetime;
    if(!raw)return;
    const d=new Date(raw);
    if(Number.isNaN(d.getTime()))return;
    el.textContent=d.toLocaleString([],{
      year:'numeric',month:'2-digit',day:'2-digit',
      hour:'2-digit',minute:'2-digit',hour12:false
    });
  });
});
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

<style id="courtsync-notification-scroll-fix">
/* Keep notification panels like the existing client calendar/documents/profile screens: the panel stays within the viewport and its notification list scrolls. */
#notifModal .modal-body#notifList,
#lawyerNotificationHistoryModal #lawyerNotificationHistoryList {
  max-height: calc(100vh - 210px);
  overflow-y: auto !important;
  overflow-x: hidden;
  overscroll-behavior: contain;
  -webkit-overflow-scrolling: touch;
}
#lawyerNotificationHistoryModal .modal-body {
  overflow-y: hidden;
}
</style>
<script src="${pageContext.request.contextPath}/js/courtsync-password-eye.js"></script>
</body>

</html>