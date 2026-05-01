using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.IO;
namespace JobBoard
{
    public partial class Post_Job : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(Properties.Settings.Default.CON);
        int id;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["user"] == null)
                {
                    Response.Redirect("Home.aspx");
                }
                else
                {
                    id = Convert.ToInt32(Session["user"]);
                    filldrop();
                }

            }
        }
        public void filldrop()
        {
            string s = "select * from category";
            SqlCommand cmd = new SqlCommand(s, con);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            d1.DataSource = dt;
            d1.DataTextField = "catname";
            d1.DataValueField = "catid";
            d1.DataBind();

        }
        protected void b_Click(object sender, EventArgs e)
        {

        }

        protected void d1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void b2_Click(object sender, EventArgs e)
        {
            
            string des = Request.Form["txt"] ;
            if (f2.HasFiles)
            {
                string ext = System.IO.Path.GetExtension(f2.FileName);
                if ( ext != ".jpg" && ext != ".jpeg" && ext != ".bmp" && ext != ".gif" && ext != ".tif" && ext != ".png")
                {
                    l1.Visible = true;
                    l1.Text = "please select the image only";
                    return;

                }
                string file_name = f2.FileName;
                f2.SaveAs(Server.MapPath("~\\image") + "\\" + file_name);
                string path = file_name;

                con.Open();
                string s = "insert into jobs values (" + Convert.ToInt32( Session["user"]) + ",'" + t1.Text + "','" + t2.Text + "','" + t4.Text + "'," +Convert.ToInt32(d1.SelectedValue) + ",'" + t5.Text + "','" + des + "','" + t6.Text + "','" + t7.Text + "','" + t8.Text + "','" + t9.Text + "','" + t10.Text + "','"+path+"')";
                SqlCommand cmd = new SqlCommand(s, con);
                cmd.ExecuteNonQuery();
                Response.Redirect("Post_Job.aspx");
                l1.Text = "The job added successfully";

            }
            else
            {
                l1.Visible = true;
                l1.Text = "Please select image for your job";
            }

        }
        protected void l1_click(object sender, EventArgs e)
        {

            Session["user"] = null;
            Response.Redirect("Login.aspx");

        }

    }
}

