<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Dashboard.aspx.vb" Inherits="MyAttendace.Dashboard" %>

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
                        <a href="Dashboard.aspx" class="block py-3 px-6 text-white bg-gray-900 border-l-4 border-blue-500 transition duration-150">
                            Dashboard
                        </a>
                    </li>
                    <li class="flex-1 md:w-full md:mb-2">
                        <a href="RecordAttendance.aspx" class="block py-3 px-6 text-gray-400 hover:bg-gray-700 hover:text-white border-l-4 border-transparent hover:border-gray-500 transition duration-150">
                            Record Attendance
                        </a>
                    </li>
                    <li class="flex-1 md:w-full">
                        <a href="TrackHistory.aspx" class="block py-3 px-6 text-gray-400 hover:bg-gray-700 hover:text-white border-l-4 border-transparent hover:border-gray-500 transition duration-150">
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
                <h1 class="text-xl md:text-2xl font-bold text-gray-800">Overview</h1>
                
                <div class="flex items-center space-x-2">
                    <span class="text-gray-500 text-sm">Welcome,</span>
                    <asp:Label ID="lblUsername" runat="server" Text="User" CssClass="font-semibold text-gray-700"></asp:Label>
                </div>
            </div>

            <div class="p-4 md:p-8">
                
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    
                    <div class="bg-white rounded-lg shadow-md p-6 border-t-4 border-blue-500 hover:shadow-lg transition duration-200">
                        <h2 class="text-xl font-bold text-gray-800 mb-2">Record Today's Attendance</h2>
                        <p class="text-gray-600 mb-6 h-12">Quickly mark attendance for the current session or class.</p>
                        <a href="RecordAttendance.aspx" class="inline-block w-full text-center bg-blue-50 text-blue-600 hover:bg-blue-500 hover:text-white font-semibold py-2 px-4 rounded border border-blue-200 hover:border-transparent transition duration-200">
                            Go to Record Form &rarr;
                        </a>
                    </div>

                    <div class="bg-white rounded-lg shadow-md p-6 border-t-4 border-green-500 hover:shadow-lg transition duration-200">
                        <h2 class="text-xl font-bold text-gray-800 mb-2">Track Attendance History</h2>
                        <p class="text-gray-600 mb-6 h-12">View past records, search by dates, and monitor overall attendance.</p>
                        <a href="TrackHistory.aspx" class="inline-block w-full text-center bg-green-50 text-green-600 hover:bg-green-500 hover:text-white font-semibold py-2 px-4 rounded border border-green-200 hover:border-transparent transition duration-200">
                            View History &rarr;
                        </a>
                    </div>

                </div>
                
            </div>
        </div>

    </form>
</body>
</html>