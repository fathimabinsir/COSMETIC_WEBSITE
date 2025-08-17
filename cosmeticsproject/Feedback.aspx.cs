using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace cosmeticsproject
{
    public partial class Feedback : System.Web.UI.Page
    {
        ConnectionCls con = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (txtMessage.Text != "")
            {
                Label1.Visible = false;
                string s = "insert into feedbacktable values(" + Session["uid"] + ",'" + txtMessage.Text + "','','send','" + DateTime.Now.ToString("yyy-MM-dd") + "')";
                int i = con.fn_nonquery(s);
                if (i == 1)
                {
                    string spt = "alert('feedback sent successfully!');";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", spt, true);

                    txtMessage.Text = "";

                }
            }
            else
            {
                Label1.Text = "Enter a feedback send";
                Label1.Visible = true;
            }

        }
    }
}