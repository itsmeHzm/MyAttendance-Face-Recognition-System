' 1. The Imports must be on its own line
Imports System.Text.RegularExpressions
Imports MySql.Data.MySqlClient

' 2. The class name must match the page (changed from WebForm21s to WebForm2)
Public Class Register
        Inherits System.Web.UI.Page

        Protected Sub btnRegister_Click(sender As Object, e As EventArgs) Handles btnRegister.Click
            ' Grab the inputs and remove any accidental spaces at the beginning or end
            Dim email As String = TxtEmail.Text.Trim()
            Dim name As String = txtNname.Text.Trim()
            Dim password As String = txtPassword.Text
            Dim faceData As String = hfFaceData.Value

            '----------------------------------------------------------
            'FACE RECOGNITION DATA CHECK (Make sure it's not empty)
            '----------------------------------------------------------
            If String.IsNullOrEmpty(faceData) Then
                ' Force them to scan their face before registering
                lblMessage.Text = "Please scan your face first!"
                lblMessage.CssClass = "block text-red-500 text-sm mt-2 text-center"
                Return
            End If
            ' Assuming you added an email textbox to your frontend:
            ' Dim email As String = txtEmail.Text.Trim()

            ' ---------------------------------------------------------
            ' VALIDATE NAME (Alphabets and spaces only)
            ' ---------------------------------------------------------
            Dim nameRegex As New Regex("^[a-zA-Z\s]+$")
            If Not nameRegex.IsMatch(name) Then
                lblMessage.Text = "Error: Name must contain only alphabetic letters."
                lblMessage.CssClass = "text-red-500 text-sm font-semibold mt-4 block"
                Return ' This stops the code and prevents the login/database save
            End If

            ' ---------------------------------------------------------
            ' VALIDATE EMAIL (Standard email format like name@domain.com)
            ' ---------------------------------------------------------s
            Dim emailRegex As New Regex("^[^@\s]+@[^@\s]+\.[^@\s]+$")
            If Not emailRegex.IsMatch(email) Then
                lblMessage.Text = "Error: Please enter a valid email format."
                lblMessage.CssClass = "text-red-500 text-sm font-semibold mt-4 block"
                Return
            End If

            ' ---------------------------------------------------------
            ' VALIDATE PASSWORD (Must contain at least one special character)
            ' ---------------------------------------------------------
            Dim specialCharRegex As New Regex("[!@#$%^&*()_+=\[\{\]};:<>|./?,-]")
            If Not specialCharRegex.IsMatch(password) Then
                lblMessage.Text = "Error: Password must contain at least one special character (e.g., @, #, $)."
                lblMessage.CssClass = "text-red-500 text-sm font-semibold mt-4 block"
                Return
            End If

            ' =========================================================
            ' SUBMITTED DATA PASSED ALL VALIDATIONS - PROCEED WITH LOGIN OR DATABASE SAVE
            ' =========================================================
            Try
                lblMessage.Text = "Registration successful! Your account has been created."
                lblMessage.CssClass = "text-green-500 text-sm font-semibold mt-4 block"

                ' Put your database connection or login check here!

            Catch ex As Exception
                lblMessage.Text = "A system error occurred. Please try again."
                lblMessage.CssClass = "text-red-500 text-sm font-semibold mt-4 block"
            End Try

            Dim connString As String = "Server=localhost;Database=attendance_db;Uid=root;Pwd=;"
        Using conn As New MySqlConnection(connString)
            Try
                conn.Open()
                Dim query As String = "INSERT INTO users (name, Email, Password, FaceDescriptor) VALUES (@Name, @Email, @Pwd, @Face)"
                Dim cmd As New MySqlCommand(query, conn)
                cmd.Parameters.AddWithValue("@Name", name)
                cmd.Parameters.AddWithValue("@Email", email)
                cmd.Parameters.AddWithValue("@Pwd", password)
                cmd.Parameters.AddWithValue("@Face", faceData)

                cmd.ExecuteNonQuery()
                Response.Redirect("Login.aspx?status=success")
            Catch ex As Exception
                lblMessage.Text = "Error: " & ex.Message
                lblMessage.CssClass = "block text-red-500 text-sm mt-2 text-center"
            End Try
        End Using

    End Sub

End Class