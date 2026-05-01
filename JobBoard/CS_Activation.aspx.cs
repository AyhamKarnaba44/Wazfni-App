using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using System.Data.SqlClient;

namespace JobBoard
{
    public partial class CS_Activation : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(Properties.Settings.Default.CON);

        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            string User_Name = Request.QueryString["us"].ToString();
            string password = Request.QueryString["pa"].ToString();
            string s2 = "select userid from signup where username='" + User_Name + "' and password='" + password + "'";
            SqlCommand smd = new SqlCommand(s2, con);
            smd.ExecuteNonQuery();
            DataTable dt = new DataTable();
            SqlDataAdapter da = new SqlDataAdapter(smd);
            da.Fill(dt);
            int id = Convert.ToInt32(dt.Rows[0]["userid"]);
            string s = "insert into Login values ('"+id+"','" + User_Name + "' ,'" + password + "')";
            SqlCommand cmd1 = new SqlCommand(s, con);
            cmd1.ExecuteNonQuery();
            string activationCode = !string.IsNullOrEmpty(Request.QueryString["ActivationCode"]) ? Request.QueryString["ActivationCode"] : Guid.Empty.ToString();
                SqlCommand cmd = new SqlCommand("DELETE FROM UserActivation WHERE ActivationCode = @ActivationCode");
                SqlDataAdapter sda = new SqlDataAdapter();
                 cmd.CommandType = CommandType.Text;
                 cmd.Parameters.AddWithValue("@ActivationCode", activationCode);
                 cmd.Connection = con;
                 int rowsAffected = cmd.ExecuteNonQuery();
                 con.Close();
                 if (rowsAffected == 1)
                 {
                    l1.Text = "Activation successful.";
                    Response.Redirect("Login.aspx");
                 }
                 else
                 {
                    l1.Text = "Invalid Activation code.";
                 }
                } 
               }
              }
           
        
    
