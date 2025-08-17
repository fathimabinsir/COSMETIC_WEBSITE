<%@ Page Title="" Language="C#" MasterPageFile="~/Site4.Master" AutoEventWireup="true" CodeBehind="BillInvoice.aspx.cs" Inherits="cosmeticsproject.BillInvoice" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

</asp:Content>
<%--<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td class="auto-style3">INVOICE</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">Bill ID:</td>
            <td>
                <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td>&nbsp;</td>
            <td>Date:</td>
            <td>
                <asp:Label ID="Label3" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">Customer Name</td>
            <td>
                <asp:Label ID="Label2" runat="server" Text="Label"></asp:Label>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False">
                    <Columns>
                        <asp:BoundField DataField="product_name" HeaderText="Product Name" />
                        <asp:ImageField DataImageUrlField="product_photo" HeaderText="Image">
                        </asp:ImageField>
                        <asp:BoundField DataField="quantity" HeaderText="Quantity" />
                        <asp:BoundField DataField="total" HeaderText="Total" />
                    </Columns>
                </asp:GridView>
            </td>
            <td>&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>GRAND TOTAL</td>
            <td>&nbsp;</td>
            <td class="auto-style3">
                <asp:Label ID="Label4" runat="server" Text="Label"></asp:Label>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>
                <asp:Button ID="Button1" runat="server" Text="Button" />
            </td>
            <td>&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>
                <asp:Button ID="Button2" runat="server" Text="Button" />
            </td>
            <td>&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>--%>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <div class="container mt-5">
    
      <div class="text-center mb-4">
        
            <h2 class="fw-bold">INVOICE</h2>
        </div>

        <div class="row mb-3">
            <div class="col-md-6">
                <strong>Bill ID:</strong>
                <asp:Label ID="Label1" runat="server" CssClass="ms-2" />
            </div>
            <div class="col-md-6 text-end">
                <strong>Date:</strong>
                <asp:Label ID="Label3" runat="server" CssClass="ms-2" />
            </div>
        </div>

        <div class="mb-4">
            <strong>Customer Name:</strong>
            <asp:Label ID="Label2" runat="server" CssClass="ms-2" />
        </div>

        <div class="mb-4">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered text-center" Height="154px">
                <Columns>
                    <asp:BoundField DataField="product_name" HeaderText="Product Name" />
                    <asp:ImageField DataImageUrlField="product_photo" HeaderText="Image" ControlStyle-Height="60px" ControlStyle-Width="60px" />
                    <asp:BoundField DataField="quantity" HeaderText="Quantity" />
                    <asp:BoundField DataField="subtotal" HeaderText="subtotal"/>
                </Columns>
            </asp:GridView>
            
        </div>

        <div class="row mb-4">
            <div class="col-md-12 text-end">
                    <h5>&nbsp;</h5>
                    GRAND TOTAL:<asp:Label ID="Label4" runat="server" CssClass="ms-2 fw-bold text-primary" />
            </div>
        </div>
        <div style="display: flex; justify-content: space-between; align-items: center;">
                <div id="accountDiv" runat="server" visible="false">
                    <label for="ddlAccounts"><strong>Select Account:</strong></label>
                    <asp:DropDownList ID="ddlAccounts" runat="server" Width="250px">
                        <asp:ListItem Text="-- Select Account --" Value="" />
                    </asp:DropDownList>
                </div>

        <div class="text-center">
            <asp:Button ID="Button1" runat="server" Text="Confirm Payment" CssClass="btn btn-primary me-2" OnClick="Button1_Click" />
            <asp:Button ID="Button2" runat="server" Text="Enter Accound Details" CssClass="btn btn-secondary" OnClick="Button2_Click" />
            <asp:Button ID="Button3" runat="server" Text="Cancel Payment" CssClass="btn btn-primary me-2" OnClick="Button3_Click" />
        </div>
    </div>
</asp:Content>

