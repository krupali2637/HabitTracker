<%@ Page Title="Daily Check-In" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DailyCheckIn.aspx.cs" Inherits="HabitTracker.DailyCheckIn" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* PAGE 7: DAILY CHECK-IN STYLES */
        .page-header { margin-bottom: 24px; }
        .page-header h1 { font-size: 24px; font-weight: 700; color: #0f172a; margin-bottom: 4px; }
        .page-header p { font-size: 14px; color: #64748b; }

        .stats-grid-3 { display: grid; grid-template-columns: repeat(3, 1fr); gap: 20px; margin-bottom: 24px; }
        .stat-card {
            background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 24px;
            text-align: center;
        }
        .stat-value { font-size: 32px; font-weight: 700; color: #2563eb; margin-bottom: 4px; }
        .stat-label { font-size: 13px; font-weight: 600; color: #64748b; }

        /* Progress Card */
        .progress-card {
            background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 20px 24px;
            margin-bottom: 28px;
        }
        .progress-header { display: flex; justify-content: space-between; font-size: 14px; font-weight: 600; color: #334155; margin-bottom: 12px; }
        .progress-track { height: 10px; background: #e2e8f0; border-radius: 5px; overflow: hidden; }
        .progress-fill { height: 100%; background: #2563eb; width: 40%; border-radius: 5px; }

        /* Checklist Card */
        .checklist-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 24px; }
        .checklist-title { font-size: 16px; font-weight: 700; color: #0f172a; margin-bottom: 20px; }

        .check-item-row {
            display: flex; align-items: center; justify-content: space-between; padding: 16px 0;
            border-bottom: 1px solid #f1f5f9;
        }
        .check-item-row:last-child { border-bottom: none; }
        
        .check-left { display: flex; align-items: center; gap: 14px; }
        .habit-title-completed { font-size: 15px; font-weight: 600; color: #64748b; text-decoration: line-through; }
        .habit-title-pending { font-size: 15px; font-weight: 600; color: #0f172a; }
        .habit-sub-info { font-size: 12px; color: #64748b; margin-top: 2px; }

        .check-right { display: flex; align-items: center; gap: 16px; }
        .streak-tag { font-size: 12px; font-weight: 600; color: #d97706; display: flex; align-items: center; gap: 4px; }

        .badge-status { font-size: 12px; font-weight: 600; padding: 4px 12px; border-radius: 16px; }
        .badge-completed { background: #dcfce7; color: #15803d; }
        .badge-pending { background: #f1f5f9; color: #64748b; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>Daily Check-In</h1>
        <p><asp:Literal ID="litDateToday" runat="server" /></p>
    </div>

    <!-- Stat Cards (3) -->
    <div class="stats-grid-3">
        <div class="stat-card">
            <div class="stat-value"><asp:Literal ID="litCompletedCount" runat="server" Text="0" /></div>
            <div class="stat-label">Completed</div>
        </div>
        <div class="stat-card">
            <div class="stat-value" style="color: #64748b;"><asp:Literal ID="litRemainingCount" runat="server" Text="0" /></div>
            <div class="stat-label">Remaining</div>
        </div>
        <div class="stat-card">
            <div class="stat-value" style="color: #10b981;"><asp:Literal ID="litProgressPct" runat="server" Text="0%" /></div>
            <div class="stat-label">Progress</div>
        </div>
    </div>

    <!-- Daily Progress Bar Card -->
    <div class="progress-card">
        <div class="progress-header">
            <span>Daily completion &mdash; <asp:Literal ID="litProgressSummary" runat="server" Text="0 of 0 habits" /></span>
            <span><asp:Literal ID="litProgressPct2" runat="server" Text="0%" /></span>
        </div>
        <div class="progress-track">
            <div class="progress-fill" id="divProgressFill" runat="server" style="width: 0%;"></div>
        </div>
    </div>

    <!-- Checklist Card -->
    <div class="checklist-card">
        <div class="checklist-title">Mark your habits as completed for today</div>

        <asp:Repeater ID="rptCheckIns" runat="server">
            <ItemTemplate>
                <div class="check-item-row">
                    <div class="check-left">
                        <asp:HiddenField ID="hfHabitId" runat="server" Value='<%# Eval("Id") %>' />
                        <asp:CheckBox ID="chkDone" runat="server" Checked='<%# Convert.ToBoolean(Eval("IsCompleted")) %>' AutoPostBack="true" OnCheckedChanged="chkDone_CheckedChanged" />
                        <div>
                            <div class='<%# Convert.ToBoolean(Eval("IsCompleted")) ? "habit-title-completed" : "habit-title-pending" %>'><%# Eval("Habitname") %></div>
                            <div class="habit-sub-info"><%# Eval("Categoryname") %> &bull; Goal: <%# Eval("Targetdays") %> days &bull; Reminder: <%# Eval("Remindertime") %></div>
                        </div>
                    </div>
                    <div class="check-right">
                        <span class="streak-tag">&#128293; <%# Eval("TotalDone") %>d</span>
                        <span class='<%# Convert.ToBoolean(Eval("IsCompleted")) ? "badge-status badge-completed" : "badge-status badge-pending" %>'><%# Convert.ToBoolean(Eval("IsCompleted")) ? "Completed" : "Pending" %></span>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
        <asp:Label ID="lblNoCheckIns" runat="server" Visible="false" Text="No active habits to check in today. Add a habit in My Habits!" style="display:block; padding:20px; text-align:center; color:#64748b; font-size:14px;"></asp:Label>
    </div>
</asp:Content>
