<%@ Page Title="My Profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="HabitTracker.ProfilePage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* PAGE 11: PROFILE STYLES */
        .page-header { margin-bottom: 24px; }
        .page-header h1 { font-size: 24px; font-weight: 700; color: #0f172a; margin-bottom: 4px; }
        .page-header p { font-size: 14px; color: #64748b; }

        .profile-grid-2 { display: grid; grid-template-columns: 280px 1fr; gap: 24px; }

        /* Left Avatar Card */
        .avatar-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 32px 24px; text-align: center; }
        .avatar-circle-large {
            width: 80px; height: 80px; background: #2563eb; color: white; border-radius: 50%;
            display: flex; align-items: center; justify-content: center; font-size: 28px; font-weight: 700;
            margin: 0 auto 16px;
        }
        .user-name-title { font-size: 18px; font-weight: 700; color: #0f172a; margin-bottom: 4px; }
        .user-handle { font-size: 13px; color: #64748b; margin-bottom: 4px; }
        .user-join-date { font-size: 12px; color: #94a3b8; margin-bottom: 24px; }

        .profile-stats-list { border-top: 1px solid #f1f5f9; padding-top: 16px; text-align: left; }
        .profile-stat-row { display: flex; justify-content: space-between; font-size: 13px; padding: 8px 0; color: #64748b; }
        .profile-stat-val { font-weight: 600; color: #0f172a; }

        /* Right Forms Column */
        .profile-forms-col { display: flex; flex-direction: column; gap: 20px; }
        .card-box { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 24px; }
        .card-box-header { font-size: 16px; font-weight: 700; color: #0f172a; margin-bottom: 20px; display: flex; align-items: center; gap: 8px; }

        .form-grid-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
        .form-grid-3 { display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 16px; }
        .form-group { margin-bottom: 16px; }
        .form-group:last-child { margin-bottom: 0; }
        .form-label { display: block; font-size: 13px; font-weight: 600; color: #334155; margin-bottom: 6px; }

        .form-control {
            width: 100%; height: 42px; padding: 0 14px; background: #f8fafc;
            border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14px; color: #0f172a; outline: none;
        }

        /* BUTTON STYLE - CHANGE THIS COLOR IF PROFESSOR ASKS */
        .btn-update {
            background-color: #2563eb; color: #ffffff; border: none; padding: 10px 20px;
            border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: background 0.2s;
            margin-top: 8px;
        }
        .btn-update:hover { background-color: #1d4ed8; }

        .btn-outline {
            background-color: #ffffff; color: #475569; border: 1px solid #cbd5e1; padding: 10px 20px;
            border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: background 0.2s;
            margin-top: 8px;
        }
        .btn-outline:hover { background-color: #f1f5f9; }

        .btn-danger {
            background-color: #ef4444; color: #ffffff; border: none; padding: 10px 20px;
            border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: background 0.2s;
        }
        .btn-danger:hover { background-color: #dc2626; }
        .actions-btn-row { display: flex; gap: 12px; align-items: center; }
        .validator-error { color: #ef4444; font-size: 12px; margin-top: 4px; display: block; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>My Profile</h1>
        <p>Update your personal information and account settings.</p>
    </div>

    <asp:Label ID="lblMessage" runat="server" Visible="false" style="display:block; padding:12px 16px; border-radius:8px; font-size:13px; font-weight:600; margin-bottom:20px;"></asp:Label>

    <div class="profile-grid-2">
        <!-- Left Column -->
        <div class="avatar-card">
            <div class="avatar-circle-large"><asp:Literal ID="litInitials" runat="server" Text="KG" /></div>
            <div class="user-name-title"><asp:Literal ID="litProfileName" runat="server" Text="User" /></div>
            <div class="user-handle">@<asp:Literal ID="litProfileHandle" runat="server" Text="user" /></div>
            <div class="user-join-date">Member since 2026</div>

            <div class="profile-stats-list">
                <div class="profile-stat-row">
                    <span>Total Habits</span>
                    <span class="profile-stat-val"><asp:Literal ID="litTotalHabits" runat="server" Text="0" /></span>
                </div>
                <div class="profile-stat-row">
                    <span>Current Streak</span>
                    <span class="profile-stat-val" style="color: #d97706;"><asp:Literal ID="litStreak" runat="server" Text="0 days" /> &#128293;</span>
                </div>
                <div class="profile-stat-row">
                    <span>Completion Rate</span>
                    <span class="profile-stat-val" style="color: #10b981;"><asp:Literal ID="litCompRate" runat="server" Text="0%" /></span>
                </div>
            </div>
        </div>

        <!-- Right Column -->
        <div class="profile-forms-col">
            <!-- Personal Information -->
            <div class="card-box">
                <div class="card-box-header">&#128100; Personal Information</div>
                <div class="form-grid-2">
                    <div class="form-group">
                        <label class="form-label">Full Name</label>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="Enter full name"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName" ValidationGroup="InfoGroup" ErrorMessage="Full Name is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Username</label>
                        <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter username"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername" ValidationGroup="InfoGroup" ErrorMessage="Username is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>
                </div>

                <div class="form-grid-2" style="margin-top: 16px;">
                    <div class="form-group">
                        <label class="form-label">Email Address</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter email address"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ValidationGroup="InfoGroup" ErrorMessage="Email is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Date of Birth</label>
                        <asp:TextBox ID="txtDOB" runat="server" TextMode="Date" CssClass="form-control" placeholder="Enter date of birth"></asp:TextBox>
                    </div>
                </div>

                <asp:Button ID="btnUpdateInfo" runat="server" Text="Update Info" CssClass="btn-update" ValidationGroup="InfoGroup" OnClick="btnUpdateInfo_Click" />
            </div>

            <!-- Change Password -->
            <div class="card-box">
                <div class="card-box-header">&#128274; Change Password</div>
                <div class="form-grid-3">
                    <div class="form-group">
                        <label class="form-label">Current Password</label>
                        <asp:TextBox ID="txtCurrentPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter current password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvCurrentPassword" runat="server" ControlToValidate="txtCurrentPassword" ValidationGroup="PassGroup" ErrorMessage="Current password is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label class="form-label">New Password</label>
                        <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter new password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvNewPassword" runat="server" ControlToValidate="txtNewPassword" ValidationGroup="PassGroup" ErrorMessage="New password is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Confirm New Password</label>
                        <asp:TextBox ID="txtConfirmNewPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter confirm password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvConfirmNewPassword" runat="server" ControlToValidate="txtConfirmNewPassword" ValidationGroup="PassGroup" ErrorMessage="Confirm password is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="cvPass" runat="server" ControlToValidate="txtConfirmNewPassword" ControlToCompare="txtNewPassword" ValidationGroup="PassGroup" ErrorMessage="Passwords do not match" CssClass="validator-error" Display="Dynamic"></asp:CompareValidator>
                    </div>
                </div>

                <asp:Button ID="btnChangePassword" runat="server" Text="Change Password" CssClass="btn-outline" ValidationGroup="PassGroup" OnClick="btnChangePassword_Click" />
            </div>

            <!-- Account Actions -->
            <div class="card-box">
                <div class="card-box-header">&#8618; Account Actions</div>
                <div class="actions-btn-row">
                    <asp:Button ID="btnLogOut" runat="server" Text="Log Out" CssClass="btn-outline" OnClick="btnLogOut_Click" CausesValidation="false" />
                    <asp:Button ID="btnDeleteAccount" runat="server" Text="Delete Account" CssClass="btn-danger" OnClick="btnDeleteAccount_Click" CausesValidation="false" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>
