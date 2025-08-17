<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Replaypage.aspx.cs" Inherits="cosmeticsproject.Replaypage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style>
        
        .feedback-container {
            max-width: 600px;
            margin: 50px auto;
            padding: 30px;
            background: #fff0f5;
            border: 1px solid #e0e0e0;
            border-radius: 10px;
            font-family: 'Segoe UI', sans-serif;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        .feedback-container h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #d81b60;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            font-weight: 600;
            display: block;
            margin-bottom: 5px;
        }

        .form-group textarea, .form-group input[type="text"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
            box-sizing: border-box;
        }
       .btn-reply {
            background-color: #d81b60;
            color: white;
            border: none;
            padding: 10px 25px;
            font-weight: bold;
            border-radius: 6px;
            cursor: pointer;
            float: right;
        }

        .btn-reply:hover {
            background-color: #ad1457;
        }
       
    </style>
</head>
<body>
    <form id="form1" runat="server">
        
            <div class="feedback-container">
        <h2>Reply to Feedback</h2>

        <div class="form-group">
            <label>To:</label>
            <asp:Label ID="lblUserName" runat="server"></asp:Label>
        </div>

        <div class="form-group">
            <label>Subject:</label>
            <asp:TextBox ID="txtsubject" runat="server" Rows="4" />
        </div>

        <div class="form-group">
            <label>Your Reply:</label>
            <asp:TextBox ID="txtReply" runat="server" TextMode="MultiLine" Rows="5" placeholder="Write your reply here..." />
            <asp:RequiredFieldValidator ID="rfvReply" runat="server" ControlToValidate="txtReply" ErrorMessage="Reply cannot be empty" ForeColor="Red" Display="Dynamic" />
        </div>
              <asp:Button ID="btnSubmit" runat="server" Text="Send Reply" CssClass="btn-reply" OnClick="btnSubmit_Click"/>
    </div>
        
    </form>
</body>
</html>
