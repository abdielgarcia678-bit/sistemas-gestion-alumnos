Public Class busquedamaterias
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not Page.IsPostBack Then
        End If
    End Sub

    Protected Sub btnBuscar_Click(sender As Object, e As EventArgs) Handles btnBuscar.Click
        If Trim(txtBusqueda.Text) = "" Then
            txtBusqueda.Text = " "
        End If
        Me.GridView1.DataBind()
    End Sub

    Protected Sub GridView1_SelectedIndexChanged(sender As Object, e As EventArgs) Handles GridView1.SelectedIndexChanged
        Dim idMateria As Integer = Convert.ToInt32(GridView1.SelectedDataKey.Value)
        Response.Redirect("registromaterias.aspx?id=" & idMateria)
    End Sub
End Class