<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPageDescargador.Master" AutoEventWireup="true" CodeBehind="Descargador.aspx.cs" Inherits="DemianPieresSegundoParcial.Descargador" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <p>
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="id" DataSourceID="SqlDataSource1">
            <Columns>
                <asp:CommandField ShowSelectButton="True" />
                <asp:BoundField DataField="id" HeaderText="id" InsertVisible="False" ReadOnly="True" SortExpression="id" />
                <asp:BoundField DataField="nombreArchivo" HeaderText="nombreArchivo" SortExpression="nombreArchivo" />
                <asp:BoundField DataField="mail" HeaderText="mail" SortExpression="mail" />
            </Columns>
        </asp:GridView>
    </p>
    <p>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:conexion %>" DeleteCommand="DELETE FROM [Archivo] WHERE [id] = @id" InsertCommand="INSERT INTO [Archivo] ([nombreArchivo], [mail]) VALUES (@nombreArchivo, @mail)" SelectCommand="SELECT * FROM [Archivo]" UpdateCommand="UPDATE [Archivo] SET [nombreArchivo] = @nombreArchivo, [mail] = @mail WHERE [id] = @id">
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
    </p>
    <p>
        <asp:CustomValidator ID="CustomValidator1" runat="server" Display="Dynamic" ErrorMessage="Debe Seleccionar una archivo!!" ForeColor="#993333" OnServerValidate="CustomValidator1_ServerValidate" ValidateEmptyText="True">*</asp:CustomValidator>
    </p>
    <p>
        <br />
        <asp:Button ID="btnDescargar" runat="server" OnClick="btnDescargar_Click" Text="Descargar" />
    </p>
</asp:Content>
