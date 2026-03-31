<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="RecordAttendance.aspx.vb" Inherits="MyAttendace.RecordAttendance" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Dashboard - MyAttendance</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script src="https://cdn.jsdelivr.net/npm/face-api.js@0.22.2/dist/face-api.min.js"></script>
</head>
<body class="bg-gray-100 font-sans leading-normal tracking-normal">
    <form id="form1" runat="server" class="flex flex-col md:flex-row min-h-screen">

        <asp:HiddenField ID="hfRecognizedUserID" runat="server" />
        <asp:Button ID="btnHiddenCheckIn" runat="server" CssClass="hidden" OnClick="btnHiddenCheckIn_Click" />
        
        <div class="bg-gray-800 shadow-xl w-full md:w-64 flex flex-col justify-between z-10 h-auto md:h-screen fixed bottom-0 md:relative">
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
                        <a href="RecordAttendance.aspx" class="block py-3 px-6 text-white bg-gray-900 border-l-4 border-blue-500 transition duration-150">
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
                    OnClick="btnLogout_Click"
                    CssClass="w-full bg-red-600 hover:bg-red-700 text-white font-bold py-2 px-4 rounded transition duration-200" />
            </div>
        </div>

        <div class="flex-1 bg-gray-100 flex flex-col pb-20 md:pb-0">
            <div class="bg-white shadow-sm p-4 md:p-6 flex justify-between items-center">
                <h1 class="text-xl md:text-2xl font-bold text-gray-800">Record Attendance</h1>
                
                <div class="flex items-center space-x-2">
                    <span class="text-gray-500 text-sm">Welcome,</span>
                    <asp:Label ID="lblUsername" runat="server" Text="User" CssClass="font-semibold text-gray-700"></asp:Label>
                </div>
            </div>

            <div class="bg-white rounded-lg shadow-md p-6 border-t-4 border-purple-500 w-full max-w-2xl mx-auto mb-6 mt-8">
                <h2 class="text-xl font-bold text-gray-800 mb-2">Facial Recognition Check-In</h2>
                <p class="text-gray-600 mb-4">Please position your face in the center of the camera.</p>
                
                <div class="relative w-full bg-gray-900 rounded-lg overflow-hidden flex items-center justify-center" style="height: 350px;">
                    <video id="webcamVideo" autoplay="autoplay" muted="muted" playsinline="playsinline" class="w-full h-full object-cover"></video>
                    <span id="cameraStatus" class="absolute text-gray-400 text-sm font-semibold">Camera is currently off.</span>
                </div>

                <div class="mt-6 flex justify-center space-x-4">
                    <button type="button" id="btnStartCamera" class="bg-purple-600 hover:bg-purple-700 text-white font-bold py-2 px-6 rounded transition duration-200 shadow-md">
                        Turn On Camera
                    </button>
                    <button type="button" id="btnStopCamera" class="bg-gray-500 hover:bg-gray-600 text-white font-bold py-2 px-6 rounded transition duration-200 shadow-md hidden">
                        Turn Off Camera
                    </button>
                </div>
            </div>
        </div>
    </form>

    <script>
        const videoElement = document.getElementById('webcamVideo');
        const btnStart = document.getElementById('btnStartCamera');
        const btnStop = document.getElementById('btnStopCamera');
        const statusText = document.getElementById('cameraStatus');

        let stream = null;
        let scanInterval = null;
        let faceMatcher = null;

        window.onload = async function () {
            statusText.innerText = "Initializing AI Models...";
            try {
                await Promise.all([
                    faceapi.nets.ssdMobilenetv1.loadFromUri('/models'),
                    faceapi.nets.faceLandmark68Net.loadFromUri('/models'),
                    faceapi.nets.faceRecognitionNet.loadFromUri('/models')
                ]);

                if (window.rawDbData && window.rawDbData.length > 0) {
                    const labeledDescriptors = window.rawDbData.map(user => {
                        const desc = new Float32Array(user.descriptor);
                        return new faceapi.LabeledFaceDescriptors(user.id, [desc]);
                    });

                    faceMatcher = new faceapi.FaceMatcher(labeledDescriptors, 0.6);
                    statusText.innerText = "AI Ready. " + window.rawDbData.length + " users loaded.";
                } else {
                    statusText.innerText = "AI Ready, but no registered users found.";
                }

            } catch (err) {
                console.error("AI Load Error:", err);
                statusText.innerText = "Error: Check /models folder or database data.";
            }
        };

        btnStart.addEventListener('click', async () => {
            try {
                statusText.innerText = "Requesting camera...";
                statusText.classList.remove('hidden');

                stream = await navigator.mediaDevices.getUserMedia({ video: true });
                videoElement.srcObject = stream;

                statusText.classList.add('hidden');
                btnStart.classList.add('hidden');
                btnStop.classList.remove('hidden');

                videoElement.onplay = () => {
                    startRecognition();
                };

            } catch (error) {
                console.error("Camera error:", error);
                statusText.innerText = "Error: Camera access denied.";
                statusText.classList.replace('text-gray-400', 'text-red-500');
            }
        });

        async function startRecognition() {
            scanInterval = setInterval(async () => {
                if (!stream) return;

                const detection = await faceapi.detectSingleFace(videoElement)
                    .withFaceLandmarks()
                    .withFaceDescriptor();

                if (detection && faceMatcher) {
                    const bestMatch = faceMatcher.findBestMatch(detection.descriptor);

                    if (bestMatch.label !== 'unknown') {
                        document.getElementById('<%= hfRecognizedUserID.ClientID %>').value = bestMatch.label;
                        stopCamera();
                        document.getElementById('<%= btnHiddenCheckIn.ClientID %>').click();
                    }
                }
            }, 200);
        }

        function stopCamera() {
            if (stream) {
                stream.getTracks().forEach(track => track.stop());
                videoElement.srcObject = null;
                stream = null;
                if (scanInterval) clearInterval(scanInterval);

                statusText.classList.remove('hidden');
                statusText.innerText = "Camera is currently off.";
                btnStart.classList.remove('hidden');
                btnStop.classList.add('hidden');
            }
        }

        btnStop.addEventListener('click', stopCamera);
    </script>
</body>
</html>