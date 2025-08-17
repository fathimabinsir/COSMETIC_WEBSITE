<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Feedback.aspx.cs" Inherits="cosmeticsproject.Feedback" %>

<%--<!DOCTYPE html>--%>

<%--<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Reply to Feedback</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f2f5;
            padding: 50px;
        }
        .email-container {
            background-color: #ffffff;
            padding: 30px;
            max-width: 600px;
            margin: auto;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-label {
            font-weight: bold;
            display: block;
            margin-bottom: 8px;
        }
        .readonly-label {
            padding: 10px;
            background-color: #f8f9fa;
            border: 1px solid #ddd;
            border-radius: 5px;
            color: #333;
        }
          input[type="text"], textarea {
            width: 100%;
            padding: 10px;
            font-size: 14px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
        }
        textarea {
            height: 150px;
            resize: vertical;
        }
        .send-button {
            background-color: #007bff;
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
</head>
<body>
    <form id="form1" runat="server">
        <div class="email-container">
            <h2>Reply to Feedback</h2>

            <div class="form-group">
                <span class="form-label">To:</span>
                <asp:Label ID="lblTo" runat="server" CssClass="readonly-label" Text="customer@example.com"></asp:Label>
           </div>
             <div class="form-group">
                <label for="txtSubject" class="form-label">Subject:</label>
                <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="txtBody" class="form-label">Reply Message:</label>
                <asp:TextBox ID="txtBody" runat="server" TextMode="MultiLine" CssClass="form-control"></asp:TextBox>
            </div>

            <asp:Button ID="btnSend" runat="server" Text="Send" CssClass="send-button" />
        </div>
    </form>
</body>
</html>--%>


<%--<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Feedback Form</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f2f5;
            padding: 50px;
        }

        .form-container {
            background-color: #fff;
            max-width: 600px;
            margin: auto;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
        }

        .form-title {
            text-align: center;
            margin-bottom: 30px;
            color: #333;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-label {
            display: block;
            font-weight: bold;
            margin-bottom: 8px;
        }

        input[type="text"],
        input[type="email"],
        textarea {
            width: 100%;
            padding: 10px;
            font-size: 14px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
        }

        textarea {
            height: 120px;
            resize: vertical;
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

        .submit-button:hover {
            background-color: #218838;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="form-container">
            <h2 class="form-title">Customer Feedback Form</h2>

            <div class="form-group">
                <label for="txtName" class="form-label">Name:</label>
                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" />
            </div>

            <div class="form-group">
                <label for="txtEmail" class="form-label">Email:</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" />
            </div>

            <div class="form-group">
                <label for="txtSubject" class="form-label">Subject:</label>
                <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" />
            </div>

            <div class="form-group">
                <label for="txtMessage" class="form-label">Feedback Message:</label>
                <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" CssClass="form-control" />
            </div>

            <asp:Button ID="btnSubmit" runat="server" Text="Submit Feedback" CssClass="submit-button" />
        </div>
    </form>
</body>
</html>--%>


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Cosmetics - Customer Feedback</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #fff0f5;
            padding: 50px;
            margin: 0;
        }

        .form-container {
            background-color: #ffffff;
            max-width: 700px;
            margin: auto;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
            border-top: 10px solid #e91e63;
        }

        .form-title {
            text-align: center;
            font-size: 28px;
            font-weight: 600;
            color: #e91e63;
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-label {
            display: block;
            font-weight: 600;
            color: #555;
            margin-bottom: 8px;
        }

        input[type="text"],
        input[type="email"],
        textarea {
            width: 100%;
            padding: 12px;
            font-size: 15px;
            border: 1px solid #ddd;
            border-radius: 8px;
            box-sizing: border-box;
            transition: border-color 0.3s ease-in-out;
        }

        input[type="text"]:focus,
        input[type="email"]:focus,
        textarea:focus {
            border-color: #e91e63;
            outline: none;
        }

        textarea {
            height: 140px;
            resize: vertical;
        }

        .submit-button {
            background-color: #e91e63;
            color: white;
            padding: 14px 28px;
            font-size: 16px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            width: 100%;
            font-weight: bold;
        }

        .submit-button:hover {
            background-color: #d81b60;
        }

        .footer-note {
            text-align: center;
            font-size: 13px;
            color: #999;
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="form-container">
            <h2 class="form-title">We Value Your Feedback</h2>

           <%-- <div class="form-group">
                <label for="txtName" class="form-label">Full Name</label>
                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" />
            </div>--%>

            <div class="form-group">
                <label for="txtEmail" class="form-label">Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" />
            </div>

           <%-- <div class="form-group">
                <label for="txtSubject" class="form-label">Subject</label>
                <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" />
            </div>--%>

            <div class="form-group">
                <label for="txtMessage" class="form-label">Your Message</label>
                <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" CssClass="form-control" />
            </div>

            <asp:Button ID="btnSubmit" runat="server" Text="Send Feedback" CssClass="submit-button" OnClick="btnSubmit_Click"/>
            <br /><br />
            <div class="form-group">
              <asp:Label ID="Label1" runat="server"></asp:Label>
               </div>
            <div class="footer-note">
                Thank you for helping us improve our products & services 💖
            </div>
           
        </div>
    </form>
</body>
</html>

