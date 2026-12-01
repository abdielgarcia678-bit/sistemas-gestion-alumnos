<%@ Page Title="Registro de Carreras" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="carrerastecregistro.aspx.vb" Inherits="PWA_AD2026.carrerastecregistro" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-8 col-lg-6">
                <div class="card shadow">
                    <div class="card-header bg-dark text-white">
                        <h4 class="mb-0">Registro de Carreras</h4>
                    </div>
                    <div class="card-body">
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">Carrera:</label>
                            <asp:TextBox ID="txtCarrera" runat="server" CssClass="form-control" placeholder="Ingrese el nombre de la carrera"></asp:TextBox>
                        </div>
                        
                        <div class="mb-4">
                            <label class="form-label fw-bold">Abreviación:</label>
                            <asp:TextBox ID="txtAbreviacion" runat="server" CssClass="form-control" placeholder="Ej. ISC, LA, etc."></asp:TextBox>
                        </div>
                        
                        <div class="d-flex gap-2">
                            <asp:Button ID="btnGuardar" runat="server" Text="Guardar Registro" CssClass="btn btn-success flex-fill" OnClick="btnGuardar_Click" />
                            <asp:Button ID="btnRegresar" runat="server" Text="Regresar" CausesValidation="false" CssClass="btn btn-secondary flex-fill" OnClick="btnRegresar_Click" />
                        </div>
                        
                        <div class="mt-3 text-center">
                            <asp:Label ID="lblMensaje" runat="server" Font-Bold="true"></asp:Label>
                        </div>
                        
                    </div>
                </div>
            </div>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
        ConnectionString="<%$ ConnectionStrings:PWA_AD2026ConnectionString %>" 
        InsertCommand="SPI_CARRERASTEC" 
        InsertCommandType="StoredProcedure">
        <InsertParameters>
            <asp:Parameter Name="CARRERA" Type="String" />
            <asp:Parameter Name="ABREVIACION" Type="String" />
        </InsertParameters>
    </asp:SqlDataSource>
</asp:Content>