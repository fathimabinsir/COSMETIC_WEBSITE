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
    public partial class WebForm2 : System.Web.UI.Page
    {
        ConnectionCls obj = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                String g="select * from producttable where pro_id="+Session["proid"]+"";
                SqlDataReader dr = obj.fn_reader(g);
                while(dr.Read())
                {
                    Image1.ImageUrl = dr["product_photo"].ToString();
                    Label1.Text = dr["product_name"].ToString();
                    Label2.Text = dr["product_price"].ToString();
                    Session["productprice"] = dr["product_price"].ToString();
                    Label3.Text = dr["product_description"].ToString();

                }
            }

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string s = "select max(cart_id) from cart_table";
            string id = obj.fn_scalar(s);
             int cartid = 0;
            if(id=="")
            {
                cartid =1;
            }
            else
            {
                cartid = Convert.ToInt32(id) + 1;
            }
            int total = Convert.ToInt32(TextBox1.Text) * Convert.ToInt32(Session["productprice"]);
            string cart = "insert into cart_table values(" + cartid + "," + Session["proid"] + "," + Session["uid"] + ",'" + Convert.ToInt32(TextBox1.Text) + "'," + total + ",'No')";
            int i = obj.fn_nonquery(cart);
            if(i==1)
            {
                Label4.Text = "Item Added";
                Label4.Visible = true;
            }
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            Response.Redirect("userlanding.aspx");
        }

        protected void TextBox1_TextChanged(object sender, EventArgs e)
        {
            string j = "select product_stock from producttable where pro_id=" + Session["proid"] + "";
            int quantity = Convert.ToInt32(obj.fn_scalar(j));
            if(Convert.ToInt32(TextBox1.Text)>quantity)
            {
                Label4.Text = "The quantity is not Available";
                Label4.Visible = true;
                Button1.Enabled = false;

            }
            else
            {
                Label4.Visible = false;
                Button1.Enabled = true;
            }
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            Response.Redirect("Viewcart.aspx");
        }
    }
}