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
    public partial class search_job : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(Properties.Settings.Default.CON);
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["user"] == null)
            {
                Response.Redirect("Home.aspx");
            }

            DataTable dt = new DataTable();
            if (Convert.ToInt32( Request.QueryString["id"]) == 1)
            {

                SqlDataAdapter da = new SqlDataAdapter("select * from jobs where catid='"+Convert.ToInt32(Request.QueryString["id"])+"'",con);
                da.Fill(dt);
                d1.DataSource = dt;
                d1.DataBind();
            }
              else  if (Convert.ToInt32(Request.QueryString["id"]) == 2)
                {
                    SqlDataAdapter da = new SqlDataAdapter("select * from jobs where catid='" + Convert.ToInt32(Request.QueryString["id"]) + "'", con);
                    da.Fill(dt);
                    d1.DataSource = dt;
                    d1.DataBind();


                }
            else if (Convert.ToInt32(Request.QueryString["id"]) == 3)
            {
                SqlDataAdapter da = new SqlDataAdapter("select * from jobs where catid='" + Convert.ToInt32(Request.QueryString["id"]) + "'", con);
                da.Fill(dt);
                d1.DataSource = dt;
                d1.DataBind();


            }
            else if (Convert.ToInt32(Request.QueryString["id"]) == 4)
            {
                SqlDataAdapter da = new SqlDataAdapter("select * from jobs where catid='" + Convert.ToInt32(Request.QueryString["id"]) + "'", con);
                da.Fill(dt);
                d1.DataSource = dt;
                d1.DataBind();


            }
            else if (Convert.ToInt32(Request.QueryString["id"]) == 5)
            {
                SqlDataAdapter da = new SqlDataAdapter("select * from jobs where catid='" + Convert.ToInt32(Request.QueryString["id"]) + "'", con);
                da.Fill(dt);
                d1.DataSource = dt;
                d1.DataBind();


            }
            else if (Convert.ToInt32(Request.QueryString["id"]) == 6)
            {
                SqlDataAdapter da = new SqlDataAdapter("select * from jobs where catid='" + Convert.ToInt32(Request.QueryString["id"]) + "'", con);
                da.Fill(dt);
                d1.DataSource = dt;
                d1.DataBind();


            }
            else if (Convert.ToInt32(Request.QueryString["id"]) == 7)
            {
                SqlDataAdapter da = new SqlDataAdapter("select * from jobs where catid='" + Convert.ToInt32(Request.QueryString["id"]) + "'", con);
                da.Fill(dt);
                d1.DataSource = dt;
                d1.DataBind();


            }
            else if (Convert.ToInt32(Request.QueryString["id"]) == 8)
            {
                SqlDataAdapter da = new SqlDataAdapter("select * from jobs where catid='" + Convert.ToInt32(Request.QueryString["id"]) + "'", con);
                da.Fill(dt);
                d1.DataSource = dt;
                d1.DataBind();


            }

        }
        protected void l1_click(object sender, EventArgs e)
        {

            Session["user"] = null;
            Response.Redirect("Login.aspx");

        }

    }
}