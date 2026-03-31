Imports MySql.Data.MySqlClient
Imports System.Data

Public Class TrackHistory
    Inherits System.Web.UI.Page

    Dim connString As String = "Server=localhost;Database=attendance_db;Uid=root;Pwd=;"

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        ' Check if this is the first time the page loads
        If Not IsPostBack Then
            ' Only redirect if the session is TRULY empty on the first visit
            If Session("UserName") Is Nothing Then
                ' If you want to stop the loop, comment out the line below during testing:
                Response.Redirect("Login.aspx")
                lblUsername.Text = "Guest" ' Fallback so the page doesn't crash
            Else
                lblUsername.Text = Session("UserName").ToString()
            End If

            ' Load the initial data
            BindAttendanceGrid()
        End If
    End Sub

    ' The Filter Button Click
    Protected Sub btnSearch_Click(sender As Object, e As EventArgs) Handles btnSearch.Click
        BindAttendanceGrid(txtSearchDate.Text)
    End Sub

    ' 1. Make sure "btnDownload" matches the ID in your ASPX file exactly
    Protected Sub btnDownload_Click(sender As Object, e As EventArgs) Handles btnDownload.Click
        Response.Clear()
        Response.Buffer = True

        Dim fileName As String = "Attendance_Report_" & DateTime.Now.ToString("yyyyMMdd") & ".xls"
        Response.AddHeader("content-disposition", "attachment;filename=" & fileName)
        Response.Charset = ""
        Response.ContentType = "application/vnd.ms-excel"

        Using sw As New System.IO.StringWriter()
            Using hw As New HtmlTextWriter(sw)
                ' Re-bind to capture current filters
                BindAttendanceGrid(txtSearchDate.Text)

                ' Render the GridView
                gvHistory.RenderControl(hw)

                Response.Write(sw.ToString())
                Response.Flush()
                Response.End()
            End Using
        End Using
    End Sub

    ' sub for Excel export to work
    Public Overrides Sub VerifyRenderingInServerForm(control As Control)
        ' Intentionally left blank
    End Sub

    Private Sub BindAttendanceGrid(Optional filterDate As String = "")
        ' 1. Get the current logged-in UserID from the session
        Dim currentUserId As String = If(Session("UserId") IsNot Nothing, Session("UserId").ToString(), "")

        If String.IsNullOrEmpty(currentUserId) Then
            Response.Redirect("Login.aspx")
            Return
        End If

        Using conn As New MySqlConnection(connString)
            ' 2. Update query to include WHERE a.UserID = @currentUserId
            Dim query As String = "SELECT a.CheckInTime, u.Name, a.CheckInMethod, a.Status " &
                             "FROM attendance a " &
                             "INNER JOIN users u ON a.UserID = u.UserId " &
                             "WHERE a.UserID = @currentUserId"

            ' 3. Append the date filter if one was selected
            If Not String.IsNullOrEmpty(filterDate) Then
                query &= " AND DATE(a.CheckInTime) = @filterDate"
            End If

            query &= " ORDER BY a.CheckInTime DESC"

            Dim cmd As New MySqlCommand(query, conn)
            cmd.Parameters.AddWithValue("@currentUserId", currentUserId)

            If Not String.IsNullOrEmpty(filterDate) Then
                cmd.Parameters.AddWithValue("@filterDate", filterDate)
            End If

            Dim dt As New DataTable()
            Dim adp As New MySqlDataAdapter(cmd)

            Try
                conn.Open()
                adp.Fill(dt)
                gvHistory.DataSource = dt
                gvHistory.DataBind()
            Catch ex As Exception
                ' Handle error (e.g., lblMessage.Text = ex.Message)
            End Try
        End Using
    End Sub

    ' This makes the "Status" label change color based on the text
    Protected Sub gvHistory_RowDataBound(sender As Object, e As GridViewRowEventArgs)
        If e.Row.RowType = DataControlRowType.DataRow Then
            Dim lblStatus As Label = CType(e.Row.FindControl("lblStatus"), Label)
            If lblStatus IsNot Nothing Then
                Dim status As String = lblStatus.Text.ToLower()

                If status = "present" Then
                    lblStatus.CssClass &= " bg-green-100 text-green-800"
                ElseIf status = "absent" Then
                    lblStatus.CssClass &= " bg-red-100 text-red-800"
                Else
                    lblStatus.CssClass &= " bg-gray-100 text-gray-800"
                End If
            End If
        End If
    End Sub

    Protected Sub btnLogout_Click(sender As Object, e As EventArgs) Handles btnLogout.Click
        Session.Clear()
        Response.Redirect("Login.aspx")
    End Sub
End Class