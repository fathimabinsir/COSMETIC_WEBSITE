using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace cosmeticsproject
{
    public partial class adminfeedbackaspx : System.Web.UI.Page
    {
        ConnectionCls con = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            GVBind();
        }
        public void GVBind()
        {
            string strt = "select * from feedbacktable";
            DataSet ds = con.fn_exeadapter(strt);
            GridView1.DataSource = ds;
            GridView1.DataBind();
                
        }



        protected void LinkButton1_Command(object sender, CommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Session["fid"] = id;
            Response.Redirect("Replaypage.aspx");
        }
    }
}