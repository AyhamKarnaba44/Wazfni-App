using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using System.Net.Mail;
using System.Net;

namespace JobBoard
{
    public partial class SingUp : System.Web.UI.Page
    {
        int userId = 0;

        SqlConnection con = new SqlConnection(Properties.Settings.Default.CON);
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        private void SendActivationEmail(int userId)
        {
            try
            {
                string activationCode = Guid.NewGuid().ToString();
                SqlCommand cmd = new SqlCommand("INSERT INTO UserActivation VALUES(@UserId, @ActivationCode)");
                SqlDataAdapter sda = new SqlDataAdapter();
                cmd.CommandType = CommandType.Text;
                cmd.Parameters.AddWithValue("@UserId", userId);
                cmd.Parameters.AddWithValue("@ActivationCode", activationCode);
                cmd.Connection = con;
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
                MailMessage mm = new MailMessage("sender@gmail.com", t2.Text);
                mm.Subject = "Account Activation";
                string body = "Hello " + t1.Text.Trim() + ",";
                body += "<br /><br />Please click the following link to activate your account";
                body += "<br /><a href = '" + Request.Url.AbsoluteUri.Replace("SingUp.aspx", "CS_Activation.aspx?ActivationCode=" + activationCode +"&id="+ "&us=" + t1.Text + "&pa=" + t3.Text) + "'>Click here to activate your account.</a>";
                body += "<br /><br />Thanks";
                mm.Body = body;
                mm.IsBodyHtml = true;
                SmtpClient smtp = new SmtpClient();
                smtp.Host = "smtp.gmail.com";
                smtp.EnableSsl = true;
                NetworkCredential NetworkCred = new NetworkCredential("smmoammar5@gmail.com", "433964@@");
                smtp.UseDefaultCredentials = true;
                smtp.Credentials = NetworkCred;
                smtp.Port = 587;
                smtp.Send(mm);

            }
            catch (Exception)
            {
                string message = string.Empty;
                message = "Please Check your internet Connection.";
            }
            
        }
        protected void b1_click(object sender, EventArgs e)
        {
            
            if (t3.Text == t4.Text)
            {
                string s = "insert into signup values ('" + t1.Text + "' ,'" + t2.Text + "','" + t3.Text + "')";
                SqlCommand cmd1 = new SqlCommand(s, con);
                con.Open();
                userId = Convert.ToInt32(cmd1.ExecuteScalar());
                con.Close();
                string message = string.Empty;
                switch (userId)
                {
                    case -1:
                        message = "Username already exists.\\nPlease choose a different username.";
                        break;
                    case -2:
                        message = "Supplied email address has already been used.";
                        break;
                    default:
                        message = "Registration successful. Activation email has been sent.";
                        SendActivationEmail(userId);
                        break;
                }
                ClientScript.RegisterStartupScript(GetType(), "alert", "alert('" + message + "');", true);

            }
            else
            {
                l1.Text= "The password is not matched";
            }

        }
    }
}