<%@ Page Title="Admin Settings" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AdminSettings.aspx.cs" Inherits="HabitTracker.AdminSettings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .page-header { margin-bottom: 24px; }
        .page-header h1 { font-size: 24px; font-weight: 700; color: #0f172a; margin-bottom: 4px; }
        .page-header p { font-size: 14px; color: #64748b; }

        .settings-grid-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 24px; }
        .card-box { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 24px; }
        .card-header-title { font-size: 16px; font-weight: 700; color: #0f172a; margin-bottom: 20px; display: flex; align-items: center; gap: 10px; }

        /* Habit Categories List */
        .category-item-row {
            display: flex; justify-content: space-between; align-items: center;
            padding: 12px 16px; background: #f8fafc; border: 1px solid #e2e8f0;
            border-radius: 8px; margin-bottom: 10px; font-size: 14px; font-weight: 600; color: #1e293b;
        }
        .action-icon-btn { color: #2563eb; font-size: 15px; text-decoration: none; margin-right: 10px; cursor: pointer; }
        .action-icon-delete { color: #ef4444; font-size: 15px; text-decoration: none; cursor: pointer; }

        .add-category-row { display: flex; gap: 10px; margin-top: 20px; }
        .form-control {
            width: 100%; height: 42px; padding: 0 14px; background: #f8fafc;
            border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14px; color: #0f172a; outline: none;
            transition: all 0.2s;
        }
        .form-control:focus { border-color: #2563eb; background: #ffffff; box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1); }

        .btn-add-cat {
            background-color: #2563eb; color: #ffffff; border: none; padding: 0 20px;
            border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; white-space: nowrap;
            height: 42px; transition: background 0.2s;
        }
        .btn-add-cat:hover { background-color: #1d4ed8; }

        .btn-save-settings {
            background-color: #2563eb; color: #ffffff; border: none; padding: 10px 24px;
            border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: background 0.2s;
            margin-top: 16px;
        }
        .btn-save-settings:hover { background-color: #1d4ed8; }

        .form-group { margin-bottom: 16px; }
        .form-label { display: block; font-size: 13px; font-weight: 600; color: #334155; margin-bottom: 6px; }
        .form-label span { color: #ef4444; }

        .checkbox-group { display: flex; flex-direction: column; gap: 12px; margin-top: 16px; }
        .checkbox-item { display: flex; align-items: center; gap: 10px; font-size: 13px; color: #334155; font-weight: 500; }
        .validator-error { color: #ef4444; font-size: 12px; margin-top: 4px; display: block; }
        
        .alert-success {
            padding: 12px 16px; background-color: #dcfce7; border: 1px solid #bbf7d0;
            color: #166534; border-radius: 8px; font-size: 13px; font-weight: 600; margin-bottom: 16px;
        }

        /* CUSTOM PROFESSIONAL MODAL POPUP STYLES */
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
        .modal-title { font-size: 17px; font-weight: 700; color: #0f172a; display: flex; align-items: center; gap: 8px; }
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

        .btn-modal-save {
            background: #2563eb; border: none; color: #ffffff;
            padding: 9px 20px; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: all 0.2s;
        }
        .btn-modal-save:hover { background: #1d4ed8; }

        .btn-modal-delete {
            background: #ef4444; border: none; color: #ffffff;
            padding: 9px 20px; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: all 0.2s;
        }
        .btn-modal-delete:hover { background: #dc2626; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>Settings</h1>
        <p>Configure categories, system options, and platform settings.</p>
    </div>

    <asp:Label ID="lblSuccess" runat="server" Visible="false" CssClass="alert-success" style="display:block;"></asp:Label>

    <div class="settings-grid-2">
        <!-- Habit Categories Card -->
        <div class="card-box">
            <div class="card-header-title">
                <span>&#128214; Habit Categories</span>
            </div>

            <div id="categoryList">
                <asp:Repeater ID="rptCategories" runat="server" OnItemCommand="rptCategories_ItemCommand">
                    <ItemTemplate>
                        <div class="category-item-row">
                            <span class="cat-name"><%# Eval("Categoryname") %></span>
                            <div>
                                <a href="javascript:void(0);" class="action-icon-btn" onclick='<%# "openEditModal(" + Eval("Id") + ", \"" + Eval("Categoryname").ToString().Replace("\"", "\\\"") + "\"); return false;" %>' title="Edit Category">&#9998;</a>
                                <asp:LinkButton ID="lnkDeleteCat" runat="server" CommandName="DeleteCat" CommandArgument='<%# Eval("Id") %>' OnClientClick="return confirm('Are you sure you want to delete this category?');" CssClass="action-icon-delete" ToolTip="Delete Category">&#128465;</asp:LinkButton>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <div style="margin-top: 20px;">
                <div class="add-category-row">
                    <asp:TextBox ID="txtNewCat" runat="server" CssClass="form-control" placeholder="New category name..."></asp:TextBox>
                    <asp:Button ID="btnAddCat" runat="server" Text="Add" CssClass="btn-add-cat" OnClick="btnAddCat_Click" ValidationGroup="AddCategoryGroup" CausesValidation="true" />
                </div>
                <asp:RequiredFieldValidator ID="rfvNewCat" runat="server" ControlToValidate="txtNewCat" ValidationGroup="AddCategoryGroup" ErrorMessage="Please enter a category name." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
        </div>

        <!-- System Options Card -->
        <div class="card-box">
            <div class="card-header-title">
                <span>&#9881; System Options</span>
            </div>

            <div class="form-group">
                <label class="form-label">Site Name <span>*</span></label>
                <asp:TextBox ID="txtSiteName" runat="server" CssClass="form-control" placeholder="Enter site name"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvSiteName" runat="server" ControlToValidate="txtSiteName" ValidationGroup="SystemSettingsGroup" ErrorMessage="Site name is required." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label class="form-label">Max Habits per User <span>*</span></label>
                <asp:TextBox ID="txtMaxHabits" runat="server" CssClass="form-control" placeholder="Enter max habits per user"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvMaxHabits" runat="server" ControlToValidate="txtMaxHabits" ValidationGroup="SystemSettingsGroup" ErrorMessage="Max habits limit is required." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:RangeValidator ID="rvMaxHabits" runat="server" ControlToValidate="txtMaxHabits" MinimumValue="1" MaximumValue="100" Type="Integer" ValidationGroup="SystemSettingsGroup" ErrorMessage="Enter a valid number between 1 and 100." CssClass="validator-error" Display="Dynamic"></asp:RangeValidator>
            </div>

            <div class="form-group">
                <label class="form-label">Default Reminder Time <span>*</span></label>
                <asp:TextBox ID="txtDefaultReminder" runat="server" CssClass="form-control" placeholder="e.g. 08:00 AM"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvDefaultReminder" runat="server" ControlToValidate="txtDefaultReminder" ValidationGroup="SystemSettingsGroup" ErrorMessage="Default reminder time is required." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="checkbox-group">
                <label class="checkbox-item">
                    <asp:CheckBox ID="chkAllowReg" runat="server" Checked="true" />
                    <span>Allow user registration</span>
                </label>

                <label class="checkbox-item">
                    <asp:CheckBox ID="chkEmailNotifs" runat="server" Checked="true" />
                    <span>Email notifications enabled</span>
                </label>

                <label class="checkbox-item">
                    <asp:CheckBox ID="chkMaintMode" runat="server" Checked="false" />
                    <span>Maintenance mode</span>
                </label>

                <label class="checkbox-item">
                    <asp:CheckBox ID="chkAllowReset" runat="server" Checked="true" />
                    <span>Allow password reset</span>
                </label>
            </div>

            <asp:Button ID="btnSaveSettings" runat="server" Text="Save Settings" CssClass="btn-save-settings" OnClick="btnSaveSettings_Click" ValidationGroup="SystemSettingsGroup" CausesValidation="true" />
        </div>
    </div>

    <!-- EDIT CATEGORY MODAL POPUP -->
    <div id="modalEditCategory" class="modal-backdrop">
        <div class="modal-box">
            <div class="modal-header">
                <div class="modal-title">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#2563eb" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path><path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path></svg>
                    Edit Category
                </div>
                <button type="button" class="modal-close-btn" onclick="closeEditModal()">&times;</button>
            </div>
            <div class="modal-body">
                <div class="form-group" style="margin-bottom:0;">
                    <label class="form-label">Category Name <span>*</span></label>
                    <asp:HiddenField ID="hfEditCatId" runat="server" />
                    <asp:TextBox ID="txtEditCategoryName" runat="server" CssClass="form-control" placeholder="Enter category name"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvEditCat" runat="server" ControlToValidate="txtEditCategoryName" ValidationGroup="EditCategoryGroup" ErrorMessage="Category name is required." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn-modal-cancel" onclick="closeEditModal()">Cancel</button>
                <asp:Button ID="btnUpdateCat" runat="server" Text="Save Changes" CssClass="btn-modal-save" OnClick="btnUpdateCat_Click" ValidationGroup="EditCategoryGroup" CausesValidation="true" />
            </div>
        </div>
    </div>

    <script>
        function openEditModal(catId, catName) {
            document.getElementById('<%= hfEditCatId.ClientID %>').value = catId;
            document.getElementById('<%= txtEditCategoryName.ClientID %>').value = catName;
            document.getElementById('modalEditCategory').classList.add('active');
        }

        function closeEditModal() {
            document.getElementById('modalEditCategory').classList.remove('active');
        }
    </script>
</asp:Content>
