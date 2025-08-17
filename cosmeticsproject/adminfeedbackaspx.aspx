<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="adminfeedbackaspx.aspx.cs" Inherits="cosmeticsproject.adminfeedbackaspx" %>
<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
    <style>
        .feedback-container {
            max-width: 800px;
            margin: 40px auto;
            padding: 20px;
            border: 1px solid #ccc;
            border-radius: 8px;
            background-color: #fdfdfd;
            font-family: Arial, sans-serif;
        }

        .feedback-table {
            width: 100%;
            border-collapse: collapse;
        }

        .feedback-table th,
        .feedback-table td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
        }

        .feedback-table th {
            background-color: #f2f2f2;
            color: #333;
        }

        .feedback-table tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        .feedback-table tr:hover {
            background-color: #f1f1f1;
        }

        .replay-link {
            color: #0066cc;
            text-decoration: none;
        }

        .replay-link:hover {
            text-decoration: underline;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="feedback-container">
        <h2>Customer Feedback</h2>
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="feedback-table" GridLines="None">
            <Columns>
                <asp:BoundField DataField="User_id" HeaderText="User ID" />
                <asp:BoundField DataField="feedback_message" HeaderText="Feedback Message" />
                <asp:BoundField DataField="date" HeaderText="Feedback Date" />
                <asp:TemplateField HeaderText="Reply">
                    <ItemTemplate>
                        <asp:LinkButton ID="LinkButton1" runat="server" CssClass="replay-link"
                            CommandArgument='<%# Eval("feed_id") %>' OnCommand="LinkButton1_Command">
                            Reply Message
                        </asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>