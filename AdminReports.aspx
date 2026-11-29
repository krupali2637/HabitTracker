<%@ Page Title="Admin Reports" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AdminReports.aspx.cs" Inherits="HabitTracker.AdminReports" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* PAGE 16: ADMIN REPORTS STYLES */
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
        .stat-icon-box {
            width: 40px; height: 40px; border-radius: 10px; display: flex; align-items: center; justify-content: center; font-size: 18px;
        }
        .bg-blue-light { background: #eff6ff; color: #2563eb; }
        .bg-amber-light { background: #fffbeb; color: #f59e0b; }
        .bg-emerald-light { background: #ecfdf5; color: #10b981; }
        .bg-purple-light { background: #faf5ff; color: #a855f7; }

        .charts-row-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 28px; }
        .card-box { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 24px; }
        .card-box-header { margin-bottom: 20px; }
        .card-box-title { font-size: 16px; font-weight: 700; color: #0f172a; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>Admin Reports</h1>
        <p>Platform-wide analytics and activity reports.</p>
    </div>

    <!-- 4 Stat Cards -->
    <div class="stats-grid-4">
        <div class="stat-card">
            <div>
                <div class="stat-label">Total Check-Ins</div>
                <div class="stat-value"><asp:Literal ID="litTotalCheckIns" runat="server" Text="0" /></div>
            </div>
            <div class="stat-icon-box bg-blue-light">&#10003;</div>
        </div>

        <div class="stat-card">
            <div>
                <div class="stat-label">Total Habits</div>
                <div class="stat-value"><asp:Literal ID="litTotalHabits" runat="server" Text="0" /></div>
            </div>
            <div class="stat-icon-box bg-amber-light">&#128293;</div>
        </div>

        <div class="stat-card">
            <div>
                <div class="stat-label">Top Category</div>
                <div class="stat-value" style="font-size: 22px;"><asp:Literal ID="litTopCategory" runat="server" Text="-" /></div>
            </div>
            <div class="stat-icon-box bg-emerald-light">&#128200;</div>
        </div>

        <div class="stat-card">
            <div>
                <div class="stat-label">Retention Rate</div>
                <div class="stat-value"><asp:Literal ID="litRetentionRate" runat="server" Text="0%" /></div>
            </div>
            <div class="stat-icon-box bg-purple-light">&#128101;</div>
        </div>
    </div>

    <!-- Charts Row -->
    <div class="charts-row-grid">
        <div class="card-box">
            <div class="card-box-header">
                <div class="card-box-title">User Activity (Daily Active Users)</div>
            </div>
            <canvas id="dailyActiveUsersChart" height="150"></canvas>
        </div>

        <div class="card-box">
            <div class="card-box-header">
                <div class="card-box-title">Habit Category Distribution</div>
            </div>
            <canvas id="adminCategoryPieChart" height="150"></canvas>
        </div>
    </div>

    <script>
        document.addEventListener("DOMContentLoaded", function () {
            // Daily Active Users Chart
            const ctxDau = document.getElementById('dailyActiveUsersChart').getContext('2d');
            new Chart(ctxDau, {
                type: 'bar',
                data: {
                    labels: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
                    datasets: [{
                        label: 'Active Users',
                        data: [<asp:Literal ID="litDauData" runat="server" Text="0,0,0,0,0,0,0" />],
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

            // Category Pie Chart
            const ctxPie = document.getElementById('adminCategoryPieChart').getContext('2d');
            new Chart(ctxPie, {
                type: 'pie',
                data: {
                    labels: [<asp:Literal ID="litCatLabels" runat="server" Text="'No Data'" />],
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
