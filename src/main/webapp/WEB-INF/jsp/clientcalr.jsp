<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>My Hearings | CourtSync</title>

    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css" rel="stylesheet">

    <link
            href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Space+Grotesk:wght@600;700&display=swap"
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
            min-height: 100vh;
        }

        h1,
        h2,
        h3,
        h4,
        h5,
        h6 {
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

        .menu-toggle {
            display: none;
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
            font-size: 22px;
            cursor: pointer;
        }

        .main-content {
            margin-left: 260px;
            width: calc(100% - 260px);
            min-height: 100vh;
            transition: .3s;
            display: flex;
            flex-direction: column;
        }

        .topbar {
            background: white;
            padding: 16px 32px;
            border-bottom: 1px solid #E2E8F0;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            z-index: 999;
        }

        .topbar h4 {
            margin: 0;
            color: #0F172A;
        }

        .icon-btn {
            width: 42px;
            height: 42px;
            border-radius: 12px;
            background: #F8FAFC;
            border: 1px solid #E2E8F0;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
            color: #0F172A;
            cursor: pointer;
            transition: .3s;
            position: relative;
        }

        .icon-btn:hover {
            background: #F59E0B;
            color: white;
            transform: translateY(-2px);
        }

        .main-wrapper {
            padding: 32px;
            max-width: 1200px;
            margin: 0 auto;
            width: 100%;
            flex: 1;
        }

        .content-header {
            margin-bottom: 32px;
        }

        .content-header h1 {
            font-size: 28px;
            color: #0F172A;
            margin: 0 0 4px;
        }

        .content-header p {
            font-size: 14px;
            color: #64748B;
            margin: 0;
        }

        .calendar-box {
            background: white;
            border-radius: 16px;
            padding: 24px;
            border: 1px solid #E2E8F0;
            overflow-x: auto;
        }

        .calendar-box h5 {
            margin-bottom: 20px;
        }

        .calendar-grid {
            display: grid;
            grid-template-columns: repeat(7, 1fr);
            gap: 12px;
            min-width: 600px;
        }

        .day-header {
            padding: 12px;
            text-align: center;
            font-weight: 600;
            color: #64748B;
            font-size: 12px;
        }

        .calendar-day {
            padding: 12px;
            border-radius: 10px;
            background: #F8FAFC;
            min-height: 80px;
        }

        .calendar-day.has-event {
            background: #F59E0B;
            color: #0F172A;
        }

        .day-number {
            font-weight: 700;
            font-size: 16px;
        }

        .calendar-day.has-event {
            position: relative;
            background: linear-gradient(135deg,#FFF7DB,#F59E0B) !important;
            border: 2px solid #F59E0B;
            box-shadow: 0 6px 16px rgba(245,158,11,.22);
        }
        /* Hearing highlight: date scheduled by lawyer/admin */
        .calendar-day.has-event{background:linear-gradient(135deg,#fff7d6,#fef3c7)!important;border:2px solid #f59e0b!important;box-shadow:0 6px 16px rgba(245,158,11,.18);}
        .calendar-day.has-event .day-number{color:#92400e;font-weight:800;}
        .calendar-day.has-event::after {
            content: "HEARING";
            position: absolute;
            top: 8px;
            right: 8px;
            font-size: 8px;
            font-weight: 800;
            letter-spacing: .5px;
            color: #0F172A;
            background: rgba(255,255,255,.78);
            border-radius: 999px;
            padding: 3px 6px;
        }
        .event-tag {
            font-size: 11px;
            background: white;
            padding: 4px 6px;
            border-radius: 6px;
            margin-top: 4px;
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
        .hii{
            text-decoration: none;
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
            }

            .footer-content {
                grid-template-columns: repeat(2, 1fr);
                gap: 24px;
            }
        }

        @media(max-width:576px) {

            .main-wrapper {
                padding: 16px;
            }

            .footer-content {
                grid-template-columns: 1fr;
                gap: 20px;
            }

            .topbar {
                padding-left: 80px;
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

<button class="menu-toggle" onclick="document.querySelector('.sidebar').classList.toggle('show')">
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

        <a href="clientdashr" class="nav-tab">
            <i class="bi bi-grid-1x2-fill"></i>
            <span>Dashboard</span>
        </a>

        <a href="clientcalr" class="nav-tab active">
            <i class="bi bi-calendar-week-fill"></i>
            <span>Calendar</span>
        </a>

        <a href="clientdocumentsr" class="nav-tab">
            <i class="bi bi-file-earmark-text"></i>
            <span>Documents</span>
        </a>

        <a href="Clientprofile" class="nav-tab">
            <i class="bi bi-person-fill"></i>
            <span>My Profile</span>
        </a>

    </nav>

    <div class="sidebar-footer">

        <div class="user-profile">

            <div class="user-avatar">

                <img src="${empty client.profileImageUrl ? 'https://i.pravatar.cc/100?img=32' : client.profileImageUrl}" alt="Client">

            </div>

            <div class="user-info">

                <h6 id="clientName">${client.firstName} ${client.lastName}</h6>

                <p>
                    Client
                </p>

            </div>

        </div>

        <a href="${pageContext.request.contextPath}/logout" class="hii cs-logout"><button class="btn-logout" ><i class="bi bi-box-arrow-right"></i> Logout</button></a>
    </div>

</aside>

<div class="main-content">

    <div class="topbar">

        <h4>
            Hearings
        </h4>

        <button class="icon-btn position-relative" onclick="openNotifications()">

            <i class="bi bi-bell"></i>

            <span id="notifBadge" class="position-absolute top-0 start-100 translate-middle badge rounded-pill cs-notif-badge"
                  style="display:none;font-size:10px;">
            0
          </span>

        </button>

    </div>

    <div class="main-wrapper">

        <div class="content-header">

            <h1>
                My Hearings
            </h1>

            <p>
                Upcoming court dates and schedules
            </p>

        </div>

        <div class="calendar-box" id="clientCalendarApp">
            <div class="calendar-head" style="display:flex;align-items:center;justify-content:space-between;gap:12px;margin-bottom:18px;flex-wrap:wrap">
                <div><h5 id="calendarMonthTitle" style="margin:0"></h5><small style="color:#64748B">Your hearing schedule</small></div>
                <div style="display:flex;gap:8px"><button class="btn btn-outline-dark btn-sm" type="button" onclick="changeClientMonth(-1)"><i class="bi bi-chevron-left"></i></button><button class="btn btn-warning btn-sm" type="button" onclick="goClientToday()">Today</button><button class="btn btn-outline-dark btn-sm" type="button" onclick="changeClientMonth(1)"><i class="bi bi-chevron-right"></i></button></div>
            </div>
            <div class="calendar-grid" id="clientCalendarGrid"></div>
            <div id="clientHearingList" style="margin-top:20px"></div>
        </div>
        <div id="clientHearingData" style="display:none">
            <c:forEach var="h" items="${hearings}"><div class="hearing-data" data-source="hearing" data-date="${h.hearingDateTime}" data-case="${h.caseNumber}" data-court="${h.court}" data-time="${h.hearingDateTime}" data-status="${h.status}"></div></c:forEach>
        </div>

    </div>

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

<div class="position-fixed bottom-0 end-0 p-3" style="z-index:1111">

    <div id="logoutToast" class="toast align-items-center text-white border-0" role="alert"
         style="background:linear-gradient(135deg,#00f134,#00f134);">

        <div class="d-flex">

            <div class="toast-body">

                <i class="bi bi-check-circle-fill me-2"></i>
                Logged out successfully!

            </div>

            <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast">
            </button>

        </div>

    </div>

</div>

<div class="position-fixed top-0 end-0 p-3" style="z-index:1200">

    <div id="notifToast" class="toast align-items-center text-white border-0" role="alert">

        <div class="d-flex">

            <div class="toast-body" id="notifToastMsg">
            </div>

            <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast">
            </button>

        </div>

    </div>

</div>

<div class="modal fade" id="notifModal" tabindex="-1">

    <div class="modal-dialog modal-dialog-scrollable">

        <div class="modal-content">

            <div class="modal-header">

                <h5 class="modal-title">

                    <i class="bi bi-bell-fill me-2"></i>
                    Notifications

                </h5>

                <button type="button" class="btn-close" data-bs-dismiss="modal">
                </button>

            </div>

            <div class="modal-body" id="notifList">

                <p class="text-muted text-center">
                    No notifications yet
                </p>

            </div>

        </div>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>






<script>
(function(){
    const rawEvents=[...document.querySelectorAll('.hearing-data')].map(e=>({
        source:e.dataset.source||'hearing',
        date:(e.dataset.date||'').trim().replace(/\//g,'-').slice(0,10),
        caseNo:e.dataset.case||'Case',
        court:e.dataset.court||'-',
        time:(e.dataset.time||'').replace('T',' '),
        status:e.dataset.status||'Scheduled'
    })).filter(x=>x.date);
    const seen=new Set();
    const events=rawEvents.filter(x=>{
        const key=x.date+'|'+x.caseNo+'|'+x.time;
        if(seen.has(key)) return false;
        seen.add(key);
        return true;
    });
    let view=new Date(); view.setDate(1);
    const names=['January','February','March','April','May','June','July','August','September','October','November','December'];
    const days=['SUN','MON','TUE','WED','THU','FRI','SAT'];
    window.changeClientMonth=function(delta){view.setMonth(view.getMonth()+delta);render();};
    window.goClientToday=function(){const now=new Date();view=new Date(now.getFullYear(),now.getMonth(),1);render();};
    function render(){
        const title=document.getElementById('calendarMonthTitle'),grid=document.getElementById('clientCalendarGrid'),list=document.getElementById('clientHearingList');
        if(!grid)return; title.textContent=names[view.getMonth()]+' '+view.getFullYear();
        const first=new Date(view.getFullYear(),view.getMonth(),1).getDay(); const total=new Date(view.getFullYear(),view.getMonth()+1,0).getDate();
        let html=days.map(d=>'<div class="day-header">'+d+'</div>').join('');
        for(let i=0;i<first;i++)html+='<div class="calendar-day empty"></div>';
        for(let d=1;d<=total;d++){const iso=view.getFullYear()+'-'+String(view.getMonth()+1).padStart(2,'0')+'-'+String(d).padStart(2,'0');const ev=events.filter(x=>x.date===iso);html+='<div class="calendar-day '+(ev.length?'has-event':'')+'"><div class="day-number">'+d+'</div>'+ev.slice(0,2).map(x=>'<div class="event-tag" title="'+x.caseNo+' · '+x.court+'">'+x.caseNo+'</div>').join('')+(ev.length>2?'<div class="event-tag">+'+(ev.length-2)+' more</div>':'')+'</div>';}
        grid.innerHTML=html;
        const monthEvents=events.filter(x=>x.date && x.date.startsWith(view.getFullYear()+'-'+String(view.getMonth()+1).padStart(2,'0'))).sort((a,b)=>(a.date+' '+a.time).localeCompare(b.date+' '+b.time));
        list.innerHTML=monthEvents.length?monthEvents.map(x=>'<div class="p-3 mb-2 rounded-3" style="background:#F8FAFC;border:1px solid #E2E8F0"><div style="display:flex;justify-content:space-between;gap:10px;flex-wrap:wrap"><strong>'+x.caseNo+'</strong><span class="badge bg-warning text-dark">'+x.status+'</span></div><div style="color:#64748B;font-size:13px;margin-top:4px">'+x.date+' · '+x.time+' · '+x.court+'</div></div>').join(''):'<div class="text-muted text-center p-3">No hearings scheduled for this month.</div>';
    }
    document.addEventListener('DOMContentLoaded',render);
})();
</script>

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
    // Prevent two Bootstrap modals/backdrops from stacking and blocking the page.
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
    // Keep the badge and popup synchronized on every client page.
    checkAlerts();
    setInterval(checkAlerts,3000);
    document.querySelectorAll('.modal').forEach(function(m){
      m.addEventListener('hidden.bs.modal',function(){setTimeout(cleanupModalArtifacts,80);});
    });
  });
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


<script id="csClientWhatsAppSeen">
(function(){
 const CTX='${pageContext.request.contextPath}';
 function esc(v){return String(v==null?'':v).replace(/[&<>"']/g,function(c){
   return {'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c];
 });}
 function loadClientNotifications(){
   return fetch(CTX+'/client/notifications',{cache:'no-store'})
     .then(function(r){return r.ok?r.json():[];}).catch(function(){return [];});
 }
 function renderClient(list){
   const box=document.getElementById('notifList'); if(!box)return;
   if(!list.length){box.innerHTML='<p class="text-muted text-center">No notifications yet</p>';return;}
   box.innerHTML=list.map(function(n){
     const unread=!n.read;
     return '<div class="cs-client-msg p-3 mb-2 rounded border '+(n.important?'border-warning ':'')+
       (unread?'bg-light':'')+'" data-id="'+n.id+'" style="cursor:pointer">'+
       '<div class="fw-bold">'+(n.important?'Important Alert':'Alert')+
       (unread?' <span class="badge bg-danger ms-2">New</span>':'')+'</div>'+
       '<div class="mt-1" style="white-space:pre-wrap">'+esc(n.message||'')+'</div>'+
       '<small class="text-muted">From: '+esc(n.senderUsername||'Lawyer')+' • '+esc(n.createdAt||'')+
       ' • '+(unread?'Unseen':'Seen')+'</small></div>';
   }).join('');
   box.querySelectorAll('.cs-client-msg[data-id]').forEach(function(row){
     row.addEventListener('click',function(){
       const id=this.getAttribute('data-id');
       fetch(CTX+'/client/notifications/'+id+'/read',{method:'POST'})
         .then(function(){return loadClientNotifications();})
         .then(function(updated){
           renderClient(updated);
           if(typeof updateBadge==='function') updateBadge(updated);
         });
     });
   });
 }
 window.openNotifications=function(){
   loadClientNotifications().then(function(list){
     renderClient(list);
     const modal=document.getElementById('notifModal');
     if(modal&&window.bootstrap) bootstrap.Modal.getOrCreateInstance(modal,{backdrop:true,keyboard:true}).show();
     if(typeof updateBadge==='function') updateBadge(list);
   });
 };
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