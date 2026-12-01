<%@ Page Title="Materias" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="materias.aspx.vb" Inherits="PWA_AD2026.materias" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h2>Listado de Materias</h2>
            <asp:Button ID="btnNuevo" runat="server" Text="+ Nuevo Registro" CssClass="btn btn-primary" OnClick="btnNuevo_Click" />
        </div>

        <div class="card shadow-sm">
            <div class="card-body p-0">
                <asp:GridView ID="GridView1" runat="server" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="IDMATERIA" DataSourceID="SqlDataSource1" CssClass="table table-striped table-hover table-bordered mb-0" GridLines="None" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
                    <Columns>
                        <asp:CommandField ShowSelectButton="True" ControlStyle-CssClass="btn btn-sm btn-info text-white" />
                        <asp:CommandField ShowEditButton="True" ControlStyle-CssClass="btn btn-sm btn-warning text-white" />
                        <asp:TemplateField ShowHeader="False">
                            <ItemTemplate>
                                <asp:LinkButton ID="lnkEliminar" OnClientClick="return confirm('¿Desea eliminar el registro?');" runat="server" CausesValidation="False" CommandName="Delete" Text="Eliminar" CssClass="btn btn-sm btn-danger"></asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="IDMATERIA" HeaderText="ID" InsertVisible="False" ReadOnly="True" SortExpression="IDMATERIA" />
                        <asp:BoundField DataField="MATERIA" HeaderText="MATERIA" SortExpression="MATERIA" />
                        <asp:BoundField DataField="CLAVE" HeaderText="CLAVE" SortExpression="CLAVE" />
                        <asp:BoundField DataField="DOCENTE" HeaderText="DOCENTE" SortExpression="DOCENTE" />
                        <asp:BoundField DataField="IDCARRERA" HeaderText="ID CARRERA" SortExpression="IDCARRERA" />
                        <asp:CheckBoxField DataField="ESTATUS" HeaderText="ESTATUS" SortExpression="ESTATUS" ReadOnly="True" />
                        
         
                        <asp:BoundField DataField="FECHAACTUALIZACION" HeaderText="ÚLTIMA MODIFICACIÓN" ReadOnly="True" SortExpression="FECHAACTUALIZACION" DataFormatString="{0:dd/MM/yyyy HH:mm}" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:PWA_AD2026ConnectionString %>" DeleteCommand="SPD_MATERIAS" DeleteCommandType="StoredProcedure" SelectCommand="SPS_MATERIAS" SelectCommandType="StoredProcedure" UpdateCommand="SPU_MATERIAS" UpdateCommandType="StoredProcedure">
        <DeleteParameters>
            <asp:Parameter Name="IDMATERIA" Type="Int32" />
        </DeleteParameters>
        <UpdateParameters>
            <asp:Parameter Name="IDMATERIA" Type="Int32" />
            <asp:Parameter Name="MATERIA" Type="String" />
            <asp:Parameter Name="CLAVE" Type="String" />
            <asp:Parameter Name="DOCENTE" Type="String" />
            <asp:Parameter Name="IDCARRERA" Type="Int32" />
            <asp:Parameter Name="ESTATUS" Type="Boolean" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>