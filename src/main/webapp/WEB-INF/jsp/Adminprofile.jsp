<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Profile | CourtSync Pro</title>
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

        .profile-card {
            background: #fff;
            border: 1px solid #E2E8F0;
            border-radius: 16px;
            padding: 28px;
            margin-bottom: 22px;
            box-shadow: 0 4px 15px rgba(15, 23, 42, .04);
            transition: .22s
        }

        .profile-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 28px rgba(15, 23, 42, .08)
        }

        .profile-card h5 {
            color: #0F172A;
            margin-bottom: 20px
        }

        .form-label {
            font-size: 14px;
            font-weight: 600;
            color: #0F172A;
            margin-bottom: 8px
        }

        .form-label span {
            color: #EF4444
        }

        .form-control {
            border: 1px solid #CBD5E1;
            border-radius: 10px;
            padding: 12px 14px;
            box-shadow: none
        }

        .form-control:focus {
            border-color: #F59E0B;
            box-shadow: 0 0 0 3px rgba(245, 158, 11, .12)
        }

        .image-box {
            display: flex;
            align-items: center;
            gap: 18px
        }

        .image-box img {
            width: 82px;
            height: 82px;
            border-radius: 14px;
            object-fit: cover;
            border: 2px solid #F59E0B;
            background: #F8FAFC
        }

        .image-inputs {
            flex: 1
        }

        .image-inputs small {
            display: block;
            margin: 6px 0;
            color: #64748B
        }

        @media(max-width:576px) {
            .image-box {
                align-items: flex-start;
                flex-direction: column
            }

            .image-inputs {
                width: 100%
            }
        }
    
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
            href="${pageContext.request.contextPath}/adminreportr" class="nav-tab "><i
            class="bi bi-bar-chart-fill"></i><span>Reports</span></a><a
            href="${pageContext.request.contextPath}/Adminprofile" class="nav-tab active"><i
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
        <h4>Edit Profile &amp; Security</h4>
        <div style="display:flex;align-items:center;gap:12px;">
            <button type="button" class="courtSync-send-alert-trigger btn-dark" onclick="openSendMsgModal()"><i class="bi bi-send"></i> Send Alert</button>
            <button type="button" id="adminProfileNotificationButton"
                    class="btn btn-dark ms-2" onclick="openAdminNotifications()"
                    title="Notification History">
                <i class="bi bi-bell-fill"></i>
            </button>
        </div>
    </div>
    <div class="main-wrapper">
        <div class="content-header">
            <div>
                <h1>Edit Lawyer Profile</h1>
                <p>Update your profile information and security passkey.</p>
                <p class="text-muted mt-1 mb-0">Username: <strong>${lawyer.username}</strong></p>
            </div>
        </div>
        <div class="profile-card">
            <h5>Profile Information</h5>
            <form autocomplete="off" method="post" action="${pageContext.request.contextPath}/admin/profile/update"
                  enctype="multipart/form-data">
                <div class="row g-3">
                    <div class="col-md-6"><label class="form-label">First Name <span>*</span></label><input
                            type="text" class="form-control" name="firstName" value="${lawyer.firstName}"
                            required="required"></div>
                    <div class="col-md-6"><label class="form-label">Last Name</label><input type="text"
                                                                                            class="form-control" name="lastName" value="${lawyer.lastName}"></div>
                    <div class="col-md-6"><label class="form-label">Email <span>*</span></label><input
                            type="email" class="form-control" name="email" value="${lawyer.email}" required="required">
                    </div>
                    <div class="col-md-6"><label class="form-label">Phone <span>*</span></label><input
                            type="tel" class="form-control" name="phone" value="${lawyer.phone}" required="required">
                    </div>
                    <div class="col-md-6"><label class="form-label">Date of Birth <span>*</span></label><input
                            type="date" class="form-control" name="dateOfBirth" value="${lawyer.dateOfBirth}" required="required">
                    </div>
                    <div class="col-md-6"><label class="form-label">Bar Council No.</label><input
                            type="text" class="form-control" name="barCouncilNo"
                            value="${lawyer.barCouncilNo}"></div>
                    <div class="col-12"><label class="form-label">Office Address</label><input type="text"
                                                                                               class="form-control" name="officeAddress" value="${lawyer.officeAddress}"></div>
                    <div class="col-12"><label class="form-label">Short Bio</label><input type="text"
                                                                                          class="form-control" name="shortBio" value="${lawyer.shortBio}"></div>
                    <div class="col-md-6"><label class="form-label">Experience</label><input type="text" class="form-control" name="experience" value="${lawyer.experience}" placeholder="e.g. 12+ Years"></div>
                    <div class="col-md-6"><label class="form-label">Practice Areas / Specialization</label><select class="form-select" name="practiceAreas">
                        <option value="">Select specialization</option>
                        <option value="Criminal Law" ${lawyer.practiceAreas == 'Criminal Law' ? 'selected' : ''}>Criminal Law</option>
                        <option value="Civil Law" ${lawyer.practiceAreas == 'Civil Law' ? 'selected' : ''}>Civil Law</option>
                        <option value="Family Law" ${lawyer.practiceAreas == 'Family Law' ? 'selected' : ''}>Family Law</option>
                        <option value="Corporate Law" ${lawyer.practiceAreas == 'Corporate Law' ? 'selected' : ''}>Corporate Law</option>
                        <option value="Property Law" ${lawyer.practiceAreas == 'Property Law' ? 'selected' : ''}>Property Law</option>
                        <option value="Constitutional Law" ${lawyer.practiceAreas == 'Constitutional Law' ? 'selected' : ''}>Constitutional Law</option>
                        <option value="Cyber Law" ${lawyer.practiceAreas == 'Cyber Law' ? 'selected' : ''}>Cyber Law</option>
                        <option value="Labour Law" ${lawyer.practiceAreas == 'Labour Law' ? 'selected' : ''}>Labour Law</option>
                    </select></div>
                    <div class="col-md-6">
                        <label class="form-label">Office Hours</label>
                        <div class="row g-2">
                            <div class="col-6">
                                <label class="form-label small text-muted mb-1">From</label>
                                <input type="time" class="form-control" id="officeStartTime" value="">
                            </div>
                            <div class="col-6">
                                <label class="form-label small text-muted mb-1">To</label>
                                <input type="time" class="form-control" id="officeEndTime" value="">
                            </div>
                        </div>
                        <input type="hidden" name="officeHours" id="officeHours" value="${lawyer.officeHours}">
                    </div>
                    <div class="col-md-6"><label class="form-label">Office Days</label><input type="text" class="form-control" name="officeDays" value="${lawyer.officeDays}" placeholder="e.g. Monday - Saturday"></div>
                    <div class="col-12"><label class="form-label">About</label><textarea
                            class="form-control" name="about" rows="3">${lawyer.about}</textarea></div>
                    <div class="col-12"><label class="form-label">Profile Image</label>
                        <div class="image-box"><img id="imgPreview"
                                                    src="${empty lawyer.profileImageUrl ? 'https://i.pravatar.cc/100?img=12' : lawyer.profileImageUrl}"
                                                    alt="Profile">
                            <div class="image-inputs"><input type="file" name="profileImage"
                                                             class="form-control" accept="image/*"
                                                             onchange="previewImage(event)"><small>Upload an image or keep the
                                existing image URL.</small><input type="text" name="profileImageUrl"
                                                                  id="profileImageUrl" class="form-control"
                                                                  value="${lawyer.profileImageUrl}" placeholder="https://..."></div>
                        </div>
                    </div>
                </div><button type="submit" class="btn-primary mt-4"><i class="bi bi-save"></i> Save
                Profile</button>
            </form>
        </div>
        <div class="profile-card">
            <h5><i class="bi bi-key-fill me-2"></i>Security Passkey</h5>
            <p class="text-muted">Set or change the passkey for this Lawyer account directly from your profile.</p>
            <div class="alert alert-light border">
                <i class="bi bi-info-circle me-2"></i>
                This passkey is used with your <strong>Username</strong> on Lawyer Forgot Password.
            </div>
            <form autocomplete="off" method="post" action="${pageContext.request.contextPath}/admin/profile/passkey" class="row g-3 align-items-end">
                <div class="col-md-8">
                    <label class="form-label">Passkey</label>
                    <div class="cs-lawyer-passkey-wrap">
                        <input type="password" id="lawyerSecurityPasskey" name="passkey" value="${lawyer.passkey}"
                               class="form-control" placeholder="Create or change your passkey" autocomplete="off" required="required">
                        <button type="button" class="cs-lawyer-passkey-eye" id="lawyerSecurityPasskeyEye" aria-label="Show passkey" title="Show passkey">
                            <i class="bi bi-eye"></i>
                        </button>
                    </div>
                    <small class="text-muted">You can use letters, numbers and symbols.</small>
                </div>
                <div class="col-md-4">
                    <button type="submit" class="btn-primary w-100"><i class="bi bi-key-fill"></i> Set / Change Passkey</button>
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

    <form method="post" action="${pageContext.request.contextPath}/admin/password/update"
          class="row g-3 align-items-end" autocomplete="off">

        <div class="col-md-4">
            <label class="form-label">Current Password</label>
            <div class="cs-change-pass-wrap" style="position:relative;">
                <input type="password" id="lawyerCurrentPassword" name="currentPass"
                       value="${lawyer.password}" class="form-control" required>
                <button type="button" class="cs-change-pass-eye" data-target="lawyerCurrentPassword"
                        style="position:absolute;right:8px;top:50%;transform:translateY(-50%);border:0;background:transparent;"
                        aria-label="Show current password"><i class="bi bi-eye"></i></button>
            </div>
        </div>

        <div class="col-md-4">
            <label class="form-label">New Password</label>
            <div style="position:relative;">
                <input type="password" id="lawyerNewPassword" name="newPass"
                       class="form-control" placeholder="Enter new password" required>
                <button type="button" class="cs-change-pass-eye" data-target="lawyerNewPassword"
                        style="position:absolute;right:8px;top:50%;transform:translateY(-50%);border:0;background:transparent;"
                        aria-label="Show new password"><i class="bi bi-eye"></i></button>
            </div>
        </div>

        <div class="col-md-4">
            <label class="form-label">Confirm Password</label>
            <div style="position:relative;">
                <input type="password" id="lawyerConfirmPassword" name="confirmPass"
                       class="form-control" placeholder="Confirm new password" required>
                <button type="button" class="cs-change-pass-eye" data-target="lawyerConfirmPassword"
                        style="position:absolute;right:8px;top:50%;transform:translateY(-50%);border:0;background:transparent;"
                        aria-label="Show confirm password"><i class="bi bi-eye"></i></button>
            </div>
        </div>

        <div class="col-12">
            <button type="submit" class="btn-primary w-100">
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



<div class="modal fade" id="adminProfileSendMsgModal" tabindex="-1"><div class="modal-dialog"><div class="modal-content"><div class="modal-header" style="background:#0F172A;color:#fff"><h5 class="modal-title"><i class="bi bi-send me-2"></i>Send Alert</h5><button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button></div><div class="modal-body"><div class="mb-3"><label class="form-label">Send To</label><select class="form-select" disabled="disabled"><option value="client" selected="selected">Client</option></select></div><div class="mb-3"><label class="form-label">Select Client</label><select id="adminProfileRecipientUsername" class="form-select"><option value="">Select Client</option><c:forEach var="client" items="${clients}"><option value="${client.username}">${client.firstName} ${client.lastName} (${client.username})</option></c:forEach></select></div><div class="mb-3"><label class="form-label">Message</label><textarea id="adminProfileMsgText" class="form-control" rows="4" placeholder="Type your message..."></textarea></div><div class="form-check"><input class="form-check-input" type="checkbox" id="adminProfileMsgImp"><label class="form-check-label" for="adminProfileMsgImp">Mark as Important</label></div></div><div class="modal-footer"><button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button><button type="button" class="btn btn-dark btn-send-alert" onclick="sendAdminProfileMessage()">Send Alert</button><button type="button" id="adminProfileSendAlertNotificationsBtn"
        class="btn btn-dark"
        onclick="openAdminNotifications()"
        style="display:inline-flex !important;align-items:center;justify-content:center;gap:6px;visibility:visible !important;opacity:1 !important;min-width:150px;">
    <i class="bi bi-bell-fill"></i> Notifications
</button></div></div></div></div>
<div class="modal fade" id="adminProfileNotifModal" tabindex="-1"><div class="modal-dialog modal-dialog-scrollable"><div class="modal-content"><div class="modal-header" style="background:#0F172A;color:#fff"><h5 class="modal-title"><i class="bi bi-bell-fill me-2"></i>Notifications</h5><button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button></div><div class="modal-body" id="adminProfileNotifList"><p class="text-muted text-center">No alerts sent yet</p></div></div></div></div>
<script>


document.addEventListener('DOMContentLoaded', function () {
    const footer = document.querySelector('#adminProfileSendMsgModal .modal-footer');
    if (footer && !document.getElementById('adminProfileSendAlertNotificationsBtn')) {
        const btn = document.createElement('button');
        btn.type = 'button';
        btn.id = 'adminProfileSendAlertNotificationsBtn';
        btn.className = 'btn btn-dark';
        btn.innerHTML = '<i class="bi bi-bell-fill"></i> Notifications';
        btn.style.cssText = 'display:inline-flex !important;align-items:center;justify-content:center;gap:6px;visibility:visible !important;opacity:1 !important;min-width:150px;';
        btn.onclick = openAdminNotifications;
        footer.appendChild(btn);
    }
});

function openSendMsgModal(){if(window.bootstrap)bootstrap.Modal.getOrCreateInstance(document.getElementById('adminProfileSendMsgModal')).show();}
function openAdminNotifications(){loadAdminProfileNotifications();if(window.bootstrap)bootstrap.Modal.getOrCreateInstance(document.getElementById('adminProfileNotifModal')).show();}
function sendAdminProfileMessage(){const c=document.getElementById('adminProfileRecipientUsername').value.trim(),m=document.getElementById('adminProfileMsgText').value.trim(),i=document.getElementById('adminProfileMsgImp').checked;if(!c){alert('Please select a client.');return;}if(!m){alert('Please enter a message.');return;}fetch('${pageContext.request.contextPath}/admin/notification/send',{method:'POST',headers:{'Content-Type':'application/x-www-form-urlencoded'},body:new URLSearchParams({recipientRole:'client',recipientUsername:c,message:m,important:String(i)})}).then(r=>r.text()).then(v=>{if(v==='OK'){bootstrap.Modal.getOrCreateInstance(document.getElementById('adminProfileSendMsgModal')).hide();document.getElementById('adminProfileMsgText').value='';document.getElementById('adminProfileMsgImp').checked=false;document.getElementById('adminProfileRecipientUsername').value='';loadAdminProfileNotifications();alert('Alert sent successfully.');}else alert(v);}).catch(()=>alert('Unable to send alert.'));}
function loadAdminProfileNotifications(){fetch('${pageContext.request.contextPath}/admin/notifications/sent',{cache:'no-store'}).then(r=>r.ok?r.json():[]).then(list=>{const b=document.getElementById('adminNotifBadge');const viewed=Number(localStorage.getItem('courtSyncAdminNotifViewedId')||0);const max=Math.max(0,...list.map(n=>Number(n.id||0)));const unread=list.filter(n=>Number(n.id||0)>viewed).length;if(b){b.textContent=unread;b.style.display=unread?'inline-block':'none';}const box=document.getElementById('adminProfileNotifList');if(box)box.innerHTML=list.length?list.slice().reverse().map(n=>`<div class="p-3 mb-2 rounded border ${n.important?'border-warning':''}"><strong>${n.important?'Important Alert':'Alert'}</strong><div>${n.message||''}</div><small class="text-muted">To: ${n.recipientUsername||'All Clients'} • ${n.createdAt||''} <span class="cs-seen-ticks ${n.read?'seen':''}" title="${n.read?'Seen by client':'Sent — not seen yet'}"><i class="bi bi-check2-all"></i></span></small></div>`).join(''):'<p class="text-muted text-center">No alerts sent yet</p>';}).catch(()=>{});}
document.addEventListener('DOMContentLoaded',loadAdminProfileNotifications);
window.__courtSyncAdminProfileNotifInterval=setInterval(loadAdminProfileNotifications,3000);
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
      '[onclick="openNotifications()"],#adminProfileNotificationButton'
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


<style>
.cs-lawyer-passkey-wrap{position:relative;width:100%;}
.cs-lawyer-passkey-wrap input{padding-right:48px!important;}
.cs-lawyer-passkey-eye{position:absolute;right:8px;top:50%;transform:translateY(-50%);width:36px;height:36px;border:0;background:transparent;color:#64748b;border-radius:8px;display:flex;align-items:center;justify-content:center;cursor:pointer;z-index:3;}
.cs-lawyer-passkey-eye:hover{color:#b45309;background:rgba(245,158,11,.08);}
</style>
<script>
(function(){
  const input=document.getElementById('lawyerSecurityPasskey');
  const eye=document.getElementById('lawyerSecurityPasskeyEye');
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


<style id="adminProfileNotificationOnly">
.admin-wa-msg{border:1px solid #e2e8f0;border-radius:12px;padding:12px;margin-bottom:10px;background:#fff}
.admin-wa-head{display:flex;justify-content:space-between;align-items:center;gap:10px}
.admin-wa-text{margin-top:7px;white-space:pre-wrap;word-break:break-word}
.admin-wa-meta{margin-top:5px;font-size:12px;color:#64748b}
.admin-wa-tick{font-size:18px;color:#94a3b8;font-weight:700}
.admin-wa-tick.seen{color:#0b8dff}
</style>
<script id="adminProfileNotificationOnlyScript">
(function(){
  const ctx='${pageContext.request.contextPath}';
  function esc(v){
    return String(v==null?'':v).replace(/[&<>"']/g,function(c){
      return {'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c];
    });
  }
  window.openAdminNotifications=function(){
    const modal=document.getElementById('adminProfileNotifModal');
    const box=document.getElementById('adminProfileNotifList');
    if(!modal||!box)return;

    box.innerHTML='<div class="text-center text-muted py-3">Loading...</div>';

    fetch(ctx+'/lawyer/notifications/sent',{cache:'no-store'})
      .then(function(r){if(!r.ok)throw new Error('failed');return r.json();})
      .then(function(list){
        if(!Array.isArray(list)||!list.length){
          box.innerHTML='<div class="text-center text-muted py-3">No messages sent yet.</div>';
        }else{
          box.innerHTML=list.slice().reverse().map(function(n){
            const seen=!!n.read;
            return '<div class="admin-wa-msg">'+
              '<div class="admin-wa-head">'+
                '<strong><i class="bi bi-person-fill me-1"></i>To: '+esc(n.recipientUsername||'Client')+'</strong>'+
                '<span class="admin-wa-tick '+(seen?'seen':'')+'" title="'+
                  (seen?'Client has seen this message':'Client has not seen this message yet')+'">'+
                  '<i class="bi bi-check2-all"></i></span>'+
              '</div>'+
              '<div class="admin-wa-text">'+esc(n.message||'')+'</div>'+
              '<div class="admin-wa-meta">'+esc(n.createdAt||'')+' • '+(seen?'Seen':'Sent')+'</div>'+
            '</div>';
          }).join('');
        }

        if(window.bootstrap){
          bootstrap.Modal.getOrCreateInstance(modal,{
            backdrop:true,keyboard:true,focus:true
          }).show();
        }
      })
      .catch(function(){
        box.innerHTML='<div class="text-center text-danger py-3">Unable to load notifications.</div>';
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

<script>
document.addEventListener('DOMContentLoaded', function () {
    const hidden = document.getElementById('officeHours');
    const start = document.getElementById('officeStartTime');
    const end = document.getElementById('officeEndTime');
    if (!hidden || !start || !end) return;

    let raw = String(hidden.value || '').trim();
    raw = raw.replace(/\s*(?:-|–|to)\s*/i, ' - ');
    const parts = raw.split(' - ');
    function to24(v) {
        const m = String(v || '').trim().match(/^(\\d{1,2}):(\\d{2})\\s*([AP]M)?$/i);
        if (!m) return '';
        let h = parseInt(m[1], 10);
        if (m[3]) {
            h = h % 12 + (m[3].toUpperCase() === 'PM' ? 12 : 0);
        }
        return h <= 23 && +m[2] <= 59 ? String(h).padStart(2,'0') + ':' + m[2] : '';
    }
    start.value = to24(parts[0]);
    end.value = to24(parts[1]);

    function sync() {
        if (start.value && end.value) hidden.value = start.value + ' - ' + end.value;
        else if (!start.value && !end.value) hidden.value = '';
    }
    start.addEventListener('change', sync);
    end.addEventListener('change', sync);
    start.addEventListener('input', sync);
    end.addEventListener('input', sync);
    sync();
});
</script>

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