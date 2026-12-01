Public Class materias
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
    End Sub

    Protected Sub btnNuevo_Click(sender As Object, e As EventArgs) Handles btnNuevo.Click
        Response.Redirect("registromaterias.aspx")
    End Sub

    Protected Sub GridView1_SelectedIndexChanged(sender As Object, e As EventArgs) Handles GridView1.SelectedIndexChanged
        ' Capturamos el ID de la fila seleccionada y lo enviamos por la URL
        Dim idMateria As Integer = Convert.ToInt32(GridView1.SelectedDataKey.Value)
        Response.Redirect("registromaterias.aspx?id=" & idMateria)
    End Sub
End Class