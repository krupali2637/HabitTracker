<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="HabitTracker.AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* PAGE 13: ADMIN DASHBOARD STYLES */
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
        .bg-blue-light { background: #eff6ff; color: #2563eb; }
        .bg-emerald-light { background: #ecfdf5; color: #10b981; }
        .bg-amber-light { background: #fffbeb; color: #f59e0b; }
        .bg-purple-light { background: #faf5ff; color: #a855f7; }

        .charts-row-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 28px; }
        .card-box { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 24px; }
        .card-box-header { margin-bottom: 20px; }
        .card-box-title { font-size: 16px; font-weight: 700; color: #0f172a; }

        /* User Activity List */
        .user-activity-list { display: flex; flex-direction: column; }
        .user-act-item {
            display: flex; align-items: center; justify-content: space-between;
            padding: 14px 0; border-bottom: 1px solid #f1f5f9;
        }
        .user-act-item:last-child { border-bottom: none; }
        
        .user-act-left { display: flex; align-items: center; gap: 12px; }
        .user-avatar-sm {
            width: 36px; height: 36px; background-color: #dbeafe; color: #1e40af; border-radius: 50%;
            display: flex; align-items: center; justify-content: center; font-weight: 700; font-size: 13px;
        }
        .user-act-name { font-size: 14px; font-weight: 600; color: #0f172a; }
        .user-act-email { font-size: 12px; color: #64748b; }

        .user-act-right { display: flex; align-items: center; gap: 16px; }
        .user-habits-count { font-size: 12px; color: #64748b; }
        .status-badge { font-size: 12px; font-weight: 600; padding: 4px 12px; border-radius: 16px; }
        .badge-active { background: #dcfce7; color: #15803d; }
        .badge-inactive { background: #fef2f2; color: #991b1b; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>Admin Dashboard</h1>
        <p>System-wide overview and key metrics.</p>
    </div>

    <!-- 4 Stat Cards -->
    <div class="stats-grid-4">
        <div class="stat-card">
            <div>
                <div class="stat-label">Total Users</div>
                <div class="stat-value"><asp:Literal ID="litTotalUsers" runat="server" Text="0" /></div>
                <div class="stat-subtext" style="color: #10b981;">Registered users</div>
            </div>
            <div class="stat-icon-box bg-blue-light">&#128101;</div>
        </div>

        <div class="stat-card">
            <div>
                <div class="stat-label">Active Users</div>
                <div class="stat-value"><asp:Literal ID="litActiveUsers" runat="server" Text="0" /></div>
                <div class="stat-subtext"><asp:Literal ID="litActiveRate" runat="server" Text="0%" /> active rate</div>
            </div>
            <div class="stat-icon-box bg-emerald-light">&#128200;</div>
        </div>

        <div class="stat-card">
            <div>
                <div class="stat-label">Total Habits</div>
                <div class="stat-value"><asp:Literal ID="litTotalHabits" runat="server" Text="0" /></div>
                <div class="stat-subtext">Across all users</div>
            </div>
            <div class="stat-icon-box bg-amber-light">&#128214;</div>
        </div>

        <div class="stat-card">
            <div>
                <div class="stat-label">Avg. Completion</div>
                <div class="stat-value"><asp:Literal ID="litAvgCompletion" runat="server" Text="0%" /></div>
                <div class="stat-subtext">Platform-wide</div>
            </div>
            <div class="stat-icon-box bg-purple-light">&#10003;</div>
        </div>
    </div>

    <!-- Charts Row -->
    <div class="charts-row-grid">
        <div class="card-box">
            <div class="card-box-header">
                <div class="card-box-title">User Registrations (Last 6 Months)</div>
            </div>
            <canvas id="userRegChart" height="150"></canvas>
        </div>

        <div class="card-box">
            <div class="card-box-header">
                <div class="card-box-title">Platform Completion Rate</div>
            </div>
            <canvas id="platformCompletionChart" height="150"></canvas>
        </div>
    </div>

    <!-- Recent User Activity -->
    <div class="card-box">
        <div class="card-box-header">
            <div class="card-box-title">Recent User Activity</div>
        </div>

        <div class="user-activity-list">
            <asp:Repeater ID="rptRecentUsers" runat="server">
                <ItemTemplate>
                    <div class="user-act-item">
                        <div class="user-act-left">
                            <div class="user-avatar-sm"><%# Eval("Initials") %></div>
                            <div>
                                <div class="user-act-name"><%# Eval("Fullname") %></div>
                                <div class="user-act-email"><%# Eval("Emailaddress") %></div>
                            </div>
                        </div>
                        <div class="user-act-right">
                            <span class="user-habits-count"><%# Eval("HabitCount") %> habits</span>
                            <span class='<%# Eval("Status").ToString().Trim().Equals("Active", StringComparison.OrdinalIgnoreCase) ? "status-badge badge-active" : "status-badge badge-inactive" %>'><%# Eval("Status") %></span>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            <asp:Label ID="lblNoUsers" runat="server" Visible="false" Text="No users registered yet." style="display:block; padding:16px; color:#64748b; font-size:14px;"></asp:Label>
        </div>
    </div>

    <script>
        document.addEventListener("DOMContentLoaded", function () {
            // User Registrations Chart
            const ctxReg = document.getElementById('userRegChart').getContext('2d');
            new Chart(ctxReg, {
                type: 'bar',
                data: {
                    labels: ['Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug'],
                    datasets: [{
                        label: 'Registrations',
                        data: [12, 18, 24, 14, 28, 30],
                        backgroundColor: '#2563eb',
                        borderRadius: 6
                    }]
                },
                options: {
                    animation: false,
                    responsive: true,
                    plugins: { legend: { display: false } },
                    scales: { y: { beginAtZero: true } }
                }
            });

            // Platform Completion Rate Chart
            const ctxComp = document.getElementById('platformCompletionChart').getContext('2d');
            new Chart(ctxComp, {
                type: 'bar',
                data: {
                    labels: ['Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug'],
                    datasets: [{
                        label: 'Completion %',
                        data: [70, 76, 82, 78, 84, 88],
                        backgroundColor: '#10b981',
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
        });
    </script>
</asp:Content>
