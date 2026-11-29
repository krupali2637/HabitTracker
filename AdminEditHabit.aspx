<%@ Page Title="Edit Habit" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AdminEditHabit.aspx.cs" Inherits="HabitTracker.AdminEditHabit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .breadcrumb-text { font-size: 13px; color: #64748b; margin-bottom: 12px; }
        .breadcrumb-text a { color: #2563eb; text-decoration: none; }

        .page-header { margin-bottom: 24px; }
        .page-header h1 { font-size: 24px; font-weight: 700; color: #0f172a; margin-bottom: 4px; }
        .page-header p { font-size: 14px; color: #64748b; }

        .form-card {
            background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px;
            padding: 32px; max-width: 720px; box-shadow: 0 4px 16px rgba(0, 0, 0, 0.02);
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

        .form-actions-row { display: flex; align-items: center; gap: 12px; margin-top: 24px; border-top: 1px solid #e2e8f0; padding-top: 24px; }
        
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
        <a href="AdminHabits.aspx">Habit Management</a> &rsaquo; Edit Habit
    </div>

    <div class="page-header">
        <h1>Admin - Edit Habit</h1>
        <p>Modify user habit configuration and tracking parameters.</p>
    </div>

    <div class="form-card">
        <div class="form-grid-2">
            <div class="form-group">
                <label class="form-label">Habit Name <span>*</span></label>
                <asp:TextBox ID="txtHabitName" runat="server" CssClass="form-control" placeholder="Enter habit name"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvHabitName" runat="server" ControlToValidate="txtHabitName" ErrorMessage="Habit Name is required." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label class="form-label">Assigned User <span>*</span></label>
                <asp:DropDownList ID="ddlUser" runat="server" CssClass="form-control">
                    <asp:ListItem Text="-- Select User --" Value=""></asp:ListItem>
                    <asp:ListItem Text="Krupali Gajera" Value="Krupali Gajera"></asp:ListItem>
                    <asp:ListItem Text="Michael Chen" Value="Michael Chen"></asp:ListItem>
                    <asp:ListItem Text="Priya Sharma" Value="Priya Sharma"></asp:ListItem>
                    <asp:ListItem Text="James Okoye" Value="James Okoye"></asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvUser" runat="server" ControlToValidate="ddlUser" InitialValue="" ErrorMessage="Please select a user." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
        </div>

        <div class="form-grid-2">
            <div class="form-group">
                <label class="form-label">Category <span>*</span></label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control">
                    <asp:ListItem Text="-- Select Category --" Value=""></asp:ListItem>
                    <asp:ListItem Text="Health" Value="Health"></asp:ListItem>
                    <asp:ListItem Text="Learning" Value="Learning"></asp:ListItem>
                    <asp:ListItem Text="Mindfulness" Value="Mindfulness"></asp:ListItem>
                    <asp:ListItem Text="Productivity" Value="Productivity"></asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvCategory" runat="server" ControlToValidate="ddlCategory" InitialValue="" ErrorMessage="Please select a category." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label class="form-label">Frequency <span>*</span></label>
                <asp:DropDownList ID="ddlFrequency" runat="server" CssClass="form-control">
                    <asp:ListItem Text="-- Select Frequency --" Value=""></asp:ListItem>
                    <asp:ListItem Text="Daily" Value="Daily"></asp:ListItem>
                    <asp:ListItem Text="Weekly" Value="Weekly"></asp:ListItem>
                    <asp:ListItem Text="Monthly" Value="Monthly"></asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvFrequency" runat="server" ControlToValidate="ddlFrequency" InitialValue="" ErrorMessage="Please select frequency." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
        </div>

        <div class="form-grid-2">
            <div class="form-group">
                <label class="form-label">Target Goal (Days) <span>*</span></label>
                <asp:TextBox ID="txtTargetDays" runat="server" CssClass="form-control" placeholder="Enter target days (e.g. 30)"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvTargetDays" runat="server" ControlToValidate="txtTargetDays" ErrorMessage="Target days is required." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:RangeValidator ID="rvTargetDays" runat="server" ControlToValidate="txtTargetDays" Type="Integer" MinimumValue="1" MaximumValue="365" ErrorMessage="Target days must be between 1 and 365." CssClass="validator-error" Display="Dynamic"></asp:RangeValidator>
            </div>

            <div class="form-group">
                <label class="form-label">Reminder Time <span>*</span></label>
                <asp:TextBox ID="txtReminderTime" runat="server" CssClass="form-control" placeholder="e.g. 07:00 AM"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvReminderTime" runat="server" ControlToValidate="txtReminderTime" ErrorMessage="Reminder time is required." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
        </div>

        <div class="form-group">
            <label class="form-label">Status <span>*</span></label>
            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                <asp:ListItem Text="Active" Value="Active"></asp:ListItem>
                <asp:ListItem Text="Inactive" Value="Inactive"></asp:ListItem>
            </asp:DropDownList>
            <asp:RequiredFieldValidator ID="rfvStatus" runat="server" ControlToValidate="ddlStatus" InitialValue="" ErrorMessage="Please select status." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-actions-row">
            <asp:Button ID="btnUpdateHabit" runat="server" Text="Update Habit" CssClass="btn-save" OnClick="btnUpdateHabit_Click" />
            <a href="AdminHabits.aspx" class="btn-cancel">Cancel</a>
        </div>
    </div>
</asp:Content>
