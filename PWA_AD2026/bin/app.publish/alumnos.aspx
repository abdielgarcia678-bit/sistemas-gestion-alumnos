<%@ Page Title="Alumnos" Language="vb" AutoEventWireup="false" 
MasterPageFile="~/Site.Master" CodeBehind="alumnos.aspx.vb" 
Inherits="PWA_AD2026.alumnos" %> 
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server"> 
    <asp:Label ID="Label1" runat="server" Text="Guadalupe 
Geronimo"></asp:Label> 
    <hr /> 
    <asp:Label ID="Label2" runat="server" Text="Busqueda:"></asp:Label> 
    <asp:TextBox ID="txtBusqueda" runat="server" Width ="400px"></asp:TextBox> 
    <asp:Button ID="btnBuscar" runat="server" Text="Buscar" CssClass ="btn btn
primary" /> 
    <br /> 
    <br /> 
  <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="NUMEROCONTROL" DataSourceID="SqlDataSource1" CssClass="table table-striped table-hover table-bordered mb-0" GridLines="None">
    <Columns>
        <asp:BoundField DataField="NUMEROCONTROL" HeaderText="No. CONTROL" ReadOnly="True" SortExpression="NUMEROCONTROL" />
        <asp:BoundField DataField="NOMBRE" HeaderText="NOMBRE" ReadOnly="True" SortExpression="NOMBRE" />
        <asp:BoundField DataField="APELLIDOPATERNO" HeaderText="APELLIDO PATERNO" SortExpression="APELLIDOPATERNO" />
        <asp:BoundField DataField="APELLIDOMATERNO" HeaderText="APELLIDO MATERNO" SortExpression="APELLIDOMATERNO" />
        <asp:BoundField DataField="CARRERA" HeaderText="CARRERA" SortExpression="CARRERA" />
        <asp:BoundField DataField="ESTATUS" HeaderText="ESTATUS" ReadOnly="True" SortExpression="ESTATUS" />
    </Columns>
</asp:GridView>
    <br /> 
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:PWA_AD2026ConnectionString %>" SelectCommand="SPS_ALUMNOS_BUSQUEDA" 
SelectCommandType="StoredProcedure"> 
        <SelectParameters> 
            <asp:ControlParameter ControlID="txtBusqueda" DefaultValue=" " 
Name="BUSQUEDA" PropertyName="Text" Type="String" /> 
        </SelectParameters> 
    </asp:SqlDataSource> 
    <br />
    </asp:Content> 

