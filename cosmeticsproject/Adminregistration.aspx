<%@ Page Title="" Language="C#" MasterPageFile="~/log.Master" AutoEventWireup="true" CodeBehind="Adminregistration.aspx.cs" Inherits="cosmeticsproject.Adminregistration" %>
<%--<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
       /* .auto-style6 {
            width: 100%;
            height: 496px;
        }
        .auto-style8 {
            width: 137px;
            height: 19px;
        }
        .auto-style9 {
            height: 19px;
        }
        .auto-style11 {
            width: 137px;
            height: 27px;
        }
        .auto-style20 {
            width: 137px;
            height: 26px;
        }
        .auto-style21 {
            height: 26px;
        }
        .auto-style22 {
            height: 27px;
        }
    .auto-style23 {
        width: 56px;
        height: 26px;
    }
    .auto-style24 {
        width: 56px;
        height: 27px;
    }
    .auto-style25 {
        width: 56px;
        height: 19px;
    }
    .auto-style26 {
        margin-left: 0;
    }*/
        .registration-table {
    width: 100%;
    max-width: 600px;
    margin: auto;
    border-collapse: collapse;
    font-family: 'Segoe UI', sans-serif;
}

.registration-table td {
    padding: 8px;
    vertical-align: middle;
}

    </style>
</asp:Content>--%>
<%--<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="cosmetic-registration">
             <div class="cosmetic-registration h2">
            <h2>Create Your Account</h2>
            </div>
          <table class="registration-table">
       
        <tr>
            <td class="auto-style23">&nbsp;</td>
            <td class="auto-style20">Name</td>
            <td class="auto-style21">
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBox1" ErrorMessage="Enter the name" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
            <td class="auto-style21">&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style23">&nbsp;</td>
            <td class="auto-style20">Email</td>
            <td class="auto-style21">
                <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBox2" ErrorMessage="Enter the Email" ForeColor="#FF3300"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="TextBox2" Display="Dynamic" ErrorMessage="Enter the valid emailaddress" ForeColor="#FF3300" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style23">&nbsp;</td>
            <td class="auto-style20">Phone_No</td>
            <td class="auto-style21">
                <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="TextBox3" ErrorMessage="Enter the phone no" ForeColor="#FF3300"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="TextBox3" ErrorMessage="Enter the valid phoneno" ForeColor="#FF3300" ValidationExpression="^[6-9]\d{9}$"></asp:RegularExpressionValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style23">&nbsp;</td>
            <td class="auto-style20">Address</td>
            <td class="auto-style21">
                <asp:TextBox ID="TextBox4" runat="server" TextMode="MultiLine" CssClass="auto-style26" Width="185px"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="TextBox4" ErrorMessage="Enter the Address" ForeColor="#FF3300"></asp:RequiredFieldValidator>
            </td>
            <td class="auto-style21">&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style23">&nbsp;</td>
            <td class="auto-style20">Username</td>
            <td class="auto-style21">
                <asp:TextBox ID="TextBox5" runat="server" Width="137px"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="TextBox5" Display="Dynamic" ErrorMessage="Enter the username" ForeColor="#FF3300"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style24"></td>
            <td class="auto-style11">Password</td>
            <td class="auto-style22">
                <asp:TextBox ID="TextBox6" runat="server" Width="132px"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="TextBox6" ErrorMessage="Enter the password" ForeColor="#FF3300"></asp:RequiredFieldValidator>
            </td>
        </tr>
      
        <tr>
            <td class="auto-style24">&nbsp;</td>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style22">
                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" CssClass="btn-register" Text="Register Now" />
            </td>
            <td class="auto-style22">&nbsp;</td>
        </tr>
    </table>
</asp:Content>--%>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .registration-container {
            max-width: 600px;
            margin: 40px auto;
            background-color: #fff;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
            font-family: 'Segoe UI', sans-serif;
        }

        .registration-container h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #b8860b;
        }

        .form-group {
            margin-bottom: 18px;
        }

        .form-control {
            width: 100%;
            border-radius: 6px;
        }

        .btn-register {
            background-color: #b8860b;
            border: none;
            color: white;
            padding: 10px 20px;
            width: 100%;
            border-radius: 6px;
        }

        .btn-register:hover {
            background-color: #a0760b;
        }

        .text-danger {
            font-size: 0.9em;
            color: red;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="registration-container">
        <h2>Create Your Admin Account</h2>

        <div class="form-group">
            <label for="TextBox1">Name</label>
            <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                ControlToValidate="TextBox1" CssClass="text-danger"
                ErrorMessage="Enter your name" Display="Dynamic" />
        </div>

        <div class="form-group">
            <label for="TextBox2">Email</label>
            <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control" />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                ControlToValidate="TextBox2" CssClass="text-danger"
                ErrorMessage="Enter your email" Display="Dynamic" />
            <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server"
                ControlToValidate="TextBox2" CssClass="text-danger"
                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                ErrorMessage="Enter a valid email address" Display="Dynamic" />
        </div>

        <div class="form-group">
            <label for="TextBox3">Phone Number</label>
            <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control" />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
                ControlToValidate="TextBox3" CssClass="text-danger"
                ErrorMessage="Enter your phone number" Display="Dynamic" />
            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"
                ControlToValidate="TextBox3" CssClass="text-danger"
                ValidationExpression="^[6-9]\d{9}$"
                ErrorMessage="Enter a valid phone number" Display="Dynamic" />
        </div>

        <div class="form-group">
            <label for="TextBox4">Address</label>
            <asp:TextBox ID="TextBox4" runat="server" TextMode="MultiLine" CssClass="form-control" Rows="3" />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server"
                ControlToValidate="TextBox4" CssClass="text-danger"
                ErrorMessage="Enter your address" Display="Dynamic" />
        </div>

        <div class="form-group">
            <label for="TextBox5">Username</label>
            <asp:TextBox ID="TextBox5" runat="server" CssClass="form-control" />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server"
                ControlToValidate="TextBox5" CssClass="text-danger"
                ErrorMessage="Enter a username" Display="Dynamic" />
        </div>

        <div class="form-group">
            <label for="TextBox6">Password</label>
            <asp:TextBox ID="TextBox6" runat="server" TextMode="Password" CssClass="form-control" />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server"
                ControlToValidate="TextBox6" CssClass="text-danger"
                ErrorMessage="Enter a password" Display="Dynamic" />
        </div>

        <asp:Button ID="Button1" runat="server" Text="Register Now"
            CssClass="btn btn-register" OnClick="Button1_Click" />
        <div class="footer-text">
        Login Your Account? <a href="Loginpage.aspx">Login</a>
    </div>
    </div>
</asp:Content>
