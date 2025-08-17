<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="sucesspage.aspx.cs" Inherits="cosmeticsproject.sucesspage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Order Success - Your Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
   <%-- <style>
        .success-container {
            text-align: center;
            padding: 50px;
        }
        .checkmark {
            font-size: 60px;
            color: green;
        }
    </style>--%>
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
            text-align: center;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
            border-top: 8px solid #e91e63;
        }

        .success-icon {
            font-size: 60px;
            color: #e91e63;
            margin-bottom: 20px;
        }

        .success-title {
            font-size: 28px;
            font-weight: bold;
            color: #333;
            margin-bottom: 15px;
        }

        .success-message {
            font-size: 16px;
            color: #666;
            margin-bottom: 30px;
        }

        .home-button {
            background-color: #e91e63;
            color: #fff;
            padding: 12px 28px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            text-decoration: none;
        }

        .home-button:hover {
            background-color: #d81b60;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container success-container">
             <div class="success-icon">✔️</div>
            <%--<div class="checkmark">✔️</div>--%>
            <h2>Thank you for your purchase!</h2>
            <p>Your order has been placed successfully.</p>
            <asp:Button ID="btnHome" runat="server" CssClass="btn btn-primary mt-4" Text="Go to Home Page" OnClick="btnHome_Click" />
        </div>
    </form>
</body>
</html>












