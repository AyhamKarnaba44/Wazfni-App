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
    public partial class UpdateJob : System.Web.UI.Page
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
                    string s = "select * from jobs";
                    SqlCommand cmd = new SqlCommand(s, con);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    t1.Text = dt.Rows[0]["Email"].ToString();
                    t2.Text = dt.Rows[0]["jobtitle"].ToString();
                    t4.Text = dt.Rows[0]["location"].ToString();
                    string cat = "select catname from category where catid='" + Convert.ToInt32(dt.Rows[0]["catid"]) + "'";
                    SqlCommand cmdcat = new SqlCommand(cat, con);
                    con.Open();
                    t3.Text = cmdcat.ExecuteScalar().ToString();
                    con.Close();
                    t5.Text= dt.Rows[0]["jobtag"].ToString();
                    txt.InnerText = dt.Rows[0]["description"].ToString();
                    t6.Text= dt.Rows[0]["url"].ToString();
                    t7.Text = dt.Rows[0]["closingdate"].ToString();
                    t8.Text= dt.Rows[0]["companyname"].ToString();
                    t9.Text = dt.Rows[0]["website"].ToString();
                    t10.Text= dt.Rows[0]["tagline"].ToString();
                    Image1.ImageUrl= "~/image/"+ dt.Rows[0]["imagepath"].ToString();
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
        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            Session["user"] = null;
            Response.Redirect("Login.aspx");

        }

        protected void lb1_Click(object sender, EventArgs e)
        {
            Session["user"] = null;
            Response.Redirect("Login.aspx");

        }

        protected void b2_Click(object sender, EventArgs e)
        {
                string cat = "select catid from category where catname='" + t3.Text + "'";
                SqlCommand cmd = new SqlCommand(cat, con);
                con.Open();
                int catid = Convert.ToInt32(cmd.ExecuteScalar());
                con.Close();
                string des = Request.Form["txt"];
                if (f2.HasFiles)
                {
                    string ext = System.IO.Path.GetExtension(f2.FileName);
                    if (ext != ".jpg" && ext != ".jpeg" && ext != ".bmp" && ext != ".gif" && ext != ".tif" && ext != ".png")
                    {
                        l1.Visible = true;
                        l1.Text = "please select the image only";
                        return;

                    }
                    string file_name = f2.FileName;
                    f2.SaveAs(Server.MapPath("~\\image") + "\\" + file_name);
                    string path = file_name;

                    con.Open();
                    string s = " update jobs set [userid]= " + Convert.ToInt32(Session["user"]) + ",[Email]='" + t1.Text + "',[jobtitle]='" + t2.Text + "',[location]='" + t4.Text + "',[catid]=" + catid + ",[jobtag]='" + t5.Text + "',[description]='" + des + "',[url]='" + t6.Text + "',[closingdate]='" + t7.Text + "',[companyname]='" + t8.Text + "',[website]='" + t9.Text + "',[tagline]='" + t10.Text + "' ,[imagepath]='" + path + "' where jobid='" + Convert.ToInt32(Request.QueryString["pid"]) + "' ";
                    SqlCommand cmd1 = new SqlCommand(s, con);
                    cmd1.ExecuteNonQuery();
                    con.Close();
                    l1.Text = "The job Updated successfully";

                }
                else
                {
                    con.Open();
                    string s = " update jobs set [userid]= " + Convert.ToInt32(Session["user"]) + ",[Email]='" + t1.Text + "',[jobtitle]='" + t2.Text + "',[location]='" + t4.Text + "',[catid]=" + catid + ",[jobtag]='" + t5.Text + "',[description]='" + des + "',[url]='" + t6.Text + "',[closingdate]='" + t7.Text + "',[companyname]='" + t8.Text + "',[website]='" + t9.Text + "',[tagline]='" + t10.Text + "' where jobid='" + Convert.ToInt32(Request.QueryString["pid"]) + "' ";
                    SqlCommand cmd1 = new SqlCommand(s, con);
                    cmd1.ExecuteNonQuery();
                    con.Close();
                    l1.Text = "The job Updated successfully";

                }

            }

        protected void d1_SelectedIndexChanged(object sender, EventArgs e)
        {
                t3.Text = d1.SelectedItem.ToString();
        }
    }
}