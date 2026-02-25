<%@ Page Title="Calculator" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Calculator.aspx.cs"
    Inherits="WebApplication2.Calculator" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="card">
        <h2 style="text-align:center;">Simple Calculator</h2>

        <asp:Label ID="lblCalcMessage" runat="server"
            CssClass="error" Visible="false"></asp:Label>

        <div class="form-row">
            <label>Number 1</label>
            <asp:TextBox ID="txtNumber1" runat="server"></asp:TextBox>
        </div>

        <div class="form-row">
            <label>Number 2</label>
            <asp:TextBox ID="txtNumber2" runat="server"></asp:TextBox>
        </div>

        <div style="text-align:center; margin-top:10px;">
            <asp:Button ID="btnAdd" runat="server"
                CssClass="btn" Text="Add"
                OnClick="Operation_Click" CommandArgument="Add" />

            <asp:Button ID="btnSubtract" runat="server"
                CssClass="btn" Text="Subtract"
                OnClick="Operation_Click" CommandArgument="Subtract" />

            <asp:Button ID="btnMultiply" runat="server"
                CssClass="btn" Text="Multiply"
                OnClick="Operation_Click" CommandArgument="Multiply" />

            <asp:Button ID="btnDivide" runat="server"
                CssClass="btn" Text="Divide"
                OnClick="Operation_Click" CommandArgument="Divide" />
        </div>

        <asp:Label ID="lblResult" runat="server"
            CssClass="result"></asp:Label>

    </div>

</asp:Content>