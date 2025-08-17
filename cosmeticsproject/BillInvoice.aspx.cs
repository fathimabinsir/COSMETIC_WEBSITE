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
    public partial class BillInvoice : System.Web.UI.Page
    {
        ConnectionCls obj = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindDrop();

                //Displaying Bill Invoice
                int userid = 0;
                string bill = "select * from Billtable where User_id=" + Session["uid"] + "";
                SqlDataReader dr = obj.fn_reader(bill);
                while (dr.Read())
                {
                    Label1.Text = dr["bill_id"].ToString();
                    userid = Convert.ToInt32(dr["User_id"]);

                    Label3.Text = Convert.ToDateTime(dr["bill_date"]).ToString("dd-MM-yyyy");
                    int grandTotal = Convert.ToInt32(dr["grand_total"]);
                    Session["grandTotal"] = grandTotal;
                    Label4.Text = string.Format("₹{0:N0}", grandTotal);
                }
                string s = "select User_name from User_Table where User_id=" + userid + "";
                string name = obj.fn_scalar(s);
                Label2.Text = name;
                string q = "select p.product_name as product_name,p.product_photo as product_photo,o.quantity as quantity,o.subtotal as subtotal from Ordertable o inner join Producttable p on o.pro_id=p.pro_id where o.User_id=" + Session["uid"] + " and o.order_status='pending'";
                DataSet ds = obj.fn_exeadapter(q);
                GridView1.DataSource = ds;
                GridView1.DataBind();
                //Check in Account table if user is exist or not
                string b = "select count(acc_id) from Accounttable where User_id=" + Session["uid"] + "";
                int accCount = Convert.ToInt32(obj.fn_scalar(b));
                if (accCount == 1)
                {
                    Button2.Visible = true;
                }
                else if (accCount > 1)
                {
                    accountDiv.Visible = true;
                    Button1.Visible = true;
                    Button2.Visible = true;
                }




            }
        }
        public void BindDrop()
        {
            string q = "select account_no from Accounttable where User_id=" + Session["uid"] + "";
            DataSet ds = obj.fn_exeadapter(q);
            ddlAccounts.DataSource = ds;
            ddlAccounts.DataTextField = "account_no";
            ddlAccounts.DataValueField = "account_no";
            ddlAccounts.DataBind();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string accno = ddlAccounts.SelectedItem.Value;
            balance.ServiceClient objbal = new balance.ServiceClient();
            int balance1 = objbal.checkbalance(accno);
            if (balance1 >= Convert.ToInt32(Session["grandTotal"]))
            {            string accNo = ddlAccounts.SelectedItem.Value;

                int upBalance = balance1 - Convert.ToInt32(Session["grandTotal"]);
                int i = objbal.updatebalance(accNo, upBalance);
                if (i == 1)
                {
                    List<oder> OrderItems = new List<oder>();
                    string a = "select pro_id,quantity  from ordertable where User_id=" + Session["uid"] + " and order_status='pending'";
                    SqlDataReader dr = obj.fn_reader(a);
                    while (dr.Read())
                    {
                        OrderItems.Add(new oder
                        {
                            pro_id = Convert.ToInt32(dr["pro_id"]),
                            quantity = Convert.ToInt32(dr["quantity"])
                        });
                    }
                    foreach (var item in OrderItems)
                    {
                        string b = "select product_stock from producttable where pro_id=" + item.pro_id + "";
                        int stock = Convert.ToInt32(obj.fn_scalar(b));
                        int upStock = stock - item.quantity;
                        string upProduct = "update producttable set product_stock=" + upStock + " where pro_id=" + item.pro_id + "";
                        int j = obj.fn_nonquery(upProduct);
                        if (j == 1)
                        {
                            string upOrder = "update ordertable set Order_status='Paid' where User_id=" + Session["uid"] + " and order_status='pending' and pro_id=" + item.pro_id + "";
                            obj.fn_nonquery(upOrder);
                        }
                    }
                    Response.Redirect("sucesspage.aspx");

                }

            }
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            Response.Redirect("Accountinfo.aspx");
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            Response.Redirect("userlanding.aspx");
        }






       



        //protected void Button2_Click(object sender, EventArgs e)
        //{
        //    string accNo = ddlAccounts.SelectedItem.Value;
        //    balance.ServiceClient objbal = new balance.ServiceClient();
        //    int balance1 = objbal.checkbalance(accNo);
        //    if (balance1 >= Convert.ToInt32(Session["grandTotal"]))
        //    {
        //        int upBalance = balance1 - Convert.ToInt32(Session["grandTotal"]);
        //        int i = objbal.updatebalance(accNo, upBalance);
        //        if (i == 1)
        //        {
        //            List<oder> OrderItems = new List<oder>();
        //            string a = "select pro_id,quantity  from ordertable where User_id=" + Session["uid"] + " and order_status='pending'";
        //            SqlDataReader dr = obj.fn_reader(a);
        //            while (dr.Read())
        //            {
        //                OrderItems.Add(new oder
        //                {
        //                    pro_id = Convert.ToInt32(dr["pro_id"]),
        //                    quantity = Convert.ToInt32(dr["quantity"])
        //                });
        //            }
        //            foreach (var item in OrderItems)
        //            {
        //                string b = "select product_stock from producttable where pro_id=" + item.pro_id + "";
        //                int stock = Convert.ToInt32(obj.fn_scalar(b));
        //                int upStock = stock - item.quantity;
        //                string upProduct = "update producttable set product_stock=" + upStock + " where pro_id=" + item.pro_id + "";
        //                int j = obj.fn_nonquery(upProduct);
        //                if (j == 1)
        //                {
        //                    string upOrder = "update ordertable set Order_status='Paid' where User_id=" + Session["uid"] + " and order_status='pending' and pro_id=" + item.pro_id + "";
        //                    obj.fn_nonquery(upOrder);
        //                }
        //            }
        //            Response.Redirect("SuccessPage.aspx");

        //        }

        //    }
        //}
    }
}