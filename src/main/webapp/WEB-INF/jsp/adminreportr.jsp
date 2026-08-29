<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reports | CourtSync Pro</title>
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
            padding: 0
        }

        html {
            scroll-behavior: smooth
        }

        body {
            font-family: 'Inter', sans-serif;
            background: #F8FAFC;
            color: #334155;
            min-height: 100vh;
            overflow-x: hidden
        }

        h1,
        h2,
        h3,
        h4,
        h5,
        h6 {
            font-family: 'Space Grotesk', sans-serif;
            font-weight: 700
        }

        .sidebar {
            width: 260px;
            background: #0F172A;
            position: fixed;
            left: 0;
            top: 0;
            height: 100vh;
            padding: 24px 16px;
            z-index: 1000;
            box-shadow: 4px 0 20px rgba(0, 0, 0, .1);
            display: flex;
            flex-direction: column
        }

        .sidebar-header {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 32px;
            padding: 0 8px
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
            color: #0F172A
        }

        .brand-text {
            color: #fff;
            font-size: 20px;
            font-weight: 700
        }

        .brand-text span {
            color: #F59E0B
        }

        .sidebar-nav {
            display: flex;
            flex-direction: column;
            gap: 6px;
            flex: 1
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
            transition: .22s
        }

        .nav-tab i {
            font-size: 18px
        }

        .nav-tab:hover {
            background: rgba(245, 158, 11, .15);
            color: #F59E0B;
            transform: translateY(-2px)
        }

        .nav-tab.active {
            background: #F59E0B;
            color: #0F172A;
            box-shadow: 0 4px 12px rgba(245, 158, 11, .3)
        }

        .sidebar-footer {
            border-top: 1px solid #1E293B;
            padding-top: 16px
        }

        .user-profile {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 10px;
            margin-bottom: 12px
        }

        .user-avatar {
            width: 42px;
            height: 42px;
            border-radius: 12px;
            overflow: hidden;
            border: 2px solid #F59E0B;
            flex-shrink: 0
        }

        .user-avatar img {
            width: 100%;
            height: 100%;
            object-fit: cover
        }

        .user-info h6 {
            font-size: 14px;
            margin: 0;
            color: #fff
        }

        .user-info p {
            font-size: 12px;
            margin: 0;
            color: #94A3B8
        }

        .logout-link {
            text-decoration: none
        }

        .btn-logout {
            width: 100%;
            padding: 10px;
            background: rgba(239, 68, 68, .15);
            color: #EF4444;
            border: 1px solid rgba(239, 68, 68, .3);
            border-radius: 10px;
            font-weight: 600;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: .22s
        }

        .btn-logout:hover {
            background: #EF4444;
            color: #fff;
            transform: translateY(-2px)
        }

        .menu-toggle {
            display: none;
            position: fixed;
            top: 20px;
            left: 20px;
            z-index: 1100;
            background: #0F172A;
            color: #fff;
            border: none;
            width: 45px;
            height: 45px;
            border-radius: 12px;
            font-size: 22px
        }

        .main-content {
            margin-left: 260px;
            width: calc(100% - 260px);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            animation: pageIn .3s ease
        }

        .topbar {
            background: #fff;
            padding: 16px 32px;
            border-bottom: 1px solid #E2E8F0;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            z-index: 999
        }

        .topbar h4 {
            margin: 0;
            color: #0F172A
        }

        .main-wrapper {
            padding: 32px;
            max-width: 1400px;
            margin: 0 auto;
            width: 100%;
            flex: 1;
            animation: fadeUp .3s ease
        }

        .content-header {
            margin-bottom: 28px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            flex-wrap: wrap
        }

        .content-header h1 {
            font-size: 28px;
            color: #0F172A;
            margin-bottom: 4px
        }

        .content-header p {
            font-size: 14px;
            color: #64748B
        }

        .btn-primary {
            background: #0F172A;
            color: #fff;
            border: none;
            padding: 12px 20px;
            border-radius: 12px;
            font-size: 14px;
            font-weight: 600;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            cursor: pointer;
            transition: .22s
        }

        .btn-primary:hover {
            background: #F59E0B;
            color: #0F172A;
            transform: translateY(-2px)
        }

        .btn-secondary-outline {
            background: #fff;
            color: #0F172A;
            border: 2px solid #E2E8F0;
            padding: 10px 18px;
            border-radius: 12px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            cursor: pointer
        }

        .btn-secondary-outline:hover {
            background: #0F172A;
            color: #fff;
            border-color: #0F172A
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

        @keyframes pageIn {
            from {
                opacity: 0;
                transform: translateY(8px)
            }

            to {
                opacity: 1;
                transform: none
            }
        }

        @keyframes fadeUp {
            from {
                opacity: 0;
                transform: translateY(10px)
            }

            to {
                opacity: 1;
                transform: none
            }
        }

        @media(max-width:992px) {
            .sidebar {
                transform: translateX(-100%);
                transition: .3s
            }

            .sidebar.show {
                transform: translateX(0)
            }

            .main-content {
                margin-left: 0;
                width: 100%
            }

            .menu-toggle {
                display: block
            }

            .topbar {
                padding-left: 80px
            }

            .footer-content {
                grid-template-columns: repeat(2, 1fr)
            }
        }

        @media(max-width:576px) {
            .main-wrapper {
                padding: 18px 14px
            }

            .footer-content {
                grid-template-columns: 1fr;
                gap: 20px
            }

            .content-header h1 {
                font-size: 24px
            }
        }

        .report-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 20px;
            margin-bottom: 28px
        }

        .report-card,
        .chart-card,
        .documents-box {
            background: #fff;
            border: 1px solid #E2E8F0;
            border-radius: 16px;
            padding: 24px;
            box-shadow: 0 4px 15px rgba(15, 23, 42, .04);
            transition: .22s
        }

        .report-card:hover,
        .chart-card:hover,
        .documents-box:hover {
            transform: translateY(-3px);
            box-shadow: 0 14px 30px rgba(15, 23, 42, .09)
        }

        .report-icon {
            width: 56px;
            height: 56px;
            border-radius: 14px;
            background: #DBEAFE;
            color: #1E40AF;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 25px;
            margin-bottom: 16px
        }

        .report-card h5,
        .chart-card h5 {
            color: #0F172A;
            margin-bottom: 8px
        }

        .report-card p {
            font-size: 13px;
            color: #64748B;
            line-height: 1.6;
            margin-bottom: 15px
        }

        .report-stats {
            font-size: 12px;
            color: #64748B
        }

        .report-stats i {
            color: #F59E0B;
            margin-right: 5px
        }

        .chart-placeholder {
            height: 220px;
            border-radius: 12px;
            background: linear-gradient(135deg, #F8FAFC, #E2E8F0);
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: #64748B;
            padding: 20px
        }

        .document-card {
            height: 100%;
            border: 1px solid #E2E8F0;
            border-radius: 14px;
            padding: 16px;
            background: #F8FAFC;
            transition: .22s;
            display: flex;
            flex-direction: column
        }

        .document-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 22px rgba(15, 23, 42, .08)
        }

        .doc-title {
            font-weight: 700;
            color: #0F172A;
            word-break: break-word
        }

        .doc-meta {
            font-size: 12px;
            color: #64748B;
            margin-top: 10px;
            line-height: 1.7
        }

        .doc-actions {
            display: flex;
            gap: 8px;
            margin-top: auto;
            padding-top: 14px
        }

        .doc-actions a {
            flex: 1;
            text-align: center;
            font-size: 12px;
            font-weight: 600
        }

        .empty-docs {
            padding: 25px;
            text-align: center;
            color: #64748B;
            border: 1px dashed #CBD5E1;
            border-radius: 12px
        }
    
        .client-document-groups{display:flex;flex-direction:column;gap:18px}
        .client-doc-group{border:1px solid #E2E8F0;border-radius:16px;padding:18px;background:#fff}
        .client-doc-heading{display:flex;align-items:center;gap:12px;padding-bottom:14px;border-bottom:1px solid #E2E8F0}
        .client-doc-avatar{width:46px;height:46px;border-radius:12px;background:#FEF3C7;color:#D97706;overflow:hidden;display:flex;align-items:center;justify-content:center;font-size:20px;flex:0 0 46px}
        .client-doc-avatar img{width:100%;height:100%;object-fit:cover}
        .client-doc-heading h5{margin:0;color:#0F172A;font-size:16px}
        .client-doc-username{font-size:12px;color:#64748B;margin-top:3px}
        .client-doc-view{margin-left:auto;text-decoration:none;color:#0F172A;border:1px solid #E2E8F0;border-radius:10px;padding:8px 12px;font-size:12px;font-weight:700}
        .client-doc-view:hover{background:#F59E0B;border-color:#F59E0B}
        .client-doc-group .document-card{min-height:180px}
        @media(max-width:576px){.client-doc-heading{align-items:flex-start;flex-wrap:wrap}.client-doc-view{margin-left:58px}}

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

<body><button class="menu-toggle" onclick="document.querySelector('.sidebar').classList.toggle('show')"><i
        class="bi bi-list"></i></button>
<aside class="sidebar">
    <div class="sidebar-header">
        <div class="logo-box"><i class="bi bi-bank"></i></div>
        <div class="brand-text">Court<span>Sync</span></div>
    </div>
    <nav class="sidebar-nav"><a href="${pageContext.request.contextPath}/admindashr" class="nav-tab "><i
            class="bi bi-grid-1x2-fill"></i><span>Dashboard</span></a><a
            href="${pageContext.request.contextPath}/admincasesr" class="nav-tab "><i
            class="bi bi-briefcase-fill"></i><span>Cases</span></a><a
            href="${pageContext.request.contextPath}/adminclientr" class="nav-tab "><i
            class="bi bi-people-fill"></i><span>Clients</span></a><a
            href="${pageContext.request.contextPath}/admincalendarr" class="nav-tab "><i
            class="bi bi-calendar-week-fill"></i><span>Calendar</span></a><a
            href="${pageContext.request.contextPath}/adminreportr" class="nav-tab active"><i
            class="bi bi-bar-chart-fill"></i><span>Reports</span></a><a
            href="${pageContext.request.contextPath}/Adminprofile" class="nav-tab "><i
            class="bi bi-person-gear"></i><span>Profile Settings</span></a></nav>
    <div class="sidebar-footer">
        <div class="user-profile">
            <div class="user-avatar"><img
                    src="${empty lawyer.profileImageUrl ? 'https://i.pravatar.cc/100?img=12' : lawyer.profileImageUrl}"
                    alt="User"></div>
            <div class="user-info">
                <h6>${lawyer.firstName} ${lawyer.lastName}</h6>
                <p>Lawyer / Admin</p>
            </div>
        </div><a class="logout-link cs-logout" href="${pageContext.request.contextPath}/logout"><button type="button"
                                                                                              class="btn-logout"><i class="bi bi-box-arrow-right"></i> Logout</button></a>
    </div>
</aside>
<div class="main-content">
    <div class="topbar">
        <h4>Reports</h4>
        <div style="display:flex;align-items:center;gap:12px;">
            <button class="courtSync-send-alert-trigger btn-dark" type="button" onclick="openSendMsgModal()"><i class="bi bi-send"></i> Send Alert</button>
        </div>
    </div>
    <div class="main-wrapper">
        <div class="content-header">
            <div>
                <h1>Reports &amp; Analytics</h1>
                <p>Track your practice performance</p>
            </div>
            <div style="display:flex;gap:10px;flex-wrap:wrap"><button class="courtSync-send-alert-trigger btn-secondary-outline"
                                                                      type="button" onclick="openSendMsgModal()"><i class="bi bi-send"></i> Send
                Alert</button><button class="btn-primary" type="button" onclick="openUploadModal()"><i
                    class="bi bi-cloud-upload"></i> Upload Document</button><a class="btn-primary"
                                                                               href="${pageContext.request.contextPath}/admin/report/export"><i
                    class="bi bi-download"></i> Export Report</a></div>
        </div>
        <div class="report-grid">
            <div class="report-card">
                <div class="report-icon"><i class="bi bi-briefcase"></i></div>
                <h5>Case Summary</h5>
                <p>Overview of all cases by status, type, and timeline.</p>
                <div class="report-stats"><i class="bi bi-file-earmark-text"></i>${totalCases} Total Cases
                </div>
            </div>
            <div class="report-card">
                <div class="report-icon"><i class="bi bi-people"></i></div>
                <h5>Client Analysis</h5>
                <p>Client acquisition, retention, and case distribution.</p>
                <div class="report-stats"><i class="bi bi-person-check"></i>${totalClients} Total Clients
                </div>
            </div>
            <div class="report-card">
                <div class="report-icon"><i class="bi bi-calendar-event"></i></div>
                <h5>Hearing Report</h5>
                <p>Upcoming and completed hearings with outcomes.</p>
                <div class="report-stats"><i class="bi bi-clock-history"></i>${totalHearings} Total Hearings
                </div>
            </div>
            <div class="report-card">
                <div class="report-icon"><i class="bi bi-file-earmark-text"></i></div>
                <h5>Document Report</h5>
                <p>Uploaded documents linked to your clients.</p>
                <div class="report-stats"><i class="bi bi-files"></i>${totalDocuments} Total Documents</div>
            </div>
        </div>
        <div class="row g-3">
            <div class="col-lg-6">
                <div class="chart-card">
                    <h5>Case Distribution by Type</h5>
                    <div class="chart-placeholder"><i class="bi bi-pie-chart fs-1 me-2"></i> Case
                        distribution overview</div>
                </div>
            </div>
            <div class="col-lg-6">
                <div class="chart-card">
                    <h5>Monthly Case Trend</h5>
                    <div class="chart-placeholder"><i class="bi bi-bar-chart fs-1 me-2"></i> Monthly case
                        filing trend</div>
                </div>
            </div>
        </div>
        <div class="documents-box mt-4">
            <div class="d-flex justify-content-between align-items-center gap-3 flex-wrap">
                <div>
                    <h4 class="mb-1">Uploaded Documents</h4>
                    <p class="text-muted mb-0" style="font-size:13px">
                        Documents are grouped separately under the client they belong to.
                    </p>
                </div>
                <button class="btn-primary" type="button" onclick="openUploadModal()">
                    <i class="bi bi-cloud-upload"></i> Upload Document
                </button>
            </div>

            <div class="client-document-groups mt-3">
                <c:forEach var="client" items="${clients}">
                    <div class="client-doc-group">
                        <div class="client-doc-heading">
                            <div class="client-doc-avatar">
                                <c:choose>
                                    <c:when test="${not empty client.profileImageUrl}">
                                        <img src="${client.profileImageUrl}" alt="Client">
                                    </c:when>
                                    <c:otherwise>
                                        <i class="bi bi-person-fill"></i>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div>
                                <h5>
                                    ${client.firstName} ${client.lastName}
                                </h5>
                                <div class="client-doc-username">
                                    <i class="bi bi-person-badge"></i>
                                    Username: ${client.username}
                                </div>
                            </div>
                            <a class="client-doc-view"
                               href="${pageContext.request.contextPath}/adminclientview?id=${client.id}">
                                <i class="bi bi-person-vcard"></i> View Client
                            </a>
                        </div>

                        <c:set var="clientDocs" value="${documentsByClient[client.username]}"/>
                        <c:set var="clientCaseDocs" value="${documentsByClientCase[client.username]}"/>

                        <div class="mt-3">
                            <h6 class="mb-2"><i class="bi bi-person-lines-fill me-1"></i>Personal Documents</h6>
                            <div class="row g-3">
                                <c:forEach var="doc" items="${clientDocs}">
                                    <c:if test="${empty doc.caseNumber}">
                                        <div class="col-md-6 col-xl-4">
                                            <div class="document-card" style="position:relative;">
                                                <form method="post" action="${pageContext.request.contextPath}/admin/document/delete" style="position:absolute;top:10px;right:10px;margin:0;z-index:3" data-delete-message="Are you sure you want to delete this document?">
                                                    <input type="hidden" name="id" value="${doc.id}"><input type="hidden" name="clientUsername" value="${client.username}">
                                                    <button type="submit" class="btn btn-sm btn-outline-danger" style="width:32px;height:32px;padding:0;border-radius:50%;display:flex;align-items:center;justify-content:center" aria-label="Delete document" title="Delete document"><i class="bi bi-trash3"></i></button>
                                                </form>
                                                <div class="d-flex align-items-start gap-2" style="padding-right:40px;"><div style="width:42px;height:42px;flex:0 0 42px;border-radius:12px;background:#FEF3C7;color:#D97706;display:flex;align-items:center;justify-content:center"><i class="bi bi-file-earmark-text"></i></div><div><div class="doc-title">${empty doc.title ? doc.fileName : doc.title}</div><div class="doc-meta">${empty doc.documentType ? 'Document' : doc.documentType}</div></div></div>
                                                <div class="doc-meta">${doc.fileName}<br>Personal Document</div>
                                                <div class="doc-actions"><a class="btn btn-sm btn-outline-dark" href="${pageContext.request.contextPath}/document/view/${doc.id}"><i class="bi bi-eye"></i> View</a><a class="btn btn-sm btn-warning" href="${pageContext.request.contextPath}/document/download/${doc.id}"><i class="bi bi-download"></i> Download</a></div>
                                            </div>
                                        </div>
                                    </c:if>
                                </c:forEach>
                            </div>
                        </div>

                        <c:forEach var="caseEntry" items="${clientCaseDocs}">
                            <div class="mt-4">
                                <h6 class="mb-2"><i class="bi bi-briefcase me-1"></i>Case ${caseEntry.key}</h6>
                                <div class="row g-3">
                                    <c:forEach var="doc" items="${caseEntry.value}">
                                        <div class="col-md-6 col-xl-4">
                                            <div class="document-card" style="position:relative;">
                                                <form method="post" action="${pageContext.request.contextPath}/admin/document/delete" style="position:absolute;top:10px;right:10px;margin:0;z-index:3" data-delete-message="Are you sure you want to delete this document?">
                                                    <input type="hidden" name="id" value="${doc.id}"><input type="hidden" name="clientUsername" value="${client.username}">
                                                    <button type="submit" class="btn btn-sm btn-outline-danger" style="width:32px;height:32px;padding:0;border-radius:50%;display:flex;align-items:center;justify-content:center" aria-label="Delete document" title="Delete document"><i class="bi bi-trash3"></i></button>
                                                </form>
                                                <div class="d-flex align-items-start gap-2" style="padding-right:40px;"><div style="width:42px;height:42px;flex:0 0 42px;border-radius:12px;background:#FEF3C7;color:#D97706;display:flex;align-items:center;justify-content:center"><i class="bi bi-file-earmark-text"></i></div><div><div class="doc-title">${empty doc.title ? doc.fileName : doc.title}</div><div class="doc-meta">${empty doc.documentType ? 'Document' : doc.documentType}</div></div></div>
                                                <div class="doc-meta">${doc.fileName}<br>Case: ${doc.caseNumber}</div>
                                                <div class="doc-actions"><a class="btn btn-sm btn-outline-dark" href="${pageContext.request.contextPath}/document/view/${doc.id}"><i class="bi bi-eye"></i> View</a><a class="btn btn-sm btn-warning" href="${pageContext.request.contextPath}/document/download/${doc.id}"><i class="bi bi-download"></i> Download</a></div>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </div>
                        </c:forEach>

                        <div class="mt-4">
                            <h6 class="mb-2"><i class="bi bi-files me-1"></i>All Documents</h6>
                            <div class="row g-3">
                                <c:choose>
                                    <c:when test="${not empty clientDocs}">
                                        <c:forEach var="doc" items="${clientDocs}">
                                            <div class="col-md-6 col-xl-4">
                                                <div class="document-card" style="position:relative;">
                                                    <form method="post" action="${pageContext.request.contextPath}/admin/document/delete" style="position:absolute;top:10px;right:10px;margin:0;z-index:3" data-delete-message="Are you sure you want to delete this document?">
                                                        <input type="hidden" name="id" value="${doc.id}"><input type="hidden" name="clientUsername" value="${client.username}">
                                                        <button type="submit" class="btn btn-sm btn-outline-danger" style="width:32px;height:32px;padding:0;border-radius:50%;display:flex;align-items:center;justify-content:center" aria-label="Delete document" title="Delete document"><i class="bi bi-trash3"></i></button>
                                                    </form>
                                                    <div class="d-flex align-items-start gap-2" style="padding-right:40px;"><div style="width:42px;height:42px;flex:0 0 42px;border-radius:12px;background:#FEF3C7;color:#D97706;display:flex;align-items:center;justify-content:center"><i class="bi bi-file-earmark-text"></i></div><div><div class="doc-title">${empty doc.title ? doc.fileName : doc.title}</div><div class="doc-meta">${empty doc.documentType ? 'Document' : doc.documentType}</div></div></div>
                                                    <div class="doc-meta">${doc.fileName}<br><c:choose><c:when test="${empty doc.caseNumber}">Personal Document</c:when><c:otherwise>Case: ${doc.caseNumber}</c:otherwise></c:choose></div>
                                                    <div class="doc-actions"><a class="btn btn-sm btn-outline-dark" href="${pageContext.request.contextPath}/document/view/${doc.id}"><i class="bi bi-eye"></i> View</a><a class="btn btn-sm btn-warning" href="${pageContext.request.contextPath}/document/download/${doc.id}"><i class="bi bi-download"></i> Download</a></div>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise><div class="col-12"><div class="empty-docs"><i class="bi bi-folder2-open fs-2 d-block mb-2"></i>No documents for this client yet.</div></div></c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>
                </c:forEach>

                <c:if test="${empty clients}">
                    <div class="empty-docs">
                        <i class="bi bi-people fs-2 d-block mb-2"></i>
                        No clients available.
                    </div>
                </c:if>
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
<div class="modal fade" id="adminUploadModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="bi bi-cloud-upload me-2"></i>Upload Document for Client
                </h5><button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="post" action="${pageContext.request.contextPath}/admin/document/upload"
                  enctype="multipart/form-data" id="adminDocumentUploadForm" autocomplete="off">
                <div class="modal-body"><label class="form-label">Client</label><select
                        name="clientUsername" class="form-select mb-3" required="required">
                    <option value="">Select Client</option>
                    <c:forEach var="client" items="${clients}">
                        <option value="${client.username}">ID ${client.id} · ${client.firstName}
                                ${client.lastName} (${client.username})</option>
                    </c:forEach>
                </select><label class="form-label">Document Type</label>
                <input type="text" id="adminDocumentTypeSearch" class="form-control mb-2"
                       placeholder="Search document type..." autocomplete="off"
                       oninput="filterDocumentTypes('adminDocumentTypeSearch','adminDocumentType')">
                <select name="documentType" id="adminDocumentType" class="form-select mb-3" required="required">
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
                <label class="form-label">Document Category</label>
                <select id="adminDocumentScope" class="form-select mb-3" required="required">
                    <option value="personal" selected="selected">Personal Document</option>
                    <option value="case">Case Related Document</option>
                </select>
                <div id="adminCaseField" style="display:none;">
                    <label class="form-label">Select Case</label>
                    <select name="caseNumber" id="adminCaseNumber" class="form-select mb-3">
                        <option value="">Select Case</option>
                        <c:forEach var="caseItem" items="${cases}">
                            <option value="${caseItem.caseNumber}" data-client="${caseItem.clientUsername}">${caseItem.caseNumber} - ${caseItem.title}</option>
                        </c:forEach>
                    </select>
                    <div id="adminNoCasesHint" class="text-muted small mb-3" style="display:none;">
                        This client has no cases. Personal Document will be used instead.
                    </div>
                </div>
                <label class="form-label">Document Title</label><input type="text" name="title"
                                                                                class="form-control mb-3" required="required"><label class="form-label">File</label><input
                        type="file" name="file" class="form-control"
                        accept=".pdf,.doc,.docx,.jpg,.jpeg,.png" required="required"><small
                        class="text-muted d-block mt-2">PDF, DOC, DOCX, JPG or PNG.</small></div>
                <div class="modal-footer"><button type="button" class="btn btn-secondary"
                                                  data-bs-dismiss="modal">Cancel</button><button type="submit" class="btn btn-dark"><i
                        class="bi bi-cloud-arrow-up"></i> Upload</button></div>
            </form>
        </div>
    </div>
</div>
<div class="modal fade" id="notifModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-scrollable">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="bi bi-bell-fill me-2"></i>Notifications</h5><button
                    type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body" id="notifList">
                <p class="text-muted text-center">No notifications yet</p>
            </div>
        </div>
    </div>
</div>
<div class="modal fade" id="sendMsgModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="bi bi-send me-2"></i>Send Notification to Client</h5>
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
<div class="mb-3"><label class="form-label">Message</label><textarea id="msgText" class="form-control" rows="3" placeholder="Type your message..."></textarea></div><div class="form-check"><input class="form-check-input" type="checkbox" id="msgImp"><label class="form-check-label" for="msgImp">Mark as Important</label></div>
</div>
<div class="modal-footer"><button type="button" class="btn btn-secondary"
                                              data-bs-dismiss="modal">Cancel</button><button type="button" class="btn btn-dark"
                                                                                             onclick="sendAdminMessage()">Send Alert</button>
<button type="button" class="btn btn-dark btn-lawyer-notification-history ms-2"
        onclick="openLawyerNotificationHistory()" title="Notification History">
    <i class="bi bi-bell-fill me-1"></i> Notifications
</button>
</div>
        </div>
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
</script>
<script>function showModal(id) { const e = document.getElementById(id); if (e) bootstrap.Modal.getOrCreateInstance(e).show() } function openUploadModal() { showModal('adminUploadModal') } function openSendMsgModal() { showModal('sendMsgModal') } function openNotifications() { loadNotifications(); showModal('notifModal') } function sendAdminMessage() { const c = document.getElementById('msgRecipientUsername')?.value?.trim(), m = document.getElementById('msgText').value.trim(), i = document.getElementById('msgImp').checked; if (!c) { alert('Please select a client.'); return } if (!m) { alert('Please enter a message.'); return } fetch('${pageContext.request.contextPath}/admin/notification/send', { method: 'POST', headers: { 'Content-Type': 'application/x-www-form-urlencoded' }, body: new URLSearchParams({ recipientRole: 'client', recipientUsername: c, message: m, important: String(i) }) }).then(r => r.text()).then(v => { if (v === 'OK') { alert('Alert sent successfully.'); bootstrap.Modal.getInstance(document.getElementById('sendMsgModal'))?.hide(); document.getElementById('msgText').value = ''; document.getElementById('msgRecipientUsername').value = '' } else alert(v) }).catch(() => alert('Unable to send alert.')) } function loadNotifications() { fetch('${pageContext.request.contextPath}/admin/notifications/sent').then(r => r.ok ? r.json() : []).then(list => { const b = document.getElementById('notifList'); if (!b) return; b.innerHTML = list.length ? list.map(n => `<div class="p-3 mb-2 rounded border ${n.important ? 'border-warning' : ''}"><strong>${n.important ? 'Important Alert' : 'Alert'}</strong><div>${n.message || ''}</div><small class="text-muted">To: ${n.recipientUsername || 'All Clients'} • ${n.createdAt || ''}</small></div>`).join('') : '<p class="text-muted text-center">No alerts sent yet</p>' }).catch(() => { }) }</script>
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
  var clientSelect = document.querySelector('#adminDocumentUploadForm select[name="clientUsername"]');
  var scopeSelect = document.getElementById('adminDocumentScope');
  var caseField = document.getElementById('adminCaseField');
  var caseSelect = document.getElementById('adminCaseNumber');
  var noCasesHint = document.getElementById('adminNoCasesHint');
  if(!clientSelect || !scopeSelect || !caseField || !caseSelect) return;

  var allCaseOptions = Array.prototype.slice.call(caseSelect.options).filter(function(o){ return o.value !== ''; });

  function refreshCases(){
    var username = (clientSelect.value || '').trim().toLowerCase();
    caseSelect.innerHTML = '<option value="">Select Case</option>';
    var matches = allCaseOptions.filter(function(opt){
      return username && (opt.getAttribute('data-client') || '').trim().toLowerCase() === username;
    });
    matches.forEach(function(opt){ caseSelect.appendChild(opt.cloneNode(true)); });
    noCasesHint.style.display = matches.length ? 'none' : 'block';
    if(!matches.length){
      scopeSelect.value = 'personal';
      caseField.style.display = 'none';
      caseSelect.required = false;
      caseSelect.value = '';
    }
  }

  function refreshScope(){
    var isCase = scopeSelect.value === 'case';
    if(isCase){
      refreshCases();
      var hasCases = caseSelect.options.length > 1;
      caseField.style.display = 'block';
      caseSelect.required = hasCases;
      if(!hasCases) scopeSelect.value = 'personal';
    }else{
      caseField.style.display = 'none';
      caseSelect.required = false;
      caseSelect.value = '';
    }
  }

  clientSelect.addEventListener('change', function(){
    refreshCases();
    refreshScope();
  });
  scopeSelect.addEventListener('change', refreshScope);

  var form = document.getElementById('adminDocumentUploadForm');
  if(form){
    form.addEventListener('submit', function(e){
      if(scopeSelect.value === 'case' && !caseSelect.value){
        e.preventDefault();
        alert('Please select a case for a Case Related Document.');
      }
      if(scopeSelect.value === 'personal') caseSelect.value = '';
    });
  }

  refreshCases();
  refreshScope();
})();
</script>
<script>(function(){function clearUpload(){var f=document.getElementById("adminDocumentUploadForm");if(f)f.reset();var s=document.getElementById("adminDocumentTypeSearch");if(s)s.value="";}window.addEventListener("pageshow",clearUpload);document.addEventListener("DOMContentLoaded",function(){clearUpload();var modal=document.getElementById("adminUploadModal");if(modal)modal.addEventListener("show.bs.modal",clearUpload);});})();</script>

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

</html>f