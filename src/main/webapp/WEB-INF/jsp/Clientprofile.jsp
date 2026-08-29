<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>My Profile | CourtSync</title>

    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css" rel="stylesheet">

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Space+Grotesk:wght@600;700&display=swap" rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-icons/1.11.3/font/bootstrap-icons.min.css">

    <style>

        *{
            box-sizing:border-box;
            margin:0;
            padding:0;
        }

        body{
            font-family:'Inter',sans-serif;
            background:#F8FAFC;
            color:#334155;
            min-height:100vh;
        }

        .sidebar{
            width:260px;
            background:#0F172A;
            position:fixed;
            left:0;
            top:0;
            height:100vh;
            padding:24px 16px;
            z-index:1000;
            display:flex;
            flex-direction:column;
            box-shadow:4px 0 20px rgba(0,0,0,.1);
        }

        .sidebar-header{
            display:flex;
            align-items:center;
            gap:12px;
            margin-bottom:32px;
            padding:0 8px;
        }

        .logo-box{
            width:42px;
            height:42px;
            background:linear-gradient(135deg,#F59E0B,#FCD34D);
            border-radius:12px;
            display:flex;
            align-items:center;
            justify-content:center;
            font-size:20px;
            color:#0F172A;
        }

        .brand-text{
            color:white;
            font-size:20px;
            font-weight:700;
        }

        .brand-text span{
            color:#F59E0B;
        }

        .sidebar-nav{
            display:flex;
            flex-direction:column;
            gap:6px;
            flex:1;
        }

        .nav-tab{
            display:flex;
            align-items:center;
            gap:12px;
            padding:12px 16px;
            color:#CBD5E1;
            text-decoration:none;
            border-radius:12px;
            font-size:14px;
            font-weight:500;
            transition:.25s;
        }

        .nav-tab i{
            font-size:18px;
        }

        .nav-tab:hover{
            background:rgba(245,158,11,.15);
            color:#F59E0B;
        }

        .nav-tab.active{
            background:#F59E0B !important;
            color:#0F172A !important;
            box-shadow:0 4px 12px rgba(245,158,11,.4);
        }

        .sidebar-footer{
            border-top:1px solid #1E293B;
            padding-top:16px;
        }

        .user-profile{
            display:flex;
            align-items:center;
            gap:10px;
            padding:10px;
            margin-bottom:12px;
        }

        .user-avatar{
            width:42px;
            height:42px;
            border-radius:12px;
            overflow:hidden;
            border:2px solid #F59E0B;
        }

        .user-avatar img{
            width:100%;
            height:100%;
            object-fit:cover;
        }

        .user-info h6{
            font-size:14px;
            margin:0;
            color:white;
        }

        .user-info p{
            font-size:12px;
            margin:2px 0 0;
            color:#94A3B8;
        }

        .btn-logout{
            width:100%;
            padding:10px;
            background:rgba(239,68,68,.15);
            color:#EF4444;
            border:1px solid rgba(239,68,68,.3);
            border-radius:10px;
            font-weight:600;
            display:flex;
            align-items:center;
            justify-content:center;
            gap:8px;
            cursor:pointer;
        }

        .btn-logout:hover{
            background:#EF4444;
            color:white;
        }

        .menu-toggle{
            display:none;
            position:fixed;
            top:18px;
            left:18px;
            z-index:1100;
            background:#0F172A;
            color:white;
            border:none;
            width:45px;
            height:45px;
            border-radius:12px;
            font-size:22px;
        }

        .main-content{
            margin-left:260px;
            width:calc(100% - 260px);
            min-height:100vh;
        }

        .topbar{
            background:white;
            padding:16px 32px;
            border-bottom:1px solid #E2E8F0;
            display:flex;
            justify-content:space-between;
            align-items:center;
            position:sticky;
            top:0;
            z-index:999;
        }

        .topbar-title h4{
            margin:0;
            color:#0F172A;
        }

        .topbar-title p{
            margin:3px 0 0;
            font-size:12px;
            color:#64748B;
        }

        .icon-btn{
            width:42px;
            height:42px;
            border-radius:12px;
            background:#F8FAFC;
            border:1px solid #E2E8F0;
            display:flex;
            align-items:center;
            justify-content:center;
            font-size:18px;
            color:#0F172A;
            cursor:pointer;
        }

        .icon-btn:hover{
            background:#F59E0B;
            color:white;
        }

        .main-wrapper{
            padding:32px;
            max-width:1100px;
            margin:auto;
        }

        .page-header{
            margin-bottom:24px;
        }

        .page-header h1{
            color:#0F172A;
            font-family:'Space Grotesk',sans-serif;
            font-size:28px;
            margin-bottom:5px;
        }

        .page-header p{
            color:#64748B;
            font-size:14px;
        }

        .profile-header{
            background:#0F172A;
            border-radius:18px;
            padding:28px;
            color:white;
            display:flex;
            align-items:center;
            gap:24px;
            margin-bottom:24px;
        }

        .profile-big-img{
            width:100px;
            height:100px;
            border-radius:50%;
            object-fit:cover;
            border:4px solid #F59E0B;
        }

        .profile-header h2{
            font-family:'Space Grotesk',sans-serif;
            margin:0 0 5px;
        }

        .profile-header p{
            margin:0;
            color:#CBD5E1;
            font-size:14px;
        }

        .client-badge{
            display:inline-block;
            margin-top:10px;
            background:#F59E0B;
            color:#0F172A;
            padding:5px 13px;
            border-radius:20px;
            font-size:12px;
            font-weight:700;
        }

        .profile-card{
            background:white;
            border:1px solid #E2E8F0;
            border-radius:16px;
            padding:28px;
            margin-bottom:24px;
        }

        .card-title{
            display:flex;
            justify-content:space-between;
            align-items:center;
            margin-bottom:24px;
        }

        .card-title h3{
            font-family:'Space Grotesk',sans-serif;
            color:#0F172A;
            margin:0;
            font-size:20px;
        }

        .card-title p{
            color:#64748B;
            font-size:13px;
            margin:4px 0 0;
        }

        .form-label{
            font-weight:600;
            color:#0F172A;
            font-size:13px;
        }

        .form-control{
            border-radius:10px;
            padding:12px 14px;
            border:1px solid #CBD5E1;
            font-size:14px;
        }

        .form-control:focus{
            border-color:#F59E0B;
            box-shadow:0 0 0 3px rgba(245,158,11,.15);
        }

        .form-control:disabled{
            background:#F8FAFC;
            color:#475569;
        }

        .btn-edit{
            background:#0F172A;
            color:white;
            border:none;
            padding:10px 18px;
            border-radius:10px;
            font-weight:600;
            cursor:pointer;
        }

        .btn-edit:hover{
            background:#F59E0B;
            color:#0F172A;
        }

        .btn-save{
            background:#F59E0B;
            color:#0F172A;
            border:none;
            padding:11px 22px;
            border-radius:10px;
            font-weight:700;
            cursor:pointer;
        }

        .btn-save:hover{
            background:#0F172A;
            color:white;
        }

        .btn-cancel{
            background:white;
            color:#0F172A;
            border:1px solid #CBD5E1;
            padding:11px 22px;
            border-radius:10px;
            font-weight:600;
            cursor:pointer;
        }

        .photo-section{
            display:flex;
            align-items:center;
            gap:20px;
            margin-bottom:24px;
        }

        .photo-preview{
            width:100px;
            height:100px;
            border-radius:50%;
            object-fit:cover;
            border:3px solid #F59E0B;
        }

        .security-icon{
            width:50px;
            height:50px;
            border-radius:12px;
            background:#FEF3C7;
            color:#D97706;
            display:flex;
            align-items:center;
            justify-content:center;
            font-size:22px;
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

        @media(max-width:992px){

            .sidebar{
                transform:translateX(-100%);
            }

            .sidebar.show{
                transform:translateX(0);
            }

            .main-content{
                margin-left:0;
                width:100%;
            }

            .menu-toggle{
                display:block;
            }

            .main-wrapper{
                padding:20px 16px;
            }

            .footer-content{
                grid-template-columns:repeat(2,1fr);
            }

        }

        @media(max-width:576px){

            .profile-header{
                flex-direction:column;
                text-align:center;
            }

            .footer-content{
                grid-template-columns:1fr;
            }

            .topbar{
                padding:16px 20px;
            }

        }

    
        /* CourtSync smooth interaction polish */
        .main-content{animation:csPageIn .35s ease both;}
        .nav-tab,.btn-primary,.btn-secondary,.btn-logout,.btn-action,.btn-upload,.icon-btn,.client-card,.case-card,.stat-card,.report-card,.document-item,.lawyer-card,.profile-card,.calendar-card,.footer a{transition:transform .22s ease,box-shadow .22s ease,background-color .22s ease,opacity .22s ease;}
        .nav-tab:hover,.btn-primary:hover,.btn-action:hover,.btn-upload:hover,.icon-btn:hover,.client-card:hover,.case-card:hover,.stat-card:hover,.report-card:hover,.document-item:hover,.lawyer-card:hover,.profile-card:hover,.calendar-card:hover{transform:translateY(-3px);}
        .btn-primary:active,.btn-action:active,.btn-upload:active,.icon-btn:active,.nav-tab:active{transform:scale(.97);}
        @keyframes csPageIn{from{opacity:0;transform:translateY(8px)}to{opacity:1;transform:none}}

        .btn-reset-password{margin-top:14px;border:1px solid #CBD5E1;background:#fff;color:#0F172A;border-radius:10px;padding:10px 14px;font-weight:600;cursor:pointer;transition:.2s;}
        .btn-reset-password:hover{border-color:#F59E0B;color:#B45309;background:#FFFBEB;}
        .cs-reset-overlay{display:none;position:fixed;inset:0;background:rgba(15,23,42,.48);z-index:5000;align-items:center;justify-content:center;padding:20px;}
        .cs-reset-overlay.show{display:flex;}
        .cs-reset-modal{width:min(520px,100%);background:#fff;border-radius:18px;box-shadow:0 24px 70px rgba(15,23,42,.25);overflow:hidden;}
        .cs-reset-head{display:flex;justify-content:space-between;align-items:center;padding:18px 22px;background:#0F172A;color:#fff;}
        .cs-reset-head h5{margin:0;font-weight:700;}
        .cs-reset-close{border:0;background:transparent;color:#fff;font-size:22px;cursor:pointer;}
        .cs-reset-body{padding:22px;}
        .cs-reset-step{display:none;}
        .cs-reset-step.active{display:block;}
        .cs-reset-msg{display:none;border-radius:10px;padding:10px 12px;margin-bottom:14px;font-size:14px;}
        .cs-reset-msg.success{display:block;background:#DCFCE7;color:#166534;}
        .cs-reset-msg.error{display:block;background:#FEE2E2;color:#991B1B;}
        .cs-reset-actions{display:flex;gap:10px;justify-content:flex-end;margin-top:16px;}
        .cs-reset-primary{border:0;background:#0F172A;color:#fff;border-radius:10px;padding:10px 16px;font-weight:600;cursor:pointer;}
        .cs-reset-primary:hover{background:#F59E0B;color:#0F172A;}
        .cs-reset-secondary{border:1px solid #CBD5E1;background:#fff;color:#334155;border-radius:10px;padding:10px 16px;font-weight:600;cursor:pointer;}
        .cs-reset-note{font-size:13px;color:#64748B;margin-top:8px;line-height:1.5;}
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

        <a href="clientdashr" class="nav-tab">
            <i class="bi bi-grid-1x2-fill"></i>
            <span>Dashboard</span>
        </a>

        <a href="clientcalr" class="nav-tab">
            <i class="bi bi-calendar-week-fill"></i>
            <span>Calendar</span>
        </a>

        <a href="clientdocumentsr" class="nav-tab">
            <i class="bi bi-file-earmark-text"></i>
            <span>Documents</span>
        </a>

        <a href="Clientprofile" class="nav-tab active">
            <i class="bi bi-person-fill"></i>
            <span>My Profile</span>
        </a>

    </nav>

    <div class="sidebar-footer">

        <div class="user-profile">

            <div class="user-avatar">

                <img id="sideClientImg"
                     src="${empty client.profileImageUrl ? 'https://i.pravatar.cc/100?img=32' : client.profileImageUrl}"
                     alt="Client">

            </div>

            <div class="user-info">

                <h6 id="clientNameSidebar">
                    ${client.firstName} ${client.lastName}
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

<div class="main-content">

    <div class="topbar">

        <div class="topbar-title">

            <h4>
                My Profile
            </h4>

            <p>
                Manage your CourtSync account
            </p>

        </div>

        <div style="display:flex;align-items:center;gap:12px;">
            <button type="button" class="icon-btn position-relative" onclick="openNotifications()" title="Notifications">
                <i class="bi bi-bell"></i>
                <span id="clientNotifBadge" class="position-absolute top-0 start-100 translate-middle badge rounded-pill cs-notif-badge" style="display:none;font-size:10px;">0</span>
            </button>
            <a href="${pageContext.request.contextPath}/logout" class="hii cs-logout"><button class="btn-logout" ><i class="bi bi-box-arrow-right"></i> Logout</button></a>
        </div>

    </div>

    <div class="main-wrapper">

        <div class="page-header">

            <h1>
                Profile
            </h1>

            <p>
                View and manage your personal information
            </p>

        </div>

        <div class="profile-header">

            <img id="profileBigImg"
                 class="profile-big-img"
                 src="${empty client.profileImageUrl ? 'https://i.pravatar.cc/100?img=32' : client.profileImageUrl}"
                 alt="Client">

            <div>

                <h2 id="profileDisplayName">
                    ${client.firstName} ${client.lastName}
                </h2>

                <p id="profileDisplayEmail">
                    ${client.email}
                </p>
                <p style="margin-top:4px;color:#94A3B8;font-size:13px;">
                    Username: <strong style="color:#F8FAFC;">${client.username}</strong>
                </p>

                <span class="client-badge">
                    <i class="bi bi-person-check-fill"></i>
                    CLIENT
                </span>

            </div>

        </div>

        <div class="profile-card">

            <div class="card-title">

                <div>

                    <h3>
                        Profile Information
                    </h3>

                    <p>
                        Update your personal details
                    </p>

                </div>

                <button
                        class="btn-edit"
                        id="editBtn"
                        onclick="enableEdit()">

                    <i class="bi bi-pencil"></i>
                    Edit

                </button>

            </div>

            <form autocomplete="off" id="profileForm" method="post" action="${pageContext.request.contextPath}/client/profile/update" enctype="multipart/form-data">

                <div class="photo-section">

                    <img id="pImgPreview"
                         class="photo-preview"
                         src="${empty client.profileImageUrl ? 'https://i.pravatar.cc/100?img=32' : client.profileImageUrl}">

                    <div style="flex:1">

                        <label class="form-label">
                            Profile Photo
                        </label>

                        <input type="file" id="pImgFile" name="profileImage" class="form-control" accept="image/*" disabled="disabled" onchange="previewImage(event)">
                        <input type="hidden" id="profileImageUrl" name="profileImageUrl" value="${client.profileImageUrl}">

                    </div>

                </div>

                <div class="row">

                    <div class="col-md-6 mb-3">

                        <label class="form-label">
                            Full Name
                        </label>

                        <input
                                type="text"
                                id="pName"
                                name="firstName"
                                value="${client.firstName}"
                                class="form-control"
                                disabled="disabled"
                                required="required">

                    </div>

                    <div class="col-md-6 mb-3">
                        <label class="form-label">Last Name</label>
                        <input type="text" name="lastName" value="${client.lastName}" class="form-control" disabled="disabled" required="required">
                    </div>

                    <div class="col-md-6 mb-3">

                        <label class="form-label">
                            Email Address
                        </label>

                        <input
                                type="email"
                                id="pEmail"
                                name="email"
                                value="${client.email}"
                                class="form-control"
                                disabled="disabled"
                                required="required">

                    </div>

                    <div class="col-md-6 mb-3">

                        <label class="form-label">
                            Date of Birth
                        </label>

                        <input
                                type="date"
                                id="pDob"
                                name="dateOfBirth"
                                value="${client.dateOfBirth}"
                                class="form-control"
                                disabled="disabled">

                    </div>

                    <div class="col-md-6 mb-3">

                        <label class="form-label">
                            Phone Number
                        </label>

                        <input
                                type="text"
                                id="pPhone"
                                name="phone"
                                value="${client.phone}"
                                class="form-control"
                                disabled="disabled">

                    </div>

                    <div class="col-md-6 mb-3">

                        <label class="form-label">
                            Address
                        </label>

                        <input
                                type="text"
                                id="pAddress"
                                name="address"
                                value="${client.address}"
                                class="form-control"
                                disabled="disabled">

                    </div>

                    <div class="col-md-6 mb-3">

                        <label class="form-label">
                            City
                        </label>

                        <input
                                type="text"
                                id="pCity"
                                class="form-control"
                                disabled="disabled">

                    </div>

                    <div class="col-md-6 mb-3">

                        <label class="form-label">
                            State
                        </label>

                        <input
                                type="text"
                                id="pState"
                                class="form-control"
                                disabled="disabled">

                    </div>

                </div>

                <div id="saveButtons"
                     style="display:none;margin-top:10px;">

                    <button
                            type="submit"
                            class="btn-save">

                        <i class="bi bi-check-circle"></i>
                        Save Changes

                    </button>

                    <button
                            type="button"
                            class="btn-cancel"
                            onclick="cancelEdit()">

                        Cancel

                    </button>

                </div>

            </form>

        </div>

        <div class="profile-card">
            <div class="card-title">
                <div style="display:flex;gap:15px;align-items:center;">
                    <div class="security-icon"><i class="bi bi-key-fill"></i></div>
                    <div>
                        <h3>Security Passkey</h3>
                        <p>Set or change the passkey for this Client account directly from your profile.</p>
                    </div>
                </div>
            </div>
            <div class="alert alert-light border mb-3">
                <i class="bi bi-info-circle me-2"></i>
                This passkey is used with your <strong>Username</strong> on Client Forgot Password.
            </div>
            <form autocomplete="off" method="post" action="${pageContext.request.contextPath}/client/profile/passkey" class="row g-3 align-items-end">
                <div class="col-md-8">
                    <label class="form-label">Passkey</label>
                    <div class="cs-profile-passkey-wrap">
                        <input type="password" id="clientSecurityPasskey" name="passkey" value="${client.passkey}" class="form-control"
                               placeholder="Create or change your passkey" autocomplete="new-password" required="required">
                        <button type="button" class="cs-profile-passkey-eye" id="clientSecurityPasskeyEye"
                                aria-label="Show passkey" title="Show passkey">
                            <i class="bi bi-eye"></i>
                        </button>
                    </div>
                    <small class="text-muted">You can use letters, numbers and symbols.</small>
                </div>
                <div class="col-md-4">
                    <button type="submit" class="btn-save w-100">
                        <i class="bi bi-key-fill"></i> Set / Change Passkey
                    </button>
                </div>
            </form>
        </div>
        
<div class="profile-card cs-change-password-card">
    <div class="card-title">
        <div style="display:flex;gap:15px;align-items:center;">
            <div class="security-icon"><i class="bi bi-shield-lock-fill"></i></div>
            <div>
                <h3>Change Password</h3>
                <p>Current password is shown below. Change it only when you want a new password.</p>
            </div>
        </div>
    </div>

    <form method="post" action="${pageContext.request.contextPath}/client/password/update"
          class="row g-3 align-items-end" autocomplete="off">

        <div class="col-md-4">
            <label class="form-label">Current Password</label>
            <div class="cs-change-pass-wrap" style="position:relative;">
                <input type="password" id="clientCurrentPassword" name="currentPass"
                       value="${client.password}" class="form-control" required>
                <button type="button" class="cs-change-pass-eye" data-target="clientCurrentPassword"
                        style="position:absolute;right:8px;top:50%;transform:translateY(-50%);border:0;background:transparent;"
                        aria-label="Show current password"><i class="bi bi-eye"></i></button>
            </div>
        </div>

        <div class="col-md-4">
            <label class="form-label">New Password</label>
            <div style="position:relative;">
                <input type="password" id="clientNewPassword" name="newPass" autocomplete="new-password"
                       class="form-control" placeholder="Enter new password" required>
                <button type="button" class="cs-change-pass-eye" data-target="clientNewPassword"
                        style="position:absolute;right:8px;top:50%;transform:translateY(-50%);border:0;background:transparent;"
                        aria-label="Show new password"><i class="bi bi-eye"></i></button>
            </div>
        </div>

        <div class="col-md-4">
            <label class="form-label">Confirm Password</label>
            <div style="position:relative;">
                <input type="password" id="clientConfirmPassword" name="confirmPass" autocomplete="new-password"
                       class="form-control" placeholder="Confirm new password" required>
                <button type="button" class="cs-change-pass-eye" data-target="clientConfirmPassword"
                        style="position:absolute;right:8px;top:50%;transform:translateY(-50%);border:0;background:transparent;"
                        aria-label="Show confirm password"><i class="bi bi-eye"></i></button>
            </div>
        </div>

        <div class="col-12">
            <button type="submit" class="btn-save w-100">
                <i class="bi bi-lock-fill"></i> Change Password
            </button>
        </div>
    </form>
</div>

<script>
document.addEventListener('DOMContentLoaded', function () {
    document.querySelectorAll('.cs-change-pass-eye').forEach(function(btn) {
        btn.addEventListener('click', function () {
            const input = document.getElementById(this.dataset.target);
            const icon = this.querySelector('i');
            if (!input) return;
            if (input.type === 'password') {
                input.type = 'text';
                icon.classList.remove('bi-eye');
                icon.classList.add('bi-eye-slash');
            } else {
                input.type = 'password';
                icon.classList.remove('bi-eye-slash');
                icon.classList.add('bi-eye');
            }
        });
    });
});
</script>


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
                <p><i class="bi bi-telephone-fill me-1"></i>${empty footerLawyer.phone ? 'Not available' : footerLawyer.phone}</p>
            </div>
        </div>
        <div class="footer-bottom">© 2026 CourtSync. All rights reserved.</div>
    </footer>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>function previewImage(e) { const f = e.target.files && e.target.files[0]; if (!f) return; const r = new FileReader(); r.onload = x => { document.getElementById('imgPreview').src = x.target.result; document.getElementById('profileImageUrl').value = x.target.result }; r.readAsDataURL(f) }</script>






<script>function previewImage(event){const f=event.target.files&&event.target.files[0];if(!f)return;const r=new FileReader();r.onload=function(e){const url=e.target.result;document.getElementById('pImgPreview').src=url;document.getElementById('profileImageUrl').value=url;};r.readAsDataURL(f);}</script>
<style>
.cs-profile-passkey-wrap{position:relative;width:100%;}
.cs-profile-passkey-wrap input{padding-right:48px!important;}
.cs-profile-passkey-eye{position:absolute;right:8px;top:50%;transform:translateY(-50%);width:36px;height:36px;border:0;background:transparent;color:#64748b;border-radius:8px;display:flex;align-items:center;justify-content:center;cursor:pointer;z-index:3;}
.cs-profile-passkey-eye:hover:not(:disabled){color:#b45309;background:rgba(245,158,11,.08);}
.cs-profile-passkey-eye:disabled{opacity:.45;cursor:not-allowed;}
</style>
<script>
function enableEdit(){
  document.querySelectorAll('#profileForm input, #profileForm textarea').forEach(e=>e.disabled=false);
  document.getElementById('saveButtons').style.display='block';
  document.getElementById('editBtn').style.display='none';
}
function cancelEdit(){location.reload();}
(function(){
  const input=document.getElementById('clientSecurityPasskey');
  const eye=document.getElementById('clientSecurityPasskeyEye');
  if(!input||!eye)return;
  eye.addEventListener('click',function(){
    const show=input.type==='password';
    input.type=show?'text':'password';
    eye.innerHTML=show?'<i class="bi bi-eye-slash"></i>':'<i class="bi bi-eye"></i>';
    eye.setAttribute('aria-label',show?'Hide passkey':'Show passkey');
    eye.setAttribute('title',show?'Hide passkey':'Show passkey');
  });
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




<!-- Client notification history modal: kept consistent with other client pages -->
<div class="modal fade" id="notifModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-scrollable">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">
                    <i class="bi bi-bell-fill me-2"></i>
                    Notifications
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body" id="notifList">
                <p class="text-muted text-center">No notifications yet</p>
            </div>
        </div>
    </div>
</div>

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