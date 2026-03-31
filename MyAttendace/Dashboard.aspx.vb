Public Class Dashboard
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        ' 1. Check if user is logged in
        If Session("UserName") Is Nothing Then
            Response.Redirect("Login.aspx")
        Else
            ' This line only works if the ID in HTML is exactly "lblUsername"
            lblUsername.Text = Session("UserName").ToString()
        End If
    End Sub

    Protected Sub btnLogout_Click(sender As Object, e As EventArgs) Handles btnLogout.Click
        Session.Clear()
        Response.Redirect("Login.aspx")
    End Sub
End Class