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
    public partial class MyResume : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(Properties.Settings.Default.CON);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["user"] == null)
            {
                Response.Redirect("Home.aspx");
            }
            else
            {
                DataTable dt = new DataTable();
                SqlDataAdapter da = new SqlDataAdapter("select * from resumes where userid='"+Session["user"]+"'", con);
                da.Fill(dt);
                d1.DataSource = dt;
                d1.DataBind();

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
            string s = "delete from resumes where resumes.userid='" + Convert.ToInt32(Session["user"]) + "' ";
            SqlCommand cmd = new SqlCommand(s, con);
            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();
            Response.Redirect("MyResume.aspx");
        }
    }
}