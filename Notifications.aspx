<%@ Page Title="Notifications" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Notifications.aspx.cs" Inherits="HabitTracker.Notifications" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .breadcrumb-text { font-size: 13px; color: #64748b; margin-bottom: 12px; }
        .breadcrumb-text a { color: #2563eb; text-decoration: none; }

        .page-header-row { display: flex; align-items: center; justify-content: space-between; margin-bottom: 24px; }
        .page-header h1 { font-size: 24px; font-weight: 700; color: #0f172a; margin-bottom: 4px; }
        .page-header p { font-size: 14px; color: #64748b; }

        .action-btns-group { display: flex; align-items: center; gap: 12px; }
        .btn-outline {
            background: #ffffff; border: 1px solid #cbd5e1; color: #334155;
            padding: 8px 16px; border-radius: 8px; font-size: 13px; font-weight: 600;
            cursor: pointer; transition: all 0.2s; display: flex; align-items: center; gap: 6px;
        }
        .btn-outline:hover { background: #f8fafc; border-color: #94a3b8; }

        /* Filter Tabs */
        .filter-tabs-card {
            background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px 12px 0 0;
            padding: 0 20px; display: flex; gap: 24px; border-bottom: 1px solid #e2e8f0;
        }
        .tab-btn {
            padding: 16px 4px; font-size: 14px; font-weight: 600; color: #64748b;
            border: none; background: none; cursor: pointer; border-bottom: 2px solid transparent;
            display: flex; align-items: center; gap: 8px; transition: all 0.2s; outline: none;
        }
        .tab-btn.active { color: #2563eb; border-bottom-color: #2563eb; }
        .tab-badge {
            background: #f1f5f9; color: #475569; font-size: 11px; padding: 2px 8px;
            border-radius: 12px; font-weight: 600;
        }
        .tab-btn.active .tab-badge { background: #dbeafe; color: #1e40af; }

        /* Notifications Container */
        .notifications-card {
            background: #ffffff; border: 1px solid #e2e8f0; border-top: none;
            border-radius: 0 0 12px 12px; overflow: hidden; box-shadow: 0 4px 16px rgba(0, 0, 0, 0.02);
            min-height: 200px;
        }

        .notification-item {
            display: flex; align-items: flex-start; gap: 16px; padding: 20px 24px;
            border-bottom: 1px solid #f1f5f9; transition: background 0.2s;
        }
        .notification-item:last-child { border-bottom: none; }
        .notification-item.unread { background-color: #f8fafc; }
        .notification-item:hover { background-color: #f1f5f9; }

        .icon-avatar {
            width: 44px; height: 44px; border-radius: 10px; flex-shrink: 0;
            display: flex; align-items: center; justify-content: center;
        }
        .icon-blue { background: #dbeafe; color: #2563eb; }
        .icon-orange { background: #ffedd5; color: #ea580c; }
        .icon-green { background: #dcfce7; color: #16a34a; }
        .icon-purple { background: #f3e8ff; color: #9333ea; }

        .notif-content { flex: 1; }
        .notif-title-row { display: flex; align-items: center; justify-content: space-between; margin-bottom: 4px; }
        .notif-title { font-size: 15px; font-weight: 600; color: #0f172a; }
        .notif-time { font-size: 12px; color: #94a3b8; }
        .notif-body { font-size: 14px; color: #475569; line-height: 1.5; }

        .status-pill {
            font-size: 11px; font-weight: 700; padding: 3px 8px; border-radius: 12px; text-transform: uppercase;
        }
        .status-new { background: #dbeafe; color: #1e40af; }
        .status-read { background: #f1f5f9; color: #64748b; }

        .empty-notif-state {
            padding: 48px 24px; text-align: center; color: #64748b; display: none;
        }
        .empty-notif-state svg { color: #cbd5e1; margin-bottom: 12px; }
        .empty-notif-state h3 { font-size: 16px; font-weight: 600; color: #334155; margin-bottom: 4px; }
        .empty-notif-state p { font-size: 13px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="breadcrumb-text">
        <a href="Dashboard.aspx">Dashboard</a> &rsaquo; Notifications
    </div>

    <div class="page-header-row">
        <div class="page-header">
            <h1>Notifications</h1>
            <p>Stay updated on your daily habits, streaks, and goal milestones.</p>
        </div>
        <div class="action-btns-group">
            <button type="button" class="btn-outline" onclick="markAllAsRead()">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"></polyline></svg>
                Mark All as Read
            </button>
            <button type="button" class="btn-outline" onclick="clearAllNotifications()">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6"></polyline><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path></svg>
                Clear Notifications
            </button>
        </div>
    </div>

    <div class="filter-tabs-card">
        <button type="button" class="tab-btn active" onclick="filterNotifs('all', this)">
            All Notifications <span class="tab-badge" id="badgeAll">4</span>
        </button>
        <button type="button" class="tab-btn" onclick="filterNotifs('unread', this)">
            Unread <span class="tab-badge" id="badgeUnread">2</span>
        </button>
        <button type="button" class="tab-btn" onclick="filterNotifs('reminders', this)">
            Reminders <span class="tab-badge" id="badgeReminders">2</span>
        </button>
        <button type="button" class="tab-btn" onclick="filterNotifs('system', this)">
            System <span class="tab-badge" id="badgeSystem">2</span>
        </button>
    </div>

    <div id="pnlNotificationList" class="notifications-card">
        <!-- Item 1: Reminder (Unread) -->
        <div class="notification-item unread" data-type="reminders" data-status="unread">
            <div class="icon-avatar icon-blue">
                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"></path><path d="M13.73 21a2 2 0 0 1-3.46 0"></path></svg>
            </div>
            <div class="notif-content">
                <div class="notif-title-row">
                    <span class="notif-title">Morning Exercise Reminder</span>
                    <div style="display: flex; align-items: center; gap: 8px;">
                        <span class="status-pill status-new">New</span>
                        <span class="notif-time">10 minutes ago</span>
                    </div>
                </div>
                <div class="notif-body">Don't forget to log your 30-minute workout session for today! Keep up your awesome daily momentum.</div>
            </div>
        </div>

        <!-- Item 2: Milestone / Reminder (Unread) -->
        <div class="notification-item unread" data-type="reminders" data-status="unread">
            <div class="icon-avatar icon-orange">
                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M8.5 14.5A2.5 2.5 0 0 0 11 12c0-1.38-.5-2-1-3-1.072-2.143-.224-4.054 2-6 .5 2.5 2 4.9 4 6.5 2 1.6 3 3.5 3 5.5a7 7 0 1 1-14 0c0-1.153.433-2.294 1-3a2.5 2.5 0 0 0 2.5 2.5z"></path></svg>
            </div>
            <div class="notif-content">
                <div class="notif-title-row">
                    <span class="notif-title">Streak Milestone Reached! &#128293;</span>
                    <div style="display: flex; align-items: center; gap: 8px;">
                        <span class="status-pill status-new">New</span>
                        <span class="notif-time">2 hours ago</span>
                    </div>
                </div>
                <div class="notif-body">Congratulations Krupali! You reached a <strong>12-day streak</strong> on "Drink 8 Glasses of Water".</div>
            </div>
        </div>

        <!-- Item 3: System (Read) -->
        <div class="notification-item" data-type="system" data-status="read">
            <div class="icon-avatar icon-green">
                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><circle cx="12" cy="12" r="6"></circle><circle cx="12" cy="12" r="2"></circle></svg>
            </div>
            <div class="notif-content">
                <div class="notif-title-row">
                    <span class="notif-title">Goal Deadline Approaching</span>
                    <div style="display: flex; align-items: center; gap: 8px;">
                        <span class="status-pill status-read">Read</span>
                        <span class="notif-time">Yesterday at 6:30 PM</span>
                    </div>
                </div>
                <div class="notif-body">Your target date for goal "Read 2 Books this month" is approaching in 3 days.</div>
            </div>
        </div>

        <!-- Item 4: System (Read) -->
        <div class="notification-item" data-type="system" data-status="read">
            <div class="icon-avatar icon-purple">
                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="16" x2="12" y2="12"></line><line x1="12" y1="8" x2="12.01" y2="8"></line></svg>
            </div>
            <div class="notif-content">
                <div class="notif-title-row">
                    <span class="notif-title">System Update Completed</span>
                    <div style="display: flex; align-items: center; gap: 8px;">
                        <span class="status-pill status-read">Read</span>
                        <span class="notif-time">2 days ago</span>
                    </div>
                </div>
                <div class="notif-body">Habit Tracker system performance improvements and UI updates have been successfully applied.</div>
            </div>
        </div>

        <!-- Empty State Container -->
        <div id="emptyNotifState" class="empty-notif-state">
            <svg width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"></path><path d="M13.73 21a2 2 0 0 1-3.46 0"></path><line x1="2" y1="2" x2="22" y2="22"></line></svg>
            <h3>No Notifications Found</h3>
            <p>There are no notifications under this filter category right now.</p>
        </div>
    </div>

    <script>
        function filterNotifs(filterType, btn) {
            // Update active tab button style
            var buttons = document.querySelectorAll('.tab-btn');
            buttons.forEach(function (b) { b.classList.remove('active'); });
            btn.classList.add('active');

            var items = document.querySelectorAll('.notification-item');
            var visibleCount = 0;

            items.forEach(function (item) {
                var type = item.getAttribute('data-type');
                var status = item.getAttribute('data-status');

                if (filterType === 'all') {
                    item.style.display = 'flex';
                    visibleCount++;
                } else if (filterType === 'unread' && status === 'unread') {
                    item.style.display = 'flex';
                    visibleCount++;
                } else if (filterType === filterType && type === filterType) {
                    item.style.display = 'flex';
                    visibleCount++;
                } else {
                    item.style.display = 'none';
                }
            });

            var emptyState = document.getElementById('emptyNotifState');
            if (visibleCount === 0) {
                emptyState.style.display = 'block';
            } else {
                emptyState.style.display = 'none';
            }
        }

        function markAllAsRead() {
            var items = document.querySelectorAll('.notification-item');
            items.forEach(function (item) {
                item.setAttribute('data-status', 'read');
                item.classList.remove('unread');
                var badge = item.querySelector('.status-pill');
                if (badge) {
                    badge.textContent = 'Read';
                    badge.className = 'status-pill status-read';
                }
            });
            document.getElementById('badgeUnread').textContent = '0';
        }

        function clearAllNotifications() {
            var items = document.querySelectorAll('.notification-item');
            items.forEach(function (item) {
                item.style.display = 'none';
            });
            document.getElementById('emptyNotifState').style.display = 'block';
            document.getElementById('badgeAll').textContent = '0';
            document.getElementById('badgeUnread').textContent = '0';
            document.getElementById('badgeReminders').textContent = '0';
            document.getElementById('badgeSystem').textContent = '0';
        }
    </script>
</asp:Content>
