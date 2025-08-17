<%@ Page Title="" Language="C#" MasterPageFile="~/Site4.Master" AutoEventWireup="true" CodeBehind="productviewdisplay.aspx.cs" Inherits="cosmeticsproject.WebForm2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <!-- Include Bootstrap CSS if not already included in Site1.Master -->
    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet" />
    <style type="text/css">
        .auto-style1 {
           /* left: -15px;
            top: -12px;*/
           flex:1;
           max-width:400px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-4">
        <div class="row">
            <!-- Left: Image -->
            <div class="auto-style1">
                <asp:Image ID="Image1" runat="server" CssClass="img-fluid" AlternateText="Product Image" />
            </div>

            <!-- Right: Product Info & Actions -->
            <div class="col-md-6">
                <h2><asp:Label ID="Label1" runat="server" Text="Product Name"></asp:Label></h2>
                <p>₹<asp:Label ID="Label2" runat="server" Text="Short Description"></asp:Label></p>
                <p><asp:Label ID="Label3" runat="server" Text="Price"></asp:Label></p>

                <div class="form-group">
                    <label for="TextBox1">Quantity:</label>
                    <asp:TextBox ID="TextBox1" runat="server" TextMode="Number" CssClass="form-control" Width="100px" OnTextChanged="TextBox1_TextChanged" AutoPostBack="True" />
                </div>

                <div class="mb-3">
                    <asp:Label ID="Label4" runat="server" Visible="False"></asp:Label><br />
                </div>

                <!-- Action Buttons -->
                <div class="btn-group" role="group">
                    <asp:Button ID="Button1" runat="server" Text="Add to Cart" CssClass="btn btn-primary" OnClick="Button1_Click" />
                    <asp:Button ID="Button2" runat="server" Text="View Cart " CssClass="btn btn-success" OnClick="Button2_Click" />
                    <asp:Button ID="Button3" runat="server" Text="Back" CssClass="btn btn-secondary" OnClick="Button3_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>
