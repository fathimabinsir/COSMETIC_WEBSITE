<%@ Page Title="" Language="C#" MasterPageFile="~/log.Master" AutoEventWireup="true" CodeBehind="Userregistration.aspx.cs" Inherits="cosmeticsproject.a" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .registration-container {
            max-width: 600px;
            margin: 40px auto;
            background-color: #fff;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
            font-family: 'Segoe UI', sans-serif;
        }

        .reg {
            text-align: center;
            margin-bottom: 25px;
            color: #b8860b;
        }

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

            .registration-table input[type="text"],
            .registration-table input[type="password"],
            .registration-table textarea,
            .registration-table select {
                width: 100%;
                padding: 6px 10px;
                border: 1px solid #ccc;
                border-radius: 5px;
                font-size: 14px;
            }

            .registration-table .label {
                width: 30%;
                font-weight: 500;
                text-align: right;
                padding-right: 10px;
                color: #333;
            }

            .registration-table .field {
                width: 50%;
            }

            .registration-table .validation {
                width: 20%;
                color: #d9534f;
                font-size: 12px;
            }

        .btn-register {
            background-color: #e91e63;
            color: white;
            padding: 10px 20px;
            font-weight: bold;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

            .btn-register:hover {
                background-color: #c2185b;
            }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="registration-container">
        <h2 class="reg">Create Your Account</h2>
        <table class="registration-table">
            <tr>
                <td class="label">Name</td>
                <td class="field">
                    <asp:TextBox ID="TextBox1" runat="server" />
                </td>
                <td class="validation">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                        ControlToValidate="TextBox1" ErrorMessage="*" Display="Dynamic" ForeColor="#FF3300" />
                </td>
            </tr>
            <tr>
                <td class="label">Phone No</td>
                <td class="field">
                    <asp:TextBox ID="TextBox2" runat="server" />
                </td>
                <td class="validation">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                        ControlToValidate="TextBox2" ErrorMessage="*" Display="Dynamic" ForeColor="#FF3300" />
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"
                        ControlToValidate="TextBox2" ErrorMessage="Invalid" ValidationExpression="^[6-9]\d{9}$"
                        Display="Dynamic" ForeColor="#FF3300" />
                </td>
            </tr>
            <tr>
                <td class="label">Email</td>
                <td class="field">
                    <asp:TextBox ID="TextBox3" runat="server" />
                </td>
                <td class="validation">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
                        ControlToValidate="TextBox3" ErrorMessage="*" Display="Dynamic" ForeColor="#FF3300" />
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server"
                        ControlToValidate="TextBox3" ErrorMessage="Invalid"
                        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                        Display="Dynamic" ForeColor="#FF3300" />
                </td>
            </tr>
            <tr>
                <td class="label">Address</td>
                <td class="field">
                    <asp:TextBox ID="TextBox4" runat="server" TextMode="MultiLine" Rows="3" />
                </td>
                <td class="validation">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server"
                        ControlToValidate="TextBox4" ErrorMessage="*" Display="Dynamic" ForeColor="#FF3300" />
                </td>
            </tr>
            <tr>
                <td class="label">District</td>
                <td class="field">
                    <asp:DropDownList ID="DropDownList1" runat="server">
                        <asp:ListItem Value="0">--select--</asp:ListItem>
                        <asp:ListItem>Thissur</asp:ListItem>
                        <asp:ListItem>Alappuzha</asp:ListItem>
                        <asp:ListItem>Thiruvanandapuram</asp:ListItem>
                        <asp:ListItem>Kollam</asp:ListItem>
                        <asp:ListItem>Pathanamthitta</asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td class="validation">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server"
                        ControlToValidate="DropDownList1" InitialValue="0" ErrorMessage="*" Display="Dynamic"
                        ForeColor="#FF3300" />
                </td>
            </tr>
            <tr>
                <td class="label">Pincode</td>
                <td class="field">
                    <asp:TextBox ID="TextBox5" runat="server" />
                </td>
                <td class="validation">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server"
                        ControlToValidate="TextBox5" ErrorMessage="*" Display="Dynamic" ForeColor="#FF3300" />
                </td>
            </tr>
            <tr>
                <td class="label">Username</td>
                <td class="field">
                    <asp:TextBox ID="TextBox6" runat="server" />
                </td>
                <td class="validation">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server"
                        ControlToValidate="TextBox6" ErrorMessage="*" Display="Dynamic" ForeColor="#FF3300" />
                </td>
            </tr>
            <tr>
                <td class="label">Password</td>
                <td class="field">
                    <asp:TextBox ID="TextBox7" runat="server" TextMode="Password" />
                </td>
                <td class="validation">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server"
                        ControlToValidate="TextBox7" ErrorMessage="*" Display="Dynamic" ForeColor="#FF3300" />
                </td>
            </tr>
            <tr>
                <td class="label">Confirm Password</td>
                <td class="field">
                    <asp:TextBox ID="TextBox8" runat="server" TextMode="Password" />
                </td>
                <td class="validation">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server"
                        ControlToValidate="TextBox8" ErrorMessage="*" Display="Dynamic" ForeColor="#FF3300" />
                    <asp:CompareValidator ID="CompareValidator1" runat="server"
                        ControlToValidate="TextBox8" ControlToCompare="TextBox7"
                        ErrorMessage="Mismatch" Display="Dynamic" ForeColor="#FF3300" />
                </td>
            </tr>
            <tr>
                <td></td>
                <td>
                    <asp:Button ID="Button1" runat="server" Text="Register Now"
                        OnClick="Button1_Click" CssClass="btn-register" />
                </td>
                <td></td>
            </tr>
        </table>
         <div class="footer-text">
        Login Your Account? <a href="Loginpage.aspx">Login</a>
    </div>
    </div>
</asp:Content>

