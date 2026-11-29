<%@ Page Title="Goals & Reminders" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="GoalsReminders.aspx.cs" Inherits="HabitTracker.GoalsReminders" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* PAGE 9: GOALS & REMINDERS STYLES */
        .page-header { margin-bottom: 24px; }
        .page-header h1 { font-size: 24px; font-weight: 700; color: #0f172a; margin-bottom: 4px; }
        .page-header p { font-size: 14px; color: #64748b; }

        .cards-grid-2x2 { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 28px; }
        .settings-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 24px; }
        .card-header-title { font-size: 16px; font-weight: 700; color: #0f172a; margin-bottom: 20px; display: flex; align-items: center; gap: 10px; }

        .form-group { margin-bottom: 16px; }
        .form-group:last-child { margin-bottom: 0; }
        .form-label { display: block; font-size: 13px; font-weight: 600; color: #334155; margin-bottom: 6px; }

        .form-control {
            width: 100%; height: 42px; padding: 0 14px; background: #f8fafc;
            border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14px; color: #0f172a; outline: none;
        }

        .checkbox-group { display: flex; flex-direction: column; gap: 14px; }
        .checkbox-item { display: flex; align-items: center; gap: 10px; font-size: 13px; color: #334155; font-weight: 500; }

        .actions-row { display: flex; align-items: center; gap: 12px; }
        
        /* BUTTON STYLE - CHANGE THIS COLOR IF PROFESSOR ASKS */
        .btn-save-prefs {
            background-color: #2563eb; color: #ffffff; border: none; padding: 12px 24px;
            border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: background 0.2s;
        }
        .btn-save-prefs:hover { background-color: #1d4ed8; }

        .btn-reset-defaults {
            background-color: #ffffff; color: #475569; border: 1px solid #cbd5e1; padding: 12px 20px;
            border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: background 0.2s;
        }
        .btn-reset-defaults:hover { background-color: #f1f5f9; }
        .validator-error { color: #ef4444; font-size: 12px; margin-top: 4px; display: block; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>Goals &amp; Reminders</h1>
        <p>Set targets and configure reminder notifications.</p>
    </div>

    <asp:Label ID="lblMessage" runat="server" Visible="false" style="display:block; padding:12px 16px; background:#dcfce7; border:1px solid #bbf7d0; color:#166534; border-radius:8px; font-size:13px; font-weight:600; margin-bottom:20px;"></asp:Label>

    <div class="cards-grid-2x2">
        <!-- Daily Goals -->
        <div class="settings-card">
            <div class="card-header-title">
                <span>&#127919; Daily Goals</span>
            </div>
            <div class="form-group">
                <label class="form-label">Daily Habit Target</label>
                <asp:TextBox ID="txtDailyTarget" runat="server" CssClass="form-control" placeholder="Enter daily habit target (e.g. 5)"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvDailyTarget" runat="server" ControlToValidate="txtDailyTarget" ErrorMessage="Daily habit target is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:RangeValidator ID="rvDailyTarget" runat="server" ControlToValidate="txtDailyTarget" MinimumValue="1" MaximumValue="100" Type="Integer" ErrorMessage="Enter a number between 1 and 100" CssClass="validator-error" Display="Dynamic"></asp:RangeValidator>
            </div>
            <div class="form-group">
                <label class="form-label">Daily Completion Goal (%)</label>
                <asp:TextBox ID="txtDailyGoalPct" runat="server" CssClass="form-control" placeholder="Enter completion goal % (e.g. 80)"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvDailyGoalPct" runat="server" ControlToValidate="txtDailyGoalPct" ErrorMessage="Daily goal % is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:RangeValidator ID="rvDailyGoalPct" runat="server" ControlToValidate="txtDailyGoalPct" MinimumValue="1" MaximumValue="100" Type="Integer" ErrorMessage="Enter a percentage between 1 and 100" CssClass="validator-error" Display="Dynamic"></asp:RangeValidator>
            </div>
            <div class="form-group">
                <label class="form-label">Daily Focus Time (minutes)</label>
                <asp:TextBox ID="txtFocusTime" runat="server" CssClass="form-control" placeholder="Enter focus time in minutes"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvFocusTime" runat="server" ControlToValidate="txtFocusTime" ErrorMessage="Focus time is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:RangeValidator ID="rvFocusTime" runat="server" ControlToValidate="txtFocusTime" MinimumValue="1" MaximumValue="1440" Type="Integer" ErrorMessage="Enter minutes between 1 and 1440" CssClass="validator-error" Display="Dynamic"></asp:RangeValidator>
            </div>
        </div>

        <!-- Weekly Goals -->
        <div class="settings-card">
            <div class="card-header-title">
                <span>&#128197; Weekly Goals</span>
            </div>
            <div class="form-group">
                <label class="form-label">Weekly Streak Target (days)</label>
                <asp:TextBox ID="txtWeeklyStreakTarget" runat="server" CssClass="form-control" placeholder="Enter weekly streak target"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvWeeklyStreakTarget" runat="server" ControlToValidate="txtWeeklyStreakTarget" ErrorMessage="Weekly streak target is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:RangeValidator ID="rvWeeklyStreakTarget" runat="server" ControlToValidate="txtWeeklyStreakTarget" MinimumValue="1" MaximumValue="7" Type="Integer" ErrorMessage="Enter days between 1 and 7" CssClass="validator-error" Display="Dynamic"></asp:RangeValidator>
            </div>
            <div class="form-group">
                <label class="form-label">Weekly New Habits Limit</label>
                <asp:TextBox ID="txtWeeklyHabitsLimit" runat="server" CssClass="form-control" placeholder="Enter new habits limit"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvWeeklyHabitsLimit" runat="server" ControlToValidate="txtWeeklyHabitsLimit" ErrorMessage="Weekly habits limit is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:RangeValidator ID="rvWeeklyHabitsLimit" runat="server" ControlToValidate="txtWeeklyHabitsLimit" MinimumValue="1" MaximumValue="50" Type="Integer" ErrorMessage="Enter a limit between 1 and 50" CssClass="validator-error" Display="Dynamic"></asp:RangeValidator>
            </div>
            <div class="form-group">
                <label class="form-label">Weekly Review Day</label>
                <asp:TextBox ID="txtReviewDay" runat="server" CssClass="form-control" placeholder="Enter review day (e.g. Sunday)"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvReviewDay" runat="server" ControlToValidate="txtReviewDay" ErrorMessage="Review day is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
        </div>

        <!-- Reminder Times -->
        <div class="settings-card">
            <div class="card-header-title">
                <span>&#9200; Reminder Times</span>
            </div>
            <div class="form-group">
                <label class="form-label">Morning Reminder</label>
                <asp:TextBox ID="txtMorningReminder" runat="server" CssClass="form-control" placeholder="Enter morning reminder time"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvMorningReminder" runat="server" ControlToValidate="txtMorningReminder" ErrorMessage="Morning reminder time is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
            <div class="form-group">
                <label class="form-label">Evening Reminder</label>
                <asp:TextBox ID="txtEveningReminder" runat="server" CssClass="form-control" placeholder="Enter evening reminder time"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvEveningReminder" runat="server" ControlToValidate="txtEveningReminder" ErrorMessage="Evening reminder time is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
            <div class="form-group">
                <label class="form-label">Streak Alert Time</label>
                <asp:TextBox ID="txtStreakAlert" runat="server" CssClass="form-control" placeholder="Enter streak alert time"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvStreakAlert" runat="server" ControlToValidate="txtStreakAlert" ErrorMessage="Streak alert time is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
        </div>

        <!-- Notification Preferences -->
        <div class="settings-card">
            <div class="card-header-title">
                <span>&#128276; Notification Preferences</span>
            </div>
            <div class="checkbox-group">
                <label class="checkbox-item">
                    <asp:CheckBox ID="chkEmailReminders" runat="server" Checked="true" />
                    <span>Email reminders</span>
                </label>
                <label class="checkbox-item">
                    <asp:CheckBox ID="chkPushNotifs" runat="server" Checked="true" />
                    <span>Browser push notifications</span>
                </label>
                <label class="checkbox-item">
                    <asp:CheckBox ID="chkDailySummary" runat="server" Checked="true" />
                    <span>Daily summary email</span>
                </label>
                <label class="checkbox-item">
                    <asp:CheckBox ID="chkWeeklyDigest" runat="server" Checked="false" />
                    <span>Weekly progress digest</span>
                </label>
                <label class="checkbox-item">
                    <asp:CheckBox ID="chkStreakAlerts" runat="server" Checked="true" />
                    <span>Streak milestone alerts</span>
                </label>
                <label class="checkbox-item">
                    <asp:CheckBox ID="chkSound" runat="server" Checked="true" />
                    <span>Habit completion sound</span>
                </label>
            </div>
        </div>
    </div>

    <div class="actions-row">
        <asp:Button ID="btnSaveGoals" runat="server" Text="Save Goals & Preferences" CssClass="btn-save-prefs" OnClick="btnSaveGoals_Click" />
        <asp:Button ID="btnResetGoals" runat="server" Text="Reset to Defaults" CssClass="btn-reset-defaults" OnClick="btnResetGoals_Click" CausesValidation="false" />
    </div>
</asp:Content>
