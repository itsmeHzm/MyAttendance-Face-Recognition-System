<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="TrackHistory.aspx.vb" Inherits="MyAttendace.TrackHistory" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Dashboard - MyAttendance</title>
    <script src="https://cdn.tailwindcss.com"></script> 
</head>
<body class="bg-gray-100 font-sans leading-normal tracking-normal">
    <form id="form1" runat="server" class="flex flex-col md:flex-row min-h-screen">
        
        <div class="bg-gray-800 shadow-xl w-full md:w-64 flex flex-col justify-between z-10 
                    h-auto md:h-screen fixed bottom-0 md:relative">
            
            <div>
                <div class="hidden md:flex items-center justify-center p-6 border-b border-gray-700">
                    <span class="text-white text-2xl font-bold tracking-wider">Attendance<span class="text-blue-500">App</span></span>
                </div>
                
                <ul class="flex flex-row md:flex-col py-2 md:py-6 w-full text-center md:text-left text-sm md:text-base">
                    <li class="flex-1 md:w-full md:mb-2">
                        <a href="Dashboard.aspx" class="block py-3 px-6 text-gray-400 hover:bg-gray-700 hover:text-white border-l-4 border-transparent hover:border-gray-500 transition duration-150">
                            Dashboard
                        </a>
                    </li>
                    <li class="flex-1 md:w-full md:mb-2">
                        <a href="RecordAttendance.aspx" class="block py-3 px-6 text-gray-400 hover:bg-gray-700 hover:text-white border-l-4 border-transparent hover:border-gray-500 transition duration-150">
                            Record Attendance
                        </a>
                    </li>
                    <li class="flex-1 md:w-full">
                        <a href="TrackHistory.aspx" class="block py-3 px-6 text-white bg-gray-900 border-l-4 border-blue-500 transition duration-150">
                            Track History
                        </a>
                    </li>
                </ul>
            </div>

            <div class="hidden md:block p-4 border-t border-gray-700">
                <asp:Button ID="btnLogout" runat="server" Text="Logout" 
                    CssClass="w-full bg-red-600 hover:bg-red-700 text-white font-bold py-2 px-4 rounded transition duration-200" />
            </div>
        </div>


        <div class="flex-1 bg-gray-100 flex flex-col pb-20 md:pb-0">
            
            <div class="bg-white shadow-sm p-4 md:p-6 flex justify-between items-center">
                <h1 class="text-xl md:text-2xl font-bold text-gray-800">Track History</h1>
                
                <div class="flex items-center space-x-2">
                    <span class="text-gray-500 text-sm">Welcome,</span>
                    <asp:Label ID="lblUsername" runat="server" Text="User" CssClass="font-semibold text-gray-700"></asp:Label>
                </div>
            </div>

           <div class="mt-8 bg-white rounded-lg shadow-md p-6 w-full max-w-5xl mx-auto mb-6">
    
    <div class="flex flex-col md:flex-row justify-between items-center mb-6 pb-4 border-b border-gray-200">
        <h2 class="text-xl font-bold text-gray-800 mb-4 md:mb-0">Attendance History</h2>
        
        <div class="flex space-x-3 w-full md:w-auto">
            <asp:TextBox ID="txtSearchDate" runat="server" TextMode="Date" 
                CssClass="border border-gray-300 rounded py-2 px-3 text-gray-700 text-sm focus:outline-none focus:border-blue-500"></asp:TextBox>
            
            <asp:Button ID="btnSearch" runat="server" Text="Filter" 
                CssClass="bg-blue-600 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded text-sm transition duration-200" />

            <asp:Button ID="btnDownload" runat="server" Text="Download Excel" 
    OnClick="btnDownload_Click"
    CssClass="bg-green-600 hover:bg-green-700 text-white font-bold py-2 px-4 rounded text-sm transition duration-200" />
        </div>
    </div>

    <div class="overflow-x-auto">
        <asp:GridView ID="gvHistory" runat="server" AutoGenerateColumns="False" 
    OnRowDataBound="gvHistory_RowDataBound"
    CssClass="min-w-full leading-normal text-left" 
    GridLines="None" BorderStyle="None">
    
    <HeaderStyle CssClass="px-5 py-3 border-b-2 border-gray-200 bg-gray-100 text-xs font-semibold text-gray-600 uppercase tracking-wider text-gray-600" />
    
    <Columns>
        <asp:BoundField DataField="CheckInTime" HeaderText="Date" DataFormatString="{0:MMM dd, yyyy}" />
        <asp:BoundField DataField="Name" HeaderText="Name" />
        <asp:BoundField DataField="CheckInTime" HeaderText="Time In" DataFormatString="{0:hh:mm tt}" />
        <asp:BoundField DataField="CheckInMethod" HeaderText="Method" />
        
        <asp:TemplateField HeaderText="Status">
            <ItemTemplate>
                <asp:Label ID="lblStatus" runat="server" Text='<%# Eval("Status") %>' 
                    CssClass="inline-block rounded-full px-3 py-1 text-xs font-semibold"></asp:Label>
            </ItemTemplate>
        </asp:TemplateField>
    </Columns>
    
    <EmptyDataTemplate>
        <div class="p-8 text-center text-gray-500 italic">
            No attendance records found for this date.
        </div>
    </EmptyDataTemplate>
</asp:GridView>
    </div>
</div>
        </div>

    </form>
</body>
</html>