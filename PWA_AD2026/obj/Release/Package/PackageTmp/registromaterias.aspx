<%@ Page Title="Registro de materias" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="registromaterias.aspx.vb" Inherits="PWA_AD2026.registromaterias" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-8 col-lg-6">
                <div class="card shadow">
                    <div class="card-header bg-dark text-white">
                        <h4 class="mb-0">Registro / Edición de Materias</h4>
                    </div>
                    <div class="card-body">
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">Materia:</label>
                            <asp:TextBox ID="txtMateria" runat="server" CssClass="form-control" placeholder="Ingrese el nombre de la materia"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtMateria" ErrorMessage="La materia es obligatoria" CssClass="text-danger small" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-bold">Clave:</label>
                            <asp:TextBox ID="txtClave" runat="server" CssClass="form-control" placeholder="Ej. MAT-101"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtClave" ErrorMessage="La clave es obligatoria" CssClass="text-danger small" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-bold">Docente:</label>
                            <asp:TextBox ID="txtDocente" runat="server" CssClass="form-control" placeholder="Nombre del docente"></asp:TextBox>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-bold">Carrera:</label>
                            <asp:DropDownList ID="dwnCarreras" runat="server" CssClass="form-select" DataSourceID="SqlDataSource1" DataTextField="Carrera" DataValueField="IdCarrera"></asp:DropDownList>
                        </div>

                        <div class="mb-4 form-check">
                            <asp:CheckBox ID="chkEstatus" runat="server" CssClass="form-check-input" Checked="True" />
                            <label class="form-check-label fw-bold" for="chkEstatus">Activo (Estatus)</label>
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

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:PWA_AD2026ConnectionString %>" SelectCommand="SPS_CARRERASTEC" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
    
    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:PWA_AD2026ConnectionString %>" SelectCommand="SPS_MATERIAS" SelectCommandType="StoredProcedure">
    </asp:SqlDataSource>
</asp:Content>