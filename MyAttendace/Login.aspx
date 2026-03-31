<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Login.aspx.vb" Inherits="MyAttendace.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>MyAttendance</title>

    <link href="https://cdn.jsdelivr.net/npm/tailwindcss/dist/tailwind.min.css" rel="stylesheet"/>
    <link rel="preconnect" href="https://fonts.googleapis.com"/>
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous"/>
    <link href="https://fonts.googleapis.com/css2?family=Open+Sans:ital,wght@0,300..800;1,300..800&amp;family=Roboto:ital,wght@0,100..900;1,100..900&amp;display=swap" rel="stylesheet"/>

    <style>
        body {
            font-family: 'Open Sans', 'Roboto', sans-serif;
            font-weight: 590;
        }
    </style>


</head>
<body>
    <form id="form1" runat="server" class="min-h-screen flex flex-col bg-gray-50">
        
        <div class="bg-gray-800 text-white p-4 shadow-md"> 
            <h2 class="text-white text-2xl font-bold tracking-wider">Attendance<span class="text-blue-500">App</span></h2>
        </div>

        <div class="flex-grow flex flex-col items-center justify-center px-4 pb-32">
            
            <div class="w-full max-w-sm flex flex-col items-center bg-white p-8 rounded-lg shadow-lg border border-gray-100">
                <asp:Label ID="Label1" runat="server" Text="Login to Attendance App" CssClass="text-xl font-bold mb-6 text-gray-800"></asp:Label>
                
                <asp:TextBox ID="TxtEmail" runat="server" placeholder="Email" 
                    CssClass="w-full mb-4 border border-gray-300 rounded py-2 px-3 text-gray-700 focus:outline-none focus:border-blue-500 focus:ring-1 focus:ring-blue-500"></asp:TextBox>
                
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Password" 
                    CssClass="w-full mb-6 border border-gray-300 rounded py-2 px-3 text-gray-700 focus:outline-none focus:border-blue-500 focus:ring-1 focus:ring-blue-500"></asp:TextBox>

                <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
                
                <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click" 
                    CssClass="w-full bg-blue-500 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded transition duration-200"/>
                
                <div class="mt-6 text-sm text-gray-600 text-center w-full border-t pt-4">
                    Don't have an account? <br />
                    <asp:HyperLink ID="lnkRegister" runat="server" NavigateUrl="Register.aspx" 
                        CssClass="text-blue-500 hover:text-blue-800 font-semibold hover:underline transition duration-150">
                        Register here
                    </asp:HyperLink>
                </div>
            </div>

        </div>

        <div class="fixed bottom-14 w-full p-4 flex flex-col items-center justify-center text-sm text-gray-500 text-center px-6">
            <p class="max-w-2xl">This is a simple attendance application built with ASP.NET Web Forms and styled with Tailwind CSS. You can use this app to track attendance for your events or classes.</p>
        </div>
        
        <div class="fixed bottom-0 w-full bg-gray-200 border-t border-gray-300 text-center p-3 text-sm text-gray-600">
            <p>&copy; <%= DateTime.Now.Year %> My Attendance App. All rights reserved.</p>
        </div>

    </form>
</body>
</html>
