<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="HabitTracker.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* PAGE 4: DASHBOARD STYLES */
        .dash-header { display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 24px; }
        .dash-title-group h1 { font-size: 24px; font-weight: 700; color: #0f172a; margin-bottom: 4px; }
        .dash-title-group p { font-size: 14px; color: #64748b; }

        /* BUTTON STYLE - CHANGE THIS COLOR IF PROFESSOR ASKS */
        .btn-quick-add {
            background-color: #2563eb; color: #ffffff; border: none; padding: 10px 18px;
            border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; display: flex;
            align-items: center; gap: 8px; text-decoration: none; transition: background 0.2s;
        }
        .btn-quick-add:hover { background-color: #1d4ed8; }

        /* Stat Cards Grid */
        .stats-grid-4 { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; margin-bottom: 28px; }
        .stat-card {
            background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 20px;
            display: flex; justify-content: space-between; align-items: flex-start; position: relative;
        }
        .stat-label { font-size: 11px; font-weight: 700; text-transform: uppercase; color: #64748b; tracking: 0.05em; margin-bottom: 8px; }
        .stat-value { font-size: 28px; font-weight: 700; color: #0f172a; margin-bottom: 4px; }
        .stat-subtext { font-size: 12px; color: #64748b; }
        .stat-icon-box {
            width: 40px; height: 40px; border-radius: 10px; display: flex; align-items: center; justify-content: center; font-size: 18px;
        }
        .bg-blue-light { background: #eff6ff; color: #2563eb; }
        .bg-emerald-light { background: #ecfdf5; color: #10b981; }
        .bg-amber-light { background: #fffbeb; color: #f59e0b; }
        .bg-purple-light { background: #faf5ff; color: #a855f7; }

        /* Charts Row Grid */
        .charts-row-grid { display: grid; grid-template-columns: 2fr 1fr; gap: 20px; margin-bottom: 28px; }
        .card-box { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 24px; }
        .card-box-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .card-box-title { font-size: 16px; font-weight: 700; color: #0f172a; }

        /* Today's Habits List */
        .habits-list { display: flex; flex-direction: column; gap: 12px; }
        .habit-item-card {
            display: flex; align-items: center; justify-content: space-between;
            padding: 14px 20px; background: #ffffff; border: 1px solid #e2e8f0; border-radius: 10px;
        }
        .habit-left-info { display: flex; align-items: center; gap: 14px; }
        .check-circle-icon {
            width: 24px; height: 24px; border-radius: 50%; border: 2px solid #cbd5e1;
            display: flex; align-items: center; justify-content: center; cursor: pointer; color: white; font-size: 12px;
        }
        .check-circle-icon.completed { background: #10b981; border-color: #10b981; }
        .habit-name-text { font-size: 14px; font-weight: 600; color: #0f172a; margin-bottom: 2px; }
        .habit-meta-text { font-size: 12px; color: #64748b; }

        .habit-right-info { display: flex; align-items: center; gap: 16px; }
        .streak-pill { font-size: 12px; font-weight: 600; color: #d97706; display: flex; align-items: center; gap: 4px; }
        .status-badge {
            font-size: 12px; font-weight: 600; padding: 4px 12px; border-radius: 20px; text-align: center;
        }
        .badge-done { background: #dcfce7; color: #15803d; }
        .badge-pending { background: #f1f5f9; color: #64748b; }
        .view-all-link { color: #2563eb; font-size: 13px; font-weight: 600; text-decoration: none; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header -->
    <div class="dash-header">
        <div class="dash-title-group">
            <h1>Good morning, <asp:Literal ID="litUserName" runat="server" Text="User" />!</h1>
            <p><asp:Literal ID="litTodayDate" runat="server" /></p>
        </div>
        <a href="EditHabit.aspx" class="btn-quick-add">Quick Add Habit</a>
    </div>

    <!-- Stat Cards (4) -->
    <div class="stats-grid-4">
        <div class="stat-card">
            <div>
                <div class="stat-label">Total Habits</div>
                <div class="stat-value"><asp:Literal ID="litTotalHabits" runat="server" Text="0" /></div>
            </div>
            <div class="stat-icon-box bg-blue-light">&#128214;</div>
        </div>

        <div class="stat-card">
            <div>
                <div class="stat-label">Completed Today</div>
                <div class="stat-value"><asp:Literal ID="litCompletedToday" runat="server" Text="0" /></div>
                <div class="stat-subtext">of <asp:Literal ID="litTotalHabitsSub" runat="server" Text="0" /> habits</div>
            </div>
            <div class="stat-icon-box bg-emerald-light">&#10003;</div>
        </div>

        <div class="stat-card">
            <div>
                <div class="stat-label">Current Streak</div>
                <div class="stat-value"><asp:Literal ID="litCurrentStreak" runat="server" Text="0 days" /></div>
                <div class="stat-subtext">Personal best: <asp:Literal ID="litBestStreak" runat="server" Text="0 days" /></div>
            </div>
            <div class="stat-icon-box bg-amber-light">&#128293;</div>
        </div>

        <div class="stat-card">
            <div>
                <div class="stat-label">Completion Rate</div>
                <div class="stat-value"><asp:Literal ID="litCompletionRate" runat="server" Text="0%" /></div>
                <div class="stat-subtext">This week</div>
            </div>
            <div class="stat-icon-box bg-purple-light">&#128200;</div>
        </div>
    </div>

    <!-- Charts Row -->
    <div class="charts-row-grid">
        <div class="card-box">
            <div class="card-box-header">
                <div class="card-box-title">Weekly Progress</div>
            </div>
            <canvas id="weeklyProgressChart" height="140"></canvas>
        </div>

        <div class="card-box">
            <div class="card-box-header">
                <div class="card-box-title">By Category</div>
            </div>
            <canvas id="categoryDoughnutChart" height="140"></canvas>
        </div>
    </div>

    <!-- Today's Habits Section -->
    <div class="card-box">
        <div class="card-box-header">
            <div class="card-box-title">Today's Habits</div>
            <a href="MyHabits.aspx" class="view-all-link">View All</a>
        </div>

        <div class="habits-list">
            <asp:Repeater ID="rptTodayHabits" runat="server">
                <ItemTemplate>
                    <div class="habit-item-card">
                        <div class="habit-left-info">
                            <div class='<%# Convert.ToBoolean(Eval("IsCompleted")) ? "check-circle-icon completed" : "check-circle-icon" %>'><%# Convert.ToBoolean(Eval("IsCompleted")) ? "&#10003;" : "" %></div>
                            <div>
                                <div class="habit-name-text"><%# Eval("Habitname") %></div>
                                <div class="habit-meta-text"><%# Eval("Categoryname") %> &bull; <%# Eval("Targetdays") %> days &bull; <%# Eval("Frequency") %></div>
                            </div>
                        </div>
                        <div class="habit-right-info">
                            <span class="streak-pill">&#128293; <%# Eval("TotalDone") %>d</span>
                            <span class='<%# Convert.ToBoolean(Eval("IsCompleted")) ? "status-badge badge-done" : "status-badge badge-pending" %>'><%# Convert.ToBoolean(Eval("IsCompleted")) ? "Done" : "Pending" %></span>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            <asp:Label ID="lblNoHabits" runat="server" Visible="false" Text="No habits added yet. Click 'Quick Add Habit' to get started!" style="display:block; padding:20px; text-align:center; color:#64748b; font-size:14px;"></asp:Label>
        </div>
    </div>

    <!-- Chart.js Script -->
    <script>
        document.addEventListener("DOMContentLoaded", function () {
            // Weekly Progress Bar Chart
            const ctxBar = document.getElementById('weeklyProgressChart').getContext('2d');
            new Chart(ctxBar, {
                type: 'bar',
                data: {
                    labels: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
                    datasets: [{
                        label: 'Completed Habits',
                        data: [<asp:Literal ID="litWeeklyData" runat="server" Text="0,0,0,0,0,0,0" />],
                        backgroundColor: '#dbeafe',
                        hoverBackgroundColor: '#2563eb',
                        borderRadius: 6
                    }]
                },
                options: {
                    animation: false,
                    responsive: true,
                    plugins: { legend: { display: false } },
                    scales: {
                        y: { beginAtZero: true, grid: { color: '#f1f5f9' } },
                        x: { grid: { display: false } }
                    }
                }
            });

            // Category Doughnut Chart
            const ctxDoughnut = document.getElementById('categoryDoughnutChart').getContext('2d');
            new Chart(ctxDoughnut, {
                type: 'doughnut',
                data: {
                    labels: [<asp:Literal ID="litCatLabels" runat="server" Text="'No Habits'" />],
                    datasets: [{
                        data: [<asp:Literal ID="litCatData" runat="server" Text="1" />],
                        backgroundColor: ['#2563eb', '#38bdf8', '#f59e0b', '#a855f7', '#ec4899', '#10b981']
                    }]
                },
                options: {
                    animation: false,
                    responsive: true,
                    plugins: { legend: { position: 'bottom' } }
                }
            });
        });
    </script>
</asp:Content>
