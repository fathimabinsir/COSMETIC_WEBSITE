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
    public partial class WebForm1 : System.Web.UI.Page
    {
        ConnectionCls obj = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            castlistbind();
        }
        public void hideallpanel()
        {
           
            Panel2.Visible = false;
            Panel3.Visible = false;
            Panel4.Visible = false;
        }
        public void castlistbind()
        {
            string str = "select Category_name,Category_image from Categorytable";
            DataSet ds = obj.fn_exeadapter(str);
            DataList1.DataSource = ds;
            DataList1.DataBind();
        }
        public void Bind()
        {
            String str = "select * from Categorytable";
            DataSet ds = obj.fn_exeadapter(str);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        //protected void Button1_Click(object sender, EventArgs e)
        //{
        //    Panel2.Visible = true;
        //    castlistbind();
        //}

        //protected void Button2_Click(object sender, EventArgs e)
        //{
        //    Response.Redirect("productdisplaypage.aspx");
        //}

        protected void Button3_Click(object sender, EventArgs e)
        {
            hideallpanel();
            Panel3.Visible = true;


        }

        protected void Button5_Click(object sender, EventArgs e)
        {
            string img = "~/phs" + FileUpload1.FileName;
            FileUpload1.SaveAs(MapPath(img));
            string ins="insert into categorytable values('"+TextBox1.Text+"','"+img+"','"+TextBox2.Text+"','Available')";
            obj.fn_nonquery(ins);
            castlistbind();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            Bind();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            Bind();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            string newimgpath = null;
            int rowindex = e.RowIndex;
            int id = Convert.ToInt32(GridView1.DataKeys[rowindex].Value);
            TextBox txtname = (TextBox)GridView1.Rows[rowindex].Cells[0].Controls[0];
            TextBox txtdes = (TextBox)GridView1.Rows[rowindex].Cells[2].Controls[0];
            TextBox txtstatus = (TextBox)GridView1.Rows[rowindex].Cells[3].Controls[0];
            FileUpload fileimg = (FileUpload)GridView1.Rows[rowindex].FindControl("FileUpload2");
            if(fileimg !=null && fileimg.HasFile)
            {
                newimgpath = "~/phs/" + fileimg.FileName;
                fileimg.SaveAs(MapPath(newimgpath));
            }
            if(newimgpath != null)
            {
                string upd = "update Categorytable set Category_name='" + txtname.Text + "',Category_image='" + newimgpath + "',Category_description='" + txtdes.Text + "',Category_status='" + txtstatus.Text + "' where Category_id=" + id + "";
                int i = obj.fn_nonquery(upd);
                if(i==1)
                {
                    GridView1.EditIndex = -1;
                    Bind();
                }
                
            }
            else
            {
                string upd1 = "update Categorytable set Category_name='" + txtname.Text + "',Category_image='" + newimgpath + "',Category_description='" + txtdes.Text + "',Category_status='" + txtstatus.Text + "' where Category_id=" + id + "";
                int j = obj.fn_nonquery(upd1);
                if (j == 1)
                {
                    GridView1.EditIndex = -1;
                    Bind();
                }
            }

        }

        protected void Button4_Click(object sender, EventArgs e)
        {
            Panel4.Visible = true;
            Bind();
            Panel2.Visible = false;
        }

        protected void Button6_Click(object sender, EventArgs e)
        {
            Panel3.Visible = false;
            Panel2.Visible = true;
        }
    }
}