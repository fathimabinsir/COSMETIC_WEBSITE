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
    public partial class WebForm3 : System.Web.UI.Page
    {
        ConnectionCls obj = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {
           if(!IsPostBack)
            {
                cartData();
                string s1 = "select count(*) from cart_table where User_id=" + Session["uid"] + " and purchase_status='No'";
                string count = obj.fn_scalar(s1);
                if (count == "0")
                {
                    Panel2.Visible = true;
                    Panel1.Visible = false;
                    Panel3.Visible = false;
                }
                else
                {
                    Panel1.Visible = true;
                    Panel3.Visible = true;
                    Panel2.Visible = false;
                }


            }
        }
        public void cartData()
        {
            string s = "select p.product_name as product_name,p.product_photo as product_photo,c.cart_id as cart_id,c.quantity as Quantity,c.total as total from cart_table c JOIN producttable p on c.pro_id=p.pro_id where User_id=" + Session["uid"] + " and purchase_status='No'";
            DataSet ds = obj.fn_exeadapter(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int r = e.RowIndex;
            int id = Convert.ToInt32(GridView1.DataKeys[r].Value);
            string s2 = "delete from cart_table where cart_id=" + id + "";
            int i = obj.fn_nonquery(s2);
            if(i==1)
            {
                cartData();
            }
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            cartData();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            cartData();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int r = e.RowIndex;
            int id = Convert.ToInt32(GridView1.DataKeys[r].Value);
            TextBox txtquant = (TextBox)GridView1.Rows[r].Cells[2].Controls[0];
            int total = Convert.ToInt32(txtquant.Text) * Convert.ToInt32(Session["proid"]);
            string s = "update cart_table set quantity=" + Convert.ToInt32(txtquant.Text) + ",total=" + total + "where cart_id=" + id + "";
            int i = obj.fn_nonquery(s);
            if(i==1)
            {
                GridView1.EditIndex = -1;
                cartData();
            }

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            List<cartitem> cartItems = new List<cartitem>();
            string s3= "select * from cart_table where User_id=" + Session["uid"] + " and purchase_status='No'";
            SqlDataReader dr = obj.fn_reader(s3);
            while(dr.Read())
            {
                cartItems.Add(new cartitem
                {
                    cartid=Convert.ToInt32(dr["cart_id"]),
                    proid = Convert.ToInt32(dr["pro_id"]),
                    userid = Convert.ToInt32(dr["User_id"]),
                    quantity = Convert.ToInt32(dr["quantity"]),
                    subtotal= Convert.ToInt32(dr["total"])
                });
            }
            
            foreach(var item in cartItems)
            {
                string order="insert into ordertable values("+item.userid+","+item.proid+","+item.quantity+","+item.subtotal+ ",'" + DateTime.Now.ToString("yyyy-MM-dd") + "','pending')";
                int i = obj.fn_nonquery(order);
                string cart= "update cart_table set purchase_status='yes' where cart_id="+item.cartid+"";
                int k = obj.fn_nonquery(cart);
            }
            string lastbillid = Getlastbillid();
            string newbillid = generatenewbillid(lastbillid);
            string grand_total = "select sum(subtotal) from ordertable where User_id=" + Session["uid"] + " and order_status='pending'";
            int amount = Convert.ToInt32(obj.fn_scalar(grand_total));
            string bill= "insert into billtable values('" + newbillid + "', " + Session["uid"] + " ," + amount + ",'" + DateTime.Now.ToString("yyyy-MM-dd") + "')";
            int a = obj.fn_nonquery(bill);
            if(a==1)
            {
                Response.Redirect("BillInvoice.aspx");
            }

        }
        public string Getlastbillid()
        {
            String s4 = "select TOP 1 bill_id from billtable  order by bill_id desc";
            string last = obj.fn_scalar(s4);
            return string.IsNullOrEmpty(last) ? "" : last;

        }
        public string generatenewbillid(string lastbillid)
        {
            if(lastbillid=="")
            {
                return "A001";
            }
            char prefix = lastbillid[0];
            int number = Convert.ToInt32(lastbillid.Substring(1));
            number++;
            if(number>999)
            {
                prefix = (char)(prefix + 1);
                number = 1;
            }
            return prefix + number.ToString("D3");

        }
    }
}