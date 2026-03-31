Imports MySql.Data.MySqlClient
Imports System.Web.Configuration

Public Class Login
    Inherits System.Web.UI.Page

    Protected Sub btnLogin_Click(sender As Object, e As EventArgs) Handles btnLogin.Click
        Dim email As String = TxtEmail.Text.Trim()
        Dim password As String = txtPassword.Text.Trim()

        ' 1. Database Connection String 
        Dim connString As String = "Server=localhost;Database=attendance_db;Uid=root;Pwd=;"

        Using conn As New MySqlConnection(connString)
            Try
                conn.Open()

                ' 2. Search for the user
                Dim query As String = "SELECT UserId, name FROM users WHERE Email = @email AND Password = @Pwd"

                Using cmd As New MySqlCommand(query, conn)
                    cmd.Parameters.AddWithValue("@email", email)
                    cmd.Parameters.AddWithValue("@Pwd", password)

                    Dim reader As MySqlDataReader = cmd.ExecuteReader()

                    If reader.Read() Then
                        ' SUCCESS: Save user info in a Session
                        Session("UserId") = reader("UserId").ToString()
                        Session("UserName") = reader("name").ToString()

                        ' Redirect to the Attendance page
                        Response.Redirect("RecordAttendance.aspx")
                    Else
                        ' FAIL: Wrong credentials
                        lblMessage.Text = "Invalid Email or Password."
                        lblMessage.CssClass = "block text-red-500 text-sm mt-2 text-center"
                    End If
                End Using

            Catch ex As Exception
                lblMessage.Text = "Database Error: " & ex.Message
                lblMessage.CssClass = "block text-red-500 text-sm mt-2 text-center"
            End Try
        End Using
    End Sub
End Class