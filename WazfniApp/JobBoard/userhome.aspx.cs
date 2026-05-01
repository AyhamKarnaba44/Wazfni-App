using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
namespace JobBoard
{
    public partial class userhome : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(Properties.Settings.Default.CON);
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["user"] == null)
            {
                Response.Redirect("Home.aspx");
            }
            filldrop();
            string s = "select * from jobs";
            SqlCommand cmd = new SqlCommand(s, con);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            Repeater1.DataSource = dt;
            Repeater1.DataBind();
        }
        public void filldrop()
        {
            string s = "select * from category";
            SqlCommand cmd = new SqlCommand(s, con);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            drop1.DataSource = dt;
            drop1.DataTextField = "catname";
            drop1.DataValueField = "catid";
            drop1.DataBind();

        }
        protected void l1_click(object sender, EventArgs e)
        {

            Session["user"] = null;
            Response.Redirect("Login.aspx");

        }

        protected void l1_Click1(object sender, EventArgs e)
        {
            string s = "select jobid,imagepath,jobtitle,description from jobs where jobtitle  like '%" + t1.Text + "%' or location like '%" + t2.Text +"%' or catid like '%" + drop1.SelectedValue + "%' ";
            SqlCommand cmd = new SqlCommand(s, con);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            d1.DataSource = dt;
            d1.DataBind();
        }

        protected void link1_Click(object sender, EventArgs e)
        {
            string s = "select jobid,imagepath,jobtitle,description from jobs where jobtag like '%Web Design%' ";
            SqlCommand cmd = new SqlCommand(s, con);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            d1.DataSource = dt;
            d1.DataBind();

        }

        protected void link2_Click(object sender, EventArgs e)
        {
            string s = "select jobid,imagepath,jobtitle,description from jobs where jobtag='%Manager%' ";
            SqlCommand cmd = new SqlCommand(s, con);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            d1.DataSource = dt;
            d1.DataBind();

        }

        protected void link3_Click(object sender, EventArgs e)
        {
            string s = "select jobid,imagepath,jobtitle,description from jobs where jobtag='%Programming%' ";
            SqlCommand cmd = new SqlCommand(s, con);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            d1.DataSource = dt;
            d1.DataBind();

        }
    }
}