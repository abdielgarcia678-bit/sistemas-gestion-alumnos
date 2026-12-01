<%@ Page Title="Búsqueda de Materias" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="busquedamaterias.aspx.vb" Inherits="PWA_AD2026.busquedamaterias" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <h2>Búsqueda de Materias</h2>
        
        <div class="card shadow-sm mb-4">
            <div class="card-body">
                <div class="d-flex gap-2 align-items-center">
                    <asp:Label ID="Label2" runat="server" Text="Búsqueda:" CssClass="fw-bold mb-0"></asp:Label>
                    <asp:TextBox ID="txtBusqueda" runat="server" CssClass="form-control" placeholder="Ingrese término..."></asp:TextBox>
                    <asp:Button ID="btnBuscar" runat="server" Text="Buscar" CssClass="btn btn-outline-primary" OnClick="btnBuscar_Click" />
                </div>
            </div>
        </div>

        <div class="card shadow-sm">
            <div class="card-body p-0">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="IDMATERIA" DataSourceID="SqlDataSource1" CssClass="table table-striped table-hover table-bordered mb-0" GridLines="None" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
                    <Columns>
                        <asp:CommandField ShowSelectButton="True" ControlStyle-CssClass="btn btn-sm btn-info text-white" />
                        <asp:BoundField DataField="IDMATERIA" HeaderText="ID" InsertVisible="False" ReadOnly="True" SortExpression="IDMATERIA" />
                        <asp:BoundField DataField="MATERIA" HeaderText="MATERIA" SortExpression="MATERIA" />
                        <asp:BoundField DataField="CLAVE" HeaderText="CLAVE" SortExpression="CLAVE" />
                        <asp:BoundField DataField="DOCENTE" HeaderText="DOCENTE" SortExpression="DOCENTE" />
                        <asp:BoundField DataField="IDCARRERA" HeaderText="ID CARRERA" SortExpression="IDCARRERA" />
                        <asp:BoundField DataField="CARRERA" HeaderText="CARRERA" SortExpression="CARRERA" />
                        <asp:BoundField DataField="ESTATUS" HeaderText="ESTATUS" ReadOnly="True" SortExpression="ESTATUS" />
                        <asp:BoundField DataField="FECHAACTUALIZACION" HeaderText="ÚLTIMA MODIFICACIÓN" ReadOnly="True" SortExpression="FECHAACTUALIZACION" DataFormatString="{0:dd/MM/yyyy HH:mm}" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:PWA_AD2026ConnectionString %>" SelectCommand="SPS_MATERIAS_BUSQUEDA" SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:ControlParameter ControlID="txtBusqueda" DefaultValue=" " Name="BUSQUEDA" PropertyName="Text" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>