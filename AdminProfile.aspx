<%@ Page Title="Admin Profile" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AdminProfile.aspx.cs" Inherits="HabitTracker.AdminProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* PAGE 18: ADMIN PROFILE STYLES */
        .page-header { margin-bottom: 24px; }
        .page-header h1 { font-size: 24px; font-weight: 700; color: #0f172a; margin-bottom: 4px; }
        .page-header p { font-size: 14px; color: #64748b; }

        .profile-grid-2 { display: grid; grid-template-columns: 280px 1fr; gap: 24px; }

        /* Left Avatar Card */
        .avatar-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 32px 24px; text-align: center; }
        .avatar-circle-large {
            width: 80px; height: 80px; background: #f59e0b; color: white; border-radius: 50%;
            display: flex; align-items: center; justify-content: center; font-size: 28px; font-weight: 700;
            margin: 0 auto 16px; box-shadow: 0 4px 12px rgba(245, 158, 11, 0.25);
        }
        .user-name-title { font-size: 18px; font-weight: 700; color: #0f172a; margin-bottom: 4px; }
        .user-role-subtitle { font-size: 13px; color: #64748b; margin-bottom: 12px; }
        .super-admin-badge {
            background-color: #fef3c7; color: #d97706; font-size: 11px; font-weight: 700;
            padding: 4px 12px; border-radius: 16px; text-transform: uppercase; display: inline-block;
        }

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
            margin-top: 8px; text-decoration: none; display: inline-flex; align-items: center; gap: 6px;
        }
        .btn-outline:hover { background-color: #f1f5f9; }

        .actions-btn-row { display: flex; gap: 12px; align-items: center; }
        .validator-error { color: #ef4444; font-size: 12px; margin-top: 4px; display: block; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>Admin Profile</h1>
        <p>Manage your admin account details.</p>
    </div>

    <asp:Label ID="lblMessage" runat="server" Visible="false" style="display:block; padding:12px 16px; border-radius:8px; font-size:13px; font-weight:600; margin-bottom:20px;"></asp:Label>

    <div class="profile-grid-2">
        <!-- Left Column -->
        <div class="avatar-card">
            <div class="avatar-circle-large">AD</div>
            <div class="user-name-title"><asp:Literal ID="litAdminName" runat="server" Text="Admin User" /></div>
            <div class="user-role-subtitle">System Administrator</div>
            <span class="super-admin-badge">Super Admin</span>
        </div>

        <!-- Right Column -->
        <div class="profile-forms-col">
            <!-- Personal Info Form -->
            <div class="card-box">
                <div class="card-box-header">&#128100; Admin Information</div>
                <div class="form-grid-2">
                    <div class="form-group">
                        <label class="form-label">Full Name</label>
                        <asp:TextBox ID="txtAdminFullName" runat="server" CssClass="form-control" placeholder="Enter admin full name"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvAdminFullName" runat="server" ControlToValidate="txtAdminFullName" ValidationGroup="AdminInfoGroup" ErrorMessage="Full Name is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Admin Username</label>
                        <asp:TextBox ID="txtAdminUser" runat="server" CssClass="form-control" placeholder="Enter admin username"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvAdminUser" runat="server" ControlToValidate="txtAdminUser" ValidationGroup="AdminInfoGroup" ErrorMessage="Username is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>
                </div>

                <div class="form-grid-2" style="margin-top: 16px;">
                    <div class="form-group">
                        <label class="form-label">Email</label>
                        <asp:TextBox ID="txtAdminEmail" runat="server" CssClass="form-control" placeholder="Enter admin email address"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvAdminEmail" runat="server" ControlToValidate="txtAdminEmail" ValidationGroup="AdminInfoGroup" ErrorMessage="Email is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Phone</label>
                        <asp:TextBox ID="txtAdminPhone" runat="server" CssClass="form-control" placeholder="Enter phone number"></asp:TextBox>
                    </div>
                </div>

                <asp:Button ID="btnUpdateAdminInfo" runat="server" Text="Update Profile" CssClass="btn-update" ValidationGroup="AdminInfoGroup" OnClick="btnUpdateAdminInfo_Click" />
            </div>

            <!-- Change Admin Password Card -->
            <div class="card-box">
                <div class="card-box-header">&#128274; Change Admin Password</div>
                <div class="form-grid-3">
                    <div class="form-group">
                        <label class="form-label">Current Password</label>
                        <asp:TextBox ID="txtAdminCurrPass" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter current password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvAdminCurrPass" runat="server" ControlToValidate="txtAdminCurrPass" ValidationGroup="AdminPassGroup" ErrorMessage="Current password is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label class="form-label">New Password</label>
                        <asp:TextBox ID="txtAdminNewPass" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter new password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvAdminNewPass" runat="server" ControlToValidate="txtAdminNewPass" ValidationGroup="AdminPassGroup" ErrorMessage="New password is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Confirm Password</label>
                        <asp:TextBox ID="txtAdminConfirmPass" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter confirm password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvAdminConfirmPass" runat="server" ControlToValidate="txtAdminConfirmPass" ValidationGroup="AdminPassGroup" ErrorMessage="Confirm password is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="cvAdminPass" runat="server" ControlToValidate="txtAdminConfirmPass" ControlToCompare="txtAdminNewPass" ValidationGroup="AdminPassGroup" ErrorMessage="Passwords do not match" CssClass="validator-error" Display="Dynamic"></asp:CompareValidator>
                    </div>
                </div>

                <asp:Button ID="btnChangeAdminPass" runat="server" Text="Change Password" CssClass="btn-outline" ValidationGroup="AdminPassGroup" OnClick="btnChangeAdminPass_Click" />
            </div>

            <!-- Footer Actions Card -->
            <div class="card-box">
                <div class="actions-btn-row">
                    <asp:Button ID="btnAdminLogout" runat="server" Text="Log Out Admin" CssClass="btn-outline" OnClick="btnAdminLogout_Click" CausesValidation="false" />
                    <a href="Dashboard.aspx" class="btn-outline">Back to User App</a>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
