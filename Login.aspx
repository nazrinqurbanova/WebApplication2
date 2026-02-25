<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Login.aspx.cs"
    Inherits="WebApplication2.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="card">
        <h2 style="text-align:center;">Login</h2>

        <asp:Label ID="lblMessage" runat="server"
            CssClass="error" Visible="false"></asp:Label>

        <div class="form-row">
            <label>Username</label>
            <asp:TextBox ID="txtUsername" runat="server"></asp:TextBox>
        </div>

        <div class="form-row">
            <label>Password</label>
            <asp:TextBox ID="txtPassword" runat="server"
                TextMode="Password"></asp:TextBox>
        </div>

        <div style="text-align:center; margin-top:10px;">
            <asp:Button ID="btnLogin" runat="server"
                CssClass="btn" Text="Login"
                OnClick="btnLogin_Click" />
        </div>
    </div>

</asp:Content>