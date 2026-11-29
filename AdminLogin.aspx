<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminLogin.aspx.cs" Inherits="HabitTracker.AdminLogin" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Admin Sign In - Habit Tracker</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet" />
    <style>
        /* PAGE 12: ADMIN LOGIN PAGE STYLES */
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Inter', sans-serif; }
        body { background-color: #f1f5f9; min-height: 100vh; display: flex; flex-direction: column; align-items: center; justify-content: center; padding: 24px; }
        form { width: 100%; max-width: 440px; display: flex; flex-direction: column; align-items: center; }

        .admin-shield-icon {
            width: 56px; height: 56px; background-color: #f59e0b; border-radius: 14px;
            display: flex; align-items: center; justify-content: center; color: white; margin-bottom: 16px;
            box-shadow: 0 4px 12px rgba(245, 158, 11, 0.25);
        }
        .auth-app-title { font-size: 24px; font-weight: 700; color: #0f172a; margin-bottom: 6px; }
        .auth-app-subtitle { font-size: 14px; color: #64748b; margin-bottom: 32px; text-align: center; }

        .auth-card {
            width: 100%; background: #ffffff; border-radius: 12px; border: 1px solid #e2e8f0;
            padding: 32px; box-shadow: 0 4px 16px rgba(0, 0, 0, 0.04);
        }
        .card-header-title { font-size: 20px; font-weight: 700; color: #0f172a; margin-bottom: 6px; }
        .card-header-desc { font-size: 14px; color: #64748b; margin-bottom: 24px; }

        .form-group { margin-bottom: 20px; text-align: left; }
        .form-label { display: block; font-size: 13px; font-weight: 600; color: #334155; margin-bottom: 8px; }

        .input-wrapper { position: relative; }
        .input-icon { position: absolute; left: 14px; top: 50%; transform: translateY(-50%); color: #94a3b8; font-size: 15px; }
        .input-eye { position: absolute; right: 14px; top: 50%; transform: translateY(-50%); color: #94a3b8; cursor: pointer; font-size: 15px; }

        .form-control {
            width: 100%; height: 44px; padding: 0 14px 0 40px; background: #f8fafc;
            border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14px; color: #0f172a; outline: none;
            transition: all 0.2s;
        }
        .form-control:focus { border-color: #2563eb; background: #ffffff; box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1); }

        /* BUTTON STYLE - CHANGE THIS COLOR IF PROFESSOR ASKS */
        .btn-primary {
            width: 100%; height: 44px; background-color: #2563eb; color: #ffffff; border: none;
            border-radius: 8px; font-size: 15px; font-weight: 600; cursor: pointer; display: flex;
            align-items: center; justify-content: center; gap: 8px; transition: background 0.2s;
            margin-bottom: 20px;
        }
        .btn-primary:hover { background-color: #1d4ed8; }

        .bottom-back-text { text-align: center; font-size: 14px; color: #64748b; }
        .bottom-back-text a { color: #2563eb; font-weight: 600; text-decoration: none; }
        .validator-error { color: #ef4444; font-size: 12px; margin-top: 4px; display: block; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="admin-shield-icon">
            <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/>
            </svg>
        </div>
        <h1 class="auth-app-title">Admin Portal</h1>
        <p class="auth-app-subtitle">Habit Tracker Administration Panel</p>

        <div class="auth-card">
            <h2 class="card-header-title">Admin Sign In</h2>
            <p class="card-header-desc">Authorized personnel only.</p>

            <asp:Label ID="lblError" runat="server" Visible="false" style="display:block; padding:10px 14px; background:#fee2e2; border:1px solid #fecaca; color:#b91c1c; border-radius:8px; font-size:13px; font-weight:600; margin-bottom:16px;"></asp:Label>

            <div class="form-group">
                <label class="form-label">Admin Username</label>
                <div class="input-wrapper">
                    <span class="input-icon">&#11093;</span>
                    <asp:TextBox ID="txtAdminUsername" runat="server" CssClass="form-control" placeholder="Enter admin username"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvAdminUsername" runat="server" ControlToValidate="txtAdminUsername" ErrorMessage="Admin username is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label class="form-label">Password</label>
                <div class="input-wrapper">
                    <asp:TextBox ID="txtAdminPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter admin password"></asp:TextBox>
                    <span class="input-eye">&#128065;</span>
                </div>
                <asp:RequiredFieldValidator ID="rfvAdminPassword" runat="server" ControlToValidate="txtAdminPassword" ErrorMessage="Password is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <asp:Button ID="btnAdminLogin" runat="server" Text="Access Admin Panel" CssClass="btn-primary" OnClick="btnAdminLogin_Click" />

            <p class="bottom-back-text">
                <a href="Login.aspx">&larr; Back to User Login</a>
            </p>
        </div>
    </form>
</body>
</html>
