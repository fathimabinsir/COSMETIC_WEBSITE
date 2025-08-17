<%@ Page Title="" Language="C#" MasterPageFile="~/Site4.Master" AutoEventWireup="true" CodeBehind="Viewcart.aspx.cs" Inherits="cosmeticsproject.WebForm3" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        /*.auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            height: 26px;
        }*/
        
        /*body {
            font-family: Arial, sans-serif;
            background-color: #f0f2f5;
            padding: 30px;
        }

        .form-container {
            background-color: #fff;
            max-width: 50px;
            margin: auto;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
        }
*/
        .form-title {
            /*text-align: center;*/
            margin-bottom: 30px;
            color: #333;
        }
         .submit-button {
            background-color: #28a745;
            color: white;
            padding: 12px 24px;
            font-size: 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
          .send-button:hover {
            background-color: #0056b3;
        }

    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="form-container">
        <tr>
            <td class="form-title">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
        </tr>
        <tr>
            <td class="form-title">
                <asp:Panel ID="Panel1" runat="server" Height="578px" Visible="False">
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" Height="561px" OnRowCancelingEdit="GridView1_RowCancelingEdit" OnRowDeleting="GridView1_RowDeleting" OnRowEditing="GridView1_RowEditing" OnRowUpdating="GridView1_RowUpdating" Width="1444px" DataKeyNames="cart_id">
                        <Columns>
                            <asp:BoundField DataField="product_name" HeaderText="Name" />
                            <asp:TemplateField HeaderText="Image">
                                <ItemTemplate>
                                    <asp:Image ID="Image1" runat="server" Height="97px" ImageUrl='<%# Eval("product_photo") %>' Width="87px" />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="quantity" HeaderText="Quantity" />
                            <asp:BoundField DataField="total" HeaderText="Total Amount" />
                            <asp:CommandField ShowEditButton="True" />
                            <asp:CommandField ShowDeleteButton="True" />
                        </Columns>
                    </asp:GridView>
                </asp:Panel>
            </td>
        </tr>
        <tr>
            <td>
                <asp:Panel ID="Panel2" runat="server" Height="70px" Visible="False">
                    NO CART ITEMS IN YOUR ACCOUNT<br />
                    <asp:HyperLink ID="HyperLink1" runat="server" ForeColor="#0066FF" NavigateUrl="~/userlanding.aspx">Back to Home</asp:HyperLink>
                    <br />
                </asp:Panel>
            </td>
            <%-- <td class="auto-style12">
                <asp:HyperLink ID="HyperLink1" runat="server" ForeColor="#0066FF" NavigateUrl="~/userlanding.aspx">Back to Home</asp:HyperLink>
            </td>--%>
        </tr>
        <tr>
            <td>
                <asp:Panel ID="Panel3" runat="server" Height="93px" Visible="False">
                    <asp:Button ID="Button1" CssClass="submit-button" runat="server" Text="CONFIRM ORDER" OnClick="Button1_Click" />
                    <br />
                    <br />
                </asp:Panel>
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>
