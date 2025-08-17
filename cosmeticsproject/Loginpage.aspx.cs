using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace cosmeticsproject
{
    public partial class Loginpage : System.Web.UI.Page
    {
        ConnectionCls obj = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string strsel = "select count(Reg_id) from Logintable where Username='" + txtUsername.Text + "' and Password='" + txtPassword.Text + "'";
            string i = obj.fn_scalar(strsel);
            if(i=="1")
            {
                string strsel1 = "select Reg_id from Logintable where Username='" + txtUsername.Text + "' and Password='" + txtPassword.Text + "'";
                string id = obj.fn_scalar(strsel1);
                Session["uid"] = id;
                string strsel2 = "select Log_type from Logintable where Username='" + txtUsername.Text + "' and Password='" + txtPassword.Text + "'";
                string type = obj.fn_scalar(strsel2);
                if(type=="Admin")
                {
                    Response.Redirect("admindashboard.aspx");
                }
                if (type == "User")
                {
                    Response.Redirect("userlanding.aspx");
                }
            }
            else
            {
                Label1.Visible = true;
                Label1.Text = "invalid username and password";
            }
        }
    }
}