<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Calendar | CourtSync Pro</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css" rel="stylesheet">
    <link
            href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Space+Grotesk:wght@600;700&display=swap"
            rel="stylesheet">
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-icons/1.11.3/font/bootstrap-icons.min.css">
    <style>
        /* Admin Calendar modal fix: no dark/black backdrop and no stuck overlay */
        .modal-backdrop {
            display: none !important;
            opacity: 0 !important;
            pointer-events: none !important;
        }
        body.modal-open {
            overflow: auto !important;
            padding-right: 0 !important;
        }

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
            background: #0F172A;
            position: fixed;
            left: 0;
            top: 0;
            height: 100vh;
            padding: 24px 16px;
            transition: .3s;
            z-index: 1000;
            box-shadow: 4px 0 20px rgba(0, 0, 0, 0.1);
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
            box-shadow: 0 4px 12px rgba(245, 158, 11, 0.3);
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
            transition: all.25s;
        }

        .nav-tab i {
            font-size: 18px;
        }

        .nav-tab:hover {
            background: rgba(245, 158, 11, 0.15);
            color: #F59E0B;
        }

        .nav-tab.active {
            background: #F59E0B;
            color: #0F172A;
            box-shadow: 0 4px 12px rgba(245, 158, 11, 0.4);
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
        }

        .main-content {
            margin-left: 260px;
            width: calc(100% - 260px);
            transition: .3s;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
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
            max-width: 1400px;
            margin: 0 auto;
            width: 100%;
            flex: 1;
        }

        .content-header {
            margin-bottom: 24px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 16px;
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

        .btn-primary {
            background: #0F172A;
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 12px;
            font-size: 14px;
            font-weight: 600;
            transition: .3s;
            display: flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
            text-decoration: none;
        }

        .btn-primary:hover {
            background: #F59E0B;
            color: #0F172A;
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(245, 158, 11, 0.3);
        }

        .stats-row {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 16px;
            margin-bottom: 24px;
        }

        .mini-stat {
            background: white;
            border-radius: 12px;
            padding: 20px;
            border: 1px solid #E2E8F0;
            display: flex;
            align-items: center;
            gap: 14px;
            transition: .3s;
        }

        .mini-stat:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(14, 7, 40, 0.1);
        }

        .mini-stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
        }

        .mini-stat-icon.today {
            background: #DBEAFE;
            color: #1E40AF;
        }

        .mini-stat-icon.week {
            background: #D1FAE5;
            color: #065F46;
        }

        .mini-stat-icon.month {
            background: #FEF3C7;
            color: #92400E;
        }

        .mini-stat-icon.total {
            background: #E2E8F0;
            color: #64748B;
        }

        .mini-stat-info h4 {
            font-size: 24px;
            margin: 0 0 2px;
            color: #0F172A;
        }

        .mini-stat-info p {
            font-size: 12px;
            margin: 0;
            color: #64748B;
            text-transform: uppercase;
            letter-spacing: .5px;
        }

        .calendar-layout {
            display: grid;
            grid-template-columns: 2.5fr 1fr;
            gap: 20px;
        }

        .calendar-main {
            background: white;
            border-radius: 16px;
            border: 1px solid #E2E8F0;
            overflow: hidden;
            box-shadow: 0 2px 8px rgba(15, 23, 42, 0.04);
            transition: .3s;
        }

        .calendar-main:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(14, 7, 40, 0.1);
        }

        .calendar-header {
            padding: 24px;
            border-bottom: 1px solid #E2E8F0;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 16px;
        }

        .calendar-title h5 {
            margin: 0;
            font-size: 18px;
            color: #0F172A;
        }

        .calendar-controls {
            display: flex;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }

        .view-toggle {
            display: flex;
            gap: 4px;
            background: #F8FAFC;
            padding: 4px;
            border-radius: 10px;
        }

        .view-btn {
            padding: 8px 16px;
            border: none;
            background: transparent;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            color: #64748B;
            cursor: pointer;
            transition: .2s;
        }

        .view-btn.active {
            background: white;
            color: #0F172A;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.08);
        }

        .month-nav {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .month-btn {
            width: 36px;
            height: 36px;
            border-radius: 10px;
            border: 2px solid #E2E8F0;
            background: white;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: .2s;
        }

        .month-btn:hover {
            background: #F59E0B;
            border-color: #F59E0B;
            color: #0F172A;
        }

        .month-title {
            font-size: 16px;
            font-weight: 600;
            color: #0F172A;
            min-width: 150px;
            text-align: center;
        }

        .calendar-body {
            padding: 24px;
            overflow-x: auto;
        }

        .weekdays {
            display: grid;
            grid-template-columns: repeat(7, 1fr);
            gap: 12px;
            margin-bottom: 12px;
            min-width: 600px;
        }

        .weekday {
            padding: 12px;
            text-align: center;
            font-weight: 600;
            color: #64748B;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: .5px;
        }

        .calendar-grid {
            display: grid;
            grid-template-columns: repeat(7, 1fr);
            gap: 12px;
            min-width: 600px;
        }

        .calendar-day {
            background: #F8FAFC;
            border-radius: 12px;
            padding: 12px;
            min-height: 110px;
            border: 2px solid transparent;
            transition: all.2s;
            cursor: pointer;
            display: flex;
            flex-direction: column;
        }

        .calendar-day:hover {
            border-color: #F59E0B;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(245, 158, 11, 0.2);
        }

        .calendar-day.today {
            background: #F59E0B;
            color: #0F172A;
            border-color: #F59E0B;
            box-shadow: 0 4px 12px rgba(245, 158, 11, 0.3);
        }

        .calendar-day.empty {
            background: transparent;
            cursor: default;
            border: none;
        }

        .calendar-day.has-events {
            background: #FEF3C7;
            border-color: #FCD34D;
        }

        .day-number {
            font-weight: 700;
            font-size: 16px;
            margin-bottom: 8px;
            color: #0F172A;
        }

        .event-item {
            font-size: 11px;
            background: white;
            padding: 6px 8px;
            border-radius: 6px;
            margin-bottom: 4px;
            border-left: 3px solid #F59E0B;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.08);
        }

        .event-time {
            font-weight: 600;
            font-size: 10px;
            margin-bottom: 2px;
        }

        .event-case {
            font-size: 10px;
            opacity: 0.9;
        }

        .sidebar-card {
            background: white;
            border-radius: 16px;
            border: 1px solid #E2E8F0;
            overflow: hidden;
            margin-bottom: 20px;
            transition: .3s;
        }

        .sidebar-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 1px 3px rgba(5, 6, 43, 0.1);
        }

        .sidebar-card-header {
            padding: 20px 24px;
            border-bottom: 1px solid #E2E8F0;
        }

        .sidebar-card-header h5 {
            margin: 0;
            font-size: 16px;
            color: #0F172A;
        }

        .sidebar-card-body {
            padding: 16px;
        }

        .upcoming-list {
            padding: 8px;
        }

        .upcoming-item {
            padding: 14px;
            border-radius: 12px;
            background: #F8FAFC;
            margin-bottom: 8px;
            border-left: 3px solid #F59E0B;
        }

        .upcoming-date {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 6px;
        }

        .date-badge {
            background: #0F172A;
            color: white;
            padding: 4px 10px;
            border-radius: 6px;
            font-size: 11px;
            font-weight: 700;
        }

        .time-badge {
            background: #F59E0B;
            color: #0F172A;
            padding: 4px 10px;
            border-radius: 6px;
            font-size: 11px;
            font-weight: 600;
        }

        .upcoming-title {
            font-size: 14px;
            font-weight: 600;
            color: #0F172A;
            margin: 0 0 4px;
        }

        .upcoming-court {
            font-size: 12px;
            color: #64748B;
            display: flex;
            align-items: center;
            gap: 6px;
        }


        .footer {
            width: 100%;
            margin-top: auto;
            background: #000;
            color: #CBD5E1;
            padding: 40px 24px 20px
        }

        .footer-content {
            max-width: 1400px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 32px
        }

        .footer h5 {
            color: #fff;
            font-size: 16px;
            margin-bottom: 16px
        }

        .footer p {
            font-size: 13px;
            color: #94A3B8
        }

        .footer a {
            color: #94A3B8;
            text-decoration: none;
            display: block;
            margin-bottom: 10px;
            font-size: 14px;
            transition: .2s
        }

        .footer a:hover {
            color: #F59E0B;
            transform: translateX(2px)
        }

        .footer-bottom {
            text-align: center;
            padding-top: 20px;
            margin-top: 20px;
            border-top: 1px solid #333;
            font-size: 13px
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

            .calendar-layout {
                grid-template-columns: 1fr
            }

            .stats-row {
                grid-template-columns: repeat(2, 1fr)
            }

            .footer-content {
                grid-template-columns: repeat(2, 1fr);
                gap: 24px
            }
        }

        @media(max-width:576px) {
            .main-wrapper {
                padding: 16px
            }

            .stats-row {
                grid-template-columns: 1fr 1fr;
                gap: 12px
            }

            .footer-content {
                grid-template-columns: 1fr;
                gap: 20px
            }
        }
    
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
<style id="courtSyncSeenTicksStyle">
.cs-seen-ticks{
    display:inline-flex;
    align-items:center;
    margin-left:7px;
    font-size:15px;
    color:#94A3B8;
    vertical-align:middle;
    transition:color .2s ease;
}
.cs-seen-ticks.seen{
    color:#0B8DFF !important;
}
.cs-seen-ticks i{line-height:1;}
</style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/courtsync-responsive.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/courtsync-confirm.css">
    <script src="${pageContext.request.contextPath}/js/courtsync-24h.js"></script>
</head>

<body>
<button class="menu-toggle" onclick="document.querySelector('.sidebar').classList.toggle('show')">☰</button>

<aside class="sidebar">
    <div class="sidebar-header">
        <div class="logo-box"><i class="bi bi-bank"></i></div>
        <div class="brand-text">Court<span>Sync</span></div>
    </div>
    <nav class="sidebar-nav">
        <a href="admindashr" class="nav-tab "><i class="bi bi-grid-1x2-fill"></i><span>Dashboard</span></a>
        <a href="admincasesr" class="nav-tab"><i class="bi bi-briefcase-fill"></i><span>Cases</span></a>
        <a href="adminclientr" class="nav-tab"><i class="bi bi-people-fill"></i><span>Clients</span></a>
        <a href="admincalendarr" class="nav-tab active"><i class="bi bi-calendar-week-fill"></i><span>Calendar</span></a>
        <a href="adminreportr" class="nav-tab"><i class="bi bi-bar-chart-fill"></i><span>Reports</span></a>
        <a href="Adminprofile" class="nav-tab"><i class="bi bi-person-gear"></i><span>Profile Settings</span></a>
    </nav>
    <div class="sidebar-footer">
        <div class="user-profile">
            <div class="user-avatar"><img src="${empty lawyer.profileImageUrl ? 'https://i.pravatar.cc/100?img=12' : lawyer.profileImageUrl}" alt="User"></div>
            <div class="user-info">
                <h6 id="userName">${lawyer.firstName} ${lawyer.lastName}</h6>
                <p>Lawyer / Admin</p>
            </div>
        </div>
        <a href="${pageContext.request.contextPath}/logout" class="hii cs-logout"><button class="btn-logout" ><i class="bi bi-box-arrow-right"></i> Logout</button></a>
    </div>
</aside>

<div class="main-content">
    <div class="topbar">
        <h4 style="margin:0; color:#0F172A;">Calendar</h4>
        <div style="display:flex; gap:12px;">
            <button class="courtSync-send-alert-trigger btn-dark" onclick="openSendMsgModal()"><i class="bi bi-send"></i> Send Alert</button>
        </div>
    </div>

    <div class="main-wrapper">
        <div class="content-header">
            <div>
                <h1>Calendar</h1>
                <p>View and manage all hearings and court dates</p>
            </div>
            <a href="${pageContext.request.contextPath}/Addhearing" class="btn-primary"><i class="bi bi-plus-lg"></i> Add Hearing</a>
        </div>

        <div class="stats-row">
            <div class="mini-stat">
                <div class="mini-stat-icon today"><i class="bi bi-calendar-day"></i></div>
                <div class="mini-stat-info">
                    <h4 id="todayCount">0</h4>
                    <p>Today</p>
                </div>
            </div>
            <div class="mini-stat">
                <div class="mini-stat-icon week"><i class="bi bi-calendar-week"></i></div>
                <div class="mini-stat-info">
                    <h4 id="weekCount">0</h4>
                    <p>This Week</p>
                </div>
            </div>
            <div class="mini-stat">
                <div class="mini-stat-icon month"><i class="bi bi-calendar-month"></i></div>
                <div class="mini-stat-info">
                    <h4 id="monthCount">0</h4>
                    <p>This Month</p>
                </div>
            </div>
            <div class="mini-stat">
                <div class="mini-stat-icon total"><i class="bi bi-calendar-check"></i></div>
                <div class="mini-stat-info">
                    <h4 id="totalCount">0</h4>
                    <p>Total Hearings</p>
                </div>
            </div>
        </div>

        <div class="calendar-layout">
            <div class="calendar-main">
                <div class="calendar-header">
                    <div class="calendar-title">
                        <h5 id="monthYearTitle">July 2026</h5>
                    </div>
                    <div class="calendar-controls">
                        <div class="view-toggle"><button class="view-btn active">Month</button></div>
                        <div class="month-nav"><button class="month-btn" onclick="prevMonth()"><i
                                class="bi bi-chevron-left"></i></button>
                            <div class="month-title" id="monthTitle">July 2026</div><button class="month-btn"
                                                                                            onclick="nextMonth()"><i class="bi bi-chevron-right"></i></button>
                        </div>
                    </div>
                </div>
                <div class="calendar-body">
                    <div class="weekdays">
                        <div class="weekday">Sun</div>
                        <div class="weekday">Mon</div>
                        <div class="weekday">Tue</div>
                        <div class="weekday">Wed</div>
                        <div class="weekday">Thu</div>
                        <div class="weekday">Fri</div>
                        <div class="weekday">Sat</div>
                    </div>
                    <div class="calendar-grid" id="calendarGrid"></div>
                </div>
            </div>

            <div>
                <div class="sidebar-card">
                    <div class="sidebar-card-header">
                        <h5>Upcoming Hearings</h5>
                    </div>
                    <div class="sidebar-card-body">
                        <div class="upcoming-list" id="upcomingList">
                            <p class="text-muted text-center">No upcoming hearings</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Send Message Modal -->
    <div class="modal fade" id="sendMsgModal" tabindex="-1" data-bs-backdrop="false">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="bi bi-send me-2"></i>Send Hearing Reminder</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
<div class="mb-3">
<label class="form-label">Send To</label>
<select class="form-select" disabled="disabled"><option value="client" selected="selected">Client</option></select>
</div>
<div class="mb-3">
<label class="form-label">Select Client</label>
<select id="msgRecipientUsername" class="form-select">
<option value="">Select Client</option>

<c:forEach var="client" items="${clients}">
<option value="${client.username}">${client.firstName} ${client.lastName} (${client.username})</option>
</c:forEach>
</select>
</div>
<div class="mb-3"><label class="form-label">Message</label><textarea id="msgText" class="form-control" rows="3" placeholder="e.g. Hearing kal 9 baje District Court me hai. Documents le aana."></textarea></div><div class="form-check"><input class="form-check-input" type="checkbox" id="msgImp" checked><label class="form-check-label" for="msgImp">Mark as Important</label></div>
</div>
<div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn btn-dark btn-send-alert" onclick="sendAdminMessage()">Send Alert</button>
<button type="button" class="btn btn-dark btn-lawyer-notification-history ms-2"
        onclick="openLawyerNotificationHistory()" title="Notification History">
    <i class="bi bi-bell-fill me-1"></i> Notifications
</button>

                </div>
            </div>
        </div>
    </div>

    <!-- EDIT HEARING MODAL -->
    <div class="modal fade" id="editHearingModal" tabindex="-1" data-bs-backdrop="false">
        <div class="modal-dialog modal-lg modal-dialog-scrollable">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="bi bi-pencil-square me-2"></i>Edit Hearing</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <form method="post" action="${pageContext.request.contextPath}/adminhearing/update" id="editHearingForm">
                    <div class="modal-body">
                        <input type="hidden" name="id" id="editHearingId">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">Case</label>
                                <input type="text" name="caseNumber" id="editCaseNumber" class="form-control" readonly required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Client</label>
                                <input type="text" id="editClientName" class="form-control" readonly>
                                <input type="hidden" name="clientUsername" id="editClientUsername">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Court</label>
                                <input type="text" name="court" id="editCourt" class="form-control" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Judge</label>
                                <input type="text" name="judge" id="editJudge" class="form-control">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Courtroom</label>
                                <input type="text" name="courtroom" id="editCourtroom" class="form-control">
                            </div>
                            <div class="col-md-3">
                                <label class="form-label">Date</label>
                                <input type="date" name="hearingDate" id="editHearingDate" class="form-control" required>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label">Time</label>
                                <input type="time" name="hearingTime" id="editHearingTime" class="form-control" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Status</label>
                                <select name="status" id="editStatus" class="form-select">
                                    <option>Scheduled</option>
                                    <option>Completed</option>
                                    <option>Postponed</option>
                                    <option>Cancelled</option>
                                </select>
                            </div>
                            <div class="col-12">
                                <label class="form-label">Notes</label>
                                <textarea name="notes" id="editNotes" rows="3" class="form-control"></textarea>
                            </div>
                        </div>
                        <div class="alert alert-info mt-3 mb-0">
                            Updating this hearing also updates the related case's <strong>Next Hearing</strong>. The client dashboard and client calendar will show the same updated date/time after saving.
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" class="btn btn-primary"><i class="bi bi-check2-circle me-1"></i>Save Changes</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- NOTIFICATION TOAST + MODAL -->
    <div class="position-fixed top-0 end-0 p-3" style="z-index: 1200">
        <div id="notifToast" class="toast align-items-center text-white border-0" role="alert">
            <div class="d-flex">
                <div class="toast-body" id="notifToastMsg"></div>
                <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
            </div>
        </div>
    </div>

    <div class="modal fade" id="notifModal" tabindex="-1" data-bs-backdrop="false">
        <div class="modal-dialog modal-dialog-scrollable">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="bi bi-bell-fill me-2"></i>Notifications</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body" id="notifList">
                    <p class="text-muted text-center">No notifications yet</p>
                </div>
            </div>
        </div>
    </div>

    <footer class="footer">
        <div class="footer-content">
            <div>
                <h5><i class="bi bi-bank me-2"></i>CourtSync</h5>
                <p>Legal case management solution</p>
            </div>
            <div>
                <h5>Quick Links</h5>
                <a href="${pageContext.request.contextPath}/admindashr"><i class="bi bi-grid-1x2-fill me-2"></i>Dashboard</a>
                <a href="${pageContext.request.contextPath}/admincasesr"><i class="bi bi-briefcase-fill me-2"></i>Cases</a>
                <a href="${pageContext.request.contextPath}/adminreportr"><i class="bi bi-bar-chart-fill me-2"></i>Reports</a>
                <a href="${pageContext.request.contextPath}/admincalendarr"><i class="bi bi-calendar-event me-2"></i>Calendar</a>
                <a href="${pageContext.request.contextPath}/adminclientr"><i class="bi bi-people me-2"></i>Clients</a>
            </div>
            <div>
                <h5>Support</h5>
                <a href="${pageContext.request.contextPath}/admin-help">Help Center</a>
                <a href="${pageContext.request.contextPath}/admin-privacy">Privacy Policy</a>
            </div>
            <div>
                <h5>Contact</h5>
                <a href="${pageContext.request.contextPath}/support-email">
                    <i class="bi bi-envelope"></i>
                    ${empty footerLawyer.email ? 'Not available' : footerLawyer.email}
                </a>
                <p><a href="tel:${footerLawyer.phone}" style="color:inherit;text-decoration:none;"><i class="bi bi-telephone-fill me-1"></i>${empty footerLawyer.phone ? 'Not available' : footerLawyer.phone}</a></p>
            </div>
        </div>
        <div class="footer-bottom">© 2026 CourtSync. All rights reserved.</div>
    </footer>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
const hearings = [<c:forEach var="h" items="${hearings}" varStatus="st">{id:${h.id},caseNumber:"${h.caseNumber}",clientName:"${h.clientName}",clientUsername:"${h.clientUsername}",court:"${h.court}",judge:"${h.judge}",courtroom:"${h.courtroom}",date:"${h.hearingDateTime}",hearingDate:"${h.hearingDate}",hearingTime:"${h.hearingTime}",status:"${h.status}",notes:"${h.notes}"}<c:if test="${!st.last}">,</c:if></c:forEach>];
let currentMonth = new Date();
function pad(n){return String(n).padStart(2,'0')}
function renderCalendar(){
 const y=currentMonth.getFullYear(), m=currentMonth.getMonth();
 const monthName=currentMonth.toLocaleString('en-US',{month:'long',year:'numeric'});
 document.getElementById('monthYearTitle').textContent=monthName; document.getElementById('monthTitle').textContent=monthName;
 const grid=document.getElementById('calendarGrid'); grid.innerHTML='';
 const first=new Date(y,m,1).getDay(), days=new Date(y,m+1,0).getDate();
 for(let i=0;i<first;i++){const e=document.createElement('div');e.className='calendar-day empty';grid.appendChild(e)}
 for(let d=1;d<=days;d++){const e=document.createElement('div');e.className='calendar-day';const ds=y+"-"+pad(m+1)+"-"+pad(d);e.innerHTML="<div class=\"day-number\">"+d+"</div>"; hearings.filter(h=>h.date && h.date.substring(0,10)===ds).forEach(h=>{const x=document.createElement('div');x.className='event-dot';x.title=h.caseNumber+' - '+h.clientName+' (Click to edit)';x.textContent=h.caseNumber;x.style.cursor='pointer';x.addEventListener('click',function(ev){ev.stopPropagation();openEditHearing(h.id);});e.appendChild(x)});grid.appendChild(e)}
 const now=new Date(); const today=hearings.filter(h=>h.date&&new Date(h.date).toDateString()===now.toDateString()).length;
 const weekEnd=new Date(now); weekEnd.setDate(now.getDate()+7); const week=hearings.filter(h=>h.date&&new Date(h.date)>=now&&new Date(h.date)<=weekEnd).length;
 const month=hearings.filter(h=>h.date&&new Date(h.date).getFullYear()===now.getFullYear()&&new Date(h.date).getMonth()===now.getMonth()).length;
 document.getElementById('todayCount').textContent=today;document.getElementById('weekCount').textContent=week;document.getElementById('monthCount').textContent=month;document.getElementById('totalCount').textContent=hearings.length;
 const list=document.getElementById('upcomingList'); const up=hearings.filter(h=>h.date&&new Date(h.date)>=now).slice(0,8); list.innerHTML=up.length?up.map(h=>'<div class="upcoming-item" style="position:relative;padding-right:52px"><strong>'+h.caseNumber+'</strong><br><span>'+h.clientName+'</span><br><small>'+new Date(h.date).toLocaleString()+' - '+h.court+'</small><button type="button" class="btn btn-sm btn-outline-dark" style="position:absolute;right:0;top:8px;border-radius:8px" onclick="openEditHearing('+h.id+')"><i class="bi bi-pencil-square"></i></button></div>').join(''):'<p class="text-muted text-center">No upcoming hearings</p>';
}
function prevMonth(){currentMonth.setMonth(currentMonth.getMonth()-1);renderCalendar()} function nextMonth(){currentMonth.setMonth(currentMonth.getMonth()+1);renderCalendar()}
function openEditHearing(id){
 const h=hearings.find(function(item){return String(item.id)===String(id);});
 if(!h){alert('Hearing not found. Please refresh the page.');return;}
 document.getElementById('editHearingId').value=h.id||'';
 document.getElementById('editCaseNumber').value=h.caseNumber||'';
 document.getElementById('editClientName').value=h.clientName||'';
 document.getElementById('editClientUsername').value=h.clientUsername||'';
 document.getElementById('editCourt').value=h.court||'';
 document.getElementById('editJudge').value=h.judge||'';
 document.getElementById('editCourtroom').value=h.courtroom||'';
 const dt=h.date||'';
 document.getElementById('editHearingDate').value=(h.hearingDate||dt.substring(0,10)||'').substring(0,10);
 document.getElementById('editHearingTime').value=(h.hearingTime||dt.substring(11,16)||'').substring(0,5);
 document.getElementById('editStatus').value=h.status||'Scheduled';
 document.getElementById('editNotes').value=h.notes||'';
 const m=getModal('editHearingModal'); if(m)m.show();
}
function getModal(id){
 const el=document.getElementById(id);
 if(!el||!window.bootstrap)return null;
 return bootstrap.Modal.getOrCreateInstance(el,{backdrop:false,keyboard:true,focus:true});
}
function cleanupModalBackdrop(){
 document.querySelectorAll('.modal-backdrop').forEach(b=>b.remove());
 document.body.classList.remove('modal-open');
 document.body.style.removeProperty('padding-right');
 document.body.style.removeProperty('overflow');
 document.body.style.removeProperty('position');
 document.body.style.removeProperty('height');
}
function openSendMsgModal(){const m=getModal('sendMsgModal');if(m)m.show();}
function openNotifications(){loadNotifications();const m=getModal('notifModal');if(m)m.show();}
function sendAdminMessage(){
 const client=document.getElementById('msgRecipientUsername')?.value?.trim();
 const message=document.getElementById('msgText')?.value?.trim();
 const important=document.getElementById('msgImp')?.checked||false;
 if(!client){alert('Please select a client.');return;}if(!message){alert('Please enter a message.');return;}
 fetch('${pageContext.request.contextPath}/admin/notification/send',{method:'POST',headers:{'Content-Type':'application/x-www-form-urlencoded'},body:new URLSearchParams({recipientRole:'client',recipientUsername:client,message:message,important:String(important)})})
 .then(r=>r.text()).then(v=>{if(v==='OK'){const m=bootstrap.Modal.getInstance(document.getElementById('sendMsgModal'));if(m)m.hide();setTimeout(cleanupModalBackdrop,250);alert('Alert sent successfully.');}else alert(v);}).catch(()=>alert('Unable to send alert.'));
}
function loadNotifications(){
 fetch('${pageContext.request.contextPath}/admin/notifications/sent').then(r=>r.json()).then(list=>{
  const box=document.getElementById('notifList');if(!box)return;
  box.innerHTML=list.length?list.map(n=>`<div class="p-3 mb-2 rounded border ${n.important?'border-warning':''}"><strong>${n.important?'Important Alert':'Alert'}</strong><div>${n.message}</div><small class="text-muted">To: ${n.recipientUsername||''} &nbsp; ${n.createdAt||''} <span class="cs-seen-ticks ${n.read?'seen':''}" title="${n.read?'Seen by client':'Sent — not seen yet'}"><i class="bi bi-check2-all"></i></span></small></div>`).join(''):'<p class="text-muted text-center">No alerts sent yet</p>';
  const badge=document.getElementById('notifBadge');if(badge){badge.textContent=list.length;badge.style.display=list.length?'inline-block':'none';}
 }).catch(()=>{});
}
document.addEventListener('DOMContentLoaded',()=>{loadNotifications();['sendMsgModal','notifModal'].forEach(id=>{const el=document.getElementById(id);if(el)el.addEventListener('hidden.bs.modal',()=>{cleanupModalBackdrop();setTimeout(cleanupModalBackdrop,100);});});});
renderCalendar();
</script>


<!-- CourtSync admin unread badge controller -->
<script>
(function(){
 function refreshAdminBadge(){fetch('${pageContext.request.contextPath}/admin/notifications/sent',{cache:'no-store'}).then(r=>r.ok?r.json():[]).then(list=>{const seen=Number(localStorage.getItem('courtSyncAdminNotifViewedId')||0);const count=list.filter(n=>Number(n.id||0)>seen).length;document.querySelectorAll('#adminNotifBadge,#notifBadge').forEach(b=>{b.textContent=count;b.style.display=count?'inline-block':'none';});}).catch(()=>{});}
 const oldOpen=window.openNotifications;
 window.openNotifications=function(){if(typeof oldOpen==='function')oldOpen();refreshAdminBadge();fetch('${pageContext.request.contextPath}/admin/notifications/sent',{cache:'no-store'}).then(r=>r.ok?r.json():[]).then(list=>{const max=Math.max(0,...list.map(n=>Number(n.id||0)));localStorage.setItem('courtSyncAdminNotifViewedId',String(max));refreshAdminBadge();}).catch(()=>{});};
 document.addEventListener('DOMContentLoaded',()=>{refreshAdminBadge();setInterval(refreshAdminBadge,3000);});
})();
</script>


<style id="courtSyncAdminAlertFinalStyle">
/* Final admin Send Alert appearance: preserve existing button size/padding. */

button[onclick="openSendMsgModal()"]{
    background:#F59E0B !important;
    border-color:#F59E0B !important;
    color:#0F172A !important;
}
button[onclick="openSendMsgModal()"]:hover{
    background:#F59E0B !important;
    border-color:#F59E0B !important;
    color:#0F172A !important;
}
#sendMsgModal .modal-header,
#adminProfileSendMsgModal .modal-header{
    background:#0F172A !important;
    color:#fff !important;
}
#sendMsgModal .modal-header .modal-title,
#adminProfileSendMsgModal .modal-header .modal-title{color:#fff !important;}
#sendMsgModal .modal-header .btn-close,
#adminProfileSendMsgModal .modal-header .btn-close{filter:brightness(0) invert(1);}
#sendMsgModal .modal-footer .btn-send-alert,
#adminProfileSendMsgModal .modal-footer .btn-send-alert{
    background:#F59E0B !important;
    border-color:#F59E0B !important;
    color:#0F172A !important;
}
#sendMsgModal .modal-footer .btn-send-alert:hover,
#adminProfileSendMsgModal .modal-footer .btn-send-alert:hover{
    background:#F59E0B !important;
    border-color:#F59E0B !important;
    color:#0F172A !important;
}
#courtSyncAdminSuccessToast{
    position:fixed;top:85px;right:24px;z-index:3000;display:none;
    min-width:280px;padding:14px 18px;border-radius:12px;
    color:#fff;font-weight:600;box-shadow:0 12px 30px rgba(15,23,42,.22);
}
</style>
<script>
(function(){
  function toast(message, ok){
    var t=document.getElementById('courtSyncAdminSuccessToast');
    if(!t){
      t=document.createElement('div');
      t.id='courtSyncAdminSuccessToast';
      document.body.appendChild(t);
    }
    t.style.background=ok?'#0f766e':'#b91c1c';
    t.textContent=message;
    t.style.display='block';
    clearTimeout(window.__courtSyncAdminToastTimer);
    window.__courtSyncAdminToastTimer=setTimeout(function(){t.style.display='none';},3000);
  }
  window.__courtSyncAdminAlertToast=toast;

  function removeAdminNotificationButtons(){
    document.querySelectorAll('button').forEach(function(btn){
      var txt=(btn.textContent||'').replace(/\s+/g,' ').trim();
      if(txt.indexOf('Send Alert')!==-1){
        var parent=btn.parentElement;
        if(parent){
          Array.prototype.slice.call(parent.querySelectorAll('button')).forEach(function(other){
            if(other!==btn && other.querySelector('.bi-bell')) other.remove();
          });
        }
      }
    });
  }

  function normalizeModal(){
    var modal=document.getElementById('sendMsgModal')||document.getElementById('adminProfileSendMsgModal');
    if(!modal) return;
    var header=modal.querySelector('.modal-header');
    if(header){
      header.style.background='#0F172A';
      header.style.color='#fff';
      var title=header.querySelector('.modal-title');
      if(title){title.innerHTML='<i class="bi bi-send me-2"></i>Send Alert';title.style.color='#fff';}
      var close=header.querySelector('.btn-close');
      if(close) close.classList.add('btn-close-white');
    }
    var recipient=modal.querySelector('#msgRecipientUsername,#adminProfileRecipientUsername');
    if(recipient){
      Array.prototype.slice.call(recipient.options).forEach(function(opt){
        if(opt.value==='all') opt.remove();
      });
    }
    var send=modal.querySelector('[onclick*="sendAdminMessage"],[onclick*="sendAdminProfileMessage"]');
    if(send){
      send.classList.add('btn-send-alert');
      send.classList.remove('btn-warning');
      send.textContent='Send Alert';
      send.style.background='#F59E0B';
      send.style.borderColor='#F59E0B';
      send.style.color='#0F172A';
    }
    modal.removeAttribute('data-bs-backdrop');
  }

  function postAlert(recipientId, messageId, importantId, modalId){
    var recipient=document.getElementById(recipientId);
    var message=document.getElementById(messageId);
    var important=document.getElementById(importantId);
    var c=recipient ? recipient.value.trim() : '';
    var m=message ? message.value.trim() : '';
    var imp=!!(important && important.checked);
    if(!c){toast('Please select a client.',false);return;}
    if(!m){toast('Please enter a message.',false);return;}
    fetch('${pageContext.request.contextPath}/admin/notification/send',{
      method:'POST',headers:{'Content-Type':'application/x-www-form-urlencoded; charset=UTF-8'},
      body:new URLSearchParams({recipientRole:'client',recipientUsername:c,message:m,important:String(imp)})
    }).then(function(r){return r.text();}).then(function(result){
      if(result==='OK'){
        if(message) message.value='';
        if(recipient) recipient.value='';
        if(important) important.checked=false;
        var modal=document.getElementById(modalId);
        if(modal && window.bootstrap) bootstrap.Modal.getOrCreateInstance(modal).hide();
        setTimeout(function(){
          document.querySelectorAll('.modal-backdrop').forEach(function(x){x.remove();});
          document.body.classList.remove('modal-open');
          document.body.style.removeProperty('overflow');
          document.body.style.removeProperty('padding-right');
        },250);
        toast('Alert sent successfully to the client.',true);
      }else if(result==='CLIENT_NOT_FOUND') toast('Selected client was not found.',false);
      else if(result==='UNAUTHORIZED') toast('Please login again.',false);
      else toast('Alert could not be sent.',false);
    }).catch(function(){toast('Unable to send alert.',false);});
  }

  function overrideSend(){
    if(document.getElementById('sendMsgModal')){
      window.sendAdminMessage=function(){postAlert('msgRecipientUsername','msgText','msgImp','sendMsgModal');};
    }
    if(document.getElementById('adminProfileSendMsgModal')){
      window.sendAdminProfileMessage=function(){postAlert('adminProfileRecipientUsername','adminProfileMsgText','adminProfileMsgImp','adminProfileSendMsgModal');};
    }
  }

  document.addEventListener('DOMContentLoaded',function(){
    removeAdminNotificationButtons();
    normalizeModal();
    overrideSend();
    var modal=document.getElementById('sendMsgModal')||document.getElementById('adminProfileSendMsgModal');
    if(modal) modal.addEventListener('shown.bs.modal',normalizeModal);
  });
})();
</script>


<!-- CourtSync FINAL ADMIN ALERT BEHAVIOUR: selected="selected" client only; no admin notification bell. -->
<style id="courtSyncFinalAdminAlertStyle">
/* Keep the existing Send Alert dimensions/padding; restore the yellow appearance. */
button[onclick*="openSendMsgModal"],
button[onclick*="sendAdminProfileMessage"]{
    background:#F59E0B !important;
    border-color:#F59E0B !important;
    color:#0F172A !important;
}
button[onclick*="openSendMsgModal"]:hover,
button[onclick*="sendAdminProfileMessage"]:hover{
    background:#F59E0B !important;
    border-color:#F59E0B !important;
    color:#0F172A !important;
}
#sendMsgModal .modal-footer .btn-send-alert,
#adminProfileSendMsgModal .modal-footer .btn-send-alert{
    background:#F59E0B !important;
    border-color:#F59E0B !important;
    color:#0F172A !important;
}
#courtSyncFinalAdminToast{
    position:fixed;top:85px;right:24px;z-index:4000;display:none;
    min-width:280px;padding:14px 18px;border-radius:12px;
    color:#fff;font-weight:600;box-shadow:0 12px 30px rgba(15,23,42,.22);
}
</style>
<script>
(function(){
  function finalAdminToast(message, success){
    var t=document.getElementById('courtSyncFinalAdminToast');
    if(!t){
      t=document.createElement('div');
      t.id='courtSyncFinalAdminToast';
      document.body.appendChild(t);
    }
    t.style.background=success?'#0f766e':'#b91c1c';
    t.textContent=message;
    t.style.display='block';
    clearTimeout(window.__courtSyncFinalAdminToastTimer);
    window.__courtSyncFinalAdminToastTimer=setTimeout(function(){t.style.display='none';},3000);
  }

  function cleanup(){
    document.querySelectorAll('.modal-backdrop').forEach(function(x){x.remove();});
    document.body.classList.remove('modal-open');
    document.body.style.removeProperty('overflow');
    document.body.style.removeProperty('padding-right');
  }

  function removeAllClients(select){
    if(!select) return;
    Array.prototype.slice.call(select.options).forEach(function(opt){
      if(String(opt.value).toLowerCase()==='all') opt.remove();
    });
  }

  function normalizeAdminAlert(){
    var modal=document.getElementById('sendMsgModal') || document.getElementById('adminProfileSendMsgModal');
    if(!modal) return;
    var recipient=modal.querySelector('#msgRecipientUsername,#adminProfileRecipientUsername');
    removeAllClients(recipient);

    var send=modal.querySelector('[onclick*="sendAdminMessage"],[onclick*="sendAdminProfileMessage"]');
    if(send){
      send.style.background='#F59E0B';
      send.style.borderColor='#F59E0B';
      send.style.color='#0F172A';
      send.classList.remove('btn-dark');
      send.classList.add('btn-send-alert');
    }

    /* The admin must not have a notification icon/count. */
    modal.querySelectorAll('[id*="notifBadge"],[id*="adminNotifBadge"]').forEach(function(x){x.remove();});
  }

  function sendToClient(recipientId,messageId,importantId,modalId){
    var recipient=document.getElementById(recipientId);
    var message=document.getElementById(messageId);
    var important=document.getElementById(importantId);
    var username=recipient ? String(recipient.value||'').trim() : '';
    var text=message ? String(message.value||'').trim() : '';
    var isImportant=!!(important && important.checked);

    removeAllClients(recipient);

    if(!username || username.toLowerCase()==='all'){
      finalAdminToast('Please select a client.',false);
      return;
    }
    if(!text){
      finalAdminToast('Please enter a message.',false);
      return;
    }

    fetch('${pageContext.request.contextPath}/admin/notification/send',{
      method:'POST',
      headers:{'Content-Type':'application/x-www-form-urlencoded; charset=UTF-8'},
      body:new URLSearchParams({
        recipientRole:'client',
        recipientUsername:username,
        message:text,
        important:String(isImportant)
      })
    })
    .then(function(r){return r.text();})
    .then(function(result){
      if(result==='OK'){
        if(message) message.value='';
        if(recipient) recipient.value='';
        if(important) important.checked=false;

        var modal=document.getElementById(modalId);
        if(modal && window.bootstrap){
          bootstrap.Modal.getOrCreateInstance(modal).hide();
        }
        setTimeout(cleanup,250);
        finalAdminToast('Alert sent successfully to the client.',true);
      }else if(result==='CLIENT_NOT_FOUND'){
        finalAdminToast('Selected client was not found.',false);
      }else if(result==='UNAUTHORIZED'){
        finalAdminToast('Please login again.',false);
      }else if(result==='RECIPIENT_REQUIRED'){
        finalAdminToast('Please select a client.',false);
      }else{
        finalAdminToast('Alert could not be sent.',false);
      }
    })
    .catch(function(){finalAdminToast('Unable to send alert.',false);});
  }

  window.sendAdminMessage=function(){
    sendToClient('msgRecipientUsername','msgText','msgImp','sendMsgModal');
  };

  window.sendAdminProfileMessage=function(){
    sendToClient('adminProfileRecipientUsername','adminProfileMsgText','adminProfileMsgImp','adminProfileSendMsgModal');
  };

  document.addEventListener('DOMContentLoaded',function(){
    normalizeAdminAlert();

    /* Remove only admin-side notification controls. Client notification controls are untouched. */
    document.querySelectorAll(
      '#adminNotifBadge,#notifBadge,#adminProfileNotifBadge,'+
      '[onclick="openNotifications()"],[onclick="openAdminNotifications()"]'
    ).forEach(function(x){x.remove();});

    var modal=document.getElementById('sendMsgModal') || document.getElementById('adminProfileSendMsgModal');
    if(modal){
      modal.addEventListener('show.bs.modal',normalizeAdminAlert);
      modal.addEventListener('shown.bs.modal',normalizeAdminAlert);
    }

    /* Remove the old "All Clients" option even if an older script recreates the list. */
    setInterval(function(){
      var m=document.getElementById('sendMsgModal') || document.getElementById('adminProfileSendMsgModal');
      if(m) normalizeAdminAlert();
    },1000);
  });
})();
</script>


<!-- CourtSync consistent Send Alert UI -->
<style id="courtSyncSendAlertPolish">
/* Same Send Alert button on every Admin page */
button[onclick*="openSendMsgModal"],
button[onclick*="openSendMsgModal()"],
button[onclick*="sendAdminProfileMessage"]{
    position:relative !important;
    display:inline-flex !important;
    align-items:center !important;
    justify-content:center !important;
    gap:9px !important;
    min-height:44px !important;
    padding:10px 20px !important;
    border:1px solid #F59E0B !important;
    border-radius:12px !important;
    background:linear-gradient(135deg,#FBBF24,#F59E0B) !important;
    color:#0F172A !important;
    font-weight:700 !important;
    letter-spacing:.1px !important;
    box-shadow:0 7px 18px rgba(245,158,11,.22) !important;
    overflow:hidden !important;
    transition:transform .22s ease,box-shadow .22s ease,filter .22s ease !important;
}
button[onclick*="openSendMsgModal"]::before,
button[onclick*="sendAdminProfileMessage"]::before{
    content:"";
    position:absolute;
    top:0;
    left:-120%;
    width:70%;
    height:100%;
    background:linear-gradient(90deg,transparent,rgba(255,255,255,.48),transparent);
    transform:skewX(-20deg);
    transition:left .55s ease;
}
button[onclick*="openSendMsgModal"]:hover,
button[onclick*="sendAdminProfileMessage"]:hover{
    transform:translateY(-2px) !important;
    box-shadow:0 12px 25px rgba(245,158,11,.34) !important;
    filter:saturate(1.08) !important;
}
button[onclick*="openSendMsgModal"]:hover::before,
button[onclick*="sendAdminProfileMessage"]:hover::before{left:145%;}
button[onclick*="openSendMsgModal"]:active,
button[onclick*="sendAdminProfileMessage"]:active{
    transform:translateY(0) scale(.97) !important;
    box-shadow:0 5px 12px rgba(245,158,11,.24) !important;
}
button[onclick*="openSendMsgModal"] .bi,
button[onclick*="sendAdminProfileMessage"] .bi{
    transition:transform .22s ease !important;
}
button[onclick*="openSendMsgModal"]:hover .bi,
button[onclick*="sendAdminProfileMessage"]:hover .bi{transform:translateX(2px) rotate(-7deg) !important;}

/* Send button inside modal */
#sendMsgModal .btn-send-alert,
#adminProfileSendMsgModal .btn-send-alert{
    position:relative !important;
    min-height:44px !important;
    padding:10px 22px !important;
    border:1px solid #F59E0B !important;
    border-radius:11px !important;
    background:linear-gradient(135deg,#FBBF24,#F59E0B) !important;
    color:#0F172A !important;
    font-weight:700 !important;
    box-shadow:0 7px 18px rgba(245,158,11,.20) !important;
    overflow:hidden !important;
    transition:transform .2s ease,box-shadow .2s ease,filter .2s ease !important;
}
#sendMsgModal .btn-send-alert:hover,
#adminProfileSendMsgModal .btn-send-alert:hover{
    transform:translateY(-2px) !important;
    box-shadow:0 11px 22px rgba(245,158,11,.32) !important;
    filter:saturate(1.08) !important;
}
#sendMsgModal .btn-send-alert:active,
#adminProfileSendMsgModal .btn-send-alert:active{transform:scale(.97) !important;}

/* Smooth modal opening */
#sendMsgModal.show .modal-dialog,
#adminProfileSendMsgModal.show .modal-dialog{
    animation:courtSyncAlertModalIn .24s ease-out both;
}
@keyframes courtSyncAlertModalIn{
    from{opacity:0;transform:translateY(-18px) scale(.97)}
    to{opacity:1;transform:translateY(0) scale(1)}
}
#sendMsgModal .modal-content,
#adminProfileSendMsgModal .modal-content{
    border:0 !important;
    border-radius:18px !important;
    overflow:hidden !important;
    box-shadow:0 24px 65px rgba(15,23,42,.28) !important;
}
#sendMsgModal .modal-header,
#adminProfileSendMsgModal .modal-header{
    background:linear-gradient(135deg,#0F172A,#1E293B) !important;
    color:#fff !important;
}
#sendMsgModal .modal-header .modal-title,
#adminProfileSendMsgModal .modal-header .modal-title{color:#fff !important;font-weight:700 !important;}
#sendMsgModal .form-control:focus,
#sendMsgModal .form-select:focus,
#adminProfileSendMsgModal .form-control:focus,
#adminProfileSendMsgModal .form-select:focus{
    border-color:#F59E0B !important;
    box-shadow:0 0 0 .2rem rgba(245,158,11,.16) !important;
}
@media(max-width:576px){
    button[onclick*="openSendMsgModal"],button[onclick*="sendAdminProfileMessage"]{padding:9px 14px !important;min-height:42px !important;}
}
</style>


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


<style id="courtSyncLawyerSentSeenStyle">
.cs-sent-message{
    border:1px solid #E2E8F0;
    border-radius:12px;
    padding:12px 14px;
    margin-bottom:10px;
    background:#fff;
}
.cs-sent-message-head{
    display:flex;
    justify-content:space-between;
    gap:10px;
    align-items:center;
}
.cs-sent-message-text{
    margin:7px 0 5px;
    color:#0F172A;
    word-break:break-word;
}
.cs-sent-message-meta{
    color:#64748B;
    font-size:12px;
}
.cs-seen-status{
    display:inline-flex;
    align-items:center;
    gap:3px;
    margin-left:6px;
    font-size:16px;
    font-weight:700;
    color:#94A3B8;
    vertical-align:middle;
}
.cs-seen-status.seen{color:#0B8DFF !important;}
.cs-seen-status i{line-height:1;}
</style>
<script>
(function(){
  const CTX='${pageContext.request.contextPath}';

  function safe(v){
    return String(v==null?'':v).replace(/[&<>"']/g,function(ch){
      return {'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[ch];
    });
  }

  function sentIcon(n){
    const seen=!!n.read;
    return '<span class="cs-seen-status '+(seen?'seen':'')+'" title="'+
      (seen?'Seen by client':'Sent — not seen yet')+'"><i class="bi bi-check2-all"></i></span>';
  }

  function renderLawyerSentMessages(list, boxId){
    const box=document.getElementById(boxId);
    if(!box) return;
    if(!Array.isArray(list) || !list.length){
      box.innerHTML='<p class="text-muted text-center">No messages sent yet</p>';
      return;
    }
    box.innerHTML=list.map(function(n){
      const recipient=n.recipientUsername || n.clientUsername || 'Client';
      return '<div class="cs-sent-message">'+
        '<div class="cs-sent-message-head">'+
          '<strong><i class="bi bi-person-fill me-1"></i>To: '+safe(recipient)+'</strong>'+
          sentIcon(n)+
        '</div>'+
        '<div class="cs-sent-message-text">'+safe(n.message || '')+'</div>'+
        '<div class="cs-sent-message-meta">'+safe(n.createdAt || '')+
          ' • '+(n.read?'Seen by client':'Sent')+'</div>'+
      '</div>';
    }).join('');
  }

  function fetchSent(){
    return fetch(CTX+'/lawyer/notifications/sent',{cache:'no-store'})
      .then(function(r){return r.ok?r.json():[];})
      .catch(function(){return [];});
  }

  function refreshSentUI(){
    fetchSent().then(function(list){
      ['notifList','adminProfileNotifList'].forEach(function(id){
        if(document.getElementById(id)) renderLawyerSentMessages(list,id);
      });

      const count=list.filter(function(n){return !n.read;}).length;
      document.querySelectorAll('#adminNotifBadge,#notifBadge').forEach(function(b){
        b.textContent=count;
        b.style.display=count?'inline-block':'none';
      });
    });
  }

  // Every lawyer/admin page uses the same sent-message list.
  window.courtSyncRefreshLawyerSent=refreshSentUI;

  const oldOpen=window.openNotifications;
  window.openNotifications=function(){
    refreshSentUI();
    const modal=document.getElementById('notifModal');
    if(modal && window.bootstrap){
      bootstrap.Modal.getOrCreateInstance(modal,{backdrop:false,keyboard:true}).show();
    } else if(typeof oldOpen==='function'){
      oldOpen();
      setTimeout(refreshSentUI,100);
    }
  };

  const oldAdminOpen=window.openAdminNotifications;
  window.openAdminNotifications=function(){
    refreshSentUI();
    const modal=document.getElementById('adminProfileNotifModal');
    if(modal && window.bootstrap){
      bootstrap.Modal.getOrCreateInstance(modal,{backdrop:false,keyboard:true}).show();
    } else if(typeof oldAdminOpen==='function'){
      oldAdminOpen();
      setTimeout(refreshSentUI,100);
    }
  };

  document.addEventListener('DOMContentLoaded',function(){
    refreshSentUI();
    // Keep the lawyer's sent-message seen/unseen status live on every page.
    setInterval(refreshSentUI,3000);
  });
})();
</script>


<div class="modal fade" id="lawyerNotificationHistoryModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-scrollable modal-lg">
    <div class="modal-content border-0 shadow-lg">
      <div class="modal-header" style="background:#0F172A;color:#fff">
        <h5 class="modal-title"><i class="bi bi-bell-fill me-2"></i>Notification History</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div id="lawyerNotificationHistoryList">
          <p class="text-muted text-center">Loading...</p>
        </div>
      </div>
    </div>
  </div>
</div>
<style>
.btn-lawyer-notification-history{background:#0F172A!important;border-color:#0F172A!important;color:#fff!important;}
.btn-lawyer-notification-history:hover{background:#1E293B!important;border-color:#1E293B!important;}
.cs-history-row{border:1px solid #E2E8F0;border-radius:12px;padding:13px 15px;margin-bottom:10px;background:#fff;}
.cs-history-top{display:flex;justify-content:space-between;align-items:center;gap:10px;}
.cs-history-msg{margin:7px 0;color:#0F172A;white-space:pre-wrap;word-break:break-word;}
.cs-history-meta{font-size:12px;color:#64748B;}
.cs-history-tick{font-size:17px;font-weight:700;color:#94A3B8;margin-left:5px;}
.cs-history-tick.seen{color:#0B8DFF;}
</style>
<script>
(function(){
 const ctx='${pageContext.request.contextPath}';
 function esc(v){return String(v==null?'':v).replace(/[&<>"']/g,function(c){
   return {'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c];
 });}
 window.loadLawyerNotificationHistory=function(){
   const box=document.getElementById('lawyerNotificationHistoryList');
   if(!box)return;
   fetch(ctx+'/lawyer/notifications/sent',{cache:'no-store'})
   .then(r=>r.ok?r.json():[])
   .then(list=>{
     if(!list.length){box.innerHTML='<p class="text-muted text-center">No messages sent yet</p>';return;}
     box.innerHTML=list.map(n=>{
       const seen=!!n.read;
       return '<div class="cs-history-row">'+
         '<div class="cs-history-top"><strong><i class="bi bi-person-fill me-1"></i>To: '+esc(n.recipientUsername||n.clientUsername||'Client')+'</strong>'+
         '<span class="cs-history-tick '+(seen?'seen':'')+'" title="'+(seen?'Client has seen this message':'Client has not seen this message yet')+'"><i class="bi bi-check2-all"></i></span></div>'+
         '<div class="cs-history-msg">'+esc(n.message||'')+'</div>'+
         '<div class="cs-history-meta">'+esc(n.createdAt||'')+' • '+(seen?'Seen':'Sent')+'</div>'+
       '</div>';
     }).join('');
   }).catch(()=>box.innerHTML='<p class="text-danger text-center">Unable to load notifications.</p>');
 };
 window.openLawyerNotificationHistory=function(){
   loadLawyerNotificationHistory();
   const el=document.getElementById('lawyerNotificationHistoryModal');
   if(el && window.bootstrap) bootstrap.Modal.getOrCreateInstance(el).show();
 };
 document.addEventListener('DOMContentLoaded',function(){
   // Refresh history while the lawyer remains on any page.
   setInterval(function(){
     if(document.getElementById('lawyerNotificationHistoryModal')?.classList.contains('show')){
       loadLawyerNotificationHistory();
     }
   },3000);
 });
})();
</script>


<style id="csLawyerNotificationHistoryV2">
.cs-wa-row{padding:13px 15px;margin-bottom:10px;border:1px solid #E2E8F0;border-radius:12px;background:#fff;}
.cs-wa-head{display:flex;align-items:center;justify-content:space-between;gap:10px;}
.cs-wa-message{margin-top:8px;white-space:pre-wrap;word-break:break-word;color:#0F172A;}
.cs-wa-meta{margin-top:6px;color:#64748B;font-size:12px;}
.cs-wa-ticks{font-size:18px;font-weight:700;color:#94A3B8;white-space:nowrap;}
.cs-wa-ticks.seen{color:#0B8DFF;}
</style>
<script>
(function(){
 const CTX='${pageContext.request.contextPath}';
 function esc(v){return String(v==null?'':v).replace(/[&<>"']/g,function(c){
   return {'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c];
 });}
 function renderLawyerMessages(list){
   const box=document.getElementById('notifList');
   if(!box)return;
   if(!Array.isArray(list)||!list.length){
     box.innerHTML='<p class="text-muted text-center">No messages sent yet</p>'; return;
   }
   box.innerHTML=list.slice().reverse().map(function(n){
     const seen=!!n.read;
     return '<div class="cs-wa-row">'+
       '<div class="cs-wa-head">'+
         '<strong><i class="bi bi-person-fill me-1"></i>To: '+esc(n.recipientUsername||n.clientUsername||'Client')+'</strong>'+
         '<span class="cs-wa-ticks '+(seen?'seen':'')+'" title="'+
           (seen?'Client saw this message':'Client has not seen this message yet')+'">'+
           '<i class="bi bi-check2-all"></i></span>'+
       '</div>'+
       '<div class="cs-wa-message">'+esc(n.message||'')+'</div>'+
       '<div class="cs-wa-meta">'+esc(n.createdAt||'')+' • '+(seen?'Seen':'Sent')+
       (n.important?' • Important':'')+'</div>'+
     '</div>';
   }).join('');
 }
 window.openNotifications=function(){
   fetch(CTX+'/lawyer/notifications/sent',{cache:'no-store'})
     .then(function(r){return r.ok?r.json():[];})
     .then(function(list){
       renderLawyerMessages(list);
       const modal=document.getElementById('notifModal');
       if(modal&&window.bootstrap){
         bootstrap.Modal.getOrCreateInstance(modal,{backdrop:true,keyboard:true,focus:true}).show();
       }
     }).catch(function(){});
 };
 window.openAdminNotifications=window.openNotifications;
 window.loadNotifications=function(){
   return fetch(CTX+'/lawyer/notifications/sent',{cache:'no-store'})
     .then(function(r){return r.ok?r.json():[];})
     .then(renderLawyerMessages);
 };
 window.loadAdminNotifications=window.loadNotifications;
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