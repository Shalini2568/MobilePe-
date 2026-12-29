<%@ Page Language="C#" MasterPageFile="~/Mobilepe.Master" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="Mobilepe.Registration" %>
<%@ Import Namespace="System" %>
<%@ Import Namespace="System.Configuration" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Import Namespace="System.Text" %>
<%@ Import Namespace="System.Web" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<style>
.aw-registration-page {
    display: flex;
    width: 90%;
    max-width: 1000px;
    margin: 10px auto;
    border-radius: 24px;
    box-shadow: 0 10px 40px rgba(0,0,0,0.1);
    background: #fbfbfd;
}
.aw-registration-page * {
    box-sizing: border-box;
}
.aw-modal-left {
    width: 42%;
    background: #09090b;
    position: relative;
    padding: 15px 25px;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    overflow: hidden;
}
.aw-modal-right {
    width: 58%;
    background: #ffffff;
    padding: 15px 30px;
    display: flex;
    flex-direction: column;
    justify-content: flex-start;
}
.aw-input-group {
    display: flex;
    flex-direction: column;
    gap: 4px;
    margin-bottom: 12px;
}
.aw-input-group label {
    font-family: 'Outfit', sans-serif;
    font-size: 11px;
    font-weight: 700;
    color: #86868b;
    text-transform: uppercase;
    letter-spacing: 0.05em;
}
.aw-input-wrapper {
    position: relative;
}
.aw-input {
    font-family: 'Outfit', sans-serif;
    width: 100%;
    padding: 12px 12px 12px 36px;
    border-radius: 10px;
    border: 1px solid rgba(0,0,0,0.1);
    background: white;
    color: #1d1d1f;
    font-weight: 600;
    font-size: 15px;
    transition: all 0.2s;
    box-sizing: border-box;
}
.aw-input:focus {
    border-color: #1d1d1f;
    outline: none;
    box-shadow: 0 0 0 1px #1d1d1f;
}
.aw-icon {
    position: absolute;
    left: 16px;
    top: 50%;
    transform: translateY(-50%);
    font-size: 16px;
    color: #a0a0a0;
}
.aw-btn-primary {
    font-family: 'Outfit', sans-serif;
    width: 100%;
    padding: 14px;
    background: #1d1d1f;
    color: white;
    font-weight: 700;
    font-size: 15px;
    border-radius: 10px;
    margin-top: 8px;
    transition: all 0.2s;
    border: none;
    cursor: pointer;
}
.aw-btn-primary:hover {
    background: #333336;
    transform: scale(1.01);
}
.aw-gender-grid, .aw-payment-grid, .aw-action-grid {
    display: grid;
    gap: 8px;
}
.aw-gender-grid { grid-template-columns: repeat(3, 1fr); }
.aw-payment-grid { grid-template-columns: repeat(2, 1fr); }
.aw-action-grid { grid-template-columns: repeat(2, 1fr); margin-top: 8px; }

.aw-action-btn:disabled, .aw-action-btn.disabled {
    opacity: 0.4;
    cursor: not-allowed;
    background: #f5f5f7;
    color: #a0a0a0;
    border-color: rgba(0,0,0,0.05);
}
.aw-hidden {
    display: none !important;
}

.aw-select-btn {
    font-family: 'Outfit', sans-serif;
    padding: 12px;
    border: 1px solid rgba(0,0,0,0.1);
    border-radius: 10px;
    background: white;
    font-weight: 700;
    font-size: 13px;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 6px;
    transition: all 0.2s;
    cursor: pointer;
}
.aw-select-btn.active {
    background: #1d1d1f;
    color: white;
    border-color: #1d1d1f;
}
.aw-payment-btn.active-cash {
    background: rgba(29,29,31,0.05);
    color: #1d1d1f;
    border-color: #1d1d1f;
}
.aw-payment-btn.active-online {
    background: rgba(0,113,227,0.05);
    color: #0071e3;
    border-color: #0071e3;
}
@media (max-width: 900px) {
    .aw-registration-page { flex-direction: column; width: 100%; margin: 0; border-radius: 0; }
    .aw-modal-left, .aw-modal-right { width: 100%; padding: 32px; }
}
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<script runat="server">
    private string GetConnectionString()
    {
        return System.Configuration.ConfigurationManager.ConnectionStrings["constr"].ConnectionString;
    }

    protected override void OnLoad(EventArgs e)
    {
        base.OnLoad(e);
        string api = Request.QueryString["api"];
        if (!string.IsNullOrEmpty(api))
        {
            Response.Clear();
            Response.ContentType = "application/json";
            try
            {
                if (api == "getHistory")
                {
                    string phone = Request.QueryString["phone"];
                    if (string.IsNullOrEmpty(phone) || phone.Length != 10)
                    {
                        Response.Write("{\"status\":\"error\",\"message\":\"Invalid phone number\"}");
                        Response.End();
                        return;
                    }

                    StringBuilder sb = new StringBuilder();
                    sb.Append("<table class='styled-grid' style='width:100%; border-collapse:collapse;'>");
                    sb.Append("<thead><tr style='background:#f5f5f7; color:#86868b; border-bottom:2px solid rgba(0,0,0,0.05);'><th style='padding:12px; text-align:left;'>Date</th><th style='padding:12px; text-align:left;'>Outlet / Action</th><th style='padding:12px; text-align:right;'>Amount</th></tr></thead>");
                    sb.Append("<tbody>");

                    int count = 0;
                    using (SqlConnection conn = new System.Data.SqlClient.SqlConnection(GetConnectionString()))
                    {
                        string sql = "SELECT TransactionDate, OutletName, Amount FROM History WHERE PhoneNumber = @Phone OR PhoneNumber = CONCAT('91', @Phone) ORDER BY TransactionDate DESC";
                        using (SqlCommand cmd = new SqlCommand(sql, conn))
                        {
                            cmd.Parameters.AddWithValue("@Phone", phone);
                            conn.Open();
                            using (SqlDataReader rdr = cmd.ExecuteReader())
                            {
                                while (rdr.Read())
                                {
                                    count++;
                                    DateTime dt = Convert.ToDateTime(rdr["TransactionDate"]);
                                    string outlet = rdr["OutletName"].ToString();
                                    decimal amt = Convert.ToDecimal(rdr["Amount"]);
                                    sb.Append("<tr style='border-bottom:1px solid rgba(0,0,0,0.05);'>");
                                    sb.Append("<td style='padding:12px; color:#1d1d1f;'>" + dt.ToString("dd MMM yyyy, hh:mm tt") + "</td>");
                                    sb.Append("<td style='padding:12px; color:#1d1d1f;'>" + Server.HtmlEncode(outlet) + "</td>");
                                    sb.Append("<td style='padding:12px; text-align:right; font-weight:700; color:#1d1d1f;'>₹" + amt.ToString("0.00") + "</td>");
                                    sb.Append("</tr>");
                                }
                            }
                        }
                    }

                    if (count == 0)
                    {
                        sb.Append("<tr><td colspan='3' style='padding:30px; text-align:center; color:#86868b;'>No transactions found.</td></tr>");
                    }
                    sb.Append("</tbody></table>");

                    string escapedHtml = HttpUtility.JavaScriptStringEncode(sb.ToString());
                    Response.Write("{\"status\":\"success\",\"html\":\"" + escapedHtml + "\"}");
                }
                else if (api == "processRefund")
                {
                    string phone = Request.Form["phone"];
                    string amountStr = Request.Form["amount"];
                    string returnMode = Request.Form["mode"];

                    if (string.IsNullOrEmpty(phone) || phone.Length != 10) throw new Exception("Invalid phone number");
                    decimal refAmt = Convert.ToDecimal(amountStr);
                    if (refAmt <= 0) throw new Exception("Amount must be greater than zero");

                    decimal currentBalance = 0;
                    string name = "";
                    string regNo = "";

                    using (SqlConnection conn = new System.Data.SqlClient.SqlConnection(GetConnectionString()))
                    {
                        conn.Open();
                        string checkSql = "SELECT CouponNo, FullName, CurrentBalance FROM WalletRegistrations WHERE PhoneNumber = @Phone OR PhoneNumber = CONCAT('91', @Phone)";
                        using (SqlCommand checkCmd = new SqlCommand(checkSql, conn))
                        {
                            checkCmd.Parameters.AddWithValue("@Phone", phone);
                            using (SqlDataReader rdr = checkCmd.ExecuteReader())
                            {
                                if (rdr.Read())
                                {
                                    regNo = rdr["CouponNo"].ToString();
                                    name = rdr["FullName"].ToString();
                                    currentBalance = Convert.ToDecimal(rdr["CurrentBalance"]);
                                }
                                else
                                {
                                    throw new Exception("User not found");
                                }
                            }
                        }

                        if (refAmt > currentBalance)
                        {
                            throw new Exception("Cannot refund more than the available balance (₹" + currentBalance.ToString("0.00") + ")");
                        }

                        string updateSql = "UPDATE WalletRegistrations SET CurrentBalance = CurrentBalance - @RefundAmount, LastUpdatedAt = GETDATE() WHERE CouponNo = @RegNo";
                        using (SqlCommand updateCmd = new SqlCommand(updateSql, conn))
                        {
                            updateCmd.Parameters.AddWithValue("@RefundAmount", refAmt);
                            updateCmd.Parameters.AddWithValue("@RegNo", regNo);
                            updateCmd.ExecuteNonQuery();
                        }

                        string logSql = "INSERT INTO History (PhoneNumber, OutletName, Amount) VALUES (@Phone, @Outlet, @Amount)";
                        using (SqlCommand logCmd = new SqlCommand(logSql, conn))
                        {
                            logCmd.Parameters.AddWithValue("@Phone", phone);
                            logCmd.Parameters.AddWithValue("@Outlet", "Refund via " + returnMode.ToUpper());
                            logCmd.Parameters.AddWithValue("@Amount", refAmt);
                            logCmd.ExecuteNonQuery();
                        }
                    }

                    decimal newBalance = currentBalance - refAmt;
                    Response.Write("{\"status\":\"success\",\"newBalance\":" + newBalance + "}");
                }
            }
            catch (Exception ex)
            {
                Response.Write("{\"status\":\"error\",\"message\":\"" + HttpUtility.JavaScriptStringEncode(ex.Message) + "\"}");
            }
            Response.End();
        }
    }
</script>
    <div class="aw-registration-page">
        <!-- Left Panel -->
        <div class="aw-modal-left">
            <div style="position:absolute; inset:0; opacity:0.05; background-image:linear-gradient(to right, #ffffff 1px, transparent 1px), linear-gradient(to bottom, #ffffff 1px, transparent 1px); background-size:4rem 4rem;"></div>
            <div style="position:absolute; top:50%; left:50%; transform:translate(-50%, -50%); width:400px; height:400px; background:rgba(99,91,255,0.1); border-radius:50%; filter:blur(100px);"></div>
            
            <div style="position:relative; z-index:10; display:flex; flex-direction:column; gap:32px; margin:auto 0;">
                <div style="width:100%; margin:0 auto; text-align:center;">
                    <img src="Images/registration_illustration.png" style="width:100%; max-width:200px; height:auto; object-fit:contain; border-radius:24px; box-shadow:0 20px 40px rgba(0,0,0,0.4); border:1px solid rgba(255,255,255,0.1);" />
                </div>
                <div>
                    <div style="color:rgba(255,255,255,0.4); font-size:9px; font-weight:700; text-transform:uppercase; letter-spacing:0.3em; margin-bottom:8px;">Guest Registration</div>
                    <h2 style="color:white; font-size:28px; font-weight:700; line-height:1.1;">Your wallet, <br/><span style="font-style:italic; font-weight:400; color:rgba(255,255,255,0.7);">starts here.</span></h2>
                    <p style="color:#86868b; font-size:12px; line-height:1.6; margin-top:12px;">Register once. Spend everywhere inside Aamby Valley. No cards, no cash - just your number.</p>
                </div>
            </div>

            <div style="position:relative; z-index:10; background:rgba(255,255,255,0.02); border:1px solid rgba(255,255,255,0.1); padding:24px; border-radius:16px; display:flex; justify-content:space-between; align-items:center;">
                <div>
                    <div style="color:rgba(255,255,255,0.4); font-size:9px; font-weight:700; text-transform:uppercase; letter-spacing:0.1em; margin-bottom:4px;">Cardholder</div>
                    <div style="color:rgba(255,255,255,0.4); font-weight:700; font-size:14px;" id="uiCardName">Your Name</div>
                    <div style="color:rgba(255,255,255,0.6); font-size:10px; font-family:monospace; margin-top:4px;" id="uiCardId"></div>
                </div>
                <div style="text-align:right;">
                    <div style="color:rgba(255,255,255,0.4); font-size:9px; font-weight:700; text-transform:uppercase; letter-spacing:0.1em; margin-bottom:4px;">Current Balance</div>
                    <div style="color:rgba(255,255,255,0.4); font-weight:800; font-size:18px;">&#8377;<span id="uiCardBalance">0.00</span></div>
                </div>
            </div>
        </div>

        <!-- Right Panel -->
        <div class="aw-modal-right">
            <div style="max-width:400px; width:100%; margin:0 auto;">
                <div style="margin-bottom:16px;">
                    <div style="color:#86868b; font-size:9px; font-weight:700; text-transform:uppercase; letter-spacing:0.2em;">Registration Portal</div>
                    <h1 style="color:#1d1d1f; font-size:28px; font-weight:800; margin-top:4px;">Set up your wallet.</h1>
                </div>

                <div id="regForm">
                    <div class="aw-input-group">
                        <label>Phone Number</label>
                        <div class="aw-input-wrapper">
                            <span class="aw-icon">&#128241;</span>
                            <input type="tel" id="regPhone" class="aw-input" placeholder="10-digit mobile number" required />
                            <span id="statusPill" style="position:absolute; right:16px; top:50%; transform:translateY(-50%); font-size:10px; font-weight:700; display:none;"></span>
                        </div>
                    </div>

                    <div class="aw-input-group" id="otpGroup" style="display: none;">
                        <label>OTP Verification</label>
                        <div style="display: flex; gap: 8px;">
                            <button type="button" id="btnSendOTP" class="aw-btn-primary" style="margin-top:0; width:auto; padding: 12px 20px;">Send OTP</button>
                            <input type="text" id="regOTP" class="aw-input" placeholder="Enter 4-digit OTP" style="display:none; flex:1;" maxlength="4" />
                            <button type="button" id="btnVerifyOTP" class="aw-btn-primary" style="margin-top:0; width:auto; padding: 12px 20px; display:none;">Verify</button>
                        </div>
                        <div id="otpStatus" style="font-size: 11px; margin-top: 6px; font-weight: 600; display:none;"></div>
                    </div>

                    <div class="aw-input-group" id="nameGroup" style="display: none;">
                        <label>Full Name</label>
                        <div class="aw-input-wrapper">
                            <span class="aw-icon">&#128100;</span>
                            <input type="text" id="regName" class="aw-input" placeholder="Rahul Sharma" />
                        </div>
                    </div>

                    <div class="aw-input-group" id="genderGroup" style="display: none;">
                        <label>Gender</label>
                        <div class="aw-gender-grid">
                            <button type="button" class="aw-select-btn aw-gender-btn" data-val="male">MALE</button>
                            <button type="button" class="aw-select-btn aw-gender-btn" data-val="female">FEMALE</button>
                            <button type="button" class="aw-select-btn aw-gender-btn" data-val="other">OTHER</button>
                        </div>
                    </div>

                    <div class="aw-input-group" id="actionsGroup" style="margin-top: 20px; display: none;">
                        <label>Actions</label>
                        <div class="aw-action-grid" style="grid-template-columns: repeat(3, 1fr); margin-top: 12px;">
                            <button type="button" id="btnTopupAction" class="aw-select-btn aw-action-btn">Topup</button>
                            <button type="button" id="btnRefundAction" class="aw-select-btn aw-action-btn">Refund</button>
                            <button type="button" id="btnViewAction" class="aw-select-btn aw-action-btn">View</button>
                        </div>
                    </div>

                    <div class="aw-input-group" id="amountGroup" style="display: none;">
                        <label>Amount (&#8377;)</label>
                        <div class="aw-input-wrapper">
                            <span class="aw-icon" style="font-weight:800; font-family:sans-serif; color:#86868b;">&#8377;</span>
                            <input type="number" id="regAmount" class="aw-input" placeholder="500" min="1" />
                        </div>
                    </div>

                    <div class="aw-input-group" id="paymentGroup" style="display: none;">
                        <label>Mode of Payment</label>
                        <div class="aw-payment-grid">
                            <button type="button" class="aw-select-btn aw-payment-btn" data-val="cash">CASH</button>
                            <button type="button" class="aw-select-btn aw-payment-btn" data-val="online">ONLINE</button>
                        </div>
                    </div>

                    <div class="aw-input-group" id="registerGroup" style="margin-top: 24px; display: none;">
                        <div style="display: flex; gap: 10px; margin-top: 10px;">
                            <button type="button" id="btnBackToActions" class="aw-btn-primary" style="background: #e5e5ea; color: #1d1d1f; display: none; width: auto; padding-left: 20px; padding-right: 20px;">Back</button>
                            <button type="button" id="btnRegister" class="aw-btn-primary" style="flex: 1;">Register</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script>
document.addEventListener('DOMContentLoaded', () => {
    const phoneInput = document.getElementById('regPhone');
    const nameInput = document.getElementById('regName');
    const amountInput = document.getElementById('regAmount');
    const paymentBtns = document.querySelectorAll('.aw-payment-btn');
    const genderBtns = document.querySelectorAll('.aw-gender-btn');
    const regForm = document.getElementById('regForm');
    const statusPill = document.getElementById('statusPill');
    
    // Action grid buttons
    const btnTopupAction = document.getElementById('btnTopupAction');
    const btnViewAction = document.getElementById('btnViewAction');
    const btnRefundAction = document.getElementById('btnRefundAction');
    const btnRegister = document.getElementById('btnRegister');
    
    // Group containers
    const nameGroup = document.getElementById('nameGroup');
    const genderGroup = document.getElementById('genderGroup');
    const amountGroup = document.getElementById('amountGroup');
    const paymentGroup = document.getElementById('paymentGroup');
    const actionsGroup = document.getElementById('actionsGroup');
    const registerGroup = document.getElementById('registerGroup');
    const btnBackToActions = document.getElementById('btnBackToActions');
    
    // New OTP variables
    const otpGroup = document.getElementById('otpGroup');
    const btnSendOTP = document.getElementById('btnSendOTP');
    const regOTP = document.getElementById('regOTP');
    const btnVerifyOTP = document.getElementById('btnVerifyOTP');
    const otpStatus = document.getElementById('otpStatus');
    let isOTPVerified = false;
    
    // UI Display updates
    const uiCardName = document.getElementById('uiCardName');
    const uiCardId = document.getElementById('uiCardId');
    const uiCardBalance = document.getElementById('uiCardBalance');

    let formData = { gender: 'other', paymentMode: 'cash' };
    let isExisting = false;
    let existingData = null;
    let lastTopupAmount = 0;

    let topupPaymentMode = 'cash';
    let refundPaymentMode = 'cash';

    paymentBtns.forEach(btn => {
        btn.addEventListener('click', () => {
            paymentBtns.forEach(b => b.classList.remove('active-cash', 'active-online'));
            if (btn.dataset.val === 'cash') btn.classList.add('active-cash');
            if (btn.dataset.val === 'online') btn.classList.add('active-online');
            formData.paymentMode = btn.dataset.val;
        });
    });

    genderBtns.forEach(btn => {
        btn.addEventListener('click', () => {
            if (isExisting) return; // locked for existing
            genderBtns.forEach(b => b.classList.remove('active'));
            btn.classList.add('active');
            formData.gender = btn.dataset.val;
        });
    });

    // Inline panel payment selections (REMOVED)

    function updateButtonStates() {
        const phone = phoneInput.value;
        if (phone.length === 10) {
            if (isExisting) {
                // Name field shown for existing
                nameGroup.style.display = 'block';
                nameGroup.style.opacity = '1';
                
                // Hide OTP
                if(otpGroup) otpGroup.style.display = 'none';

                // For existing users, hide other registration fields
                genderGroup.style.display = 'none';
                amountGroup.style.display = 'none';
                paymentGroup.style.display = 'none';
                registerGroup.style.display = 'none';

                // Display actions as Topup, Refund, View
                actionsGroup.style.display = 'block';
                btnRegister.textContent = 'Register'; // reset just in case
                if (btnBackToActions) btnBackToActions.style.display = 'none';
            } else {
                // New User Flow
                if (isOTPVerified) {
                    // OTP verified, show full form
                    if(otpGroup) otpGroup.style.display = 'block';
                    nameGroup.style.display = 'block';
                    nameGroup.style.opacity = '1';
                    genderGroup.style.display = 'block';
                    amountGroup.style.display = 'block';
                    paymentGroup.style.display = 'block';
                    registerGroup.style.display = 'block';
                    actionsGroup.style.display = 'none';
                    btnRegister.textContent = 'Register';
                } else {
                    // Show OTP, hide rest
                    if(otpGroup) otpGroup.style.display = 'block';
                    nameGroup.style.display = 'none';
                    genderGroup.style.display = 'none';
                    amountGroup.style.display = 'none';
                    paymentGroup.style.display = 'none';
                    registerGroup.style.display = 'none';
                    actionsGroup.style.display = 'none';
                }
            }
        } else {
            // Keep everything hidden
            if(otpGroup) otpGroup.style.display = 'none';
            nameGroup.style.display = 'none';
            genderGroup.style.display = 'none';
            amountGroup.style.display = 'none';
            paymentGroup.style.display = 'none';
            actionsGroup.style.display = 'none';
            registerGroup.style.display = 'none';
        }
    }

    function resetUIForEmpty() {
        isExisting = false;
        existingData = null;
        isOTPVerified = false;
        statusPill.style.display = 'none';
        
        // Reset OTP controls
        if(btnSendOTP) {
            btnSendOTP.style.display = 'block';
            btnSendOTP.textContent = 'Send OTP';
            btnSendOTP.disabled = false;
            regOTP.value = '';
            regOTP.style.display = 'none';
            btnVerifyOTP.style.display = 'none';
            btnVerifyOTP.textContent = 'Verify';
            btnVerifyOTP.disabled = false;
            otpStatus.style.display = 'none';
            otpStatus.textContent = '';
        }

        nameInput.readOnly = false;
        nameInput.style.opacity = '1';
        nameInput.value = '';
        
        formData.gender = 'other';
        genderBtns.forEach(b => b.classList.remove('active'));
        const defaultGender = document.querySelector('.aw-gender-btn[data-val="other"]');
        if (defaultGender) defaultGender.classList.add('active');
        
        uiCardName.textContent = 'Your Name';
        uiCardId.textContent = '';
        uiCardBalance.textContent = '0.00';
        
        updateButtonStates();
    }

    function updateUIForExisting(registrationNo, name, amount, gender) {
        isExisting = true;
        statusPill.textContent = 'Existing User';
        statusPill.style.color = 'green';
        statusPill.style.display = 'block';
        
        nameInput.value = name;
        nameInput.readOnly = true;
        nameInput.style.opacity = '0.7';

        // Select gender
        const gStr = (gender || 'other').toLowerCase();
        formData.gender = gStr;
        genderBtns.forEach(b => b.classList.remove('active'));
        const activeGender = document.querySelector(`.aw-gender-btn[data-val="${gStr}"]`);
        if (activeGender) activeGender.classList.add('active');

        // Update UI Card
        uiCardName.textContent = name;
        uiCardId.textContent = 'ID: ' + registrationNo;
        uiCardBalance.textContent = amount.toLocaleString('en-IN', { minimumFractionDigits: 2 });
        
        updateButtonStates();
    }

    if (phoneInput) {
        phoneInput.addEventListener('input', async (e) => {
            e.target.value = e.target.value.replace(/[^0-9]/g, '').substring(0, 10);
            const val = e.target.value;

            if (val.length === 10) {
                statusPill.textContent = 'Verifying...';
                statusPill.style.color = '#0071e3';
                statusPill.style.display = 'block';

                try {
                    const res = await fetch('Handler2.ashx', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/json' },
                        body: JSON.stringify({ action: 'check', phone: val })
                    });
                    const data = await res.json();
                    
                    if (data.status === 'success' && data.exists) {
                        existingData = data.data;
                        updateUIForExisting(existingData.registrationNo, existingData.name, existingData.amount, existingData.gender);
                    } else {
                        isExisting = false;
                        existingData = null;
                        statusPill.textContent = 'New User';
                        statusPill.style.color = 'blue';
                        
                        nameInput.readOnly = false;
                        nameInput.style.opacity = '1';
                        
                        updateButtonStates();
                    }
                } catch (err) {
                    console.error(err);
                    statusPill.style.display = 'none';
                    updateButtonStates();
                }
            } else {
                resetUIForEmpty();
            }
        });
    }

    if (nameInput) {
        nameInput.addEventListener('input', (e) => {
            if (!isExisting) {
                uiCardName.textContent = e.target.value || 'Your Name';
            }
        });
    }

    if (amountInput) {
        amountInput.addEventListener('input', (e) => {
            const amt = parseFloat(e.target.value) || 0;
            uiCardBalance.textContent = amt.toLocaleString('en-IN', { minimumFractionDigits: 2 });
        });
    }

    // Auto-fill phone from URL (when returning via Back button)
    const urlParams = new URLSearchParams(window.location.search);
    const urlPhone = urlParams.get('phone');
    if (urlPhone && urlPhone.length === 10) {
        if (phoneInput) {
            phoneInput.value = urlPhone;
            phoneInput.dispatchEvent(new Event('input'));
        }
    }

    // New User Registration Action (using normal form inputs)
    async function handleNewUserRegistration() {
        const amt = parseFloat(amountInput.value);
        if (!nameInput.value.trim()) {
            return alert('Please enter Full Name to register/topup.');
        }
        if (isNaN(amt) || amt <= 0) {
            return alert('Please enter a valid Amount.');
        }
        if (!formData.paymentMode) {
            return alert('Please select a Mode of Payment.');
        }

        btnRegister.disabled = true;
        const originalText = btnRegister.textContent;
        btnRegister.textContent = 'Processing...';

        try {
            const res = await fetch('Handler2.ashx', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    action: 'registerOrTopup',
                    name: nameInput.value,
                    phone: phoneInput.value,
                    gender: formData.gender,
                    amount: amt,
                    paymentMode: formData.paymentMode
                })
            });
            const data = await res.json();
            if (data.status === 'success') {
                // Wait for WhatsApp API call before showing alert
                btnRegister.textContent = 'Sending WhatsApp...';
                let waStatus = '';
                try {
                    const waRes = await fetch('Handler2.ashx', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/json' },
                        body: JSON.stringify({
                            action: 'sendWhatsApp',
                            phone: phoneInput.value,
                            amount: amt
                        })
                    });
                    const waData = await waRes.json();
                    if (waData.status === 'success') {
                        waStatus = '\n\nWhatsApp Receipt Sent Successfully!';
                    } else {
                        waStatus = '\n\n(WhatsApp Receipt Failed: ' + waData.message + ')';
                    }
                } catch (err) {
                    console.error('WhatsApp send error', err);
                    waStatus = '\n\n(WhatsApp Receipt Failed: Network Error)';
                }

                if (isExisting) {
                    alert(`Topup Successful!\n\nNew Balance: Rs. ${data.newBalance.toLocaleString('en-IN', { minimumFractionDigits: 2 })}${waStatus}`);
                    uiCardBalance.textContent = data.newBalance.toLocaleString('en-IN', { minimumFractionDigits: 2 });
                    existingData.amount = data.newBalance;
                } else {
                    alert(`Registration Successful!\n\nRegistration No: ${data.registrationNo}${waStatus}`);
                    uiCardBalance.textContent = amt.toLocaleString('en-IN', { minimumFractionDigits: 2 });
                    uiCardId.textContent = 'ID: ' + data.registrationNo;
                    
                    isExisting = true;
                    existingData = {
                        registrationNo: data.registrationNo,
                        name: nameInput.value,
                        amount: amt,
                        gender: formData.gender
                    };
                }
                
                amountInput.value = '';
                updateButtonStates();
            } else {
                alert("Error: " + data.message);
            }
        } catch (err) {
            alert("Database Error");
        } finally {
            btnRegister.disabled = false;
            btnRegister.textContent = originalText;
        }
    }

    if (btnRegister) {
        btnRegister.addEventListener('click', (e) => {
            e.preventDefault();
            handleNewUserRegistration();
        });
    }



    if (btnTopupAction) {
        btnTopupAction.addEventListener('click', (e) => {
            e.preventDefault();
            if (isExisting) {
                actionsGroup.style.display = 'none';
                amountGroup.style.display = 'block';
                paymentGroup.style.display = 'block';
                registerGroup.style.display = 'block';
                btnRegister.textContent = 'Topup Balance';
                if (btnBackToActions) btnBackToActions.style.display = 'block';
            }
        });
    }

    if (btnBackToActions) {
        btnBackToActions.addEventListener('click', (e) => {
            e.preventDefault();
            if (isExisting) {
                amountGroup.style.display = 'none';
                paymentGroup.style.display = 'none';
                registerGroup.style.display = 'none';
                actionsGroup.style.display = 'block';
                amountInput.value = '';
                uiCardBalance.textContent = existingData.amount.toLocaleString('en-IN', { minimumFractionDigits: 2 });
            }
        });
    }

    if (btnRefundAction) {
        btnRefundAction.addEventListener('click', (e) => {
            e.preventDefault();
            if (isExisting) {
                window.location.href = 'Refund.aspx?phone=' + encodeURIComponent(phoneInput.value);
            }
        });
    }

    if (btnViewAction) {
        btnViewAction.addEventListener('click', (e) => {
            e.preventDefault();
            if (isExisting) {
                window.location.href = 'View.aspx?phone=' + encodeURIComponent(phoneInput.value);
            }
        });
    }

    if (btnSendOTP) {
        btnSendOTP.addEventListener('click', async (e) => {
            e.preventDefault();
            btnSendOTP.textContent = 'Sending...';
            btnSendOTP.disabled = true;
            try {
                const res = await fetch('Handler2.ashx', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({ action: 'sendOTP', phone: phoneInput.value })
                });
                const data = await res.json();
                if (data.status === 'success') {
                    btnSendOTP.textContent = 'Resend OTP';
                    btnSendOTP.disabled = false;
                    regOTP.style.display = 'block';
                    btnVerifyOTP.style.display = 'block';
                    otpStatus.textContent = 'OTP sent successfully.';
                    otpStatus.style.color = 'green';
                    otpStatus.style.display = 'block';
                } else {
                    alert("Error: " + data.message);
                    btnSendOTP.textContent = 'Send OTP';
                    btnSendOTP.disabled = false;
                }
            } catch (err) {
                alert("Network error sending OTP.");
                btnSendOTP.textContent = 'Send OTP';
                btnSendOTP.disabled = false;
            }
        });
    }

    if (btnVerifyOTP) {
        btnVerifyOTP.addEventListener('click', async (e) => {
            e.preventDefault();
            if (!regOTP.value) return alert('Enter OTP');
            btnVerifyOTP.textContent = 'Verifying...';
            btnVerifyOTP.disabled = true;
            try {
                const res = await fetch('Handler2.ashx', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({ action: 'verifyOTP', phone: phoneInput.value, otp: regOTP.value })
                });
                const data = await res.json();
                if (data.status === 'success') {
                    isOTPVerified = true;
                    btnSendOTP.style.display = 'none';
                    regOTP.style.display = 'none';
                    btnVerifyOTP.style.display = 'none';
                    otpStatus.textContent = 'Verification Successful!';
                    otpStatus.style.color = 'green';
                    updateButtonStates();
                } else {
                    alert("Error: " + data.message);
                    btnVerifyOTP.textContent = 'Verify';
                    btnVerifyOTP.disabled = false;
                }
            } catch (err) {
                alert("Network error verifying OTP.");
                btnVerifyOTP.textContent = 'Verify';
                btnVerifyOTP.disabled = false;
            }
        });
    }


});
    </script>
</asp:Content>

