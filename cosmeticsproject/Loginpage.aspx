<%@ Page Title="" Language="C#" MasterPageFile="~/log.Master" AutoEventWireup="true" CodeBehind="Loginpage.aspx.cs" Inherits="cosmeticsproject.Loginpage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style2 {
            width: 280px;
        }
        .auto-style4 {
            width: 280px;
            height: 21px;
        }
        .auto-style6 {
            height: 21px;
        }
        .auto-style7 {
            width: 280px;
            height: 31px;
        }
        .auto-style9 {
            height: 31px;
        }
        .auto-style10 {
            width: 263px;
        }
        .auto-style11 {
            width: 263px;
            height: 31px;
        }
        .auto-style12 {
            width: 263px;
            height: 21px;
        }
        .auto-style13 {
            width: 275px;
        }
        .auto-style14 {
            width: 275px;
            height: 31px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
           <%-- <div class="login-container">
    <h2>Login to Your Beauty</h2>
    
      <div class="form-group">
        <label for="email">Username</label>
        <input type="text" id="Username" placeholder="enter the Username" required />
      </div>
      <div class="form-group">
        <label for="password">Password</label>
        <input type="password" id="password" placeholder="Enter your password" required />
      </div>
      <button class="login-btn" type="submit">Login</button>
    
    <div class="footer-text">
      Don’t have an account? <a href="Userregistration.aspx">Sign up</a>
    </div>
  </div>--%>
    <asp:Panel ID="pnlLogin" runat="server" CssClass="login-container">
    <h2>Login to Your Beauty</h2>
    
    <asp:Label ID="lblUsername" runat="server" AssociatedControlID="txtUsername" Text="Username"></asp:Label>
    <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control"></asp:TextBox><%--Placeholder="Enter your username"--%>
    <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername" 
        ErrorMessage="Username is required." ForeColor="Red" Display="Dynamic" />
      
    <br /><br />

   
    <asp:Label ID="lblPassword" runat="server" AssociatedControlID="txtPassword" Text="Password"></asp:Label>
    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password"> 
  </asp:TextBox>
    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" 
        ErrorMessage="Password is required." ForeColor="Red" Display="Dynamic" />
        
  <br /><br />
        
        <asp:Label ID="Label1" runat="server" ></asp:Label>
         <br /><%--<br />--%>
        
        
    <asp:Button ID="btnLogin" runat="server" CssClass="login-btn" Text="Login" OnClick="Button1_Click" />
       
    <div class="footer-text">
        Don’t have an account? <a href="Userregistration.aspx">Sign up</a>
    </div>
</asp:Panel>

     <%--<div class="w-full text-center p-t-55">
						<span class="txt2">
							Not a member? Sign up
                        <asp:LinkButton ID="LinkButton1" runat="server" CssClass="txt2 bo1" PostBackUrl="~/Adminregistration.aspx" OnClick="LinkButton1_Click">Admin</asp:LinkButton>&nbsp;
                        <asp:LinkButton ID="LinkButton2" runat="server" CssClass="txt2 bo1" PostBackUrl="~/Userregistration.aspx" OnClick="LinkButton2_Click">User</asp:LinkButton>
						</span>						
					</div>--%>
</asp:Content>
