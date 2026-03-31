Imports System.Text
Imports MySql.Data.MySqlClient

Public Class RecordAttendance
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            ' 1. Check if user is logged in
            If Session("UserName") IsNot Nothing Then
                lblUsername.Text = Session("UserName").ToString()
            Else
                Response.Redirect("Login.aspx")
                Return ' Stop executing if they aren't logged in
            End If

            ' 2. Load the AI Face Data into the browser
            LoadFaceDescriptors()
        End If
    End Sub

    Private Sub LoadFaceDescriptors()
        Dim connString As String = "Server=localhost;Database=attendance_db;Uid=root;Pwd=;"
        Dim userData As New StringBuilder()

        Using conn As New MySqlConnection(connString)
            Try
                conn.Open()
                Dim query As String = "SELECT UserID, FaceDescriptor FROM users WHERE FaceDescriptor IS NOT NULL"
                Dim cmd As New MySqlCommand(query, conn)
                Dim reader As MySqlDataReader = cmd.ExecuteReader()

                userData.Append("[")
                While reader.Read()
                    userData.Append("{")
                    userData.AppendFormat("""id"": ""{0}"", ""descriptor"": {1}", reader("UserID"), reader("FaceDescriptor"))
                    userData.Append("},")
                End While

                If userData.Length > 1 Then userData.Length -= 1
                userData.Append("]")

                Dim script As String = "window.rawDbData = " & userData.ToString() & ";"
                ClientScript.RegisterStartupScript(Me.GetType(), "loadFaces", script, True)

            Catch ex As Exception
                ' Fails silently to prevent crashing the whole page
            End Try
        End Using
    End Sub

    Protected Sub btnHiddenCheckIn_Click(sender As Object, e As EventArgs) Handles btnHiddenCheckIn.Click
        Dim recognizedUserID As String = hfRecognizedUserID.Value

        If String.IsNullOrEmpty(recognizedUserID) Then
            Dim errScript As String = "setTimeout(function() { Swal.fire('Error', 'Face not recognized properly. Please try again.', 'error'); }, 200);"
            ClientScript.RegisterStartupScript(Me.GetType(), "ErrorPopup", errScript, True)
            Return
        End If

        Dim connString As String = "Server=localhost;Database=attendance_db;Uid=root;Pwd=;"

        Using conn As New MySqlConnection(connString)
            Try
                conn.Open()
                Dim query As String = "INSERT INTO attendance (UserID, CheckInTime, Status, CheckInMethod) " &
                                      "VALUES (@UserID, @CheckInTime, @Status, @Method)"

                Using cmd As New MySqlCommand(query, conn)
                    cmd.Parameters.AddWithValue("@UserID", recognizedUserID)
                    cmd.Parameters.AddWithValue("@CheckInTime", DateTime.Now)
                    cmd.Parameters.AddWithValue("@Status", "Present")
                    cmd.Parameters.AddWithValue("@Method", "Face Recognition")

                    cmd.ExecuteNonQuery()

                    ' This triggers the beautiful SweetAlert popup with a slight delay so it doesn't get blocked
                    Dim script As String = "setTimeout(function() { Swal.fire('Success!', 'Check-in successful! Timestamp recorded.', 'success'); }, 200);"
                    ClientScript.RegisterStartupScript(Me.GetType(), "SuccessPopup", script, True)
                End Using

            Catch ex As Exception
                Dim errScript As String = "setTimeout(function() { Swal.fire('Database Error', '" & ex.Message.Replace("'", "\'") & "', 'error'); }, 200);"
                ClientScript.RegisterStartupScript(Me.GetType(), "ErrorPopup", errScript, True)
            End Try
        End Using
    End Sub

    Protected Sub btnLogout_Click(sender As Object, e As EventArgs) Handles btnLogout.Click
        Session.Clear()
        Session.Abandon()
        Response.Redirect("Login.aspx")
    End Sub
End Class