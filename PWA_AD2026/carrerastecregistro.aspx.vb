Public Class carrerastecregistro
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
    End Sub

    Protected Sub btnRegresar_Click(sender As Object, e As EventArgs) Handles btnRegresar.Click
        Response.Redirect("carrerastec.aspx")
    End Sub

    Protected Sub btnGuardar_Click(sender As Object, e As EventArgs) Handles btnGuardar.Click
        Try
            If Trim(txtCarrera.Text) <> "" Then
                SqlDataSource1.InsertParameters.Clear()
                SqlDataSource1.InsertParameters.Add("CARRERA", txtCarrera.Text.Trim())
                SqlDataSource1.InsertParameters.Add("ABREVIACION", txtAbreviacion.Text.Trim())
                SqlDataSource1.Insert()

                lblMensaje.Text = "Registro exitoso."
                lblMensaje.CssClass = "text-success"

                txtCarrera.Text = ""
                txtAbreviacion.Text = ""
            Else
                lblMensaje.Text = "Ingrese el nombre de la carrera."
                lblMensaje.CssClass = "text-danger"
            End If
        Catch ex As Exception
            lblMensaje.Text = ex.Message.ToString()
            lblMensaje.CssClass = "text-danger"
        End Try
    End Sub
End Class