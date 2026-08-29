<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>My Documents | CourtSync</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Space+Grotesk:wght@600;700&display=swap" rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: #f8fafc;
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
        }

        .sidebar {
            width: 260px;
            height: 100vh;
            position: fixed;
            left: 0;
            top: 0;
            background: #0f172a;
            padding: 24px 16px;
            display: flex;
            flex-direction: column;
            z-index: 1000;
        }

        .sidebar-header {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 0 8px;
            margin-bottom: 30px;
        }

        .logo-box {
            width: 42px;
            height: 42px;
            border-radius: 12px;
            background: linear-gradient(135deg,#f59e0b,#fcd34d);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #0f172a;
            font-size: 21px;
        }

        .brand-text {
            color: white;
            font-size: 21px;
            font-weight: 700;
        }

        .brand-text span {
            color: #f59e0b;
        }

        .sidebar-nav {
            display: flex;
            flex-direction: column;
            gap: 6px;
            flex: 1;
        }

        .nav-tab {
            text-decoration: none;
            color: #cbd5e1;
            padding: 12px 15px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 14px;
            font-weight: 600;
            transition: .25s;
        }

        .nav-tab i {
            font-size: 18px;
        }

        .nav-tab:hover {
            color: #f59e0b;
            background: rgba(245,158,11,.12);
            transform: translateX(3px);
        }

        .nav-tab.active {
            background: #f59e0b;
            color: #0f172a;
            box-shadow: 0 5px 15px rgba(245,158,11,.25);
        }

        .sidebar-footer {
            border-top: 1px solid #1e293b;
            padding-top: 16px;
        }

        .user-profile {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 8px;
            margin-bottom: 12px;
        }

        .user-avatar {
            width: 44px;
            height: 44px;
            border-radius: 12px;
            overflow: hidden;
            border: 2px solid #f59e0b;
            flex-shrink: 0;
        }

        .user-avatar img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .user-info h6 {
            color: white;
            font-size: 14px;
            margin-bottom: 2px;
        }

        .user-info p {
            color: #94a3b8;
            font-size: 12px;
            margin: 0;
        }

        .btn-logout {
            width: 100%;
            border: 1px solid rgba(239,68,68,.35);
            background: rgba(239,68,68,.12);
            color: #ef4444;
            border-radius: 10px;
            padding: 10px;
            font-weight: 600;
            cursor: pointer;
            transition: .25s;
        }

        .btn-logout:hover {
            background: #ef4444;
            color: white;
        }

        .main-content {
            margin-left: 260px;
            min-height: 100vh;
        }

        .topbar {
            height: 72px;
            background: white;
            border-bottom: 1px solid #e2e8f0;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 32px;
            position: sticky;
            top: 0;
            z-index: 900;
        }

        .topbar-title {
            font-size: 18px;
            font-weight: 700;
            color: #0f172a;
        }

        .icon-btn {
            width: 42px;
            height: 42px;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            background: white;
            color: #334155;
            cursor: pointer;
            position: relative;
            transition: .25s;
        }

        .icon-btn:hover {
            background: #f59e0b;
            color: white;
            transform: translateY(-2px);
        }

        .main-wrapper {
            max-width: 1450px;
            margin: auto;
            padding: 32px;
        }

        .content-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            margin-bottom: 28px;
        }

        .content-header h1 {
            font-size: 30px;
            color: #0f172a;
            margin-bottom: 5px;
        }

        .content-header p {
            color: #64748b;
            margin: 0;
            font-size: 14px;
        }

        .btn-upload {
            background: #0f172a;
            color: white;
            border: 0;
            border-radius: 12px;
            padding: 12px 20px;
            font-weight: 600;
            cursor: pointer;
            transition: .25s;
        }

        .btn-upload:hover {
            background: #f59e0b;
            color: #0f172a;
            transform: translateY(-2px);
        }

        .case-selector {
            background: white;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 20px;
            margin-bottom: 22px;
        }

        .case-selector h6 {
            color: #64748b;
            text-transform: uppercase;
            letter-spacing: .5px;
            font-size: 13px;
            margin-bottom: 14px;
        }

        .case-select {
            width: 100%;
            height: 48px;
            border: 1px solid #e2e8f0;
            border-radius: 11px;
            padding: 0 14px;
            background: white;
            font-weight: 500;
            color: #334155;
            margin-bottom: 14px;
        }

        .case-tabs {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }

        .case-tab {
            border: 2px solid #e2e8f0;
            background: white;
            border-radius: 10px;
            padding: 10px 18px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: .2s;
        }

        .case-tab:hover {
            border-color: #f59e0b;
        }

        .case-tab.active {
            background: #f59e0b;
            border-color: #f59e0b;
            color: #0f172a;
        }

        .filter-bar {
            background: white;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 18px;
            display: flex;
            gap: 14px;
            margin-bottom: 25px;
            flex-wrap: wrap;
        }

        .search-box {
            flex: 1;
            min-width: 250px;
            position: relative;
        }

        .search-box i {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #64748b;
        }

        .search-input {
            width: 100%;
            height: 48px;
            border: 1px solid #e2e8f0;
            border-radius: 11px;
            padding: 0 15px 0 43px;
            outline: none;
        }

        .search-input:focus {
            border-color: #f59e0b;
            box-shadow: 0 0 0 3px rgba(245,158,11,.12);
        }

        .filter-select {
            height: 48px;
            min-width: 160px;
            border: 1px solid #e2e8f0;
            border-radius: 11px;
            padding: 0 14px;
            background: white;
            cursor: pointer;
        }

        .documents-grid {
            display: grid;
            grid-template-columns: repeat(4, minmax(0,1fr));
            gap: 20px;
        }

        .doc-card {
            background: white;
            border: 1px solid #e2e8f0;
            border-radius: 18px;
            padding: 20px;
            min-height: 330px;
            height: 330px;
            display: flex;
            flex-direction: column;
            position: relative;
            overflow: hidden;
            transition: .3s;
        }

        .doc-card:hover {
            transform: translateY(-5px);
            border-color: #f59e0b;
            box-shadow: 0 15px 35px rgba(15,23,42,.10);
        }

        .doc-icon {
            width: 52px;
            height: 52px;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 25px;
            margin-bottom: 14px;
        }

        .doc-icon.pdf {
            background: #fee2e2;
            color: #dc2626;
        }

        .doc-icon.image {
            background: #dcfce7;
            color: #16a34a;
        }

        .doc-icon.word {
            background: #dbeafe;
            color: #2563eb;
        }

        .doc-icon.other {
            background: #fef3c7;
            color: #d97706;
        }

        .doc-badge {
            position: absolute;
            right: 16px;
            top: 18px;
            padding: 5px 9px;
            border-radius: 20px;
            font-size: 10px;
            font-weight: 700;
            background: #ecfdf5;
            color: #059669;
        }

        .doc-title {
            color: #0f172a;
            font-size: 16px;
            font-weight: 700;
            line-height: 1.35;
            margin-bottom: 7px;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .doc-type {
            color: #64748b;
            font-size: 12px;
            margin-bottom: 12px;
        }

        .doc-meta {
            display: flex;
            flex-direction: column;
            gap: 7px;
            margin-top: auto;
            margin-bottom: 15px;
        }

        .meta-item {
            color: #64748b;
            font-size: 11px;
            display: flex;
            align-items: center;
            gap: 7px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .meta-item i {
            color: #94a3b8;
            flex-shrink: 0;
        }

        .doc-actions {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 8px;
        }

        .btn-action {
            height: 40px;
            border-radius: 9px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            text-decoration: none;
            font-size: 12px;
            font-weight: 600;
            transition: .2s;
        }

        .btn-view {
            border: 1px solid #cbd5e1;
            color: #334155;
            background: white;
        }

        .btn-view:hover {
            background: #0f172a;
            color: white;
        }

        .btn-download {
            background: #f59e0b;
            color: #0f172a;
            border: 1px solid #f59e0b;
        }

        .btn-download:hover {
            background: #d97706;
            color: white;
        }

        .empty-card {
            grid-column: 1/-1;
            background: white;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 50px 20px;
            text-align: center;
        }

        .empty-card i {
            font-size: 45px;
            color: #cbd5e1;
            margin-bottom: 12px;
        }

        .empty-card h5 {
            color: #334155;
            margin-bottom: 7px;
        }

        .empty-card p {
            color: #64748b;
            margin: 0;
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

        .modal-content {
            border: 0;
            border-radius: 18px;
            overflow: hidden;
        }

        .modal-header {
            background: #0f172a;
            color: white;
        }

        .notification-item {
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            padding: 14px;
            margin-bottom: 10px;
        }

        .notification-item.important {
            border-color: #f59e0b;
            background: #fffbeb;
        }

        @media(max-width:1200px) {
            .documents-grid {
                grid-template-columns: repeat(3,1fr);
            }
        }

        @media(max-width:900px) {
            .sidebar {
                transform: translateX(-100%);
            }

            .sidebar.open {
                transform: translateX(0);
            }

            .main-content {
                margin-left: 0;
            }

            .documents-grid {
                grid-template-columns: repeat(2,1fr);
            }

            .footer-content {
                grid-template-columns: 1fr 1fr;
            }
        }

        @media(max-width:600px) {
            .main-wrapper {
                padding: 20px 14px;
            }

            .topbar {
                padding: 0 15px;
            }

            .content-header {
                align-items: flex-start;
                flex-direction: column;
            }

            .content-header h1 {
                font-size: 24px;
            }

            .documents-grid {
                grid-template-columns: 1fr;
            }

            .doc-card {
                height: 330px;
            }

            .footer-content {
                grid-template-columns: 1fr;
            }

            .filter-select {
                width: 100%;
            }

            .search-box {
                min-width: 100%;
            }
        }
        .mainn{
            animation:slideDown .7s ease;
        }



        @keyframes slideDown{
            0%{
                opacity:0;
                transform:translateY(8px);
            }
            100%{
                opacity:1;
                transform:translateY(0px);
            }
        }
    </style>

<style id="cs-notif-badge-style">
.cs-notif-badge{background:#F59E0B !important;color:#0F172A !important;font-weight:700;min-width:20px;}
</style>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/courtsync-responsive.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/courtsync-confirm.css">
    <script src="${pageContext.request.contextPath}/js/courtsync-24h.js"></script>
</head>

<body>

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

        <a href="${pageContext.request.contextPath}/clientdashr" class="nav-tab">
            <i class="bi bi-grid-1x2-fill"></i>
            Dashboard
        </a>

        <a href="${pageContext.request.contextPath}/clientcalr" class="nav-tab">
            <i class="bi bi-calendar-event"></i>
            Calendar
        </a>

        <a href="${pageContext.request.contextPath}/clientdocumentsr" class="nav-tab active">
            <i class="bi bi-file-earmark-text"></i>
            Documents
        </a>

        <a href="${pageContext.request.contextPath}/Clientprofile" class="nav-tab">
            <i class="bi bi-person"></i>
            My Profile
        </a>

    </nav>

    <div class="sidebar-footer">

        <div class="user-profile">

            <div class="user-avatar">

                <c:choose>

                    <c:when test="${not empty client.profileImageUrl}">
                        <img src="${client.profileImageUrl}" alt="Client">
                    </c:when>

                    <c:otherwise>
                        <img src="https://i.pravatar.cc/100?img=32" alt="Client">
                    </c:otherwise>

                </c:choose>

            </div>

            <div class="user-info">

                <h6>
                    <c:choose>
                        <c:when test="${not empty client.firstName}">
                            ${client.firstName} ${client.lastName}
                        </c:when>
                        <c:otherwise>
                            Client
                        </c:otherwise>
                    </c:choose>
                </h6>

                <p>Client</p>

            </div>

        </div>


        <a href="loginr" class="hii"> <button class="btn-logout">


            <i class="bi bi-box-arrow-right"></i>
            Logout

        </button></a>
    </div>

</aside>

<div class="main-content mainn">

    <div class="topbar ">

        <div class="topbar-title">
            My Documents
        </div>

        <button class="icon-btn position-relative" onclick="openNotifications()">

            <i class="bi bi-bell"></i>

            <span id="notifBadge"
                  style="display:none;position:absolute;right:-5px;top:-5px;background:#dc2626;color:white;border-radius:20px;padding:2px 6px;font-size:9px;">
                0
            </span>

        </button>

    </div>

    <main class="main-wrapper">

        <div class="content-header">

            <div>

                <h1>My Documents</h1>

                <p>
                    Access and download all case-related documents
                </p>

            </div>

        </div>

        <div class="case-selector">

            <h6>Select Case</h6>

            <select id="caseFilter" class="case-select">

                <option value="ALL">
                    All Documents
                </option>

                <c:forEach var="caseItem" items="${cases}">

                    <option value="${caseItem.caseNumber}">
                            ${caseItem.caseNumber}
                    </option>

                </c:forEach>

            </select>

            <div class="case-tabs">

                <button type="button"
                        class="case-tab active"
                        data-case="ALL">

                    All Documents

                </button>

                <c:forEach var="caseItem" items="${cases}">

                    <button type="button"
                            class="case-tab"
                            data-case="${caseItem.caseNumber}">

                            ${caseItem.caseNumber}

                    </button>

                </c:forEach>

            </div>

        </div>

        <div class="filter-bar">

            <div class="search-box">

                <i class="bi bi-search"></i>

                <input type="text"
                       id="documentSearch"
                       class="search-input"
                       placeholder="Search documents...">

            </div>

            <select id="typeFilter" class="filter-select">

                <option value="ALL">
                    All Types
                </option>

                <option value="Document">
                    Document
                </option>

                <option value="Notice">
                    Notice
                </option>

                <option value="Evidence">
                    Evidence
                </option>

                <option value="Petition">
                    Petition
                </option>

                <option value="Judgment">
                    Judgment
                </option>

                <option value="Affidavit">
                    Affidavit
                </option>

                <option value="Agreement">
                    Agreement
                </option>

                <option value="Other">
                    Other
                </option>

            </select>

            <select id="sortFilter" class="filter-select">

                <option value="recent">
                    Recent First
                </option>

                <option value="oldest">
                    Oldest First
                </option>

                <option value="name">
                    Name A-Z
                </option>

            </select>

        </div>

        <div class="documents-box mt-4" style="background:transparent;border:0;padding:0;box-shadow:none;">
            <div class="mb-3"><h5 class="mb-1">Documents by Category</h5><p class="text-muted mb-0" style="font-size:13px">Personal documents and documents for each case are kept separately.</p></div>

            <div class="mb-4">
                <h6 class="mb-2"><i class="bi bi-person-lines-fill me-1"></i>Personal Documents</h6>
                <div class="documents-grid">
                    <c:forEach var="doc" items="${documents}">
                        <c:if test="${empty doc.caseNumber}">
                            <div class="doc-card">
                                <span class="doc-badge">${empty doc.documentType ? 'Document' : doc.documentType}</span>
                                <div class="doc-icon other"><i class="bi bi-file-earmark-text"></i></div>
                                <h6 class="doc-title">${empty doc.title ? doc.fileName : doc.title}</h6>
                                <div class="doc-type">${empty doc.documentType ? 'Document' : doc.documentType}</div>
                                <div class="doc-meta"><span class="meta-item"><i class="bi bi-file-earmark"></i>${doc.fileName}</span><span class="meta-item"><i class="bi bi-calendar"></i>${doc.uploadedAt}</span><span class="meta-item"><i class="bi bi-person"></i>Personal Document</span></div>
                                <div class="doc-actions"><a href="${pageContext.request.contextPath}/document/view/${doc.id}" class="btn-action btn-view"><i class="bi bi-eye"></i>View</a><a href="${pageContext.request.contextPath}/document/download/${doc.id}" class="btn-action btn-download"><i class="bi bi-download"></i>Download</a></div>
                            </div>
                        </c:if>
                    </c:forEach>
                </div>
            </div>

            <c:forEach var="caseEntry" items="${documentsByCase}">
                <div class="mb-4">
                    <h6 class="mb-2"><i class="bi bi-briefcase me-1"></i>Case ${caseEntry.key}</h6>
                    <div class="documents-grid">
                        <c:forEach var="doc" items="${caseEntry.value}">
                            <div class="doc-card">
                                <span class="doc-badge">${empty doc.documentType ? 'Document' : doc.documentType}</span>
                                <div class="doc-icon other"><i class="bi bi-file-earmark-text"></i></div>
                                <h6 class="doc-title">${empty doc.title ? doc.fileName : doc.title}</h6>
                                <div class="doc-type">${empty doc.documentType ? 'Document' : doc.documentType}</div>
                                <div class="doc-meta"><span class="meta-item"><i class="bi bi-file-earmark"></i>${doc.fileName}</span><span class="meta-item"><i class="bi bi-calendar"></i>${doc.uploadedAt}</span><span class="meta-item"><i class="bi bi-briefcase"></i>Case: ${doc.caseNumber}</span></div>
                                <div class="doc-actions"><a href="${pageContext.request.contextPath}/document/view/${doc.id}" class="btn-action btn-view"><i class="bi bi-eye"></i>View</a><a href="${pageContext.request.contextPath}/document/download/${doc.id}" class="btn-action btn-download"><i class="bi bi-download"></i>Download</a></div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </c:forEach>

            <div class="mb-3"><h6 class="mb-2"><i class="bi bi-files me-1"></i>All Documents</h6></div>
        </div>

        <div class="documents-grid" id="documentsGrid">

            <c:choose>

                <c:when test="${not empty documents}">

                    <c:forEach var="doc" items="${documents}">

                        <c:set var="docTitle"
                               value="${empty doc.title ? doc.fileName : doc.title}"/>

                        <c:set var="docType"
                               value="${empty doc.documentType ? 'Document' : doc.documentType}"/>

                        <c:set var="docCase"
                               value="${empty doc.caseNumber ? 'ALL' : doc.caseNumber}"/>

                        <div class="doc-card document-item"
                             data-case="${docCase}"
                             data-type="${docType}"
                             data-title="${docTitle}"
                             data-file="${doc.fileName}"
                             data-date="${doc.uploadedAt}">

                            <span class="doc-badge">
                                    ${docType}
                            </span>

                            <c:choose>

                                <c:when test="${docType eq 'Evidence'}">

                                    <div class="doc-icon image">
                                        <i class="bi bi-image"></i>
                                    </div>

                                </c:when>

                                <c:when test="${docType eq 'Document'}">

                                    <div class="doc-icon word">
                                        <i class="bi bi-file-earmark-text"></i>
                                    </div>

                                </c:when>

                                <c:when test="${docType eq 'Notice'}">

                                    <div class="doc-icon pdf">
                                        <i class="bi bi-file-earmark-pdf"></i>
                                    </div>

                                </c:when>

                                <c:otherwise>

                                    <div class="doc-icon other">
                                        <i class="bi bi-file-earmark"></i>
                                    </div>

                                </c:otherwise>

                            </c:choose>

                            <h6 class="doc-title">
                                    ${docTitle}
                            </h6>

                            <div class="doc-type">
                                    ${docType}
                            </div>

                            <div class="doc-meta">

                                <span class="meta-item">

                                    <i class="bi bi-file-earmark"></i>

                                    ${doc.fileName}

                                </span>

                                <span class="meta-item">

                                    <i class="bi bi-calendar"></i>

                                    ${doc.uploadedAt}

                                </span>

                                <span class="meta-item">

                                    <i class="bi bi-briefcase"></i>

                                    ${docCase}

                                </span>

                            </div>

                            <div class="doc-actions">

                                <a href="${pageContext.request.contextPath}/document/view/${doc.id}"
                                   class="btn-action btn-view">

                                    <i class="bi bi-eye"></i>
                                    View

                                </a>

                                <a href="${pageContext.request.contextPath}/document/download/${doc.id}"
                                   class="btn-action btn-download">

                                    <i class="bi bi-download"></i>
                                    Download

                                </a>

                            </div>

                        </div>

                    </c:forEach>

                </c:when>

                <c:otherwise>

                    <div class="empty-card" id="emptyDocuments">

                        <i class="bi bi-folder2-open"></i>

                        <h5>
                            No documents found
                        </h5>

                        <p>
                            Your lawyer has not uploaded any documents yet.
                        </p>

                    </div>

                </c:otherwise>

            </c:choose>

        </div>

    </main>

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

<div class="modal fade" id="notifModal" tabindex="-1">

    <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">

        <div class="modal-content">

            <div class="modal-header">

                <h5 class="modal-title">

                    <i class="bi bi-bell-fill me-2"></i>
                    Notifications

                </h5>

                <button type="button"
                        class="btn-close btn-close-white"
                        data-bs-dismiss="modal">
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

<div class="position-fixed bottom-0 end-0 p-3">

    <div id="logoutToast"
         class="toast"
         role="alert">

        <div class="toast-header">

            <i class="bi bi-check-circle-fill text-success me-2"></i>

            <strong class="me-auto">
                CourtSync
            </strong>

            <button type="button"
                    class="btn-close"
                    data-bs-dismiss="toast">
            </button>

        </div>

        <div class="toast-body">
            Logged out successfully.
        </div>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    function filterDocuments() {

        var search =
            document.getElementById("documentSearch");

        var type =
            document.getElementById("typeFilter");

        var sort =
            document.getElementById("sortFilter");

        var caseFilter =
            document.getElementById("caseFilter");

        var grid =
            document.getElementById("documentsGrid");

        if (!grid) {
            return;
        }

        var query =
            search
                ? search.value.toLowerCase().trim()
                : "";

        var selectedType =
            type
                ? type.value
                : "ALL";

        var selectedCase =
            caseFilter
                ? caseFilter.value
                : "ALL";

        var cards =
            Array.from(
                grid.querySelectorAll(".document-item")
            );

        cards.forEach(function(card) {

            var title =
                (card.dataset.title || "").toLowerCase();

            var file =
                (card.dataset.file || "").toLowerCase();

            var cardType =
                card.dataset.type || "";

            var cardCase =
                card.dataset.case || "ALL";

            var searchMatch =
                query === "" ||
                title.includes(query) ||
                file.includes(query) ||
                cardType.toLowerCase().includes(query) ||
                cardCase.toLowerCase().includes(query);

            var typeMatch =
                selectedType === "ALL" ||
                cardType === selectedType;

            var caseMatch =
                selectedCase === "ALL" ||
                cardCase === selectedCase;

            card.style.display =
                searchMatch &&
                typeMatch &&
                caseMatch
                    ? ""
                    : "none";

        });

        var visible =
            cards.filter(function(card) {
                return card.style.display !== "none";
            });

        visible.sort(function(a,b) {

            if (!sort) {
                return 0;
            }

            if (sort.value === "name") {

                return (a.dataset.title || "")
                    .localeCompare(
                        b.dataset.title || ""
                    );

            }

            var dateA =
                new Date(a.dataset.date || 0);

            var dateB =
                new Date(b.dataset.date || 0);

            if (sort.value === "oldest") {
                return dateA - dateB;
            }

            return dateB - dateA;

        });

        visible.forEach(function(card) {
            grid.appendChild(card);
        });

        var empty =
            document.getElementById("filteredEmpty");

        if (empty) {
            empty.remove();
        }

        var hasVisible =
            visible.length > 0;

        if (!hasVisible && cards.length > 0) {

            var emptyBox =
                document.createElement("div");

            emptyBox.id =
                "filteredEmpty";

            emptyBox.className =
                "empty-card";

            emptyBox.innerHTML =
                '<i class="bi bi-search"></i>' +
                '<h5>No documents found</h5>' +
                '<p>No documents match your selection.</p>';

            grid.appendChild(emptyBox);

        }

    }

    document.addEventListener(
        "DOMContentLoaded",
        function() {

            var search =
                document.getElementById("documentSearch");

            var type =
                document.getElementById("typeFilter");

            var sort =
                document.getElementById("sortFilter");

            var caseFilter =
                document.getElementById("caseFilter");

            if (search) {
                search.addEventListener(
                    "input",
                    filterDocuments
                );
            }

            if (type) {
                type.addEventListener(
                    "change",
                    filterDocuments
                );
            }

            if (sort) {
                sort.addEventListener(
                    "change",
                    filterDocuments
                );
            }

            if (caseFilter) {

                caseFilter.addEventListener(
                    "change",
                    function() {

                        document
                            .querySelectorAll(".case-tab")
                            .forEach(function(tab) {

                                tab.classList.toggle(
                                    "active",
                                    tab.dataset.case ===
                                    caseFilter.value
                                );

                            });

                        filterDocuments();

                    }
                );

            }

            document
                .querySelectorAll(".case-tab")
                .forEach(function(tab) {

                    tab.addEventListener(
                        "click",
                        function() {

                            var selected = tab.dataset.case;

                            if (caseFilter) {
                                caseFilter.value =
                                    selected;
                            }

                            document
                                .querySelectorAll(".case-tab")
                                .forEach(function(x) {

                                    x.classList.remove(
                                        "active"
                                    );

                                });

                            tab.classList.add(
                                "active"
                            );

                            filterDocuments();

                        }
                    );

                });

            filterDocuments();

        }
    );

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


<script>
(function () {
    function applyDocumentFilters() {
        var search = (document.getElementById('documentSearch') || {}).value || '';
        var type = (document.getElementById('typeFilter') || {}).value || 'ALL';
        var caseValue = (document.getElementById('caseFilter') || {}).value || 'ALL';
        var sort = (document.getElementById('sortFilter') || {}).value || 'recent';

        search = search.toLowerCase().trim();

        var grid = document.getElementById('documentsGrid');
        if (!grid) return;

        var cards = Array.prototype.slice.call(grid.querySelectorAll('.document-item'));

        cards.forEach(function (card) {
            var title = (card.getAttribute('data-title') || '').toLowerCase();
            var file = (card.getAttribute('data-file') || '').toLowerCase();
            var docType = card.getAttribute('data-type') || 'Document';
            var docCase = card.getAttribute('data-case') || 'ALL';

            var matchesSearch = !search || title.indexOf(search) !== -1 || file.indexOf(search) !== -1;
            var matchesType = type === 'ALL' || docType === type;
            var matchesCase = caseValue === 'ALL' || docCase === caseValue;

            card.style.display = (matchesSearch && matchesType && matchesCase) ? '' : 'none';
        });

        cards.sort(function (a, b) {
            if (sort === 'name') {
                return (a.getAttribute('data-title') || '').localeCompare(b.getAttribute('data-title') || '');
            }

            var ad = new Date(a.getAttribute('data-date') || 0).getTime() || 0;
            var bd = new Date(b.getAttribute('data-date') || 0).getTime() || 0;

            return sort === 'oldest' ? ad - bd : bd - ad;
        });

        cards.forEach(function (card) { grid.appendChild(card); });
    }

    document.addEventListener('DOMContentLoaded', function () {
        ['documentSearch', 'typeFilter', 'caseFilter', 'sortFilter'].forEach(function (id) {
            var el = document.getElementById(id);
            if (el) el.addEventListener('input', applyDocumentFilters);
            if (el) el.addEventListener('change', applyDocumentFilters);
        });

        document.querySelectorAll('.case-tab').forEach(function (tab) {
            tab.addEventListener('click', function () {
                var select = document.getElementById('caseFilter');
                if (select) select.value = tab.getAttribute('data-case') || 'ALL';

                document.querySelectorAll('.case-tab').forEach(function (x) {
                    x.classList.remove('active');
                });
                tab.classList.add('active');
                applyDocumentFilters();
            });
        });

        applyDocumentFilters();
    });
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