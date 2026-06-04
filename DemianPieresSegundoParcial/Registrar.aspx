<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPageInicio.Master" AutoEventWireup="true" CodeBehind="Registrar.aspx.cs" Inherits="DemianPieresSegundoParcial.Registrar" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <p>
        <asp:Label ID="Label1" runat="server" Text="Ingrese Email en Formato Correcto"></asp:Label>
    </p>
    <p>
        <asp:TextBox ID="txtMail" runat="server"></asp:TextBox>
    </p>
    <p>
        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtMail" ErrorMessage="El Mail es Invalido" ForeColor="#993333" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
    </p>
    <p>
        <asp:Label ID="Label2" runat="server" Text="Seleccione en que tipo de usuario quiere hacer la prueba"></asp:Label>
    </p>
    <p>
        <asp:DropDownList ID="ddlTipoUsuario" runat="server" Height="16px" Width="123px">
            <asp:ListItem>Publicador</asp:ListItem>
            <asp:ListItem>Descargador</asp:ListItem>
        </asp:DropDownList>
    </p>
    <p>
        <asp:Label ID="Label3" runat="server" Text="Color fondo"></asp:Label>
    </p>
    <p>
        <asp:DropDownList ID="ddlColor" runat="server">
            <asp:ListItem>Cookie1</asp:ListItem>
            <asp:ListItem>Cookie2</asp:ListItem>
            <asp:ListItem>ColorBlancoCookie</asp:ListItem>
            <asp:ListItem>IdiomaCookie</asp:ListItem>
        </asp:DropDownList>
    </p>
    <p>
        <asp:Button ID="btnRegistrar" runat="server" OnClick="btnRegistrar_Click" Text="Registrar" />
    </p>
</asp:Content>
