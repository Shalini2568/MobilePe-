<%@ WebHandler Language="C#" Class="Mobilepe.ProcessIDSTransactions" %>

using System;
using System.Web;
using System.Data.SqlClient;
using System.Configuration;
using System.Net;
using System.IO;
using System.Collections.Generic;

namespace Mobilepe
{
    public class ProcessIDSTransactions : IHttpHandler
    {
        private string GetConnectionString()
        {
            return ConfigurationManager.ConnectionStrings["constr"].ConnectionString;
        }

        public void ProcessRequest(HttpContext context)
        {
            context.Response.ContentType = "application/json";

            try
            {
                int processedCount = 0;
                string connStr = GetConnectionString();

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    // 1. Fetch pending transactions where flag = 0
                    string sql = @"
                        SELECT 
                            t.id, 
                            t.CoupoNo, 
                            t.SettlementAmount, 
                            t.outletname as OutletCode,
                            o.OutletName as FullOutletName,
                            w.PhoneNumber,
                            w.FullName,
                            w.InitialAmount
                        FROM 
                            tblIDStransactions t
                        INNER JOIN 
                            WalletRegistrations w ON t.CoupoNo = w.CouponNo
                        LEFT JOIN 
                            OutletMaster o ON t.outletname = o.OutletCode
                        WHERE 
                            t.flag = 0";

                    List<Dictionary<string, object>> pendingTasks = new List<Dictionary<string, object>>();

                    using (SqlCommand cmd = new SqlCommand(sql, conn))
                    using (SqlDataReader rdr = cmd.ExecuteReader())
                    {
                        while (rdr.Read())
                        {
                            var row = new Dictionary<string, object>();
                            for (int i = 0; i < rdr.FieldCount; i++)
                            {
                                row[rdr.GetName(i)] = rdr.GetValue(i);
                            }
                            pendingTasks.Add(row);
                        }
                    }

                    // 2. Process each transaction
                    foreach (var task in pendingTasks)
                    {
                        int id = Convert.ToInt32(task["id"]);
                        string phone = task["PhoneNumber"].ToString();
                        string name = task["FullName"].ToString();
                        string couponNo = task["CoupoNo"].ToString();
                        decimal initialAmount = Convert.ToDecimal(task["InitialAmount"]);
                        decimal settlementAmount = Convert.ToDecimal(task["SettlementAmount"]);

                        // Use OutletMaster name if available, otherwise fallback to code
                        string outletName = task["FullOutletName"] != DBNull.Value ? task["FullOutletName"].ToString() : task["OutletCode"].ToString();

                        // 3. Calculate Dynamic Balance
                        decimal currentBalance = initialAmount;

                        using (SqlConnection balConn = new SqlConnection(connStr))
                        {
                            balConn.Open();
                            string txSql = "SELECT ISNULL(SUM(CASE WHEN TransactionType = 'Topup' THEN Amount WHEN TransactionType = 'Refund' THEN -Amount ELSE 0 END), 0) FROM WalletTransactions WHERE PhoneNumber = @phone";
                            using (SqlCommand balCmd = new SqlCommand(txSql, balConn))
                            {
                                balCmd.Parameters.AddWithValue("@phone", phone);
                                currentBalance += Convert.ToDecimal(balCmd.ExecuteScalar());
                            }
                        }

                        string syncConnStr = ConfigurationManager.ConnectionStrings["syncConstr"].ConnectionString;
                        using (SqlConnection syncConn = new SqlConnection(syncConnStr))
                        {
                            syncConn.Open();
                            string spendSql = "SELECT ISNULL(SUM(SettlementAmount), 0) FROM [dbo].[VW_SETTEMENTDEATISN] WHERE FullCardNumber = @coupon";
                            using (SqlCommand spendCmd = new SqlCommand(spendSql, syncConn))
                            {
                                spendCmd.Parameters.AddWithValue("@coupon", couponNo);
                                currentBalance -= Convert.ToDecimal(spendCmd.ExecuteScalar());
                            }
                        }

                        // 4. Send WhatsApp Message
                        string message = string.Format("" +
                            "" +
                            "" +
                            "" +
                            "{0}, Rs. {1} has been spent at {2}. Your available balance is Rs. {3}.",
                            name,
                            settlementAmount.ToString("0.00"),
                            outletName,
                            currentBalance.ToString("0.00"));

                        bool isSuccess = SendWhatsApp(phone, name, message);

                        // 5. Update flag to 1
                        if (isSuccess)
                        {
                            string updateSql = "UPDATE tblIDStransactions SET flag = 1 WHERE id = @id";
                            using (SqlCommand updateCmd = new SqlCommand(updateSql, conn))
                            {
                                updateCmd.Parameters.AddWithValue("@id", id);
                                updateCmd.ExecuteNonQuery();
                            }
                            processedCount++;
                        }
                    }
                }

                context.Response.Write("{\"status\":\"success\", \"processed\":" + processedCount + "}");
            }
            catch (Exception ex)
            {
                context.Response.Write("{\"status\":\"error\", \"message\":\"" + HttpUtility.JavaScriptStringEncode(ex.Message) + "\"}");
            }
        }

        private bool SendWhatsApp(string phone, string name, string message)
        {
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
                using (var reader = new StreamReader(response.GetResponseStream()))
                {
                    string responseText = reader.ReadToEnd();
                    return responseText.Contains("\"IsSuccess\":true") || responseText.Contains("\"IsSuccess\": true") || responseText.Contains("\"Status\":200") || responseText.Contains("\"Status\": 200");
                }
            }
            catch
            {
                return false;
            }
        }

        public bool IsReusable
        {
            get { return false; }
        }
    }
}
