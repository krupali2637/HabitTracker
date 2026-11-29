<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="HabitTracker.Register" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Create Account - Habit Tracker</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet" />
    <style>
        /* PAGE 2: REGISTER PAGE STYLES */
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Inter', sans-serif; }
        body { background-color: #f1f5f9; min-height: 100vh; display: flex; flex-direction: column; align-items: center; justify-content: center; padding: 24px; }
        form { width: 100%; max-width: 520px; display: flex; flex-direction: column; align-items: center; }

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

        .form-grid-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
        .form-group { margin-bottom: 20px; text-align: left; }
        .form-label { display: block; font-size: 13px; font-weight: 600; color: #334155; margin-bottom: 8px; }
        .form-label span { color: #ef4444; }

        .input-wrapper { position: relative; }
        .input-icon { position: absolute; left: 14px; top: 50%; transform: translateY(-50%); color: #94a3b8; font-size: 15px; }
        .input-eye { position: absolute; right: 14px; top: 50%; transform: translateY(-50%); color: #94a3b8; cursor: pointer; font-size: 15px; }

        .form-control {
            width: 100%; height: 44px; padding: 0 14px; background: #f8fafc;
            border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14px; color: #0f172a; outline: none;
            transition: all 0.2s;
        }
        .form-control-with-icon { padding-left: 40px; }
        .form-control:focus { border-color: #2563eb; background: #ffffff; box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1); }

        .checkbox-container { margin-bottom: 24px; font-size: 13px; color: #475569; display: flex; align-items: center; gap: 8px; }
        .checkbox-container a { color: #2563eb; text-decoration: none; font-weight: 600; }

        /* BUTTON STYLE - CHANGE THIS COLOR IF PROFESSOR ASKS */
        .btn-primary {
            width: 100%; height: 44px; background-color: #2563eb; color: #ffffff; border: none;
            border-radius: 8px; font-size: 15px; font-weight: 600; cursor: pointer; display: flex;
            align-items: center; justify-content: center; gap: 8px; transition: background 0.2s;
        }
        .btn-primary:hover { background-color: #1d4ed8; }

        .bottom-login-text { text-align: center; font-size: 14px; color: #64748b; margin-top: 20px; }
        .bottom-login-text a { color: #2563eb; font-weight: 600; text-decoration: none; }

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
            <h2 class="card-header-title">Create Account</h2>
            <p class="card-header-desc">Join Habit Tracker and start building better habits.</p>

            <div class="form-grid-2">
                <div class="form-group">
                    <label class="form-label">Full Name <span>*</span></label>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="Enter full name"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName" ErrorMessage="Full Name is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <div class="form-group">
                    <label class="form-label">Username <span>*</span></label>
                    <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter username"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername" ErrorMessage="Username is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>

            <div class="form-grid-2">
                <div class="form-group">
                    <label class="form-label">Email Address <span>*</span></label>
                    <div class="input-wrapper">
                        <span class="input-icon">&#9993;</span>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control form-control-with-icon" placeholder="Enter email address"></asp:TextBox>
                    </div>
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ErrorMessage="Invalid email address format" CssClass="validator-error" Display="Dynamic"></asp:RegularExpressionValidator>
                </div>

                <div class="form-group">
                    <label class="form-label">Date of Birth</label>
                    <asp:TextBox ID="txtDOB" runat="server" TextMode="Date" CssClass="form-control" placeholder="Enter date of birth"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="form-label">Gender <span>*</span></label>
                <div style="display: flex; align-items: center; gap: 24px; padding: 10px 14px; background: #f8fafc; border: 1px solid #cbd5e1; border-radius: 8px; height: 44px;">
                    <asp:RadioButtonList ID="rblGender" runat="server" RepeatDirection="Horizontal" RepeatLayout="Flow" style="display:flex; gap:24px; font-size:14px; color:#0f172a; font-weight:500;">
                        <asp:ListItem Text=" Male" Value="Male"></asp:ListItem>
                        <asp:ListItem Text=" Female" Value="Female"></asp:ListItem>
                    </asp:RadioButtonList>
                </div>
                <asp:RequiredFieldValidator ID="rfvGender" runat="server" ControlToValidate="rblGender" ErrorMessage="Please select gender" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label class="form-label">Password <span>*</span></label>
                <div class="input-wrapper">
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter password"></asp:TextBox>
                    <span class="input-eye">&#128065;</span>
                </div>
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label class="form-label">Confirm Password <span>*</span></label>
                <div class="input-wrapper">
                    <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter confirm password"></asp:TextBox>
                    <span class="input-eye">&#128065;</span>
                </div>
                <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" ControlToValidate="txtConfirmPassword" ErrorMessage="Confirm password is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:CompareValidator ID="cvPassword" runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtPassword" ErrorMessage="Passwords do not match" CssClass="validator-error" Display="Dynamic"></asp:CompareValidator>
            </div>

           

            <asp:Label ID="lblError" runat="server" Visible="false" style="display:block; padding:10px 14px; background:#fee2e2; border:1px solid #fecaca; color:#b91c1c; border-radius:8px; font-size:13px; font-weight:600; margin-bottom:16px;"></asp:Label>

            <asp:Button ID="btnRegister" runat="server" Text="Create Account" CssClass="btn-primary" OnClick="btnRegister_Click" />

            <p class="bottom-login-text">
                Already have an account? <a href="Login.aspx">Sign in</a>
            </p>
        </div>

        <div class="auth-footer">
            Habit Tracker &copy; 2026 &mdash; B.Tech Project
        </div>
    </form>
</body>
</html>
