Imports System.Data

Public Class registromaterias
    Inherits System.Web.UI.Page

    ' Propiedad para mantener el ID en memoria (ViewState) durante los PostBacks
    Private Property IdMateriaActual As Integer
        Get
            If ViewState("IdMateria") Is Nothing Then Return 0
            Return Convert.ToInt32(ViewState("IdMateria"))
        End Get
        Set(value As Integer)
            ViewState("IdMateria") = value
        End Set
    End Property

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            ' Verificamos si viene un ID por la URL (modo edición)
            If Request.QueryString("id") IsNot Nothing Then
                Dim idParam As Integer
                If Integer.TryParse(Request.QueryString("id"), idParam) AndAlso idParam > 0 Then
                    IdMateriaActual = idParam
                    CargarMateria(idParam)
                End If
            End If
        End If
    End Sub

    Protected Sub btnRegresar_Click(sender As Object, e As EventArgs) Handles btnRegresar.Click
        Response.Redirect("materias.aspx")
    End Sub

    Protected Sub btnGuardar_Click(sender As Object, e As EventArgs) Handles btnGuardar.Click
        Try
            lblMensaje.Text = ""
            If Trim(txtMateria.Text) <> "" And Trim(txtClave.Text) <> "" Then

                ' MODO EDICIÓN (Actualizar)
                If IdMateriaActual > 0 Then
                    SqlDataSource2.UpdateCommand = "SPU_MATERIAS"
                    SqlDataSource2.UpdateCommandType = SqlDataSourceCommandType.StoredProcedure
                    SqlDataSource2.UpdateParameters.Clear()
                    SqlDataSource2.UpdateParameters.Add("IDMATERIA", TypeCode.Int32, IdMateriaActual.ToString())
                    SqlDataSource2.UpdateParameters.Add("MATERIA", TypeCode.String, txtMateria.Text.Trim())
                    SqlDataSource2.UpdateParameters.Add("CLAVE", TypeCode.String, txtClave.Text.Trim())
                    SqlDataSource2.UpdateParameters.Add("DOCENTE", TypeCode.String, txtDocente.Text.Trim())
                    SqlDataSource2.UpdateParameters.Add("IDCARRERA", TypeCode.Int32, dwnCarreras.SelectedValue)
                    SqlDataSource2.UpdateParameters.Add("ESTATUS", TypeCode.Boolean, chkEstatus.Checked.ToString())

                    SqlDataSource2.Update()
                    lblMensaje.Text = "¡Registro actualizado exitosamente!"
                    lblMensaje.CssClass = "text-success"

                    ' MODO ALTA (Insertar)
                Else
                    SqlDataSource2.InsertCommand = "SPI_MATERIAS"
                    SqlDataSource2.InsertCommandType = SqlDataSourceCommandType.StoredProcedure
                    SqlDataSource2.InsertParameters.Clear()
                    SqlDataSource2.InsertParameters.Add("MATERIA", txtMateria.Text)
                    SqlDataSource2.InsertParameters.Add("CLAVE", txtClave.Text)
                    SqlDataSource2.InsertParameters.Add("DOCENTE", txtDocente.Text)
                    SqlDataSource2.InsertParameters.Add("IDCARRERA", dwnCarreras.SelectedValue)
                    ' Si tu SP de insertar requiere ESTATUS, agregalo aquí. Si no, ignóralo.
                    ' SqlDataSource2.InsertParameters.Add("ESTATUS", chkEstatus.Checked.ToString())

                    Me.SqlDataSource2.Insert()
                    lblMensaje.Text = "¡Registro Exitoso!"
                    lblMensaje.CssClass = "text-success"

                    ' Limpiar campos
                    txtMateria.Text = ""
                    txtClave.Text = ""
                    txtDocente.Text = ""
                    chkEstatus.Checked = True
                End If
            Else
                lblMensaje.Text = "Falta llenar los campos de Materia y Clave."
                lblMensaje.CssClass = "text-danger"
            End If
        Catch ex As Exception
            lblMensaje.Text = ex.Message.ToString()
            lblMensaje.CssClass = "text-danger"
        End Try
    End Sub

    Private Sub CargarMateria(idMateria As Integer)
        Try
            dwnCarreras.DataBind() ' Asegurar que el combo de carreras tenga datos

            Dim dv As DataView = CType(SqlDataSource2.Select(DataSourceSelectArguments.Empty), DataView)
            If dv IsNot Nothing Then
                dv.RowFilter = "IDMATERIA = " & idMateria

                If dv.Count > 0 Then
                    Dim fila As DataRowView = dv(0)
                    txtMateria.Text = If(IsDBNull(fila("MATERIA")), String.Empty, fila("MATERIA").ToString())
                    txtClave.Text = If(IsDBNull(fila("CLAVE")), String.Empty, fila("CLAVE").ToString())
                    txtDocente.Text = If(IsDBNull(fila("DOCENTE")), String.Empty, fila("DOCENTE").ToString())

                    If Not IsDBNull(fila("IDCARRERA")) Then
                        Dim itemCarrera As ListItem = dwnCarreras.Items.FindByValue(fila("IDCARRERA").ToString())
                        If itemCarrera IsNot Nothing Then
                            dwnCarreras.SelectedValue = itemCarrera.Value
                        End If
                    End If

                    If Not IsDBNull(fila("ESTATUS")) Then
                        chkEstatus.Checked = Convert.ToBoolean(fila("ESTATUS"))
                    Else
                        chkEstatus.Checked = True
                    End If
                Else
                    lblMensaje.Text = "No se encontró el registro solicitado."
                    lblMensaje.CssClass = "text-danger"
                End If
            End If
        Catch ex As Exception
            lblMensaje.Text = "Error al cargar: " & ex.Message
            lblMensaje.CssClass = "text-danger"
        End Try
    End Sub
End Class