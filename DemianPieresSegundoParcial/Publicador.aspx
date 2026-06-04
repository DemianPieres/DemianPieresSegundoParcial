<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPagePublicador.Master" AutoEventWireup="true" CodeBehind="Publicador.aspx.cs" Inherits="DemianPieresSegundoParcial.Publicador" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <p>
    <asp:TextBox ID="txtNombreArchivo" runat="server"></asp:TextBox>
</p>
<p>
    <asp:FileUpload ID="FileUpload1" runat="server" AllowMultiple="True" />
</p>
<p>
    <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Subir" />
</p>
<p>
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="id" DataSourceID="SqlDataSource1">
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
            <asp:BoundField DataField="id" HeaderText="id" InsertVisible="False" ReadOnly="True" SortExpression="id" />
            <asp:BoundField DataField="nombreArchivo" HeaderText="nombreArchivo" SortExpression="nombreArchivo" />
            <asp:BoundField DataField="mail" HeaderText="mail" SortExpression="mail" />
        </Columns>
    </asp:GridView>
</p>
<p>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:conexion %>" DeleteCommand="DELETE FROM [Archivo] WHERE [id] = @id" InsertCommand="INSERT INTO [Archivo] ([nombreArchivo], [mail]) VALUES (@nombreArchivo, @mail)" ProviderName="<%$ ConnectionStrings:conexion.ProviderName %>" SelectCommand="SELECT * FROM [Archivo]" UpdateCommand="UPDATE [Archivo] SET [nombreArchivo] = @nombreArchivo, [mail] = @mail WHERE [id] = @id">
        <DeleteParameters>
            <asp:Parameter Name="id" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="nombreArchivo" Type="String" />
            <asp:Parameter Name="mail" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="nombreArchivo" Type="String" />
            <asp:Parameter Name="mail" Type="String" />
            <asp:Parameter Name="id" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
    <br />
</p>
</asp:Content>
