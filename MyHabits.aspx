<%@ Page Title="My Habits" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MyHabits.aspx.cs" Inherits="HabitTracker.MyHabits" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* PAGE 5: MY HABITS STYLES */
        .page-header { margin-bottom: 24px; }
        .page-header h1 { font-size: 24px; font-weight: 700; color: #0f172a; margin-bottom: 4px; }
        .page-header p { font-size: 14px; color: #64748b; }

        .toolbar-row { display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px; gap: 16px; }
        .search-wrapper { position: relative; flex: 1; max-width: 360px; }
        .search-icon { position: absolute; left: 14px; top: 50%; transform: translateY(-50%); color: #94a3b8; }
        .search-control {
            width: 100%; height: 40px; padding-left: 38px; padding-right: 14px; background: #ffffff;
            border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14px; outline: none;
        }

        /* BUTTON STYLE - CHANGE THIS COLOR IF PROFESSOR ASKS */
        .btn-new-habit {
            background-color: #2563eb; color: #ffffff; border: none; padding: 10px 18px;
            border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; display: flex;
            align-items: center; gap: 8px; text-decoration: none; transition: background 0.2s;
        }
        .btn-new-habit:hover { background-color: #1d4ed8; }

        /* Table Card */
        .table-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; overflow: hidden; }
        .custom-table { width: 100%; border-collapse: collapse; text-align: left; }
        .custom-table th {
            background: #f8fafc; padding: 14px 20px; font-size: 11px; font-weight: 700;
            text-transform: uppercase; color: #64748b; tracking: 0.05em; border-bottom: 1px solid #e2e8f0;
        }
        .custom-table td { padding: 16px 20px; border-bottom: 1px solid #e2e8f0; font-size: 14px; color: #1e293b; }
        .custom-table tr:last-child td { border-bottom: none; }

        /* Badges */
        .cat-badge { font-size: 12px; font-weight: 600; padding: 4px 12px; border-radius: 16px; display: inline-block; }
        .cat-health { background: #e0f2fe; color: #0369a1; }
        .cat-learning { background: #f3e8ff; color: #6b21a8; }
        .cat-mindfulness { background: #e0e7ff; color: #3730a3; }
        .cat-productivity { background: #dbeafe; color: #1e40af; }

        .streak-text { font-weight: 600; color: #d97706; display: flex; align-items: center; gap: 4px; }
        .action-icon-btn { color: #2563eb; font-size: 16px; text-decoration: none; margin-right: 12px; }
        .action-icon-delete { color: #ef4444; font-size: 16px; text-decoration: none; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>My Habits</h1>
        <p>Create, update, and manage all your habits.</p>
    </div>

    <div class="toolbar-row">
        <div class="search-wrapper">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="search-icon">
                <circle cx="11" cy="11" r="8"></circle>
                <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
            </svg>
            <asp:TextBox ID="txtSearchHabits" runat="server" CssClass="search-control" placeholder="Search habits..." AutoPostBack="true" OnTextChanged="txtSearchHabits_TextChanged"></asp:TextBox>
        </div>
        <a href="EditHabit.aspx" class="btn-new-habit">New Habit</a>
    </div>

    <div class="table-card">
        <table class="custom-table">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Habit Name</th>
                    <th>Category</th>
                    <th>Frequency</th>
                    <th>Goal</th>
                    <th>Reminder</th>
                    <th>Streak</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptHabits" runat="server" OnItemCommand="rptHabits_ItemCommand">
                    <ItemTemplate>
                        <tr>
                            <td><%# Container.ItemIndex + 1 %></td>
                            <td style="font-weight: 600;"><%# Eval("Habitname") %></td>
                            <td><span class="cat-badge cat-health"><%# Eval("Categoryname") %></span></td>
                            <td><%# Eval("Frequency") %></td>
                            <td><%# Eval("Targetdays") %> days</td>
                            <td><%# Eval("Remindertime") %></td>
                            <td><span class="streak-text">&#128293; <%# Eval("TotalDone") %>d</span></td>
                            <td>
                                <a href='EditHabit.aspx?id=<%# Eval("Id") %>' class="action-icon-btn"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#2563eb" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path><path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path></svg></a>
                                <asp:LinkButton ID="lnkDelete" runat="server" CommandName="DeleteHabit" CommandArgument='<%# Eval("Id") %>' OnClientClick="return confirm('Are you sure you want to delete this habit?');" CssClass="action-icon-delete">
                                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#ef4444" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6"></polyline><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path></svg>
                                </asp:LinkButton>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
        <asp:Label ID="lblNoHabits" runat="server" Visible="false" Text="No habits found. Click 'New Habit' to create one!" style="display:block; padding:24px; text-align:center; color:#64748b; font-size:14px;"></asp:Label>
    </div>
</asp:Content>
