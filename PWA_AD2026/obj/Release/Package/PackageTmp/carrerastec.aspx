<%@ Page Title="Carreras" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="carrerastec.aspx.vb" Inherits="PWA_AD2026.carrerastec" %>

<script runat="server">
    Protected Sub Btnnuevo_Click(sender As Object, e As EventArgs)
        Response.Redirect("carrerastecregistro.aspx")
    End Sub
</script>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h2>Listado de Carreras</h2>
            <asp:Button ID="Btnnuevo" runat="server" Text="+ Nuevo Registro" CssClass="btn btn-primary" OnClick="Btnnuevo_Click" />
        </div>

        <div class="card shadow-sm">
            <div class="card-body p-0">
                <asp:GridView ID="GridView1" runat="server" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="idcarrera" DataSourceID="SqlDataSource1" CssClass="table table-striped table-hover table-bordered mb-0" GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="idcarrera" HeaderText="ID" ReadOnly="True" SortExpression="idcarrera" />
                        <asp:BoundField DataField="Carrera" HeaderText="Carrera" SortExpression="Carrera" />
                        <asp:BoundField DataField="abreviacion" HeaderText="Abreviación" SortExpression="abreviacion" />
                        <asp:CheckBoxField DataField="estatus" HeaderText="Estatus" SortExpression="estatus" ReadOnly="True" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
        ConnectionString="<%$ ConnectionStrings:PWA_AD2026ConnectionString %>" 
        SelectCommand="SPS_CARRERASTEC" 
        SelectCommandType="StoredProcedure">
    </asp:SqlDataSource>
</asp:Content>