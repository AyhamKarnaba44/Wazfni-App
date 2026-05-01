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
    public partial class Browse_Category : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(Properties.Settings.Default.CON);
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["user"] == null)
            {
                Response.Redirect("Home.aspx");
            }

            SqlDataAdapter da1 = new SqlDataAdapter("select count(catid) as catid1 from jobs where catid=1", con);
            DataTable dt1 = new DataTable();
            da1.Fill(dt1);
            d1.DataSource = dt1;
            d1.DataBind();

            SqlDataAdapter da2 = new SqlDataAdapter("select count(catid) as catid2 from jobs where catid=2", con);
            DataTable dt2 = new DataTable();
            da2.Fill(dt2);
            d2.DataSource = dt2;
            d2.DataBind();


            SqlDataAdapter da3 = new SqlDataAdapter("select count(catid) as catid3 from jobs where catid=3", con);
            DataTable dt3 = new DataTable();
            da3.Fill(dt3);
            d3.DataSource = dt3;
            d3.DataBind();


            SqlDataAdapter da4 = new SqlDataAdapter("select count(catid) as catid4 from jobs where catid=4", con);
            DataTable dt4 = new DataTable();
            da4.Fill(dt4);
            d4.DataSource = dt4;
            d4.DataBind();


            SqlDataAdapter da5 = new SqlDataAdapter("select count(catid) as catid5 from jobs where catid=5", con);
            DataTable dt5 = new DataTable();
            da5.Fill(dt5);
            d5.DataSource = dt5;
            d5.DataBind();


            SqlDataAdapter da6 = new SqlDataAdapter("select count(catid) as catid6 from jobs where catid=6", con);
            DataTable dt6 = new DataTable();
            da6.Fill(dt6);
            d6.DataSource = dt6;
            d6.DataBind();


            SqlDataAdapter da7 = new SqlDataAdapter("select count(catid) as catid7 from jobs where catid=7", con);
            DataTable dt7 = new DataTable();
            da7.Fill(dt7);
            d7.DataSource = dt7;
            d7.DataBind();


            SqlDataAdapter da8 = new SqlDataAdapter("select count(catid) as catid8 from jobs where catid=8", con);
            DataTable dt8 = new DataTable();
            da8.Fill(dt8);
            d8.DataSource = dt8;
            d8.DataBind();


        }
        protected void l1_click(object sender, EventArgs e)
        {

            Session["user"] = null;
            Response.Redirect("Login.aspx");

        }

    }
}