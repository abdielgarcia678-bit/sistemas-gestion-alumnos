Public Class alumnos
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not Page.IsPostBack Then
            If Trim(txtBusqueda.Text) = "" Then
                txtBusqueda.Text = " "
            End If
            GridView1.DataBind()
        End If
    End Sub

    Protected Sub btnBuscar_Click1(sender As Object, e As EventArgs) Handles btnBuscar.Click
        If Trim(txtBusqueda.Text) = "" Then
            txtBusqueda.Text = " "
        End If
        GridView1.DataBind()
    End Sub
End Class