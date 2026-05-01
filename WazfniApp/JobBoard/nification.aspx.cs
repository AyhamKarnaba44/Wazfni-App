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
    public partial class nification : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(Properties.Settings.Default.CON);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["user"] == null)
            {
                Response.Redirect("Home.aspx");
            }
            string sa = "select * from orders where userid='"+Convert.ToInt32( Session["user"])+"'";
            SqlCommand smd = new SqlCommand(sa, con);
            DataTable dta = new DataTable();
            SqlDataAdapter daa = new SqlDataAdapter(smd);
            daa.Fill(dta);
            if (dta.Rows.Count > 0)
            {
                for(int i=0; i<dta.Rows.Count; i++)
                {
                    string inse = "insert into displayorders values('" + Convert.ToInt32(dta.Rows[i]["orderid"]) + "','" + Convert.ToInt32(dta.Rows[i]["jobid"]) + "','" + Convert.ToInt32(dta.Rows[i]["userid"]) + "','" + dta.Rows[i]["username"].ToString() + "','" + (string)dta.Rows[0]["date"] + "')";
                    SqlCommand sn = new SqlCommand(inse, con);
                    con.Open();
                    sn.ExecuteNonQuery();
                    con.Close();
                    string delete = "delete from orders where userid='" + Convert.ToInt32(Session["user"]) + "'";
                    SqlCommand sn1 = new SqlCommand(delete, con);
                    con.Open();
                    sn1.ExecuteNonQuery();
                    con.Close();
                }
               

            }
            string s1 = "select signup.userid   from displayorders,signup where displayorders.username=signup.username ";
            SqlCommand cmd1 = new SqlCommand(s1, con);
            con.Open();
            int useraprrov = Convert.ToInt32(cmd1.ExecuteScalar());
            con.Close();
                string s = "select displayorders.userid, resumes.userid as 'useraprrove', resumes.image ,displayorders.username ,jobs.jobtitle ,displayorders.date from  signup,jobs,displayorders,resumes where       jobs.jobid = displayorders.jobid    and signup.userid = displayorders.userid    and  resumes.userid='"+useraprrov+ "' and displayorders.userid='"+Convert.ToInt32( Session["user"])+"' ";
                SqlCommand cmd = new SqlCommand(s, con);
                DataTable dt = new DataTable();
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dt);
                r1.DataSource = dt;
                r1.DataBind();

            

        }
        protected void l1_click(object sender, EventArgs e)
        {

            Session["user"] = null;
            Response.Redirect("Login.aspx");

        }

    }
}