<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPageInicio.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="DemianPieresSegundoParcial.Login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:Panel ID="Panel1" runat="server">
        <asp:Label ID="Label1" runat="server" Text="Ingrese el mismo Mail registrado"></asp:Label>
        <br />
        <br />
        <asp:TextBox ID="txtMail" runat="server"></asp:TextBox>
        <br />
        <br />
        <asp:Button ID="btnLogin" runat="server" OnClick="btnLogin_Click" Text="Login" />
    </asp:Panel>
    <p>
        <br />
    </p>
</asp:Content>
