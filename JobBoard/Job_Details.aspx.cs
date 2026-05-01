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
    public partial class Job_Details : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(Properties.Settings.Default.CON);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["user"] == null)
            {
                Response.Redirect("Home.aspx");
            }

            SqlDataAdapter da = new SqlDataAdapter("select * from jobs where jobid='"+Request.QueryString["pid"]+"'", con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            d1.DataSource = dt;
            d1.DataBind();

        }

        protected void b1_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32( Session["user"]);
            string s = "select username from signup where userid ='" + id+ "'";
            SqlCommand cmd = new SqlCommand(s, con);
            DataTable dt = new DataTable();
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(dt);
            string user = "select userid from jobs where jobid ='" + Request.QueryString["pid"] + "'";
            SqlCommand cmduser = new SqlCommand(user, con);
            con.Open();
            int userid = Convert.ToInt32(cmduser.ExecuteScalar());
            con.Close();
            string username = dt.Rows[0]["username"].ToString();
            string s1 = "insert into orders values ('" + Request.QueryString["pid"] + "', '" + userid + "' ,'" + username + "' ,'"+DateTime.Now.ToString()+"')";
            SqlCommand cmd1 = new SqlCommand(s1, con);
            con.Open();
            cmd1.ExecuteNonQuery();
            con.Close();
            string msg = string.Empty;
            msg = "done!";
            ClientScript.RegisterStartupScript(GetType(), "alert", "alert('" + msg + "');", true);

        }
        protected void l1_click(object sender, EventArgs e)
        {

            Session["user"] = null;
            Response.Redirect("Login.aspx");

        }

    }
}