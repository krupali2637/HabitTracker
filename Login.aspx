<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="HabitTracker.Login" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Sign In - Habit Tracker</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet" />
    <style>
        /* PAGE 1: LOGIN PAGE STYLES */
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Inter', sans-serif; }
        body { background-color: #f1f5f9; min-height: 100vh; display: flex; flex-direction: column; align-items: center; justify-content: center; padding: 24px; }
        form { width: 100%; max-width: 440px; display: flex; flex-direction: column; align-items: center; }

        .auth-logo-circle {
            width: 56px; height: 56px; background-color: #2563eb; border-radius: 50%;
            display: flex; align-items: center; justify-content: center; color: white; margin-bottom: 16px;
            box-shadow: 0 4px 12px rgba(37, 99, 235, 0.2);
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
        .form-label span { color: #ef4444; }

        .input-wrapper { position: relative; }
        .input-icon { position: absolute; left: 14px; top: 50%; transform: translateY(-50%); color: #94a3b8; font-size: 15px; }
        .input-eye { position: absolute; right: 14px; top: 50%; transform: translateY(-50%); color: #94a3b8; cursor: pointer; font-size: 15px; }

        .form-control {
            width: 100%; height: 44px; padding: 0 14px 0 40px; background: #f8fafc;
            border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14px; color: #0f172a; outline: none;
            transition: all 0.2s;
        }
        .form-control-no-icon { padding-left: 14px; }
        .form-control:focus { border-color: #2563eb; background: #ffffff; box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1); }

        .form-row-between { display: flex; align-items: center; justify-content: space-between; margin-bottom: 24px; font-size: 13px; }
        .checkbox-label { display: flex; align-items: center; gap: 8px; color: #475569; font-weight: 500; cursor: pointer; }
        .forgot-link { color: #2563eb; text-decoration: none; font-weight: 600; }
        .forgot-link:hover { text-decoration: underline; }

        /* BUTTON STYLE - CHANGE THIS COLOR IF PROFESSOR ASKS */
        .btn-primary {
            width: 100%; height: 44px; background-color: #2563eb; color: #ffffff; border: none;
            border-radius: 8px; font-size: 15px; font-weight: 600; cursor: pointer; display: flex;
            align-items: center; justify-content: center; gap: 8px; transition: background 0.2s;
        }
        .btn-primary:hover { background-color: #1d4ed8; }

        .divider-container { display: flex; align-items: center; margin: 24px 0; color: #94a3b8; font-size: 12px; font-weight: 500; }
        .divider-container::before, .divider-container::after { content: ''; flex: 1; border-bottom: 1px solid #e2e8f0; }
        .divider-container span { padding: 0 12px; }

        .bottom-register-text { text-align: center; font-size: 14px; color: #64748b; }
        .bottom-register-text a { color: #2563eb; font-weight: 600; text-decoration: none; }

        .auth-footer { margin-top: 32px; font-size: 12px; color: #94a3b8; text-align: center; }
        .validator-error { color: #ef4444; font-size: 12px; margin-top: 4px; display: block; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="auth-logo-circle">
            <svg width="24" height="24" viewBox="0 0 24 24" fill="currentColor">
                <path d="M12 23c-4.97 0-9-4.03-9-9 0-4.93 3.42-8.86 8.05-11.47a.75.75 0 0 1 1.09.84A12.02 12.02 0 0 0 12 8c0 .28.22.5.5.5s.5-.22.5-.5c0-1.89.58-3.66 1.58-5.15a.75.75 0 0 1 1.25.77C15.02 5.06 14.5 6.7 14.5 8.5c0 3.04 2.46 5.5 5.5 5.5.28 0 .5.22.5.5C20.5 19.5 16.7 23 12 23z"/>
            </svg>
        </div>
        <h1 class="auth-app-title">Habit Tracker</h1>
        <p class="auth-app-subtitle">Build better habits, one day at a time.</p>

        <div class="auth-card">
            <h2 class="card-header-title">Welcome back</h2>
            <p class="card-header-desc">Sign in to your Habit Tracker account.</p>

            <asp:Label ID="lblSuccess" runat="server" Visible="false" style="display:block; padding:10px 14px; background:#dcfce7; border:1px solid #bbf7d0; color:#166534; border-radius:8px; font-size:13px; font-weight:600; margin-bottom:16px;"></asp:Label>
            <asp:Label ID="lblError" runat="server" Visible="false" style="display:block; padding:10px 14px; background:#fee2e2; border:1px solid #fecaca; color:#b91c1c; border-radius:8px; font-size:13px; font-weight:600; margin-bottom:16px;"></asp:Label>

            <div class="form-group">
                <label class="form-label">Username <span>*</span></label>
                <div class="input-wrapper">
                    <span class="input-icon">&#128100;</span>
                    <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter username"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername" ErrorMessage="Username is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label class="form-label">Password <span>*</span></label>
                <div class="input-wrapper">
                    <span class="input-icon">&#128274;</span>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter password"></asp:TextBox>
                    <span class="input-eye">&#128065;</span>
                </div>
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="form-row-between">
                <label class="checkbox-label">
                    <asp:CheckBox ID="chkRemember" runat="server" Checked="true" />
                    Remember me
                </label>
                <a href="ResetPassword.aspx" class="forgot-link">Forgot Password?</a>
            </div>

            <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="btn-primary" OnClick="btnLogin_Click" />

            <div class="divider-container"><span>or</span></div>

            <p class="bottom-register-text">
                Don't have an account? <a href="Register.aspx">Register here</a>
            </p>
        </div>

        <div class="auth-footer">
            Habit Tracker &copy; 2026 &mdash; B.Tech Project
        </div>
    </form>
</body>
</html>
