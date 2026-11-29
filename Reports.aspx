<%@ Page Title="Reports" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Reports.aspx.cs" Inherits="HabitTracker.Reports" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* PAGE 10: REPORTS STYLES */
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
        .bg-emerald-light { background: #ecfdf5; color: #10b981; }
        .bg-amber-light { background: #fffbeb; color: #f59e0b; }
        .bg-purple-light { background: #faf5ff; color: #a855f7; }

        .charts-row-grid { display: grid; grid-template-columns: 2fr 1fr; gap: 20px; margin-bottom: 28px; }
        .card-box { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 24px; }
        .card-box-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .card-box-title { font-size: 16px; font-weight: 700; color: #0f172a; }

        .filter-select {
            padding: 6px 12px; border: 1px solid #cbd5e1; border-radius: 6px; font-size: 12px; background: #ffffff;
        }

        /* Performance Bar List */
        .perf-item { margin-bottom: 16px; }
        .perf-item:last-child { margin-bottom: 0; }
        .perf-info { display: flex; justify-content: space-between; font-size: 13px; font-weight: 600; color: #1e293b; margin-bottom: 6px; }
        .perf-track { height: 8px; background: #e2e8f0; border-radius: 4px; overflow: hidden; }
        
        /* BAR STYLE - CHANGE THIS COLOR IF PROFESSOR ASKS */
        .perf-fill { height: 100%; background: #2563eb; border-radius: 4px; }

        /* Table Card */
        .table-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; overflow: hidden; }
        .table-header-row { display: flex; justify-content: space-between; align-items: center; padding: 20px 24px; border-bottom: 1px solid #e2e8f0; }
        .btn-export {
            background-color: #ffffff; color: #475569; border: 1px solid #cbd5e1; padding: 6px 14px;
            border-radius: 6px; font-size: 13px; font-weight: 600; cursor: pointer; display: flex; align-items: center; gap: 6px;
        }
        .btn-export:hover { background-color: #f1f5f9; }

        .custom-table { width: 100%; border-collapse: collapse; text-align: left; }
        .custom-table th {
            background: #f8fafc; padding: 14px 20px; font-size: 11px; font-weight: 700;
            text-transform: uppercase; color: #64748b; tracking: 0.05em; border-bottom: 1px solid #e2e8f0;
        }
        .custom-table td { padding: 16px 20px; border-bottom: 1px solid #e2e8f0; font-size: 14px; color: #1e293b; }
        .custom-table tr:last-child td { border-bottom: none; }

        .cat-badge { font-size: 12px; font-weight: 600; padding: 4px 12px; border-radius: 16px; display: inline-block; }
        .cat-health { background: #e0f2fe; color: #0369a1; }
        .cat-learning { background: #f3e8ff; color: #6b21a8; }
        .cat-mindfulness { background: #e0e7ff; color: #3730a3; }
        .cat-productivity { background: #dbeafe; color: #1e40af; }

        .rate-badge { font-size: 12px; font-weight: 600; padding: 4px 10px; border-radius: 12px; }
        .rate-high { background: #dcfce7; color: #15803d; }
        .rate-mid { background: #fef9c3; color: #a16207; }
        .streak-tag { font-weight: 600; color: #d97706; display: flex; align-items: center; gap: 4px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>Reports</h1>
        <p>Comprehensive analysis of your habit journey.</p>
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
                <div class="stat-label">Days Tracked</div>
                <div class="stat-value"><asp:Literal ID="litDaysTracked" runat="server" Text="0" /></div>
            </div>
            <div class="stat-icon-box bg-emerald-light">&#128197;</div>
        </div>

        <div class="stat-card">
            <div>
                <div class="stat-label">Best Streak</div>
                <div class="stat-value"><asp:Literal ID="litBestStreak" runat="server" Text="0 days" /></div>
            </div>
            <div class="stat-icon-box bg-amber-light">&#128293;</div>
        </div>

        <div class="stat-card">
            <div>
                <div class="stat-label">Avg. Daily Rate</div>
                <div class="stat-value"><asp:Literal ID="litAvgRate" runat="server" Text="0%" /></div>
            </div>
            <div class="stat-icon-box bg-purple-light">&#128200;</div>
        </div>
    </div>

    <!-- Charts Row -->
    <div class="charts-row-grid">
        <div class="card-box">
            <div class="card-box-header">
                <div class="card-box-title">Weekly Completion Trend</div>
                <select class="filter-select">
                    <option>Last 7 days</option>
                </select>
            </div>
            <canvas id="weeklyTrendChart" height="140"></canvas>
        </div>

        <div class="card-box">
            <div class="card-box-header">
                <div class="card-box-title">Habit Performance</div>
            </div>

            <asp:Repeater ID="rptPerf" runat="server">
                <ItemTemplate>
                    <div class="perf-item">
                        <div class="perf-info">
                            <span><%# Eval("Habitname") %></span>
                            <span><%# Eval("Pct") %>%</span>
                        </div>
                        <div class="perf-track">
                            <div class="perf-fill" style='<%# "width: " + Eval("Pct") + "%;" %>'></div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>

    <!-- Completion Statistics Table -->
    <div class="table-card">
        <div class="table-header-row">
            <div style="font-size: 16px; font-weight: 700; color: #0f172a;">Completion Statistics Table</div>
            <asp:Button ID="btnExportCSV" runat="server" Text="Export CSV" CssClass="btn-export" OnClick="btnExportCSV_Click" CausesValidation="false" />
        </div>
        <table class="custom-table">
            <thead>
                <tr>
                    <th>Habit</th>
                    <th>Category</th>
                    <th>Target Days</th>
                    <th>Completed</th>
                    <th>Rate</th>
                    <th>Best Streak</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptStatsTable" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td style="font-weight: 600;"><%# Eval("Habitname") %></td>
                            <td><span class="cat-badge cat-health"><%# Eval("Categoryname") %></span></td>
                            <td><%# Eval("Targetdays") %></td>
                            <td><%# Eval("TotalDone") %></td>
                            <td><span class='<%# Convert.ToInt32(Eval("Pct")) >= 75 ? "rate-badge rate-high" : "rate-badge rate-mid" %>'><%# Eval("Pct") %>%</span></td>
                            <td><span class="streak-tag">&#128293; <%# Eval("TotalDone") %>d</span></td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
    </div>

    <script>
        document.addEventListener("DOMContentLoaded", function () {
            const ctxTrend = document.getElementById('weeklyTrendChart').getContext('2d');
            new Chart(ctxTrend, {
                type: 'bar',
                data: {
                    labels: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
                    datasets: [
                        {
                            label: 'Completed',
                            data: [<asp:Literal ID="litTrendCompleted" runat="server" Text="0,0,0,0,0,0,0" />],
                            backgroundColor: '#2563eb',
                            borderRadius: 4
                        },
                        {
                            label: 'Total Habits',
                            data: [<asp:Literal ID="litTrendTotal" runat="server" Text="0,0,0,0,0,0,0" />],
                            backgroundColor: '#e2e8f0',
                            borderRadius: 4
                        }
                    ]
                },
                options: {
                    animation: false,
                    responsive: true,
                    plugins: { legend: { position: 'bottom' } },
                    scales: { y: { beginAtZero: true } }
                }
            });
        });
    </script>
</asp:Content>
