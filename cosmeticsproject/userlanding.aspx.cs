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
    public partial class userlanding : System.Web.UI.Page
    {
        ConnectionCls obj = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCategory();
            }
        }

       public void  BindCategory(string search="")
        {
            string s = "select * from Categorytable where Category_status='Available'";
            if(!string.IsNullOrEmpty(search))
            {
                s += "and Category_name like '%" + search + "%'";
            }
            DataSet ds = obj.fn_exeadapter(s);
            if(ds.Tables[0].Rows.Count>0)
            {
                DataList1.DataSource = ds;
                DataList1.DataBind();
                div1.Visible = true;
                div2.Visible = false;
            }
            else
            {
                div1.Visible = false;
                div2.Visible = true;
            }
        }

        protected void ImageButton1_Command1(object sender, CommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Session["cartid"] = id;
            Response.Redirect("productview.aspx");
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string stext = txtSearch.Text.Trim();
            if (!string.IsNullOrEmpty(stext))
            {
                BindCategory(stext);
            }
            else
            {
                BindCategory();
            }
        }

       
    }
}