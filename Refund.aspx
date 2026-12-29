<%@ Page Language="C#" MasterPageFile="~/Mobilepe.Master" AutoEventWireup="true" CodeBehind="Refund.aspx.cs" Inherits="Mobilepe.Refund" %>
<%@ Import Namespace="System" %>
<%@ Import Namespace="System.Configuration" %>
<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Import Namespace="System.Text.RegularExpressions" %>
<%@ Import Namespace="System.Net" %>
<%@ Import Namespace="System.IO" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">


    <style>
        .refund-container {
            font-family: 'Outfit', sans-serif;
            max-width: 600px;
            margin: 40px auto;
            background: #ffffff;
            padding: 40px;
            border-radius: 24px;
            box-shadow: 0 20px 50px rgba(0,0,0,0.05);
        }
        h2 { 
            font-size: 28px;
            font-weight: 800;
            color: #1d1d1f;
            margin-bottom: 30px;
            text-align: center;
        }
        .form-group { margin-bottom: 25px; }
        label { display: block; margin-bottom: 10px; font-weight: 600; color: #86868b; font-size: 0.85em; text-transform: uppercase; letter-spacing: 0.5px; }
        .form-control { 
            font-family: 'Outfit', sans-serif;
            width: 100%;
            padding: 16px;
            border-radius: 12px;
            border: 1px solid rgba(0,0,0,0.1);
            font-weight: 600;
            font-size: 16px;
            transition: all 0.2s;
            box-sizing: border-box;
            background: #ffffff;
            color: #1d1d1f;
        }
        .form-control:focus { 
            border-color: #1d1d1f;
            outline: none;
            box-shadow: 0 0 0 1px #1d1d1f;
        }
        .btn { 
            font-family: 'Outfit', sans-serif;
            padding: 16px 32px;
            background: #1d1d1f;
            color: white;
            font-weight: 700;
            font-size: 16px;
            border-radius: 12px;
            border: none;
            cursor: pointer;
            transition: all 0.2s;
        }
        .btn:hover { background: #333336; transform: scale(1.02); }
        .btn-full { background: #e8e8ed; color: #1d1d1f; padding: 12px 20px; margin-left: 10px; border-radius: 12px; font-size: 0.9em; box-shadow: none; }
        .btn-full:hover { background: #d1d1d6; transform: scale(1.02); }
        .details-box { background: #fbfbfd; border: 1px solid rgba(0,0,0,0.04); padding: 25px; border-radius: 12px; margin-bottom: 30px; }
        .details-row { display: flex; justify-content: space-between; margin-bottom: 12px; font-size: 1.1em; color: #86868b; }
        .details-row span:last-child { color: #1d1d1f; font-weight: 600; }
        .balance-text { color: #34c759 !important; font-weight: 700 !important; font-size: 1.4em !important; }
        .alert { display: block; padding: 18px; border-radius: 12px; margin-bottom: 25px; font-weight: 600; font-size: 1em; }
        .alert-error { background: #fff0f0; color: #ff3b30; border: 1px solid #ffe5e5; }
        .alert-success { background: #f0fff4; color: #28cd41; border: 1px solid #e1f5e8; }
        .ledger-table { width: 100%; border-collapse: collapse; font-family: 'Outfit', sans-serif; border: 1px solid rgba(0,0,0,0.1); }
        .ledger-table th, .ledger-table td { border: 1px solid rgba(0,0,0,0.1); padding: 10px; text-align: left; font-size: 14px; color: #000; white-space: nowrap; }
        .ledger-table th { font-weight: 700; background: #fff; position: sticky; top: 0; z-index: 10; }
        .ledger-table-container { width: 100%; max-height: 400px; overflow-x: auto; overflow-y: auto; -webkit-overflow-scrolling: touch; border-radius: 8px; }
        .btn-whatsapp { background: #25D366; color: white; border: none; padding: 16px 30px; border-radius: 12px; cursor: pointer; font-size: 16px; font-weight: 700; width: 100%; margin-top: 15px; display: flex; align-items: center; justify-content: center; gap: 8px; transition: all 0.2s;}
        .btn-whatsapp:hover { background: #20BA56; transform: scale(1.02); }
        
        @media (max-width: 768px) {
            .refund-container { margin: 16px 12px; padding: 20px; border-radius: 16px; }
            h2 { font-size: 1.8em; }
            .form-group > div { flex-direction: column; }
            .btn-full { margin-left: 0; margin-top: 10px; width: 100%; }
            .ledger-table { display: block; overflow-x: auto; white-space: nowrap; width: 100%; }
        }
    </style>
    
    <script runat="server">
        private decimal GetDynamicBalance(string phone, string couponNo, decimal initialAmount, string mainConnStr)
        {
            decimal balance = initialAmount;
            using (SqlConnection conn = new SqlConnection(mainConnStr))
            {
                conn.Open();
                string txSql = "SELECT ISNULL(SUM(CASE WHEN TransactionType = 'Topup' THEN Amount WHEN TransactionType = 'Refund' THEN -Amount ELSE 0 END), 0) FROM WalletTransactions WHERE PhoneNumber = @phone";
                using (SqlCommand cmdTx = new SqlCommand(txSql, conn))
                {
                    cmdTx.Parameters.AddWithValue("@phone", phone);
                    balance += Convert.ToDecimal(cmdTx.ExecuteScalar());
                }
            }
            string syncConnStr = System.Configuration.ConfigurationManager.ConnectionStrings["syncConstr"].ConnectionString;
            using (SqlConnection syncConn = new SqlConnection(syncConnStr))
            {
                syncConn.Open();
                string spendSql = "SELECT ISNULL(SUM(SettlementAmount), 0) FROM [dbo].[VW_SETTEMENTDEATISN] WHERE FullCardNumber = @coupon";
                using (SqlCommand cmdSpend = new SqlCommand(spendSql, syncConn))
                {
                    cmdSpend.Parameters.AddWithValue("@coupon", couponNo);
                    balance -= Convert.ToDecimal(cmdSpend.ExecuteScalar());
                }
            }
            return balance;
        }
        private string GetConnectionString()
        {
            return System.Configuration.ConfigurationManager.ConnectionStrings["constr"].ConnectionString;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                pnlDetails.Visible = false;
                pnlSuccessBack.Visible = false;
                EnsureLedgerTableExists();
            }
        }

        private void EnsureLedgerTableExists()
        {
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                conn.Open();
                string sql = @"
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='History' and xtype='U')
BEGIN
    CREATE TABLE History (
        PhoneNumber VARCHAR(15) NOT NULL,
        OutletName NVARCHAR(100) NOT NULL,
        Amount DECIMAL(18,2) NOT NULL,
        TransactionDate DATETIME DEFAULT GETDATE()
    );
END";
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    cmd.ExecuteNonQuery();
                }
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string phone = txtPhone.Text.Trim();
            string cleanPhone = Regex.Replace(phone, "[^0-9]", "");

            if (cleanPhone.StartsWith("91") && cleanPhone.Length > 10)
            {
                cleanPhone = cleanPhone.Substring(2);
            }

            if (cleanPhone.Length != 10)
            {
                ShowMessage("Please enter a valid 10-digit phone number.", false);
                pnlDetails.Visible = false;
                return;
            }

            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = $"SELECT CouponNo, FullName, InitialAmount FROM WalletRegistrations WHERE PhoneNumber = @Phone OR PhoneNumber = CONCAT('91', @Phone)";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Phone", cleanPhone);
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            string regNo = reader["CouponNo"].ToString();
                            string name = reader["FullName"].ToString();
                            decimal amount = GetDynamicBalance(cleanPhone, reader["CouponNo"].ToString(), Convert.ToDecimal(reader["InitialAmount"]), GetConnectionString());

                            lblName.Text = name;
                            lblRegNo.Text = regNo;
                            lblBalance.Text = "Rs. " + amount.ToString("0.00");

                            hfCurrentBalance.Value = amount.ToString();
                            hfRegNo.Value = regNo;
                            hfPhone.Value = cleanPhone;
                            hfName.Value = name;

                            txtRefundAmount.Text = "";
                            pnlDetails.Visible = true;
                            lblMessage.Visible = false;

                            reader.Close();
                            LoadLedger(cleanPhone, conn);
                        }
                        else
                        {
                            ShowMessage("User not found in the system.", false);
                            pnlDetails.Visible = false;
                        }
                    }
                }
            }
        }

        private void LoadLedger(string phone, SqlConnection conn)
        {
            string sql = "SELECT CouponNo AS RegistrationNo, TransactionDate, TransactionType AS OutletName, Amount FROM WalletTransactions WHERE (PhoneNumber = @Phone OR PhoneNumber = CONCAT('91', @Phone)) AND TransactionType IN ('Topup', 'Refund') ORDER BY TransactionDate DESC";
            using (SqlCommand cmd = new SqlCommand(sql, conn))
            {
                cmd.Parameters.AddWithValue("@Phone", phone);
                using (SqlDataReader rdr = cmd.ExecuteReader())
                {
                    rptLedger.DataSource = rdr;
                    rptLedger.DataBind();
                }
            }
        }


        protected void btnProcessRefund_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtRefundAmount.Text) || !decimal.TryParse(txtRefundAmount.Text, out decimal refundAmount))
            {
                ShowMessage("Please enter a valid refund amount.", false);
                return;
            }

            decimal currentBalance = Convert.ToDecimal(hfCurrentBalance.Value);

            if (refundAmount <= 0)
            {
                ShowMessage("Refund amount must be greater than zero.", false);
                return;
            }

            if (refundAmount > currentBalance || (currentBalance - refundAmount) < 0)
            {
                ShowMessage("Invalid amount or not sufficient balance.", false);
                return;
            }

            string regNo = hfRegNo.Value;
            string phone = hfPhone.Value;
            string returnMode = ddlReturnMode.SelectedValue;

            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                conn.Open();

                // Insert into Ledger
                string insertLog = "INSERT INTO WalletTransactions (PhoneNumber, CouponNo, Amount, TransactionType, TransactionDate) VALUES (@phone, @coupon, @amt, 'Refund', GETDATE())";
                using (SqlCommand cmdLog = new SqlCommand(insertLog, conn))
                {
                    cmdLog.Parameters.AddWithValue("@phone", phone);
                    cmdLog.Parameters.AddWithValue("@coupon", regNo);
                    cmdLog.Parameters.AddWithValue("@amt", refundAmount);
                    cmdLog.ExecuteNonQuery();
                }
            }

            // Successfully refunded
            ShowMessage($"Successfully refunded Rs. {refundAmount:0.00} via {returnMode}. Sending WhatsApp receipt...", true);

            hfLastRefundAmount.Value = refundAmount.ToString("0.00");

            // Automatically send WhatsApp receipt
            SendWhatsAppReceiptAuto();

            // Redirect to Registration page to prevent resubmission on refresh
            Response.Redirect("Registration.aspx?phone=" + Server.UrlEncode(phone));
        }

        private void SendWhatsAppReceiptAuto()
        {
            string phone = hfPhone.Value;
            string name = hfName.Value;
            string refundAmountStr = hfLastRefundAmount.Value;
            decimal currentBalance = 0;
            string couponNo = hfRegNo.Value;

            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                conn.Open();
                string sqlGet = "SELECT InitialAmount FROM WalletRegistrations WHERE CouponNo = @CouponNo";
                using (SqlCommand cmdGet = new SqlCommand(sqlGet, conn))
                {
                    cmdGet.Parameters.AddWithValue("@CouponNo", couponNo);
                    var initBal = cmdGet.ExecuteScalar();
                    if (initBal != null && initBal != DBNull.Value)
                    {
                        currentBalance = GetDynamicBalance(phone, couponNo, Convert.ToDecimal(initBal), GetConnectionString());
                    }
                }

                string message = string.Format("{0}, Rs. {1} has been successfully refunded from your wallet refunded to you. Your current balance is Rs. {2}.", name, refundAmountStr, currentBalance.ToString("0.00"));

                bool isSuccess = false;
                string errorMsg = "";
                string responseText = "";

                try
                {
                    var request = (HttpWebRequest)WebRequest.Create("https://app.11za.in/apis/template/sendTemplate/");
                    request.Method = "POST";
                    string boundary = "----WebKitFormBoundary7MA4YWxkTrZu0gW";
                    request.ContentType = "multipart/form-data; boundary=" + boundary;

                    using (var stream = request.GetRequestStream())
                    using (var writer = new StreamWriter(stream))
                    {
                        Action<string, string> addField = (fieldName, fieldValue) => {
                            writer.Write("--" + boundary + "\r\n");
                            writer.Write("Content-Disposition: form-data; name=\"" + fieldName + "\"\r\n\r\n");
                            writer.Write(fieldValue + "\r\n");
                        };

                        string mobile = phone.StartsWith("91") ? phone : "91" + phone;

                        addField("authToken", "U2FsdGVkX1+VEZYKxvEPTx63yisXg8l8EamjbJWmgUQGrC36whtEcmuGlhIlsoWRgFNIa1f07Raj7TwF91LAOH9I+2uTV5Py2FV/oV4A6OpW4s3GWpt2TNAa3+0TYZ8tj5xlfpJ7kRoUTe0HsYt9PrPrBCZD9LFTl6eu51ItXBwXoFYmtwRb4DamTPM3LjTe");
                        addField("originWebsite", "https://www.aambyvalley.com/");
                        addField("sendto", mobile);
                        addField("templateName", "mobilepe_text_msg");
                        addField("language", "en");
                        //addField("data[0]", name);
                        addField("data[0]", message);
                        writer.Write("--" + boundary + "--\r\n");
                    }

                    using (var response = (HttpWebResponse)request.GetResponse())
                    using (var readerResponse = new StreamReader(response.GetResponseStream()))
                    {
                        responseText = readerResponse.ReadToEnd();
                        isSuccess = response.StatusCode == HttpStatusCode.OK;
                        if (!isSuccess) errorMsg = responseText;
                    }
                }
                catch (Exception ex)
                {
                    isSuccess = false;
                    errorMsg = ex.Message;
                }

                // Log to Database
                string logSql = "INSERT INTO WhatsAppMessageLogs (CouponNo, PhoneNumber, MessageText, SentStatus) VALUES (@c, @p, @m, @s)";
                using (SqlCommand cmdLog = new SqlCommand(logSql, conn))
                {
                    cmdLog.Parameters.AddWithValue("@c", couponNo);
                    cmdLog.Parameters.AddWithValue("@p", phone);
                    cmdLog.Parameters.AddWithValue("@m", message);
                    cmdLog.Parameters.AddWithValue("@s", isSuccess ? "Sent" : "Failed: " + errorMsg);
                    cmdLog.ExecuteNonQuery();
                }

                if (isSuccess && (responseText.Contains("\"IsSuccess\":true") || responseText.Contains("\"IsSuccess\": true") || responseText.Contains("\"Status\":200") || responseText.Contains("\"Status\": 200")))
                {
                    ShowMessage($"Successfully refunded Rs. {refundAmountStr} via {ddlReturnMode.SelectedValue}. WhatsApp Receipt Sent Successfully!", true);
                }
                else
                {
                    ShowMessage($"Successfully refunded Rs. {refundAmountStr} via {ddlReturnMode.SelectedValue}. (Failed to send WhatsApp receipt: {responseText})", true);
                }
            }
        }

        private void ShowMessage(string msg, bool isSuccess)
        {
            lblMessage.Text = msg;
            lblMessage.Visible = true;
            if (isSuccess)
            {
                lblMessage.CssClass = "alert alert-success";
            }
            else
            {
                lblMessage.CssClass = "alert alert-error";
            }
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="refund-container">
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px; gap: 20px;">
            <h2 style="margin: 0;">Process Refund</h2>
            <div style="flex: 1; max-width: 280px;">
                <div style="display: flex; gap: 10px;">
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Enter 10-digit phone number" style="pointer-events: none; background-color: #f5f5f7; border: none; font-weight: 700; color: #1d1d1f;"></asp:TextBox>
                    <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn" OnClick="btnSearch_Click" style="display: none;" />
                </div>
            </div>
        </div>
        
        <asp:Label ID="lblMessage" runat="server" Visible="false" CssClass="alert"></asp:Label>
        <asp:Panel ID="pnlSuccessBack" runat="server" Visible="false" style="margin-top: 15px; margin-bottom: 25px; text-align: left;">
            <a href="Registration.aspx?phone=<%= Request.QueryString["phone"] %>" class="btn" style="background: #e5e5ea; color: #1d1d1f; padding: 12px 30px; font-weight: 600; text-decoration: none; border-radius: 8px; display: inline-block;">&larr; Back</a>
        </asp:Panel>

        <!-- Details Section -->
        <asp:Panel ID="pnlDetails" runat="server" Visible="false">
            
            <div class="details-box">
                <div class="details-row">
                    <span>Name:</span>
                    <asp:Label ID="lblName" runat="server" Font-Bold="true"></asp:Label>
                </div>
                <div class="details-row">
                    <span>Coupon No:</span>
                    <asp:Label ID="lblRegNo" runat="server" Font-Bold="true"></asp:Label>
                </div>
                <div class="details-row">
                    <span>Current Balance:</span>
                    <asp:Label ID="lblBalance" runat="server" CssClass="balance-text"></asp:Label>
                </div>
            </div>

            <!-- Ledger Section -->
            <div class="form-group">
                <label>Recent Transactions</label>
                <div class="ledger-table-container">
                    <table class="ledger-table">
                        <thead>
                            <tr>
                                <th>Reg No</th>
                                <th>Date</th>
                                <th>Outlet / Action</th>
                                <th>Amount</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptLedger" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td><%# Eval("RegistrationNo") %></td>
                                        <td><%# Convert.ToDateTime(Eval("TransactionDate")).ToString("dd MMM, hh:mm tt") %></td>
                                        <td><%# Eval("OutletName") %></td>
                                        <td>Rs. <%# Convert.ToDecimal(Eval("Amount")).ToString("0.00") %></td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </div>
            </div>

            <div class="form-group" style="margin-top: 30px;">
                <label>Refund Amount (Rs.)</label>
                <div style="display: flex; align-items: center;">
                    <asp:TextBox ID="txtRefundAmount" runat="server" CssClass="form-control" type="number" step="0.01"></asp:TextBox>
                    <button type="button" class="btn btn-full" onclick="document.getElementById('<%= txtRefundAmount.ClientID %>').value = document.getElementById('<%= hfCurrentBalance.ClientID %>').value;">Full Amount</button>
                </div>
            </div>

            <div class="form-group">
                <label>Return Mode</label>
                <asp:DropDownList ID="ddlReturnMode" runat="server" CssClass="form-control">
                    <asp:ListItem Text="Cash" Value="CASH"></asp:ListItem>
                    <asp:ListItem Text="Online" Value="ONLINE"></asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="form-group" style="margin-top: 30px; display: flex; gap: 10px;">
                <a href="Registration.aspx?phone=<%= Request.QueryString["phone"] %>" class="btn" style="background: #e5e5ea; color: #1d1d1f; width: auto; padding-left: 20px; padding-right: 20px; text-decoration: none; display: flex; align-items: center; justify-content: center;">Back</a>
                <asp:Button ID="btnProcessRefund" runat="server" Text="Process Refund" CssClass="btn" style="flex: 1; background: #c62828;" OnClick="btnProcessRefund_Click" />
            </div>

            <!-- Hidden fields -->
            <asp:HiddenField ID="hfCurrentBalance" runat="server" />
            <asp:HiddenField ID="hfRegNo" runat="server" />
            <asp:HiddenField ID="hfPhone" runat="server" />
            <asp:HiddenField ID="hfName" runat="server" />
            <asp:HiddenField ID="hfLastRefundAmount" runat="server" />
        </asp:Panel>
    </div>
    <script>
        document.addEventListener('DOMContentLoaded', () => {
            const urlParams = new URLSearchParams(window.location.search);
            const phone = urlParams.get('phone');
            if (phone && phone.length === 10) {
                const phoneInput = document.querySelector('[id$=txtPhone]');
                const searchBtn = document.querySelector('[id$=btnSearch]');
                if (phoneInput && searchBtn && !phoneInput.value) {
                    phoneInput.value = phone;
                    searchBtn.click();
                }
            }
        });
    </script>
</asp:Content>



