<%@ Page Title="User Management" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AdminUsers.aspx.cs" Inherits="HabitTracker.AdminUsers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .page-header-row { display: flex; align-items: center; justify-content: space-between; margin-bottom: 24px; }
        .page-header h1 { font-size: 24px; font-weight: 700; color: #0f172a; margin-bottom: 4px; }
        .page-header p { font-size: 14px; color: #64748b; }

        .btn-add-user {
            background-color: #2563eb; color: #ffffff; border: none; padding: 10px 20px;
            border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer;
            text-decoration: none; display: flex; align-items: center; gap: 8px;
            transition: background 0.2s;
        }
        .btn-add-user:hover { background-color: #1d4ed8; }

        .table-card {
            background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px;
            padding: 20px; box-shadow: 0 4px 16px rgba(0, 0, 0, 0.02); margin-bottom: 24px;
        }
        .table-toolbar { display: flex; align-items: center; justify-content: space-between; margin-bottom: 16px; gap: 16px; }

        .search-box {
            display: flex; align-items: center; gap: 8px; background: #f8fafc;
            border: 1px solid #cbd5e1; border-radius: 8px; padding: 8px 14px; width: 300px;
        }
        .search-box input { border: none; background: transparent; font-size: 14px; color: #0f172a; outline: none; width: 100%; }

        .custom-table { width: 100%; border-collapse: collapse; font-size: 14px; text-align: left; }
        .custom-table th { background: #f8fafc; color: #475569; font-weight: 600; padding: 12px 16px; border-bottom: 1px solid #e2e8f0; }
        .custom-table td { padding: 14px 16px; border-bottom: 1px solid #f1f5f9; color: #334155; }
        .custom-table tr:hover { background-color: #f8fafc; }

        .user-name-cell { display: flex; align-items: center; gap: 12px; font-weight: 600; color: #0f172a; }
        .avatar-pill {
            width: 32px; height: 32px; border-radius: 50%; background: #dbeafe; color: #1e40af;
            display: flex; align-items: center; justify-content: center; font-size: 12px; font-weight: 700;
        }

        .status-badge { font-size: 11px; font-weight: 700; padding: 4px 10px; border-radius: 12px; text-transform: uppercase; }
        .badge-active { background-color: #dcfce7; color: #15803d; }
        .badge-inactive { background-color: #fee2e2; color: #b91c1c; }

        .action-icon-btn { color: #2563eb; text-decoration: none; margin-right: 12px; display: inline-flex; align-items: center; cursor: pointer; }
        .action-icon-delete { color: #ef4444; text-decoration: none; display: inline-flex; align-items: center; cursor: pointer; }

        .table-footer-row { display: flex; align-items: center; justify-content: space-between; margin-top: 16px; font-size: 13px; color: #64748b; }
        .pagination-pills { display: flex; gap: 6px; }
        .page-pill {
            padding: 6px 12px; border: 1px solid #e2e8f0; border-radius: 6px; background: #ffffff;
            color: #475569; font-weight: 600; cursor: pointer; text-decoration: none;
        }
        .page-pill.active { background: #2563eb; color: #ffffff; border-color: #2563eb; }

        /* CUSTOM PROFESSIONAL MODAL STYLES */
        .modal-backdrop {
            position: fixed; top: 0; left: 0; right: 0; bottom: 0;
            background: rgba(15, 23, 42, 0.55); backdrop-filter: blur(4px);
            display: none; align-items: center; justify-content: center; z-index: 1000;
        }
        .modal-backdrop.active { display: flex; }

        .modal-box {
            background: #ffffff; width: 100%; max-width: 440px; border-radius: 16px;
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
            overflow: hidden; border: 1px solid #e2e8f0;
        }

        .modal-header {
            display: flex; align-items: center; justify-content: space-between;
            padding: 20px 24px; border-bottom: 1px solid #f1f5f9; background: #ffffff;
        }
        .modal-title { font-size: 17px; font-weight: 700; color: #ef4444; display: flex; align-items: center; gap: 8px; }
        .modal-close-btn {
            background: none; border: none; font-size: 20px; color: #94a3b8;
            cursor: pointer; padding: 4px; border-radius: 6px; line-height: 1; transition: color 0.2s;
        }
        .modal-close-btn:hover { color: #0f172a; background: #f1f5f9; }

        .modal-body { padding: 24px; }
        .modal-body p { font-size: 14px; color: #475569; line-height: 1.5; }

        .modal-footer {
            display: flex; align-items: center; justify-content: flex-end; gap: 12px;
            padding: 16px 24px; background: #f8fafc; border-top: 1px solid #f1f5f9;
        }

        .btn-modal-cancel {
            background: #ffffff; border: 1px solid #cbd5e1; color: #475569;
            padding: 9px 18px; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: all 0.2s;
        }
        .btn-modal-cancel:hover { background: #f1f5f9; }

        .btn-modal-delete {
            background: #ef4444; border: none; color: #ffffff;
            padding: 9px 20px; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: all 0.2s;
        }
        .btn-modal-delete:hover { background: #dc2626; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header-row">
        <div class="page-header">
            <h1>User Management</h1>
            <p>Add, edit, delete, and search users across the system.</p>
        </div>
        <a href="AdminAddUser.aspx" class="btn-add-user">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg>
            Add New User
        </a>
    </div>

    <div class="table-card">
        <div class="table-toolbar">
            <div class="search-box">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#64748b" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line></svg>
                <asp:TextBox ID="txtSearchUser" runat="server" placeholder="Search by name or email..." AutoPostBack="true" OnTextChanged="txtSearchUser_TextChanged"></asp:TextBox>
            </div>
            <div style="font-size: 13px; color: #64748b;">Total registered: <strong><asp:Literal ID="litUserCount" runat="server" Text="0" /> Users</strong></div>
        </div>

        <table class="custom-table">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Full Name</th>
                    <th>Username</th>
                    <th>Email</th>
                    <th>Total Habits</th>
                    <th>Date of Birth</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptUsers" runat="server" OnItemCommand="rptUsers_ItemCommand">
                    <ItemTemplate>
                        <tr>
                            <td><%# Container.ItemIndex + 1 %></td>
                            <td>
                                <div class="user-name-cell">
                                    <div class="avatar-pill"><%# Eval("Initials") %></div>
                                    <span class="user-name"><%# Eval("Fullname") %></span>
                                </div>
                            </td>
                            <td><%# Eval("Username") %></td>
                            <td><%# Eval("Emailaddress") %></td>
                            <td><%# Eval("TotalHabits") %></td>
                            <td><%# Eval("DobText") %></td>
                            <td><span class='<%# Eval("Status").ToString().Trim().Equals("Active", StringComparison.OrdinalIgnoreCase) ? "status-badge badge-active" : "status-badge badge-inactive" %>'><%# Eval("Status") %></span></td>
                            <td>
                                <a href='AdminAddUser.aspx?id=<%# Eval("Id") %>' class="action-icon-btn"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#2563eb" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path><path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path></svg></a>
                                <asp:LinkButton ID="lnkDeleteUser" runat="server" CommandName="DeleteUser" CommandArgument='<%# Eval("Id") %>' OnClientClick="return confirm('Are you sure you want to delete this user account?');" CssClass="action-icon-delete">
                                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#ef4444" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6"></polyline><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path></svg>
                                </asp:LinkButton>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
        <asp:Label ID="lblNoUsers" runat="server" Visible="false" Text="No users found." style="display:block; padding:24px; text-align:center; color:#64748b; font-size:14px;"></asp:Label>

        <div class="table-footer-row">
            <span>Showing <asp:Literal ID="litShowingCount" runat="server" Text="0" /> users</span>
            <div class="pagination-pills">
                <a href="#" class="page-pill active">1</a>
            </div>
        </div>
    </div>

    <!-- DELETE USER CONFIRMATION MODAL POPUP -->
    <div id="modalDeleteUser" class="modal-backdrop">
        <div class="modal-box">
            <div class="modal-header">
                <div class="modal-title">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#ef4444" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6"></polyline><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path></svg>
                    Delete User Account
                </div>
                <button type="button" class="modal-close-btn" onclick="closeDeleteUserModal()">&times;</button>
            </div>
            <div class="modal-body">
                <p>Are you sure you want to delete user account <strong id="delUserName" style="color:#0f172a;"></strong>? This action will permanently remove their habits and progress data.</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn-modal-cancel" onclick="closeDeleteUserModal()">Cancel</button>
                <button type="button" class="btn-modal-delete" onclick="confirmDeleteUser()">Yes, Delete</button>
            </div>
        </div>
    </div>

    <script>
        var currentTargetRow = null;

        function openDeleteUserModal(btn) {
            currentTargetRow = btn.closest('tr');
            var nameSpan = currentTargetRow.querySelector('.user-name');
            document.getElementById('delUserName').textContent = nameSpan ? nameSpan.textContent.trim() : 'User';
            document.getElementById('modalDeleteUser').classList.add('active');
        }

        function closeDeleteUserModal() {
            document.getElementById('modalDeleteUser').classList.remove('active');
            currentTargetRow = null;
        }

        function confirmDeleteUser() {
            if (currentTargetRow !== null) {
                currentTargetRow.remove();
                closeDeleteUserModal();
            }
        }
    </script>
</asp:Content>
