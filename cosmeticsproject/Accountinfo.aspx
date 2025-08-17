<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Accountinfo.aspx.cs" Inherits="cosmeticsproject.Accountinfo" %>





<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add Bank Account</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            background-color: #fff0f5;
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            padding: 0;
        }

        .success-container {
            max-width: 600px;
            margin: 100px auto;
            background-color: #fff;
            padding: 40px;
            border-radius: 15px;
            text-align:center;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
            border-top: 8px solid #e91e63;
        }
         .success-title {
            font-size: 28px;
            font-weight: bold;
            color: #333;
            margin-bottom: 15px;
        }
         .mb-3{
             text-align:left;
         }
        </style>
</head>
<body>
    <form id="form1" runat="server">
         <div class="success-container">
            <h2 class="success-title">Add Bank Account</h2>

            <asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="text-danger" />

            <div class="mb-3">
                <label for="txtAccountNumber" class="form-label">Account Number</label>
                <asp:TextBox ID="txtAccountNumber" runat="server" CssClass="form-control" />
                <asp:RequiredFieldValidator ID="rfvAccountNumber" runat="server" 
                    ControlToValidate="txtAccountNumber" ErrorMessage="Account number is required" 
                    CssClass="text-danger" Display="Dynamic" />
            </div>

            <div class="mb-3">
                <label for="ddlAccountType" class="form-label">Account Type</label>
                <asp:DropDownList ID="ddlAccountType" runat="server" CssClass="form-select">
                    <asp:ListItem Text="-- Select Account Type --" Value="" />
                    <asp:ListItem Text="Savings" Value="Savings" />
                    <asp:ListItem Text="Checking" Value="Checking" />
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvAccountType" runat="server" 
                    ControlToValidate="ddlAccountType" InitialValue="" 
                    ErrorMessage="Please select an account type" CssClass="text-danger" Display="Dynamic" />
            </div>

            <asp:Button ID="btnAddAccount" runat="server" Text="Add Account" 
                        CssClass="btn btn-primary" OnClick="btnAddAccount_Click" OnClientClick="return fn_confirm()" />

            <asp:Label ID="lblMessage" runat="server" CssClass="mt-3 d-block text-success" />
        </div>
    </form>
    <script type="text/javascript">
        function fn_confirm() {
            var accNo = document.getElementById('<%= txtAccountNumber.ClientID %>').value;
            if (accNo.length == 12) {
                return confirm("Are you sure to proceed ?")
            } else if (accNo.length == 0) {
                alert("Account Number is required");
                return false;
            }
            else {
                alert("Account number must contain 12 digit")
                return false;
            }
        }
    </script>
</body>
</html>

