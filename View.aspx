<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Mobilepe.Master" CodeBehind="View.aspx.cs" Inherits="Mobilepe.View" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .view-container {
            max-width: 900px;
            margin: 40px auto;
            background: #ffffff;
            padding: 40px;
            border-radius: 24px;
            box-shadow: 0 20px 50px rgba(0,0,0,0.05);
        }
        .view-title {
            font-size: 28px;
            font-weight: 800;
            color: #1d1d1f;
            margin-bottom: 30px;
            text-align: center;
        }
        .search-box {
            display: flex;
            gap: 16px;
            margin-bottom: 40px;
            justify-content: center;
        }
        .search-input {
            font-family: 'Outfit', sans-serif;
            width: 300px;
            padding: 16px;
            border-radius: 12px;
            border: 1px solid rgba(0,0,0,0.1);
            font-weight: 600;
            font-size: 16px;
            transition: all 0.2s;
        }
        .search-input:focus {
            border-color: #1d1d1f;
            outline: none;
            box-shadow: 0 0 0 1px #1d1d1f;
        }
        .btn-search {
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
        .btn-search:hover {
            background: #333336;
            transform: scale(1.02);
        }
        .grid-placeholder {
            margin-top: 20px;
        }
    <style>
        .action-bar {
            display: flex;
            justify-content: flex-end;
            gap: 12px;
            margin-bottom: 12px;
        }
        .icon-btn {
            background: #f5f5f7;
            border: 1px solid rgba(0,0,0,0.1);
            padding: 8px 12px;
            border-radius: 8px;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s;
            color: #1d1d1f;
            text-decoration: none;
        }
        .icon-btn:hover {
            background: #e8e8ed;
        }
        .icon-btn svg {
            width: 20px;
            height: 20px;
        }
        .styled-grid {
            width: 100%;
            border-collapse: collapse;
            font-family: 'Outfit', sans-serif;
            border: 1px solid rgba(0,0,0,0.1);
        }
        .styled-grid th, .styled-grid td {
            border: 1px solid rgba(0,0,0,0.1);
            padding: 10px;
            text-align: left;
            font-size: 14px;
            color: #000;
        }
        .styled-grid th {
            font-weight: 700;
            background: #fff;
            position: sticky;
            top: 0;
            z-index: 10;
        }
        .table-responsive {
            width: 100%;
            max-height: 400px;
            overflow-x: auto;
            overflow-y: auto;
            -webkit-overflow-scrolling: touch;
            border-radius: 8px;
        }
        .styled-grid th, .styled-grid td {
            white-space: nowrap;
        }
        @media (max-width: 768px) {
            .view-container {
                margin: 16px 12px;
                padding: 16px;
                border-radius: 16px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="view-container">
        <h2 class="view-title">Transaction History</h2>
        
        <div class="search-box">
            <asp:Label ID="lblGuestName" runat="server" style="font-family: 'Outfit', sans-serif; padding: 16px; border-radius: 12px; background-color: #f5f5f7; font-weight: 700; color: #1d1d1f; display: none;"></asp:Label>
            <asp:TextBox ID="txtPhone" runat="server" CssClass="search-input" placeholder="Enter Phone Number" style="pointer-events: none; background-color: #f5f5f7; border: none; font-weight: 700; color: #1d1d1f;"></asp:TextBox>
            <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn-search" OnClick="btnSearch_Click" style="display: none;" />
        </div>

        <asp:Label ID="lblMessage" runat="server" Font-Bold="true" ForeColor="Red" Visible="false" style="display:block; text-align:center; margin-bottom:16px;"></asp:Label>
        
        <asp:Panel ID="pnlReport" runat="server" Visible="false" CssClass="grid-placeholder">
            
            <div class="action-bar">
                <%--<asp:LinkButton ID="btnExportExcel" runat="server" CssClass="icon-btn" ToolTip="Download Excel" OnClick="btnExportExcel_Click">
                    <svg fill="currentColor" viewBox="0 0 24 24"><path d="M19 9h-4V3H9v6H5l7 7 7-7zM5 18v2h14v-2H5z"/></svg>
                </asp:LinkButton>--%>
                
                <a href="#" class="icon-btn" title="Download PDF" onclick="downloadPdf(); return false;" style="color: #d32f2f;">
                    <svg fill="currentColor" viewBox="0 0 24 24"><path d="M20 2H8c-1.1 0-2 .9-2 2v12c0 1.1.9 2 2 2h12c1.1 0 2-.9 2-2V4c0-1.1-.9-2-2-2zm-8.5 7.5c0 .83-.67 1.5-1.5 1.5H9v2H7.5V7H10c.83 0 1.5.67 1.5 1.5v1zm5 2c0 .83-.67 1.5-1.5 1.5h-2.5V7H15c.83 0 1.5.67 1.5 1.5v3zm4-3H19v1h1.5V11H19v2h-1.5V7h3v1.5zM9 9.5h1v-1H9v1zM4 6H2v14c0 1.1.9 2 2 2h14v-2H4V6zm10 5.5h1v-3h-1v3z"/></svg>
                </a>

                <a href="#" class="icon-btn" title="Send PDF via WhatsApp" onclick="sendPdfSilently(); return false;" style="color: #25D366;">
                    <svg fill="currentColor" viewBox="0 0 24 24"><path d="M12.031 0C5.385 0 0 5.385 0 12.031c0 2.12.551 4.183 1.599 6.002L.15 23.633l5.753-1.503A11.966 11.966 0 0012.031 24c6.646 0 12.031-5.385 12.031-12.031S18.677 0 12.031 0zm.004 22.003c-1.815 0-3.593-.487-5.15-1.408l-.37-.219-3.829 1.002 1.02-3.73-.241-.383c-1.011-1.611-1.545-3.48-1.545-5.398 0-5.545 4.512-10.057 10.057-10.057 5.546 0 10.058 4.512 10.058 10.057 0 5.545-4.512 10.057-10.058 10.057zm5.525-7.551c-.303-.152-1.794-.886-2.072-.988-.278-.101-.48-.152-.682.152-.202.303-.783.988-.959 1.19-.177.202-.354.227-.657.076-1.303-.647-2.336-1.258-3.232-2.316-.252-.298-.027-.291.274-.891.077-.152.176-.354.277-.506.101-.152.126-.253.202-.455.076-.202.025-.405-.05-.557-.076-.152-.682-1.645-.935-2.251-.247-.591-.498-.512-.682-.521-.176-.01-.38-.01-.582-.01-.202 0-.531.076-.809.38-.278.303-1.062 1.037-1.062 2.53 0 1.492 1.087 2.935 1.238 3.137.152.202 2.138 3.264 5.178 4.576.722.313 1.284.5 1.724.64.726.231 1.386.198 1.905.12.582-.088 1.794-.733 2.047-1.442.253-.708.253-1.315.177-1.442-.076-.127-.279-.203-.582-.354z"/></svg>
                </a>
            </div>
            
            <div id="pdfContentToPrint" style="background: white; padding: 10px;">
                <h3 id="pdfGuestName" style="text-align: center; font-family: 'Outfit', sans-serif; display: none; margin-bottom: 20px;"></h3>
                <div class="table-responsive">
                    <asp:GridView ID="gvReport" runat="server" AutoGenerateColumns="True" CssClass="styled-grid" GridLines="Both">
                    </asp:GridView>
                </div>
            </div>

            <div style="margin-top: 30px; display: flex; justify-content: center;">
                <a href="Registration.aspx?phone=<%= Request.QueryString["phone"] %>" class="btn" style="background: #e5e5ea; color: #1d1d1f; padding: 12px 30px; font-weight: 600; text-decoration: none; border-radius: 8px; display: inline-block;">Back</a>
            </div>
        </asp:Panel>
    </div>
    
    <!-- Include html2pdf library -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>

    <script>
        async function sendPdfSilently() {
            const content = document.getElementById('pdfContentToPrint');
            const lbl = document.getElementById('<%= lblGuestName.ClientID %>');
            const pdfGuestName = document.getElementById('pdfGuestName');
            const tableResp = content.querySelector('.table-responsive');
            
            if (lbl && lbl.style.display !== 'none' && lbl.innerText.trim() !== '') {
                pdfGuestName.innerText = 'Guest Name: ' + lbl.innerText;
                pdfGuestName.style.display = 'block';
            } else {
                pdfGuestName.style.display = 'none';
            }

            if (!content) {
                alert("No report found to send.");
                return;
            }

            try {
                alert("Generating PDF and sending via WhatsApp... Please wait.");
                
                if (tableResp) {
                    tableResp.style.maxHeight = 'none';
                    tableResp.style.overflow = 'visible';
                }

                const opt = {
                    margin:       0.5,
                    filename:     'Transaction_Report.pdf',
                    image:        { type: 'jpeg', quality: 0.98 },
                    html2canvas:  { scale: 2 },
                    jsPDF:        { unit: 'in', format: 'a4', orientation: 'landscape' }
                };

                const pdfBlob = await html2pdf().set(opt).from(content).output('blob');
                pdfGuestName.style.display = 'none';
                
                if (tableResp) {
                    tableResp.style.maxHeight = '';
                    tableResp.style.overflow = '';
                }

                const formData = new FormData();
                formData.append('pdfFile', pdfBlob, 'Report.pdf');
                formData.append('phone', document.getElementById('<%= txtPhone.ClientID %>').value);
                formData.append('guestName', lbl ? lbl.innerText : 'Guest');

                const fetchUrl = window.location.pathname + '?action=sendpdf';
                const response = await fetch(fetchUrl, {
                    method: 'POST',
                    body: formData
                });

                const resultText = await response.text();
                
                try {
                    // Try to parse the JSON response
                    const resultJson = JSON.parse(resultText.replace('Error: Thread was being aborted.', ''));
                    if (resultJson.IsSuccess === true || resultJson.Status === 200) {
                        alert('Success! The PDF report has been sent to the WhatsApp number.');
                    } else {
                        alert('API Error: ' + (resultJson.Message || resultText));
                    }
                } catch(e) {
                    // Fallback if not JSON
                    if (resultText.includes('IsSuccess":true') || resultText.includes('SUCCESS')) {
                         alert('Success! The PDF report has been sent to the WhatsApp number.');
                    } else {
                         alert('API Response: ' + resultText);
                    }
                }
            } catch (err) {
                alert('Error: ' + err.message);
                if (tableResp) {
                    tableResp.style.maxHeight = '';
                    tableResp.style.overflow = '';
                }
            }
        }

        function downloadPdf() {
            const content = document.getElementById('pdfContentToPrint');
            const lbl = document.getElementById('<%= lblGuestName.ClientID %>');
            const pdfGuestName = document.getElementById('pdfGuestName');
            const tableResp = content.querySelector('.table-responsive');
            
            if (lbl && lbl.style.display !== 'none' && lbl.innerText.trim() !== '') {
                pdfGuestName.innerText = 'Guest Name: ' + lbl.innerText;
                pdfGuestName.style.display = 'block';
            } else {
                pdfGuestName.style.display = 'none';
            }

            if (!content) {
                alert("No report found to download.");
                return;
            }
            
            if (tableResp) {
                tableResp.style.maxHeight = 'none';
                tableResp.style.overflow = 'visible';
            }

            const opt = {
                margin:       0.5,
                filename:     'Transaction_Report.pdf',
                image:        { type: 'jpeg', quality: 0.98 },
                html2canvas:  { scale: 2 },
                jsPDF:        { unit: 'in', format: 'a4', orientation: 'landscape' }
            };

            // Generate and save the PDF instantly
            html2pdf().set(opt).from(content).save().then(() => {
                // hide it again after generation
                pdfGuestName.style.display = 'none';
                if (tableResp) {
                    tableResp.style.maxHeight = '';
                    tableResp.style.overflow = '';
                }
            });
        }
    </script>

    <script runat="server">
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["action"] == "sendpdf" && Request.HttpMethod == "POST")
            {
                try
                {
                    var file = Request.Files["pdfFile"];
                    string phoneParam = Request.Form["phone"];
                    string guestNameParam = Request.Form["guestName"] ?? "Guest";
                    
                    if (file == null || string.IsNullOrEmpty(phoneParam))
                    {
                        Response.Write("ERROR: Missing file or phone");
                        Response.End();
                        return;
                    }

                    string cleanPhoneParam = System.Text.RegularExpressions.Regex.Replace(phoneParam, "[^0-9]", "");
                    if (cleanPhoneParam.StartsWith("91") && cleanPhoneParam.Length > 10) cleanPhoneParam = cleanPhoneParam.Substring(2);
                    string mobileParam = cleanPhoneParam.StartsWith("91") ? cleanPhoneParam : "91" + cleanPhoneParam;

                    var req = (System.Net.HttpWebRequest)System.Net.WebRequest.Create("https://app.11za.in/apis/template/sendTemplate/");
                    req.Method = "POST";
                    string bnd = "----WebKitFormBoundary7MA4YWxkTrZu0gW";
                    req.ContentType = "multipart/form-data; boundary=" + bnd;

                    using (var strm = req.GetRequestStream())
                    using (var wrtr = new System.IO.StreamWriter(strm))
                    {
                        Action<string, string> addFld = (fn, fv) => {
                            wrtr.Write("--" + bnd + "\r\n");
                            wrtr.Write("Content-Disposition: form-data; name=\"" + fn + "\"\r\n\r\n");
                            wrtr.Write(fv + "\r\n");
                        };

                        addFld("authToken", "U2FsdGVkX1+VEZYKxvEPTx63yisXg8l8EamjbJWmgUQGrC36whtEcmuGlhIlsoWRgFNIa1f07Raj7TwF91LAOH9I+2uTV5Py2FV/oV4A6OpW4s3GWpt2TNAa3+0TYZ8tj5xlfpJ7kRoUTe0HsYt9PrPrBCZD9LFTl6eu51ItXBwXoFYmtwRb4DamTPM3LjTe");
                        addFld("originWebsite", "https://www.aambyvalley.com/");
                        addFld("sendto", mobileParam);
                        addFld("templateName", "pdfwithname"); 
                        addFld("language", "en");
                        addFld("data[0]", guestNameParam);
                        addFld("myfilename", "Transaction_Report.pdf");

                        wrtr.Write("--" + bnd + "\r\n");
                        wrtr.Write("Content-Disposition: form-data; name=\"myfile\"; filename=\"Transaction_Report.pdf\"\r\n");
                        wrtr.Write("Content-Type: application/pdf\r\n\r\n");
                        wrtr.Flush();
                        
                        file.InputStream.CopyTo(strm);
                        strm.Flush();

                        wrtr.Write("\r\n--" + bnd + "--\r\n");
                    }

                    using (var rsp = (System.Net.HttpWebResponse)req.GetResponse())
                    {
                        using (var reader = new System.IO.StreamReader(rsp.GetResponseStream()))
                        {
                            string responseText = reader.ReadToEnd();
                            Response.Write(responseText);
                            Response.End();
                        }
                    }
                }
                catch (System.Threading.ThreadAbortException)
                {
                    // Ignore ThreadAbortException caused by Response.End()
                }
                catch (Exception ex)
                {
                    Response.Write("{\"status\":\"error\",\"message\":\"" + ex.Message.Replace("\"", "'") + "\"}");
                    try { Response.End(); } catch {}
                }
            }

            if (!IsPostBack)
            {
                pnlReport.Visible = false;
            }
        }

        protected new void btnSearch_Click(object sender, EventArgs e)
        {
            LoadData();
        }

        class UnifiedTransaction
        {
            public DateTime Date;
            public string DateString;
            public string Outlet;
            public string GuestName;
            public decimal Guests;
            public decimal TotalAmt;
            public decimal SpendAmt;
            public decimal RegAmt;
            public decimal TopupAmt;
            public decimal RefundAmt;
        }

        private void LoadData()
        {
            string phone = txtPhone.Text.Trim();
            
            if (string.IsNullOrEmpty(phone))
            {
                lblMessage.Text = "Please enter a phone number.";
                lblMessage.Visible = true;
                pnlReport.Visible = false;
                return;
            }

            string cleanPhone = System.Text.RegularExpressions.Regex.Replace(phone, "[^0-9]", "");
            if (cleanPhone.StartsWith("91") && cleanPhone.Length > 10)
            {
                cleanPhone = cleanPhone.Substring(2);
            }

            lblMessage.Visible = false;

            try
            {
                string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["constr"].ConnectionString;
                using (System.Data.SqlClient.SqlConnection conn = new System.Data.SqlClient.SqlConnection(connStr))
                {
                    string regNo = "";
                    string guestFullName = "";
                    decimal balance = 0;
                    decimal totReg = 0, totTopup = 0, totSpend = 0;
                    DateTime? createdAt = null;

                    string wrSql = "SELECT CouponNo, FullName, CreatedAt, InitialAmount FROM WalletRegistrations WHERE PhoneNumber = @Phone OR PhoneNumber = CONCAT('91', @Phone)";
                    using (System.Data.SqlClient.SqlCommand cmdWr = new System.Data.SqlClient.SqlCommand(wrSql, conn))
                    {
                        if (conn.State == System.Data.ConnectionState.Closed) conn.Open();
                        cmdWr.Parameters.AddWithValue("@Phone", cleanPhone);
                        using (System.Data.SqlClient.SqlDataReader rdrWr = cmdWr.ExecuteReader())
                        {
                            if (rdrWr.Read())
                            {
                                regNo = rdrWr["CouponNo"].ToString();
                                guestFullName = rdrWr["FullName"].ToString();
                                createdAt = Convert.ToDateTime(rdrWr["CreatedAt"]);
                                totReg = Convert.ToDecimal(rdrWr["InitialAmount"]);
                                
                                lblGuestName.Text = guestFullName;
                                lblGuestName.Style["display"] = "block";
                            }
                            else
                            {
                                lblMessage.Text = "No wallet found for this number.";
                                lblMessage.Visible = true;
                                pnlReport.Visible = false;
                                return;
                            }
                        }
                    }

                    List<UnifiedTransaction> txs = new List<UnifiedTransaction>();

                    // 1. Fetch Topups and Refunds from WalletTransactions
                    string txSql = "SELECT Amount, TransactionType, TransactionDate FROM WalletTransactions WHERE PhoneNumber = @Phone OR PhoneNumber = CONCAT('91', @Phone)";
                    using (System.Data.SqlClient.SqlCommand cmdTx = new System.Data.SqlClient.SqlCommand(txSql, conn))
                    {
                        cmdTx.Parameters.AddWithValue("@Phone", cleanPhone);
                        using (System.Data.SqlClient.SqlDataReader rdrTx = cmdTx.ExecuteReader())
                        {
                            while (rdrTx.Read())
                            {
                                DateTime txDate = Convert.ToDateTime(rdrTx["TransactionDate"]);
                                decimal amt = Convert.ToDecimal(rdrTx["Amount"]);
                                string type = rdrTx["TransactionType"].ToString();
                                
                                if (type.Equals("Topup", StringComparison.OrdinalIgnoreCase))
                                {
                                    txs.Add(new UnifiedTransaction { Date = txDate, DateString = txDate.ToString("dd MMM yyyy, hh:mm tt"), Outlet = "TOPUP", TopupAmt = amt });
                                }
                                else if (type.Equals("Refund", StringComparison.OrdinalIgnoreCase))
                                {
                                    txs.Add(new UnifiedTransaction { Date = txDate, DateString = txDate.ToString("dd MMM yyyy, hh:mm tt"), Outlet = "REFUND", RefundAmt = amt });
                                }
                            }
                        }
                    }

                    // Fetch spend transactions from tblIDStransactions
                    string sql = @"
                        SELECT t.BillDate, ISNULL(o.OutletName, t.outletname) AS OutletName, t.GuestName, 0 AS GuestCount, t.SettlementAmount AS TotalAmount, t.SettlementAmount 
                        FROM tblIDStransactions t
                        LEFT JOIN OutletMaster o ON t.outletname = o.OutletCode
                        WHERE t.CoupoNo = @CouponNo
                        ORDER BY t.BillDate ASC";

                    using (System.Data.SqlClient.SqlDataAdapter sda = new System.Data.SqlClient.SqlDataAdapter(sql, conn))
                    {
                        sda.SelectCommand.Parameters.AddWithValue("@CouponNo", regNo);
                        System.Data.DataTable dt = new System.Data.DataTable();
                        sda.Fill(dt);

                        foreach (System.Data.DataRow row in dt.Rows)
                        {
                            string bdStr = row["BillDate"].ToString();
                            DateTime dtDate = DateTime.MinValue;
                            if (row["BillDate"] != DBNull.Value)
                            {
                                dtDate = Convert.ToDateTime(row["BillDate"]);
                            }
                            else if (!string.IsNullOrEmpty(bdStr))
                            {
                                DateTime.TryParse(bdStr, out dtDate);
                            }
                            
                            string outlet = row["OutletName"].ToString();
                            string guestName = row["GuestName"].ToString();
                            decimal guests = row["GuestCount"] == DBNull.Value ? 0 : Convert.ToDecimal(row["GuestCount"]);
                            decimal totAmt = row["TotalAmount"] == DBNull.Value ? 0 : Convert.ToDecimal(row["TotalAmount"]);
                            decimal spendAmt = row["SettlementAmount"] == DBNull.Value ? 0 : Convert.ToDecimal(row["SettlementAmount"]);

                            txs.Add(new UnifiedTransaction { 
                                Date = dtDate, 
                                DateString = dtDate != DateTime.MinValue ? dtDate.ToString("dd MMM yyyy, hh:mm tt") : bdStr,
                                Outlet = outlet,
                                GuestName = guestName,
                                Guests = guests,
                                TotalAmt = totAmt,
                                SpendAmt = spendAmt
                            });
                        }
                    }

                    // Sort chronologically
                    txs.Sort((x, y) => x.Date.CompareTo(y.Date));

                    System.Data.DataTable reportDt = new System.Data.DataTable();
                    reportDt.Columns.Add("Reg No");
                    reportDt.Columns.Add("Date");
                    reportDt.Columns.Add("Outlet");
                    reportDt.Columns.Add("Guests");
                    reportDt.Columns.Add("Reg", typeof(decimal));
                    reportDt.Columns.Add("Topup", typeof(decimal));
                    reportDt.Columns.Add("Refund", typeof(decimal));
                    reportDt.Columns.Add("Spend", typeof(decimal));
                    reportDt.Columns.Add("Balance", typeof(decimal));

                    bool isFirstRow = true;
                    
                    // Insert Registration explicitly at the top
                    if (totReg > 0 && createdAt.HasValue)
                    {
                        balance += totReg;
                        System.Data.DataRow regRow = reportDt.NewRow();
                        regRow["Reg No"] = regNo;
                        regRow["Date"] = createdAt.Value.ToString("dd MMM yyyy, hh:mm tt");
                        regRow["Outlet"] = "REGISTRATION";
                        regRow["Reg"] = totReg;
                        regRow["Balance"] = balance;
                        reportDt.Rows.Add(regRow);
                        isFirstRow = false;
                    }

                    decimal sumGuests = 0;
                    decimal sumTotalAmt = 0;
                    decimal sumRefund = 0;

                    foreach (var tx in txs)
                    {
                        balance += tx.TopupAmt;
                        balance -= tx.RefundAmt;
                        balance -= tx.SpendAmt;

                        totTopup += tx.TopupAmt;
                        totSpend += tx.SpendAmt;
                        sumRefund += tx.RefundAmt;
                        sumGuests += tx.Guests;
                        sumTotalAmt += tx.TotalAmt;

                        System.Data.DataRow dr = reportDt.NewRow();
                        dr["Reg No"] = isFirstRow ? regNo : "";
                        dr["Date"] = tx.DateString;
                        dr["Outlet"] = tx.Outlet;
                        if (tx.Guests > 0) dr["Guests"] = tx.Guests.ToString("0");
                        if (tx.TopupAmt > 0) dr["Topup"] = tx.TopupAmt;
                        if (tx.RefundAmt > 0) dr["Refund"] = tx.RefundAmt;
                        if (tx.SpendAmt > 0) dr["Spend"] = tx.SpendAmt;
                        dr["Balance"] = balance;
                        
                        reportDt.Rows.Add(dr);
                        isFirstRow = false;
                    }

                    // Add Total Row
                    System.Data.DataRow totalRow = reportDt.NewRow();
                    totalRow["Reg No"] = "TOTAL";
                    totalRow["Date"] = "";
                    totalRow["Outlet"] = "";
                    if (sumGuests > 0) totalRow["Guests"] = sumGuests.ToString("0");
                    if (totReg > 0) totalRow["Reg"] = totReg;
                    if (totTopup > 0) totalRow["Topup"] = totTopup;
                    if (sumRefund > 0) totalRow["Refund"] = sumRefund;
                    if (totSpend > 0) totalRow["Spend"] = totSpend;
                    totalRow["Balance"] = balance;
                    reportDt.Rows.Add(totalRow);

                    gvReport.DataSource = reportDt;
                    gvReport.DataBind();

                        if (gvReport.Rows.Count > 0)
                        {
                            gvReport.Rows[gvReport.Rows.Count - 1].Font.Bold = true;
                            gvReport.Rows[gvReport.Rows.Count - 1].BackColor = System.Drawing.Color.FromName("#f5f5f7");
                        }

                        pnlReport.Visible = true;
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.Visible = true;
                pnlReport.Visible = false;
            }
        }

        protected void btnExportExcel_Click(object sender, EventArgs e)
        {
            Response.Clear();
            Response.Buffer = true;
            Response.AddHeader("content-disposition", "attachment;filename=TransactionReport_" + txtPhone.Text.Trim() + ".xls");
            Response.Charset = "";
            Response.ContentType = "application/vnd.ms-excel";
            using (System.IO.StringWriter sw = new System.IO.StringWriter())
            {
                System.Web.UI.HtmlTextWriter hw = new System.Web.UI.HtmlTextWriter(sw);
                
                if (gvReport.Rows.Count == 0) LoadData();

                gvReport.RenderControl(hw);
                
                string style = @"<style> .textmode { mso-number-format:\@; } </style>";
                Response.Write(style);
                Response.Output.Write(sw.ToString());
                Response.Flush();
                Response.End();
            }
        }
        
        public override void VerifyRenderingInServerForm(Control control)
        {
        }
    </script>
    
    <script>
        document.addEventListener('DOMContentLoaded', () => {
            const urlParams = new URLSearchParams(window.location.search);
            const phone = urlParams.get('phone');
            if (phone && phone.length >= 10) {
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
