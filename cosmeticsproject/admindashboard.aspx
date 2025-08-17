<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="admindashboard.aspx.cs" Inherits="cosmeticsproject.WebForm1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }

        .auto-style4 {
            height: 23px;
        }

        .auto-style5 {
            width: 1009px;
            height: 131px;
        }

        .auto-style14 {
            width: 335px;
            height: 26px;
        }

        .auto-style15 {
            width: 336px;
            height: 26px;
        }

        .auto-style17 {
            width: 335px;
            height: 27px;
        }

        .auto-style19 {
            width: 336px;
            height: 27px;
        }

        .auto-style20 {
            height: 26px;
        }

        .auto-style21 {
            width: 995px;
        }

        .auto-style26 {
            width: 331px;
        }

        .auto-style27 {
            width: 331px;
            height: 29px;
        }

        .auto-style28 {
            height: 62px;
        }

        .auto-style29 {
            width: 288px;
        }

        .auto-style32 {
            width: 354px;
        }

        .auto-style33 {
            margin-left: 0px;
        }

        .auto-style34 {
            width: 100%;
            height: 334px;
        }

        .auto-style35 {
            width: 144px;
        }
        .center-panel
        {
            margin: 0 auto;
            width: fit-content;
            text-align: center;
        }
    </style>


   
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


    <asp:Panel ID="Panel2" runat="server" BorderStyle="None" Height="329px" CssClass="center-panel">
        <table class="auto-style21">
            <tr>
                <td class="auto-style26">&nbsp;</td>
                <td class="auto-style26">
                    <h3>
                        <b><asp:Label ID="Label1" runat="server" Text="CATEGORY"></asp:Label></b></h3>
                </td>
                <td class="auto-style26">&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style26">&nbsp;</td>
                <td class="auto-style26">
                    <asp:DataList ID="DataList1" runat="server" RepeatDirection="Horizontal" CellPadding="15" CellSpacing="15">
                        <ItemTemplate>
                            <table class="auto-style1">
                                <tr>
                                    <td>
                                        <asp:ImageButton ID="ImageButton1" runat="server" Height="130px" ImageUrl='<%# Eval("Category_image") %>' Width="134px" />
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <asp:Label ID="Label2" runat="server" Text='<%# Eval("Category_name") %>'></asp:Label>
                                    </td>
                                </tr>
                            </table>
                        </ItemTemplate>
                        <SeparatorStyle Font-Bold="False" Font-Italic="False" Font-Names="Arial" Font-Overline="False" Font-Strikeout="False" Font-Underline="False" />
                    </asp:DataList>
                </td>
                <td class="auto-style26">&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style26">&nbsp;</td>
                <td class="auto-style26">&nbsp;</td>
                <td class="auto-style26">&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style27"></td>
                <td class="auto-style27">
                    <asp:Button ID="Button3" runat="server" OnClick="Button3_Click" Text="ADD CATEGORY" />&nbsp
                                                <asp:Button ID="Button4" runat="server" Text="EDIT CATEGORY" Width="160px" OnClick="Button4_Click" />
                </td>
                <td class="auto-style27"></td>
            </tr>

        </table>
    </asp:Panel>
    <asp:Panel ID="Panel3" runat="server" Height="415px" Visible="False" CssClass="center-panel">
        <table class="auto-style34">
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style29">CATEGORY_NAME</td>
                <td>
                    <asp:TextBox ID="TextBox1" runat="server" Width="203px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBox1" ErrorMessage="Enter the category name" ForeColor="#FF3300"></asp:RequiredFieldValidator>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style29">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style29">IMAGE</td>
                <td>
                    <asp:FileUpload ID="FileUpload1" runat="server" />
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="FileUpload1" ErrorMessage="Enter the catrgory photo" ForeColor="#FF3300"></asp:RequiredFieldValidator>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style29">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style29">DESCRIPTION</td>
                <td>
                    <asp:TextBox ID="TextBox2" runat="server" TextMode="MultiLine" Width="206px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="TextBox2" ErrorMessage="Enter the category description" ForeColor="#FF3300"></asp:RequiredFieldValidator>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style29">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style29">&nbsp;</td>
                <td>
                    <asp:Button ID="Button5" runat="server" Height="39px" OnClick="Button5_Click" Text="ADD" Width="118px" />
                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                <asp:Button ID="Button6" runat="server" Height="38px" Text="CANCEL" Width="86px" OnClick="Button6_Click" />
                </td>
                <td>&nbsp;</td>
            </tr>
        </table>
    </asp:Panel>

    <asp:Panel ID="Panel4" runat="server" Height="620px" Visible="False" CssClass="center-panel">
        <table class="auto-style1">
            <tr>
                <td class="auto-style35">&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style35">&nbsp;</td>
                <td class="auto-style32">&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style35">&nbsp;</td>
                <td class="auto-style32">
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="auto-style33" DataKeyNames="Category_id" Height="281px" OnRowCancelingEdit="GridView1_RowCancelingEdit" OnRowEditing="GridView1_RowEditing" OnRowUpdating="GridView1_RowUpdating" Width="808px">
                        <Columns>
                            <asp:BoundField DataField="Category_name" HeaderText="Category Name" />
                            <asp:TemplateField HeaderText="Category_image">
                                <EditItemTemplate>
                                    <asp:FileUpload ID="FileUpload2" runat="server" />
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Image ID="Image1" runat="server" Height="76px" ImageUrl='<%# Eval("Category_image") %>' Width="73px" />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="Category_description" HeaderText="Description" />
                            <asp:BoundField DataField="Category_status" HeaderText="Status" />
                            <asp:CommandField HeaderText="Edit" ShowEditButton="True" />
                        </Columns>
                    </asp:GridView>
                </td>
                <td>&nbsp;</td>
            </tr>
        </table>
    </asp:Panel>

</asp:Content>
