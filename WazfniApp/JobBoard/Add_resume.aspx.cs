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
    public partial class Add_resume : System.Web.UI.Page
    {
        int id;
        SqlConnection con = new SqlConnection(Properties.Settings.Default.CON);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["user"] == null)
            {
                Response.Redirect("Home.aspx");
            }
            else
            {
                id = Convert.ToInt32(Session["user"]);
            }


        }

        protected void b1_Click(object sender, EventArgs e)
        {
            string des1 = Request.Form["txt"];
            string des2 = Request.Form["txt1"];
            if (f1.HasFiles && f2.HasFiles && f3.HasFiles)
            {
                string ext1 = System.IO.Path.GetExtension(f1.FileName);
                string ext2 = System.IO.Path.GetExtension(f2.FileName);
                string ext3 = System.IO.Path.GetExtension(f3.FileName);
                if (ext1 != ".jpg" && ext1 != ".jpeg" && ext1 != ".bmp" && ext1 != ".gif" && ext1 != ".tif" && ext2 != ".jpg" && ext2 != ".jpeg" && ext2 != ".bmp" && ext2 != ".gif" && ext2 != ".tif" && ext3 != ".jpg" && ext3 != ".jpeg" && ext3 != ".bmp" && ext3 != ".gif" && ext3 != ".tif")
                {
                    l1.Visible = true;
                    l1.Text = "please select the image only";
                    return;

                }
                string file_name1 = f1.FileName;
                string file_name2 = f2.FileName;
                string file_name3 = f3.FileName;
                f1.SaveAs(Server.MapPath("~\\image") + "\\" + file_name1);
                f2.SaveAs(Server.MapPath("~\\image") + "\\" + file_name2);
                f3.SaveAs(Server.MapPath("~\\image") + "\\" + file_name3);
                string path1 = file_name1;
                string path2 = file_name2;
                string path3 = file_name3;
                con.Open();
                string s = "insert into resumes values ('" + id + "','" + t1.Text + "','" + t2.Text + "','" + t3.Text + "','" + t4.Text + "','" + t5.Text + "','" + t6.Text + "','" + t7.Text + "','" + path1 + "','" + t8.Text + "','" + t9.Text + "','" + t10.Text + "','" + t11.Text + "','"+t12.Text+"','"+des1+"','"+path2+"','"+t13.Text+"','"+t14.Text+"','"+t15.Text+"','"+t16.Text+"','"+des2+"','"+path3+"','"+t17.Text+"','"+t18.Text+"','"+t19.Text+"','"+t20.Text+"','"+t21.Text+"','"+t22.Text+"')";
                SqlCommand cmd = new SqlCommand(s, con);
                cmd.ExecuteNonQuery();
                Response.Redirect("Add_resume.aspx");
                l1.Text = "The Rseume added successfully";
            }




        }
        protected void l1_click(object sender, EventArgs e)
        {

            Session["user"] = null;
            Response.Redirect("Login.aspx");

        }


    }
}