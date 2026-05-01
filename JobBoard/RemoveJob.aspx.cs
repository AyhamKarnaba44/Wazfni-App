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
    public partial class RemoveJob : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(Properties.Settings.Default.CON);
        protected void Page_Load(object sender, EventArgs e)
        {
            string s="delete from jobs where jobid='"+Convert.ToInt16( Request.QueryString["pid"])+"'";
            SqlCommand cmd = new SqlCommand(s, con);
            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();
            Response.Redirect("manageJob.aspx");

        }
    }
}