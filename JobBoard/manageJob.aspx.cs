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
    public partial class manageJob : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(Properties.Settings.Default.CON);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["user"] == null)
            {
                Response.Redirect("Home.aspx");
            }
            string ss = "select signup.userid from displayorders,signup where displayorders.username=signup.username ";
            SqlCommand cmds = new SqlCommand(ss, con);
            con.Open();
            int useraprrov = Convert.ToInt32(cmds.ExecuteScalar());
            con.Close();

            string s1 = "select  count (orderid) as  countrow from orders where orders.userid='" + Convert.ToInt32( Session["user"])+"'";
            SqlCommand cmd1 = new SqlCommand(s1, con);
            DataTable dt1 = new DataTable();
            SqlDataAdapter da1 = new SqlDataAdapter(cmd1);
            da1.Fill(dt1);
            r1.DataSource = dt1;
            r1.DataBind();
            string s2 = "select * from jobs where userid='" + Convert.ToInt32(Session["user"]) + "' ";
            SqlCommand cmd = new SqlCommand(s2, con);
            DataTable dt = new DataTable();
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(dt);
            r2.DataSource = dt;
            r2.DataBind();


        }
        protected void l1_click(object sender, EventArgs e)
        {

            Session["user"] = null;
            Response.Redirect("Login.aspx");

        }

    }
}