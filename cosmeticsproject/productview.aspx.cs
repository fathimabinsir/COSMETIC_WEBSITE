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
    public partial class productview : System.Web.UI.Page
    {
        ConnectionCls obj = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindData();
                string a = "select Category_name from Categorytable where Category_id=" + Session["cartid"] + "";
                string name = obj.fn_scalar(a);
                Label4.Text = name;
            }
        }
        public void BindData()
        {
            string s = "select * from Producttable where category_id=" + Session["cartid"] + " and product_status='Available'";
            DataSet ds = obj.fn_exeadapter(s);
            DataList1.DataSource = ds;
            DataList1.DataBind();
        }

        protected void ImageButton1_Command(object sender, CommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Session["proid"] = id;
            Response.Redirect("productviewdisplay.aspx");
        }
    }
}