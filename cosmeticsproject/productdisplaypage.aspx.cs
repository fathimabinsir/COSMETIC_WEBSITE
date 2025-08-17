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
    public partial class productdisplaypage : System.Web.UI.Page
    {
        ConnectionCls obj = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                castlistbinds();
            }
        }
        //public void castlistbind()
        //{
        //    string str = "select Category_name,Category_image from Categorytable";
        //    DataSet ds = obj.fn_exeadapter(str);
        //    DataList1.DataSource = ds;
        //    DataList1.DataBind();
        //}
        public void castlistbinds()
        {
            string str = "select product_name,product_photo from producttable";
            DataSet ds = obj.fn_exeadapter(str);
           DataList1.DataSource = ds;
           DataList1.DataBind();
        }

        protected void Button5_Click(object sender, EventArgs e)
        {

            string img = "~/phs/" + FileUpload3.FileName;
            FileUpload3.SaveAs(MapPath(img));
            string ins = "insert into producttable values(" + DropDownList1.SelectedItem.Value + ",'" + TextBox3.Text + "','" + img + "','" + TextBox4.Text + "','" + TextBox5.Text + "','" + TextBox6.Text + "','Available')";
            int i1 = obj.fn_nonquery(ins);
            if (i1 == 1)
            {
                Label4.Text = "Product added";
                Label4.Visible = true;
            }


        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            Panel2.Visible = false;
            Panel4.Visible = false;
            Panel3.Visible = true;
            string s = "select Category_name,Category_id from Categorytable";
            DataSet ds1 = obj.fn_exeadapter(s);
            DropDownList1.DataSource = ds1;
            DropDownList1.DataTextField = "Category_name";
            DropDownList1.DataValueField = "Category_id";
            DropDownList1.DataBind();
            // DropDownList1.Items.Insert(0, "--select--");
        }

        protected void Button4_Click(object sender, EventArgs e)
        {
            Panel4.Visible = true;
            Panel3.Visible = false;
            Panel2.Visible = false;
            Bind_product();
        }

        protected void Button6_Click(object sender, EventArgs e)
        {
            Panel3.Visible = false;
            Panel2.Visible = true;
            Panel4.Visible = false;
        }
        public void Bind_product()
        {
            string sel = "select p.pro_id as product_id,c.Category_name as Category,p.Category_id as Category,p.Category_id as Category_id,p.product_name as product_name,p.product_price as product_price,p.product_description as product_description,p.product_photo as product_photo,p.product_stock as product_stock,p.product_status as product_status from producttable p left join Categorytable c on p.Category_id=c.Category_id";
            DataSet ds = obj.fn_exeadapter(sel);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            Bind_product();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            Bind_product();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            string newimgpath = null;
            int rowindex = e.RowIndex;
            int id = Convert.ToInt32(GridView1.DataKeys[rowindex].Value);
            TextBox txtname = (TextBox)GridView1.Rows[rowindex].Cells[1].Controls[0];
            TextBox txtprice = (TextBox)GridView1.Rows[rowindex].Cells[2].Controls[0];
            TextBox txtdes = (TextBox)GridView1.Rows[rowindex].Cells[3].Controls[0];
            FileUpload fileimg = (FileUpload)GridView1.Rows[rowindex].FindControl("FileUpload4");
            TextBox txtstock = (TextBox)GridView1.Rows[rowindex].Cells[5].Controls[0];
            TextBox txtstatus = (TextBox)GridView1.Rows[rowindex].Cells[6].Controls[0];
            DropDownList drd = (DropDownList)GridView1.Rows[rowindex].FindControl("DropDownList2");
            if (fileimg != null && fileimg.HasFile)
            {
                newimgpath = "~/phs/" + fileimg.FileName;
                fileimg.SaveAs(MapPath(newimgpath));
            }
            if (newimgpath != null)
            {
                string upd = "update producttable set Category_id=" + drd.SelectedItem.Value + ",product_name='" + txtname.Text + "',product_photo='" + newimgpath + "',product_price='" + txtprice.Text + "',product_description='" + txtdes.Text + "',product_stock='" + txtstock.Text + "',product_status='" + txtstatus.Text + "' where pro_id=" + id + "";
                int i = obj.fn_nonquery(upd);
                if (i == 1)
                {
                    GridView1.EditIndex = -1;
                    Bind_product();
                }
            }
            else
            {
                string upd1 = "update producttable set Category_id=" + drd.SelectedItem.Value + ",product_name='" + txtname.Text + "',product_price='" + txtprice.Text + "',product_description='" + txtdes.Text + "',product_stock='" + txtstock.Text + "',product_status='" + txtstock.Text + "' where pro_id=" + id + "";
                int i1 = obj.fn_nonquery(upd1);
                if (i1 == 1)
                {
                    GridView1.EditIndex = -1;
                    Bind_product();
                }

            }
        }

        //protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        //{
        //    GridView1.EditIndex = e.NewEditIndex;
        //    Bind_product();
        //}
    }
}