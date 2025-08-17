using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace cosmeticsproject
{
    public partial class Accountinfo : System.Web.UI.Page
    {
        ConnectionCls con1 = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnAddAccount_Click(object sender, EventArgs e)
        {
            string acc = "insert into Accounttable values(" + Session["uid"] + ",'" +txtAccountNumber.Text + "','" +ddlAccountType.SelectedItem.Value + "',700000)";
            int i = con1.fn_nonquery(acc);
            if (i == 1)
            {
                Response.Redirect("BillInvoice.aspx");
            }


        }
    }
}