<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Mobilepe.Master" CodeBehind="UserRights.aspx.cs" Inherits="Mobilepe.UserRights" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .rights-container {
            max-width: 600px;
            margin: 40px auto;
            background: #ffffff;
            padding: 40px;
            border-radius: 24px;
            box-shadow: 0 20px 50px rgba(0,0,0,0.05);
        }
        .rights-title {
            font-size: 28px;
            font-weight: 800;
            color: #1d1d1f;
            margin-bottom: 30px;
            text-align: center;
        }
        .form-group {
            margin-bottom: 24px;
            display: flex;
            flex-direction: column;
            gap: 8px;
        }
        .form-group label {
            font-size: 13px;
            font-weight: 700;
            color: #86868b;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }
        .form-control {
            font-family: 'Outfit', sans-serif;
            width: 100%;
            padding: 16px;
            border-radius: 12px;
            border: 1px solid rgba(0,0,0,0.1);
            background: white;
            color: #1d1d1f;
            font-weight: 600;
            font-size: 16px;
            box-sizing: border-box;
            transition: all 0.2s;
        }
        .form-control:focus {
            border-color: #1d1d1f;
            outline: none;
            box-shadow: 0 0 0 1px #1d1d1f;
        }
        .radio-list {
            display: flex;
            flex-direction: column;
            gap: 12px;
            background: #fbfbfd;
            padding: 20px;
            border-radius: 12px;
            border: 1px solid rgba(0,0,0,0.05);
        }
        .radio-list input[type="checkbox"], .radio-list input[type="radio"] {
            margin-right: 12px;
            transform: scale(1.2);
        }
        .radio-list label {
            font-size: 16px;
            font-weight: 600;
            color: #1d1d1f;
            text-transform: none;
            cursor: pointer;
        }
        .btn-save {
            font-family: 'Outfit', sans-serif;
            width: 100%;
            padding: 18px;
            background: #1d1d1f;
            color: white;
            font-weight: 700;
            font-size: 16px;
            border-radius: 12px;
            margin-top: 16px;
            border: none;
            cursor: pointer;
            transition: all 0.2s;
        }
        .btn-save:hover {
            background: #333336;
            transform: scale(1.01);
        }
        .msg-label {
            display: block;
            margin-top: 16px;
            font-weight: 600;
            text-align: center;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="rights-container">
        <h2 class="rights-title">Manage User Rights</h2>
        
        <div class="form-group">
            <label>Select User</label>
            <asp:DropDownList ID="ddlUsers" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlUsers_SelectedIndexChanged">
            </asp:DropDownList>
        </div>

        <div class="form-group">
            <label>Assign Access Right</label>
            <div class="radio-list">
                <asp:CheckBoxList ID="cblRights" runat="server">
                    <asp:ListItem Text="Registration / Topup Page" Value="Registration.aspx"></asp:ListItem>
                    <asp:ListItem Text="Refund Page" Value="Refund.aspx"></asp:ListItem>
                    <asp:ListItem Text="View Page" Value="View.aspx"></asp:ListItem>
                    <asp:ListItem Text="All Pages (Admin Only)" Value="All"></asp:ListItem>
                </asp:CheckBoxList>
            </div>
        </div>

        <asp:Button ID="btnSave" runat="server" Text="Save Rights" CssClass="btn-save" OnClick="btnSave_Click" />
        
        <asp:Label ID="lblMessage" runat="server" CssClass="msg-label" Visible="false"></asp:Label>
    </div>
</asp:Content>
