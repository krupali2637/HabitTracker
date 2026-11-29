<%@ Page Title="Edit Habit" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="EditHabit.aspx.cs" Inherits="HabitTracker.EditHabit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* PAGE 6: EDIT HABIT STYLES */
        .breadcrumb-text { font-size: 13px; color: #64748b; margin-bottom: 12px; }
        .breadcrumb-text a { color: #2563eb; text-decoration: none; }

        .page-header { margin-bottom: 24px; }
        .page-header h1 { font-size: 24px; font-weight: 700; color: #0f172a; margin-bottom: 4px; }
        .page-header p { font-size: 14px; color: #64748b; }

        .form-card {
            background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px;
            padding: 32px; max-width: 680px; box-shadow: 0 4px 16px rgba(0, 0, 0, 0.02);
        }

        .form-grid-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
        .form-group { margin-bottom: 20px; }
        .form-label { display: block; font-size: 13px; font-weight: 600; color: #334155; margin-bottom: 8px; }
        .form-label span { color: #ef4444; }

        .form-control {
            width: 100%; height: 44px; padding: 0 14px; background: #f8fafc;
            border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14px; color: #0f172a; outline: none;
            transition: all 0.2s;
        }
        .form-control:focus { border-color: #2563eb; background: #ffffff; box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1); }
        select.form-control { cursor: pointer; }
        textarea.form-control { height: 96px; padding: 12px 14px; resize: vertical; }

        .checkbox-container { margin-bottom: 24px; font-size: 13px; color: #334155; font-weight: 500; display: flex; align-items: center; gap: 8px; }

        .form-actions-row { display: flex; align-items: center; gap: 12px; margin-top: 24px; border-top: 1px solid #e2e8f0; padding-top: 24px; }
        
        /* BUTTON STYLE - CHANGE THIS COLOR IF PROFESSOR ASKS */
        .btn-save {
            background-color: #2563eb; color: #ffffff; border: none; padding: 10px 24px;
            border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; display: flex;
            align-items: center; gap: 8px; transition: background 0.2s;
        }
        .btn-save:hover { background-color: #1d4ed8; }

        .btn-cancel {
            background-color: #ffffff; color: #475569; border: 1px solid #cbd5e1; padding: 10px 20px;
            border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; text-decoration: none;
            transition: background 0.2s;
        }
        .btn-cancel:hover { background-color: #f1f5f9; }
        .validator-error { color: #ef4444; font-size: 12px; margin-top: 4px; display: block; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="breadcrumb-text">
        <a href="MyHabits.aspx">My Habits</a> &rsaquo; Edit Habit
    </div>

    <div class="page-header">
        <h1>Habit Details</h1>
        <p>Fill in the details for your habit.</p>
    </div>

    <div class="form-card">
        <div class="form-group">
            <label class="form-label">Habit Name <span>*</span></label>
            <asp:TextBox ID="txtHabitName" runat="server" CssClass="form-control" placeholder="Enter habit name"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvHabitName" runat="server" ControlToValidate="txtHabitName" ErrorMessage="Habit Name is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-grid-2">
            <div class="form-group">
                <label class="form-label">Category</label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control">
                    <asp:ListItem Text="Health" Value="Health" Selected="True"></asp:ListItem>
                    <asp:ListItem Text="Learning" Value="Learning"></asp:ListItem>
                    <asp:ListItem Text="Mindfulness" Value="Mindfulness"></asp:ListItem>
                    <asp:ListItem Text="Productivity" Value="Productivity"></asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="form-group">
                <label class="form-label">Frequency</label>
                <asp:DropDownList ID="ddlFrequency" runat="server" CssClass="form-control">
                    <asp:ListItem Text="Daily" Value="Daily" Selected="True"></asp:ListItem>
                    <asp:ListItem Text="Weekly" Value="Weekly"></asp:ListItem>
                    <asp:ListItem Text="Monthly" Value="Monthly"></asp:ListItem>
                </asp:DropDownList>
            </div>
        </div>

        <div class="form-grid-2">
            <div class="form-group">
                <label class="form-label">Goal / Target <span>*</span></label>
                <asp:TextBox ID="txtGoalTarget" runat="server" CssClass="form-control" placeholder="Enter goal or target (e.g. 30 min)"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvGoalTarget" runat="server" ControlToValidate="txtGoalTarget" ErrorMessage="Goal target is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label class="form-label">Reminder Time <span>*</span></label>
                <asp:TextBox ID="txtReminderTime" runat="server" CssClass="form-control" placeholder="Enter reminder time (e.g. 06:30 AM)"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvReminderTime" runat="server" ControlToValidate="txtReminderTime" ErrorMessage="Reminder time is required" CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
        </div>

        <div class="form-group">
            <label class="form-label">Notes (optional)</label>
            <asp:TextBox ID="txtNotes" runat="server" TextMode="MultiLine" CssClass="form-control" placeholder="Any extra notes or motivation..."></asp:TextBox>
        </div>

        <div class="checkbox-container">
            <asp:CheckBox ID="chkHabitActive" runat="server" Checked="true" />
            <span>Habit is active</span>
        </div>

        <div class="form-actions-row">
            <asp:Button ID="btnSaveHabit" runat="server" Text="Save Habit" CssClass="btn-save" OnClick="btnSaveHabit_Click" />
            <a href="MyHabits.aspx" class="btn-cancel">Cancel</a>
        </div>
    </div>
</asp:Content>
