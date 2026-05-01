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
    public partial class Login : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(Properties.Settings.Default.CON);

        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void b1_click(object sender, EventArgs e)
        {
            string s = "select * from Login where username='" + t1.Text + "' and password='" + t2.Text + "'";
            SqlCommand cmd = new SqlCommand(s, con);
            DataTable dt = new DataTable();
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(dt);
            if (dt.Rows.Count > 0)
            {
                Session["user"] = dt.Rows[0]["userid"].ToString();
                Response.Redirect("userhome.aspx");

            }
            else
            {
                l1.Text = "Invalid User Name or Password ";
            }


        }

    }
    }