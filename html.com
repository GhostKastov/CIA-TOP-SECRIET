<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CIA | وكالة الاستخبارات - نظام الاستقطاب</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Orbitron:wght@400;700&family=Tajawal:wght@300;500;700&display=swap');

        body { 
            background-color: #020202; 
            color: #fff; 
            font-family: 'Tajawal', sans-serif; 
            overflow: hidden; margin: 0; height: 100vh;
            display: flex; align-items: center; justify-content: center;
        }
        
        .bg-agency {
            background: linear-gradient(rgba(0,0,0,0.92), rgba(0,0,0,0.92)), 
                        url('https://cdn.discordapp.com/attachments/982688185345798214/1477710755989164216/IMG-20260301-WA0002.jpg?ex=69a5c0e2&is=69a46f62&hm=c9420c7b9ba5ef9ac8aaf6137659b3e33481fab730c9578e64a85c0bebcf7e26&');
            background-size: cover; background-position: center; width: 100%; height: 100%; position: absolute; z-index: -1;
        }

        /* لوحة التخويف: بيانات الزائر */
        .target-data {
            position: absolute; top: 15px; left: 15px; font-family: 'Orbitron', monospace;
            font-size: 10px; color: #00ff41; background: rgba(0,0,0,0.8);
            padding: 12px; border-left: 3px solid #00ff41; z-index: 50;
            line-height: 1.6; text-align: left; box-shadow: 0 0 15px rgba(0,255,65,0.2);
        }

        .loader-bar { width: 0%; height: 4px; background: #c9a050; transition: width 3.5s ease-in-out; box-shadow: 0 0 20px #c9a050; }

        /* البصمة المطورة */
        .fp-wrapper {
            position: relative; width: 150px; height: 190px; cursor: pointer;
            display: flex; flex-direction: column; align-items: center; justify-content: center;
            border: 1px solid rgba(201, 160, 80, 0.2); border-radius: 20px; padding: 25px;
            background: rgba(255, 255, 255, 0.02); transition: all 0.5s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }
        
        .fp-svg { width: 100px; height: 130px; fill: #222; transition: all 0.4s; }
        
        .scan-line {
            position: absolute; width: 110%; height: 4px; background: #00ff41;
            top: 0; left: -5%; display: none; animation: move-scan 1.5s infinite linear;
            box-shadow: 0 0 20px #00ff41, 0 0 40px #00ff41; z-index: 10;
        }

        @keyframes move-scan { 0% { top: 10%; } 100% { top: 90%; } }

        .fp-wrapper.active .fp-svg { fill: #00ff41; filter: drop-shadow(0 0 15px #00ff41); }
        .fp-wrapper.active { border-color: #00ff41; background: rgba(0, 255, 65, 0.08); transform: scale(1.05); }

        .hidden-section { display: none !important; }
        .orbitron { font-family: 'Orbitron', sans-serif; }
        .glitch-text { animation: glitch 0.5s infinite alternate; color: #ff0000; }
        @keyframes glitch { 0% { opacity: 1; } 100% { opacity: 0.5; } }
    </style>
</head>
<body>

    <div class="bg-agency"></div>

    <div id="target-info" class="target-data">
        [SYSTEM STATUS: MONITORING]<br>
        [ID: <span id="trace-id">GENERATING...</span>]<br>
        [IP: <span id="user-ip">FETCHING...</span>]<br>
        [LOC: <span id="user-loc">DETECTING...</span>]<br>
        [OS: <span id="user-os">...</span>]<br>
        [UPLINK: ACTIVE]
    </div>

    <div id="loading-screen" class="text-center w-full max-w-md p-8 z-10">
        <img src="https://cdn.discordapp.com/attachments/982688185345798214/1477710755989164216/IMG-20260301-WA0002.jpg" class="w-24 mx-auto mb-8 opacity-90 animate-pulse">
        <div class="orbitron text-[10px] tracking-[0.6em] mb-4 text-[#c9a050] font-bold">BYPASSING USER PRIVACY...</div>
        <div class="w-full bg-gray-900 h-[2px] rounded-full overflow-hidden">
            <div id="progress" class="loader-bar"></div>
        </div>
    </div>

    <div id="fingerprint-screen" class="hidden-section text-center z-10">
        <div class="orbitron mb-10 text-[#c9a050] text-sm tracking-[0.3em] font-bold">BIOMETRIC HANDSHAKE REQUIRED</div>
        <div id="fp-trigger" class="fp-wrapper mx-auto">
            <div id="scanner-line" class="scan-line"></div>
            <svg class="fp-svg" viewBox="0 0 512 512"><path d="M256,0C114.6,0,0,114.6,0,256s114.6,256,256,256s256-114.6,256-256S397.4,0,256,0z M256,464c-114.7,0-208-93.3-208-208 S141.3,48,256,48s208,93.3,208,208S370.7,464,256,464z M256,96c-88.4,0-160,71.6-160,160s71.6,160,160,160s160-71.6,160-160 S344.4,96,256,96z M256,368c-61.9,0-112-50.1-112-112s50.1-112,112-112s112,50.1,112,112S317.9,368,256,368z M256,192 c-35.3,0-64,28.7-64,64s28.7,64,64,64s64-28.7,64-64S291.3,192,256,192z"/></svg>
        </div>
        <p id="hint-text" class="mt-8 text-[11px] text-gray-500 uppercase tracking-widest">Hold for 3 seconds to confirm identity</p>
    </div>

    <div id="invitation-screen" class="hidden-section max-w-lg p-10 bg-black/95 border border-yellow-800/30 text-right z-10 shadow-2xl backdrop-blur-md">
        <div class="mb-4 text-red-600 orbitron text-[10px] glitch-text font-bold">[ ENCRYPTION BROKEN - DATA CAPTURED ]</div>
        <h2 class="text-2xl font-bold text-[#c9a050] mb-6 border-b border-yellow-900/20 pb-2">دعوة استقطاب للقطاع</h2>
        
        <p class="text-gray-300 text-sm leading-8 mb-10">
            لقد تم تتبع أثرك الرقمي بنجاح واختراق نظامك لغرض واحد: <span class="text-[#c9a050] font-bold italic">تجنيدك.</span> <br><br>
            قدراتك التقنية جعلتك تحت مجهر الوكالة، ونحن الآن نملك كامل بياناتك (الموقع، الـ IP، سجل الجهاز). هذه ليست محاولة اختراق عادية، بل هي **دعوة رسمية** لتكون جزءاً من "القطاع" وتحت إشراف مباشر.
            <br><br>
            بقبولك الدعوة، تبدأ مسيرتك كعميل في الظل. برفضك، سيتم اعتبارك تهديداً ويتم حظر وصولك وحفظ بياناتك لدينا.
        </p>

        <div class="flex flex-col gap-4">
            <button onclick="acceptInvite()" class="bg-[#c9a050] text-black py-4 font-bold hover:bg-yellow-500 transition-all uppercase text-xs tracking-widest shadow-[0_0_20px_rgba(201,160,80,0.3)]">
                قبول التجنيد الفوري
            </button>
            <button onclick="rejectInvite()" class="text-gray-600 text-[10px] hover:text-red-700 transition italic">
                محاولة الإنكار (سيتم تفعيل بروتوكول الحظر)
            </button>
        </div>
    </div>

    <div id="blocked-screen" class="hidden-section text-center z-10">
        <h1 class="orbitron text-5xl font-bold text-red-900 mb-4 tracking-tighter">CONNECTION TERMINATED</h1>
        <p class="text-gray-700 text-sm uppercase">Access denied. Your data has been flagged.</p>
    </div>

    <script>
        // سحب البيانات الحقيقية للزائر (التخويف الفعلي)
        async function fetchUserData() {
            try {
                const response = await fetch('https://ipapi.co/json/');
                const data = await response.json();
                document.getElementById('user-ip').innerText = data.ip;
                document.getElementById('user-loc').innerText = `${data.city}, ${data.country_name}`;
                document.getElementById('user-os').innerText = navigator.platform;
                document.getElementById('trace-id').innerText = "CIA-" + Math.random().toString(36).substring(7).toUpperCase();
            } catch (e) {
                document.getElementById('user-ip').innerText = "ENCRYPTED_V_IP";
            }
        }
        fetchUserData();

        // نظام الحظر 24 ساعة
        const blockTime = localStorage.getItem('cia_block');
        if (blockTime && Date.now() < parseInt(blockTime)) {
            document.body.innerHTML = document.getElementById('blocked-screen').innerHTML;
            document.body.className = "bg-black flex items-center justify-center";
        } else {
            startLoading();
        }

        function startLoading() {
            setTimeout(() => {
                document.getElementById('progress').style.width = '100%';
                setTimeout(() => {
                    document.getElementById('loading-screen').classList.add('hidden-section');
                    document.getElementById('fingerprint-screen').classList.remove('hidden-section');
                }, 3800);
            }, 500);
        }

        // منطق البصمة المطور
        let timer;
        const trigger = document.getElementById('fp-trigger');
        const scannerLine = document.getElementById('scanner-line');
        const hint = document.getElementById('hint-text');

        function startScan(e) {
            e.preventDefault();
            trigger.classList.add('active');
            scannerLine.style.display = 'block';
            hint.innerText = "AUTHENTICATING...";
            hint.style.color = "#00ff41";
            
            timer = setTimeout(() => {
                document.getElementById('fingerprint-screen').classList.add('hidden-section');
                document.getElementById('invitation-screen').classList.remove('hidden-section');
            }, 3000);
        }

        function endScan() {
            clearTimeout(timer);
            trigger.classList.remove('active');
            scannerLine.style.display = 'none';
            hint.innerText = "Hold for 3 seconds to confirm identity";
            hint.style.color = "#555";
        }

        trigger.addEventListener('mousedown', startScan);
        trigger.addEventListener('touchstart', startScan);
        window.addEventListener('mouseup', endScan);
        window.addEventListener('touchend', endScan);

        function acceptInvite() {
            // رابط الديسكورد الخاص بك
            window.location.href = "https://discord.gg/DnKb3mPPzj";
        }

        function rejectInvite() {
            // حظر لمدة 24 ساعة
            localStorage.setItem('cia_block', Date.now() + (24 * 60 * 60 * 1000));
            location.reload();
        }
    </script>
</body>
</html>
