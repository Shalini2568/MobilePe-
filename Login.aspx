<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Mobilepe.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login – MWallet</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Outfit:wght@400;600;700&display=swap');
        body { margin:0; padding:0; font-family:'Outfit',sans-serif; background: url('Images/login.jpg') no-repeat center center fixed; background-size: 100% 100%; color:#1d1d1f; display:flex; align-items:center; justify-content:center; height:100vh; }
        .login-container { width:380px; padding:44px; background: rgba(255, 255, 255, 0.2); backdrop-filter: blur(15px); -webkit-backdrop-filter: blur(15px); border: 1px solid rgba(255, 255, 255, 0.4); border-radius:28px; box-shadow:0 20px 60px rgba(0,0,0,0.15); text-align:center; }
        h2 { margin:0 0 6px; font-size:2rem; font-weight:700; color:#1d1d1f; text-shadow: 0 2px 4px rgba(255,255,255,0.3); }
        .subtitle { color:#1d1d1f; opacity:0.85; font-size:0.9rem; margin-bottom:28px; }
        .form-group { margin-bottom:18px; text-align:left; }
        label { display:block; margin-bottom:6px; font-size:0.78rem; color:#1d1d1f; font-weight:700; text-transform:uppercase; letter-spacing:0.5px; opacity:0.9; }
        .input-wrap { position:relative; }
        .form-control { width:100%; padding:13px 16px; border:1.5px solid rgba(255, 255, 255, 0.4); border-radius:14px; font-size:1rem; color:#1d1d1f; background: rgba(255, 255, 255, 0.5); transition:all .25s; box-sizing:border-box; font-family:'Outfit',sans-serif; }
        .form-control:focus { background: rgba(255, 255, 255, 0.8); border-color:#007aff; outline:none; box-shadow:0 0 0 4px rgba(0,122,255,0.2); }
        .eye-btn { position:absolute; right:13px; top:50%; transform:translateY(-50%); background:none; border:none; cursor:pointer; padding:4px; color:#1d1d1f; opacity:0.7; transition:opacity .2s; display:flex; align-items:center; }
        .eye-btn:hover { opacity:1; }
        .btn { width:100%; padding:15px; background:#1d1d1f; color:#fff; border:none; border-radius:14px; font-size:1rem; font-weight:700; cursor:pointer; transition:all .25s; margin-top:8px; font-family:'Outfit',sans-serif; letter-spacing:0.3px; }
        .btn:hover { background:#333336; transform:translateY(-1px); box-shadow:0 8px 20px rgba(0,0,0,0.15); }
        .btn:active { transform:translateY(0); }
        .alert { margin-top:16px; padding:12px 16px; border-radius:12px; font-weight:600; font-size:0.9rem; }
        .alert-error { background:#fff0f0; color:#ff3b30; border:1px solid #ffe5e5; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <h2>Welcome Back</h2>
            <p class="subtitle">Sign in to your MobilePe account</p>
            <asp:Label ID="lblMessage" runat="server" Visible="false" CssClass="alert alert-error" />
            <div class="form-group">
                <label for="txtUsername">Username</label>
                <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter username" autocomplete="off" />
            </div>
            <div class="form-group">
                <label for="txtPassword">Password</label>
                <div class="input-wrap">
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter password" style="padding-right:44px;" autocomplete="new-password" />
                    <button type="button" class="eye-btn" id="eyeBtn" onclick="togglePassword()" title="Toggle password visibility">
                        <!-- Eye Open SVG -->
                        <svg id="iconEyeOpen" xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
                            <circle cx="12" cy="12" r="3"/>
                        </svg>
                        <!-- Eye Closed SVG -->
                        <svg id="iconEyeClosed" xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="display:none;">
                            <path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94"/>
                            <path d="M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19"/>
                            <line x1="1" y1="1" x2="23" y2="23"/>
                        </svg>
                    </button>
                </div>
            </div>
            <script type="text/javascript">
                function togglePassword() {
                    var pwd = document.getElementById('<%= txtPassword.ClientID %>');
                    var open = document.getElementById('iconEyeOpen');
                    var closed = document.getElementById('iconEyeClosed');
                    if (pwd.type === 'password') {
                        pwd.type = 'text';
                        open.style.display = 'none';
                        closed.style.display = 'inline';
                    } else {
                        pwd.type = 'password';
                        open.style.display = 'inline';
                        closed.style.display = 'none';
                    }
                }
            </script>
            <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn" OnClick="btnLogin_Click" />
        </div>
    </form>
</body>
</html>
