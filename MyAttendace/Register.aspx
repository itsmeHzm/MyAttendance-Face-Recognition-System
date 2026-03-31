<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Register.aspx.vb" Inherits="MyAttendace.Register" %>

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
    <form id="form1" runat="server">
        <div class="bg-gray-800 text-white p-4 shadow-md">  
            <h2 class="text-white text-2xl font-bold tracking-wider">Attendance<span class="text-blue-500">App</span></h2>
        </div>

        <div class="flex-grow flex flex-col items-center justify-center px-4 pb-32">
            
            <div class="w-full max-w-sm flex flex-col items-center bg-white p-8 rounded-lg shadow-lg border border-gray-100">
                <asp:Label ID="Label1" runat="server" Text="Welcome! Register Here" CssClass="text-xl font-bold mb-6 text-gray-800"></asp:Label>
                
                <asp:TextBox ID="txtNname" runat="server" placeholder="Name"
                    CssClass="w-full mb-4 border border-gray-300 rounded py-2 px-3 text-gray-700 focus:outline-none focus:border-blue-500 focus:ring-1 focus:ring-blue-500"></asp:TextBox>

                 <asp:TextBox ID="TxtEmail" runat="server" placeholder="Email" 
                    CssClass="w-full mb-4 border border-gray-300 rounded py-2 px-3 text-gray-700 focus:outline-none focus:border-blue-500 focus:ring-1 focus:ring-blue-500"></asp:TextBox>
                
                <div class="relative w-full mb-6">
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Password" 
            CssClass="w-full border border-gray-300 rounded py-2 px-3 pr-10 text-gray-700 focus:outline-none focus:border-blue-500 focus:ring-1 focus:ring-blue-500"></asp:TextBox>
        
        <button type="button" id="togglePassword" class="absolute inset-y-0 right-0 pr-3 flex items-center text-gray-500 hover:text-blue-500 transition duration-150">
            <svg id="eyeIcon" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor" class="w-5 h-5">
              <path stroke-linecap="round" stroke-linejoin="round" d="M2.036 12.322a1.012 1.012 0 010-.639C3.423 7.51 7.36 4.5 12 4.5c4.638 0 8.573 3.007 9.963 7.178.07.207.07.431 0 .639C20.577 16.49 16.64 19.5 12 19.5c-4.638 0-8.573-3.007-9.963-7.178z" />
              <path stroke-linecap="round" stroke-linejoin="round" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
            </svg>
        </button>
    </div>

                <asp:HiddenField ID="hfFaceData" runat="server" />

<div class="w-full mb-6 mt-4 p-4 border rounded-lg bg-gray-50">
    <p class="text-xs font-semibold text-gray-500 uppercase mb-2 text-center">Face Enrollment</p>
    <div class="relative w-full bg-black rounded overflow-hidden" style="height: 200px;">
        <video id="webcamVideo" autoplay muted playsinline class="w-full h-full object-cover"></video>
        <canvas id="overlay" class="absolute top-0 left-0"></canvas>
    </div>
    
    <div class="flex flex-col gap-2 mt-3">
        <button type="button" id="btnStartCamera" class="text-xs bg-gray-800 text-white py-2 rounded hover:bg-gray-700 transition">
            Start Camera
        </button>
        <button type="button" id="btnCaptureFace" class="hidden text-xs bg-purple-600 text-white py-2 rounded hover:bg-purple-700 transition">
            Scan & Verify Face
        </button>
    </div>
    <p id="enrollStatus" class="text-center text-xs mt-2 text-gray-500 italic">Camera is off</p>
</div>
                
                <asp:Button ID="btnRegister" runat="server" Text="Register" 
                    CssClass="w-full bg-blue-500 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded transition duration-200"/>

                <asp:Label ID="lblMessage" runat="server" Text="" CssClass="hidden"></asp:Label>

                <div class="mt-6 text-sm text-gray-600 text-center w-full border-t pt-4">
                    Already have an account? <br />
                    <asp:HyperLink ID="lnkLogin" runat="server" NavigateUrl="Login.aspx" 
                        CssClass="text-blue-500 hover:text-blue-800 font-semibold hover:underline transition duration-150">
                        Login here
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

    <script src="https://cdn.jsdelivr.net/npm/face-api.js@0.22.2/dist/face-api.min.js"></script>
<script>
    const video = document.getElementById('webcamVideo');
    const btnStart = document.getElementById('btnStartCamera');
    const btnCapture = document.getElementById('btnCaptureFace');
    const status = document.getElementById('enrollStatus');
    let stream = null;

    // Load AI models when page opens
    window.onload = async () => {
        status.innerText = "Loading AI...";
        await Promise.all([
            faceapi.nets.ssdMobilenetv1.loadFromUri('/models'),
            faceapi.nets.faceLandmark68Net.loadFromUri('/models'),
            faceapi.nets.faceRecognitionNet.loadFromUri('/models')
        ]);
        status.innerText = "AI Ready. Start camera to enroll.";
    };

    btnStart.addEventListener('click', async () => {
        try {
            stream = await navigator.mediaDevices.getUserMedia({ video: true });
            video.srcObject = stream;
            btnStart.classList.add('hidden');
            btnCapture.classList.remove('hidden');
            status.innerText = "Look at the camera...";
        } catch (err) {
            status.innerText = "Camera error: " + err.message;
        }
    });

    btnCapture.addEventListener('click', async () => {
        status.innerText = "Scanning face... stay still.";

        // 1. Detect face and get 128 numbers
        const detection = await faceapi.detectSingleFace(video)
            .withFaceLandmarks()
            .withFaceDescriptor();

        if (detection) {
            // 2. Convert Float32Array to a standard Array, then to a JSON string
            const faceDescriptorArray = Array.from(detection.descriptor);
            document.getElementById('<%= hfFaceData.ClientID %>').value = JSON.stringify(faceDescriptorArray);

            status.innerText = "✅ Face Scanned Successfully!";
            status.className = "text-center text-xs mt-2 text-green-600 font-bold";

            // Stop camera after successful scan
            stream.getTracks().forEach(track => track.stop());
            video.srcObject = null;
        } else {
            status.innerText = "❌ Face not detected. Try again.";
            status.className = "text-center text-xs mt-2 text-red-600";
        }
    });
    // Listen for a click on our eye button
        document.getElementById('togglePassword').addEventListener('click', function () {

        // ASP.NET changes IDs behind the scenes, so we use <%= txtPassword.ClientID %> to find the exact textbox
        const passwordInput = document.getElementById('<%= txtPassword.ClientID %>');
        const eyeIcon = document.getElementById('eyeIcon');

        // Check the current type and toggle it
        if (passwordInput.type === 'password') {
            passwordInput.type = 'text';
        eyeIcon.classList.add('text-blue-500'); // Light up the icon when active
        } else {
            passwordInput.type = 'password';
        eyeIcon.classList.remove('text-blue-500'); // Dim the icon when hidden
        }
        
    });
</script>
</body>
</html>
