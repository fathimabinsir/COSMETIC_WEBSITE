using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace cosmeticsproject
{
    public partial class Replaypage : System.Web.UI.Page
    {
        ConnectionCls con = new ConnectionCls();
        mailsent ms = new mailsent();
         string UserEmail="";

        
        protected void Page_Load(object sender, EventArgs e)
        {
            string s = "select Email from User_table where User_id=(select User_id from feedbacktable where feed_id=" + Session["fid"] + ")";
            UserEmail = con.fn_scalar(s);
            lblUserName.Text = UserEmail;

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            //"ziac ppgj hcgb bscm"--
            string AdminName = "";
            string AdminEmail = "";
            string username = "";
            string a= "select Admin_name from Admintable where Admin_id="+Session["uid"]+"";
            AdminName = con.fn_scalar(a);
            string b= "select Admin_email from Admintable where Admin_id=" + Session["uid"] + "";
            AdminEmail = con.fn_scalar(b);
            string c= "select User_name from User_table where User_id=(select User_id from feedbacktable where feed_id=" + Session["fid"] + ")";
            username = con.fn_scalar(c);
            if(ms.SendEmail2(AdminName,AdminEmail, "ziac ppgj hcgb bscm",username,UserEmail,txtsubject.Text,txtReply.Text))
            {
                string d = "update feedbacktable set replay_message='" + txtReply.Text + "',feedback_status='Replied' where feed_id=" + Session["fid"] + "";
                int i = con.fn_nonquery(d);
                if(i==1)
                {
                    Response.Redirect("admindashboard.aspx");
                }
            }
        }
    }
}