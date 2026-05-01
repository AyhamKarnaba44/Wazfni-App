using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
namespace JobBoard
{
    public partial class ChangePassword : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(Properties.Settings.Default.CON);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["user"] == null)
            {
                Response.Redirect("Home.aspx");
            }
            string s1 = "select  count (orderid) as  countrow from orders where orders.userid='" + Convert.ToInt32(Session["user"]) + "'";
            SqlCommand cmd1 = new SqlCommand(s1, con);
            DataTable dt1 = new DataTable();
            SqlDataAdapter da1 = new SqlDataAdapter(cmd1);
            da1.Fill(dt1);
            r1.DataSource = dt1;
            r1.DataBind();


        }
        protected void l1_click(object sender, EventArgs e)
        {

            Session["user"] = null;
            Response.Redirect("Login.aspx");

        }

        protected void b1_Click(object sender, EventArgs e)
        {
            con.Open();
            string s1 = "select password from signup where userid='" + Session["user"] + "'";
            SqlCommand cmd1 = new SqlCommand(s1, con);
            DataTable dt1 = new DataTable();
            SqlDataAdapter da = new SqlDataAdapter(cmd1);
            da.Fill(dt1);
            if( dt1.Rows[0]["password"].ToString()== t1.Text)
            {
                String s = "update signup set password='"+ t2.Text + "' where userid='" + Session["user"] + "'";
                SqlCommand cmd = new SqlCommand(s, con);
                cmd.ExecuteNonQuery();
                con.Close();
                String login = "update Login set password='" + t2.Text + "' where userid='" + Session["user"] + "'";
                SqlCommand sn = new SqlCommand(login, con);
                con.Open();
                sn.ExecuteNonQuery();
                con.Close();
                l1.Text = "Password changed successfully";
                t2.Text = "";
                t1.Text = "";

            }
            else
            {
                l1.Text = "Please confirm your old password";
            }

        }
    }
}