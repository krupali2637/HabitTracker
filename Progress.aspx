<%@ Page Title="Progress Tracking" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Progress.aspx.cs" Inherits="HabitTracker.ProgressPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* PAGE 8: PROGRESS TRACKING STYLES */
        .page-header { margin-bottom: 24px; }
        .page-header h1 { font-size: 24px; font-weight: 700; color: #0f172a; margin-bottom: 4px; }
        .page-header p { font-size: 14px; color: #64748b; }

        .stats-grid-4 { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; margin-bottom: 28px; }
        .stat-card {
            background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 20px;
            display: flex; justify-content: space-between; align-items: flex-start;
        }
        .stat-label { font-size: 11px; font-weight: 700; text-transform: uppercase; color: #64748b; tracking: 0.05em; margin-bottom: 8px; }
        .stat-value { font-size: 28px; font-weight: 700; color: #0f172a; margin-bottom: 4px; }
        .stat-subtext { font-size: 12px; color: #64748b; }
        .stat-icon-box {
            width: 40px; height: 40px; border-radius: 10px; display: flex; align-items: center; justify-content: center; font-size: 18px;
        }
        .bg-amber-light { background: #fffbeb; color: #f59e0b; }
        .bg-pink-light { background: #fdf2f8; color: #ec4899; }
        .bg-blue-light { background: #eff6ff; color: #2563eb; }
        .bg-emerald-light { background: #ecfdf5; color: #10b981; }

        .charts-row-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 28px; }
        .card-box { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 24px; }
        .card-box-header { margin-bottom: 20px; }
        .card-box-title { font-size: 16px; font-weight: 700; color: #0f172a; margin-bottom: 4px; }
        .card-box-subtitle { font-size: 12px; color: #64748b; }

        /* Per-Habit Progress */
        .habit-progress-item { margin-bottom: 20px; }
        .habit-progress-item:last-child { margin-bottom: 0; }
        .habit-progress-info { display: flex; justify-content: space-between; font-size: 14px; font-weight: 600; color: #1e293b; margin-bottom: 8px; }
        .streak-info-text { font-size: 12px; color: #64748b; }
        .habit-bar-track { height: 10px; background: #e2e8f0; border-radius: 5px; overflow: hidden; }
        
        /* BAR STYLE - CHANGE THIS COLOR IF PROFESSOR ASKS */
        .habit-bar-fill { height: 100%; background: #2563eb; border-radius: 5px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>Progress Tracking</h1>
        <p>Track your streaks and completion rates over time.</p>
    </div>

    <!-- 4 Stat Cards -->
    <div class="stats-grid-4">
        <div class="stat-card">
            <div>
                <div class="stat-label">Current Streak</div>
                <div class="stat-value"><asp:Literal ID="litCurrentStreak" runat="server" Text="0 days" /></div>
            </div>
            <div class="stat-icon-box bg-amber-light">&#128293;</div>
        </div>

        <div class="stat-card">
            <div>
                <div class="stat-label">Longest Streak</div>
                <div class="stat-value"><asp:Literal ID="litLongestStreak" runat="server" Text="0 days" /></div>
            </div>
            <div class="stat-icon-box bg-pink-light">&#127941;</div>
        </div>

        <div class="stat-card">
            <div>
                <div class="stat-label">This Month</div>
                <div class="stat-value"><asp:Literal ID="litThisMonth" runat="server" Text="0%" /></div>
                <div class="stat-subtext">Completion rate</div>
            </div>
            <div class="stat-icon-box bg-blue-light">&#128197;</div>
        </div>

        <div class="stat-card">
            <div>
                <div class="stat-label">All Time</div>
                <div class="stat-value"><asp:Literal ID="litAllTime" runat="server" Text="0%" /></div>
                <div class="stat-subtext">Overall rate</div>
            </div>
            <div class="stat-icon-box bg-emerald-light">&#128202;</div>
        </div>
    </div>

    <!-- Charts Row -->
    <div class="charts-row-grid">
        <div class="card-box">
            <div class="card-box-header">
                <div class="card-box-title">Monthly Completion Rate</div>
                <div class="card-box-subtitle">Last 6 months</div>
            </div>
            <canvas id="monthlyRateChart" height="150"></canvas>
        </div>

        <div class="card-box">
            <div class="card-box-header">
                <div class="card-box-title">Category Distribution</div>
                <div class="card-box-subtitle">Habits by category</div>
            </div>
            <canvas id="categoryPieChart" height="150"></canvas>
        </div>
    </div>

    <!-- Per-Habit Progress Card -->
    <div class="card-box">
        <div class="card-box-header">
            <div class="card-box-title">Per-Habit Progress</div>
        </div>

        <asp:Repeater ID="rptHabitProgress" runat="server">
            <ItemTemplate>
                <div class="habit-progress-item">
                    <div class="habit-progress-info">
                        <span><%# Eval("Habitname") %></span>
                        <span class="streak-info-text"><%# Eval("TotalDone") %> day streak (<%# Eval("Pct") %>%)</span>
                    </div>
                    <div class="habit-bar-track">
                        <div class="habit-bar-fill" style='<%# "width: " + Eval("Pct") + "%;" %>'></div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
        <asp:Label ID="lblNoProgress" runat="server" Visible="false" Text="No habits tracked yet." style="display:block; padding:16px; color:#64748b; font-size:14px;"></asp:Label>
    </div>

    <script>
        document.addEventListener("DOMContentLoaded", function () {
            const ctxBar = document.getElementById('monthlyRateChart').getContext('2d');
            new Chart(ctxBar, {
                type: 'bar',
                data: {
                    labels: [<asp:Literal ID="litMonthLabels" runat="server" Text="'Mar','Apr','May','Jun','Jul','Aug'" />],
                    datasets: [{
                        label: 'Completion %',
                        data: [<asp:Literal ID="litMonthData" runat="server" Text="0,0,0,0,0,0" />],
                        backgroundColor: '#2563eb',
                        borderRadius: 6
                    }]
                },
                options: {
                    animation: false,
                    responsive: true,
                    plugins: { legend: { display: false } },
                    scales: { y: { beginAtZero: true, max: 100 } }
                }
            });

            const ctxPie = document.getElementById('categoryPieChart').getContext('2d');
            new Chart(ctxPie, {
                type: 'pie',
                data: {
                    labels: [<asp:Literal ID="litCatLabels" runat="server" Text="'No Habits'" />],
                    datasets: [{
                        data: [<asp:Literal ID="litCatData" runat="server" Text="1" />],
                        backgroundColor: ['#2563eb', '#10b981', '#f59e0b', '#a855f7', '#ec4899', '#6366f1']
                    }]
                },
                options: {
                    animation: false,
                    responsive: true,
                    plugins: { legend: { position: 'right' } }
                }
            });
        });
    </script>
</asp:Content>
