using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace cosmeticsproject
{
    public partial class a : System.Web.UI.Page
    {
        ConnectionCls obj = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
           // DropDownList1.Items.Insert(0, "--select--");
            string sel = "select max(Reg_id) from logintable";
            string maxregid = obj.fn_scalar(sel);
            int reg_id = 0;
            if (maxregid == "")
            {
                reg_id = 1;
            }
            else
            {
                int newregid = Convert.ToInt32(maxregid);
                reg_id = newregid + 1;
            }
            string ins = "insert into user_table values(" + reg_id + ",'" + TextBox1.Text + "','" + TextBox2.Text + "','"+TextBox3.Text+"','"+TextBox4.Text+"','"+DropDownList1.SelectedItem.Text+"','"+TextBox5.Text+"','Active')";
            int i = obj.fn_nonquery(ins);
            if (i == 1)
            {
                string inser = "insert into logintable values(" + reg_id + ",'" + TextBox6.Text + "','" + TextBox7.Text + "','User')";
                int J = obj.fn_nonquery(inser);
            }
        }
    }
}