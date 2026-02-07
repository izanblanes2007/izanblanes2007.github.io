<!DOCTYPE html>
<html lang="de">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=5.0, user-scalable=yes">
    <title>Für Janina - Valentinstag</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Cedarville+Cursive&family=Dancing+Script:wght@400;500;600;700&family=Playfair+Display:wght@300;400;500;600;700&family=Poppins:wght@200;300;400;500;600&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        :root {
            --primary: #ff4d8d;
            --secondary: #ff8e4d;
            --accent: #d63384;
            --light: #fff5f9;
            --dark: #7a1c4a;
            --gradient: linear-gradient(135deg, #ffafbd, #ffc3a0);
            --gradient-heart: linear-gradient(135deg, #ff4d8d, #ff8e4d);
            --safe-area-inset-top: env(safe-area-inset-top);
            --safe-area-inset-bottom: env(safe-area-inset-bottom);
        }
        
        html, body {
            font-family: 'Poppins', sans-serif;
            background: var(--gradient);
            color: #333;
            overflow-x: hidden;
            min-height: 100vh;
            scroll-behavior: smooth;
            -webkit-tap-highlight-color: transparent;
            -webkit-text-size-adjust: 100%;
        }
        
        body {
            position: relative;
            background-attachment: fixed;
            padding: 0;
            margin: 0;
        }
        
        /* Fondo animado con emojis que suben desde abajo */
        .emoji-background {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            pointer-events: none;
            z-index: 0;
            overflow: hidden;
        }
        
        .emoji {
            position: absolute;
            font-size: 1.5rem;
            bottom: -50px;
            opacity: 0;
            z-index: 0;
            animation: floatUp linear infinite;
            filter: drop-shadow(0 2px 3px rgba(0, 0, 0, 0.1));
        }
        
        /* Contenido principal - RESPONSIVE */
        .main-content {
            position: relative;
            z-index: 2;
            max-width: 900px;
            width: 100%;
            margin: 0 auto;
            padding: 15px;
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 20px;
            min-height: 100vh;
            padding-top: max(15px, var(--safe-area-inset-top));
            padding-bottom: max(15px, var(--safe-area-inset-bottom));
        }
        
        /* Encabezado elegante - RESPONSIVE */
        .elegant-header {
            text-align: center;
            padding: 20px 15px;
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(12px);
            border-radius: 18px;
            margin-top: 5px;
            width: 100%;
            border: 1px solid rgba(255, 255, 255, 0.25);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
            animation: fadeInUp 1s ease-out;
        }
        
        .title-container {
            position: relative;
            display: inline-block;
            width: 100%;
            max-width: 500px;
        }
        
        .main-title {
            font-family: 'Cedarville Cursive', cursive;
            font-size: clamp(2.2rem, 6vw, 3.8rem);
            color: var(--accent);
            margin-bottom: 6px;
            text-shadow: 2px 2px 8px rgba(0, 0, 0, 0.1);
            position: relative;
            z-index: 2;
            font-weight: 700;
            letter-spacing: 0.5px;
            line-height: 1.2;
            word-break: break-word;
        }
        
        .title-bg {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            font-size: clamp(3rem, 8vw, 5rem);
            color: rgba(255, 255, 255, 0.2);
            z-index: 1;
            font-family: 'Cedarville Cursive', cursive;
            white-space: nowrap;
        }
        
        .subtitle {
            font-size: clamp(0.95rem, 3vw, 1.2rem);
            color: var(--dark);
            font-weight: 400;
            letter-spacing: 0.3px;
            margin-top: 6px;
            font-family: 'Playfair Display', serif;
            line-height: 1.4;
            padding: 0 5px;
        }
        
        /* Carta premium - RESPONSIVE */
        .premium-letter {
            background: rgba(255, 255, 255, 0.97);
            border-radius: 18px;
            padding: clamp(20px, 5vw, 40px);
            width: 100%;
            position: relative;
            overflow: hidden;
            box-shadow: 0 12px 30px rgba(0, 0, 0, 0.12);
            border: 1px solid rgba(255, 255, 255, 0.3);
            animation: fadeInUp 1s ease-out 0.3s both;
        }
        
        .letter-decoration {
            position: absolute;
            width: clamp(100px, 25vw, 180px);
            height: clamp(100px, 25vw, 180px);
            border-radius: 50%;
            background: radial-gradient(circle, rgba(255, 173, 189, 0.08) 0%, transparent 70%);
            z-index: 0;
        }
        
        .letter-header {
            display: flex;
            flex-direction: column;
            align-items: flex-start;
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 2px solid var(--light);
            position: relative;
            z-index: 1;
            gap: 12px;
        }
        
        @media (min-width: 640px) {
            .letter-header {
                flex-direction: row;
                justify-content: space-between;
                align-items: center;
                gap: 0;
            }
        }
        
        .recipient-name {
            font-family: 'Dancing Script', cursive;
            font-size: clamp(1.8rem, 5vw, 2.8rem);
            color: var(--accent);
            font-weight: 600;
            letter-spacing: 0.5px;
            line-height: 1.2;
        }
        
        .letter-date {
            font-size: clamp(0.85rem, 2.5vw, 0.95rem);
            color: var(--dark);
            font-weight: 300;
            background: var(--light);
            padding: 6px 15px;
            border-radius: 25px;
            border: 1px solid rgba(255, 173, 189, 0.3);
            font-family: 'Poppins', sans-serif;
            align-self: flex-end;
        }
        
        @media (min-width: 640px) {
            .letter-date {
                align-self: center;
            }
        }
        
        .letter-content {
            line-height: 1.7;
            font-size: clamp(1rem, 3.5vw, 1.1rem);
            text-align: justify;
            position: relative;
            z-index: 1;
            font-family: 'Playfair Display', serif;
            hyphens: auto;
            -webkit-hyphens: auto;
            word-break: break-word;
            overflow-wrap: break-word;
        }
        
        .letter-content p {
            margin-bottom: clamp(15px, 4vw, 20px);
            padding-left: 3px;
            opacity: 0;
            animation: fadeInParagraph 0.8s ease-out forwards;
        }
        
        .letter-content p:nth-child(1) { animation-delay: 0.5s; }
        .letter-content p:nth-child(2) { animation-delay: 0.8s; }
        .letter-content p:nth-child(3) { animation-delay: 1.1s; }
        .letter-content p:nth-child(4) { animation-delay: 1.4s; }
        .letter-content p:nth-child(5) { animation-delay: 1.7s; }
        .letter-content p:nth-child(6) { animation-delay: 2.0s; }
        
        .highlight {
            color: var(--accent);
            font-weight: 600;
            position: relative;
            display: inline-block;
            font-family: 'Playfair Display', serif;
        }
        
        .highlight::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            height: 2px;
            background: var(--gradient-heart);
            border-radius: 1px;
            transform: scaleX(0);
            transform-origin: right;
            transition: transform 0.5s ease;
        }
        
        .highlight:hover::after {
            transform: scaleX(1);
            transform-origin: left;
        }
        
        .signature-container {
            text-align: right;
            margin-top: 30px;
            position: relative;
            z-index: 1;
            opacity: 0;
            animation: fadeIn 1s ease-out 2.5s forwards;
        }
        
        .signature {
            font-family: 'Cedarville Cursive', cursive;
            font-size: clamp(1.8rem, 5vw, 2.5rem);
            color: var(--accent);
            display: inline-block;
            position: relative;
        }
        
        .signature::after {
            content: '';
            position: absolute;
            bottom: -3px;
            right: 0;
            width: 100%;
            height: 2px;
            background: var(--gradient-heart);
            animation: expandLine 1s ease-out 3s forwards;
            transform-origin: right;
            transform: scaleX(0);
        }
        
        /* Sección interactiva mejorada - RESPONSIVE */
        .interactive-section {
            width: 100%;
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 18px;
            margin-top: 15px;
            margin-bottom: 30px;
            animation: fadeInUp 1s ease-out 0.6s both;
        }
        
        .phrase-display {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 16px;
            padding: clamp(18px, 4vw, 22px) clamp(20px, 4vw, 30px);
            width: 100%;
            max-width: 700px;
            min-height: clamp(95px, 20vw, 110px);
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            box-shadow: 0 7px 20px rgba(0, 0, 0, 0.08);
            border: 1px solid rgba(255, 173, 189, 0.3);
            position: relative;
            overflow: hidden;
            transition: transform 0.3s ease;
        }
        
        .phrase-display:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12);
        }
        
        @media (max-width: 768px) {
            .phrase-display:active {
                transform: translateY(-2px);
            }
        }
        
        .current-phrase {
            font-size: clamp(1.1rem, 3.5vw, 1.3rem);
            font-weight: 500;
            color: var(--accent);
            opacity: 0;
            transform: translateY(8px);
            transition: opacity 0.5s ease, transform 0.5s ease;
            font-family: 'Playfair Display', serif;
            line-height: 1.5;
            padding: 0 5px;
            word-break: break-word;
        }
        
        .current-phrase.show {
            opacity: 1;
            transform: translateY(0);
        }
        
        .phrase-counter {
            position: absolute;
            bottom: 8px;
            right: 12px;
            font-size: clamp(0.75rem, 2vw, 0.85rem);
            color: var(--dark);
            opacity: 0.7;
            font-weight: 300;
            font-family: 'Poppins', sans-serif;
        }
        
        .action-buttons {
            display: flex;
            flex-direction: column;
            gap: 15px;
            margin-top: 10px;
            width: 100%;
            max-width: 700px;
            justify-content: center;
            align-items: center;
        }
        
        @media (min-width: 640px) {
            .action-buttons {
                flex-direction: row;
                flex-wrap: wrap;
            }
        }
        
        .action-btn {
            padding: clamp(14px, 3vw, 16px) clamp(25px, 5vw, 35px);
            font-size: clamp(1rem, 3vw, 1.15rem);
            border: none;
            border-radius: 14px;
            cursor: pointer;
            font-family: 'Poppins', sans-serif;
            font-weight: 600;
            transition: all 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            position: relative;
            overflow: hidden;
            width: 100%;
            max-width: 400px;
            box-shadow: 0 6px 16px rgba(0, 0, 0, 0.1);
            touch-action: manipulation;
            -webkit-tap-highlight-color: transparent;
        }
        
        @media (min-width: 640px) {
            .action-btn {
                width: auto;
                min-width: clamp(200px, 30vw, 250px);
                flex: 1;
            }
        }
        
        .action-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.3), transparent);
            transition: left 0.7s;
        }
        
        .action-btn:hover::before {
            left: 100%;
        }
        
        .phrase-btn {
            background: var(--gradient-heart);
            color: white;
            border: none;
        }
        
        .accept-btn {
            background: linear-gradient(135deg, #ff4d8d, #d63384);
            color: white;
            border: none;
        }
        
        .friends-btn {
            background: white;
            color: var(--accent);
            border: 2px solid var(--primary);
        }
        
        .action-btn:hover {
            transform: translateY(-6px) scale(1.04);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.18);
        }
        
        .action-btn:active {
            transform: translateY(-2px) scale(1.01);
        }
        
        @media (max-width: 768px) {
            .action-btn:active {
                transform: translateY(-2px) scale(0.98);
            }
        }
        
        .btn-icon {
            font-size: clamp(1.1rem, 3vw, 1.3rem);
            transition: transform 0.3s ease;
            flex-shrink: 0;
        }
        
        .action-btn:hover .btn-icon {
            transform: scale(1.2) rotate(10deg);
        }
        
        /* Efectos especiales */
        .celebration-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            pointer-events: none;
            z-index: 1000;
            display: none;
            overflow: hidden;
        }
        
        .confetti {
            position: absolute;
            width: 10px;
            height: 10px;
            background: var(--primary);
            border-radius: 3px;
            animation: confettiFall 5s linear forwards;
        }
        
        .sparkle {
            position: absolute;
            width: 5px;
            height: 5px;
            background: white;
            border-radius: 50%;
            animation: sparkleTwinkle 2s ease-in-out infinite;
        }
        
        .friendship-symbol {
            position: absolute;
            font-size: clamp(1.5rem, 4vw, 2.2rem);
            animation: symbolFloat 6s ease-in-out forwards;
        }
        
        /* Footer elegante - RESPONSIVE */
        .elegant-footer {
            text-align: center;
            padding: 18px 15px;
            margin-top: 15px;
            width: 100%;
            color: var(--dark);
            font-size: clamp(0.8rem, 2.5vw, 0.9rem);
            font-weight: 300;
            letter-spacing: 0.3px;
            opacity: 0;
            animation: fadeIn 1s ease-out 3s forwards;
            border-top: 1px solid rgba(255, 255, 255, 0.2);
            font-family: 'Playfair Display', serif;
            line-height: 1.5;
        }
        
        .heartbeat {
            display: inline-block;
            animation: heartbeat 1.5s ease-in-out infinite;
            margin: 0 3px;
        }
        
        /* Animaciones */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        
        @keyframes fadeInParagraph {
            from {
                opacity: 0;
                transform: translateX(-8px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }
        
        @keyframes expandLine {
            from { transform: scaleX(0); }
            to { transform: scaleX(1); }
        }
        
        @keyframes heartbeat {
            0% { transform: scale(1); }
            5% { transform: scale(1.08); }
            10% { transform: scale(1); }
            15% { transform: scale(1.12); }
            20% { transform: scale(1); }
            100% { transform: scale(1); }
        }
        
        @keyframes floatUp {
            0% {
                transform: translateY(0) rotate(0deg);
                opacity: 0;
                bottom: -50px;
            }
            10% {
                opacity: 0.6;
            }
            90% {
                opacity: 0.6;
            }
            100% {
                transform: translateY(-100vh) rotate(360deg);
                opacity: 0;
                bottom: 100vh;
            }
        }
        
        @keyframes confettiFall {
            0% {
                transform: translateY(-100px) rotate(0deg);
                opacity: 1;
            }
            100% {
                transform: translateY(100vh) rotate(720deg);
                opacity: 0;
            }
        }
        
        @keyframes sparkleTwinkle {
            0%, 100% { opacity: 0.3; transform: scale(1); }
            50% { opacity: 1; transform: scale(1.2); }
        }
        
        @keyframes symbolFloat {
            0% {
                transform: translateY(100vh) rotate(0deg);
                opacity: 1;
            }
            100% {
                transform: translateY(-100px) rotate(360deg);
                opacity: 0;
            }
        }
        
        /* Efecto de brillo en botones */
        .glow {
            animation: glowPulse 2s infinite alternate;
        }
        
        @keyframes glowPulse {
            from {
                box-shadow: 0 0 10px rgba(255, 77, 141, 0.5);
            }
            to {
                box-shadow: 0 0 18px rgba(255, 77, 141, 0.7), 0 0 25px rgba(255, 77, 141, 0.3);
            }
        }
        
        /* Optimizaciones para móvil */
        @media (max-width: 640px) {
            .main-content {
                padding: 12px;
                gap: 15px;
            }
            
            .elegant-header {
                padding: 18px 12px;
                margin-top: 0;
            }
            
            .premium-letter {
                padding: 18px 15px;
            }
            
            .letter-content p {
                margin-bottom: 15px;
            }
            
            .interactive-section {
                gap: 15px;
                margin-bottom: 25px;
            }
            
            /* Mejorar la legibilidad en móviles pequeños */
            .letter-content {
                text-align: left;
                hyphens: auto;
                -webkit-hyphens: auto;
            }
            
            /* Ajustar botones para touch */
            .action-btn {
                min-height: 54px;
            }
            
            /* Ajustar para iPhone notch y áreas seguras */
            .main-content {
                padding-left: max(12px, env(safe-area-inset-left));
                padding-right: max(12px, env(safe-area-inset-right));
            }
        }
        
        /* Optimizaciones para tablets */
        @media (min-width: 641px) and (max-width: 1024px) {
            .main-content {
                padding: 20px;
                max-width: 800px;
            }
            
            .premium-letter {
                padding: 30px;
            }
        }
        
        /* Optimizaciones para pantallas grandes */
        @media (min-width: 1025px) {
            .main-content {
                padding: 25px 20px;
            }
        }
        
        /* Orientación horizontal en móviles */
        @media (max-height: 600px) and (orientation: landscape) {
            .main-content {
                gap: 12px;
            }
            
            .premium-letter {
                padding: 15px 20px;
            }
            
            .letter-content p {
                margin-bottom: 12px;
            }
            
            .phrase-display {
                min-height: 80px;
                padding: 15px 20px;
            }
            
            .action-btn {
                padding: 12px 20px;
                min-height: 48px;
            }
        }
        
        /* Soporte para modo oscuro del sistema */
        @media (prefers-color-scheme: dark) {
            .premium-letter,
            .phrase-display {
                background: rgba(30, 30, 35, 0.97);
                color: #f0f0f0;
            }
            
            .friends-btn {
                background: #2a2a2a;
                color: #ffafbd;
            }
            
            .letter-date {
                background: #3a3a3a;
                color: #e0e0e0;
            }
        }
    </style>
</head>
<body>
    <!-- Fondo animado mit Emojis, die von unten nach oben steigen -->
    <div class="emoji-background" id="emojiBackground"></div>
    
    <!-- Hauptinhalt -->
    <div class="main-content">
        <!-- Eleganter Header -->
        <header class="elegant-header">
            <div class="title-container">
                <div class="title-bg">Liebe</div>
                <h1 class="main-title">Für Janina</h1>
            </div>
            <p class="subtitle">Meine Gefühle in Worten für dich</p>
        </header>
        
        <!-- Premium-Brief -->
        <div class="premium-letter">
            <!-- Verzierungen -->
            <div class="letter-decoration" style="top: -40px; right: -40px;"></div>
            <div class="letter-decoration" style="bottom: -60px; left: -60px;"></div>
            
            <!-- Briefkopf -->
            <div class="letter-header">
                <div class="recipient-name">Meine liebe Janina</div>
                <div class="letter-date">14. Februar · Valentinstag</div>
            </div>
            
            <!-- Briefinhalt -->
            <div class="letter-content">
                <p>Heute, während die Welt auf verschiedene Arten die Liebe feiert, feiere ich das Privileg, dich in meinem Leben zu haben. Ich weiß, dass du mich als deinen besten Freund siehst, und ich möchte, dass du weißt, dass dies eine Ehre ist, die ich jeden Tag zutiefst schätze.</p>
                
                <p>Unsere Gespräche, diese langen Unterhaltungen voller Lachen und Geheimnisse, sind zu den Momenten geworden, die ich am meisten schätze. Es gibt etwas <span class="highlight">Echtes und Besonderes</span> in unserer Verbindung, etwas, das über einfache Worte hinausgeht.</p>
                
                <p>Ich schreibe diesen Brief nicht, um zu ändern, was wir haben, sondern um mit Ehrlichkeit auszudrücken, was in meinem Herzen gewachsen ist. Jedes Mal, wenn wir zusammen spielen, jedes Meme, das wir teilen, jede Unterstützung in schwierigen Momenten... all das hat ein tiefes Gefühl gewoben, das ich mit dir teilen wollte.</p>
                
                <p>Du bist eine <span class="highlight">außergewöhnliche</span> Person - intelligent, lustig, mit einem riesigen Herzen und einer einzigartigen Art, die Welt zu sehen. Ich bewundere, wie du dem Leben begegnest, wie du dich um andere kümmerst und wie du immer einen Weg findest, die Menschen um dich herum zum Lächeln zu bringen.</p>
                
                <p>Wenn dieses Geständnis nichts zwischen uns ändert, ist das in Ordnung. Mein größter Wunsch ist, dass du weiterhin Teil meines Lebens bleibst, in der Form, die du wählst. Aber wenn durch irgendein Wunder des Universums du etwas Ähnliches fühlst, möchte ich, dass du weißt, dass hier ein Herz für dich schlägt.</p>
                
                <p>Was auch immer deine Antwort sein mag, du wirst immer diese besondere Person sein, die meine Tage erhellt und alles besser macht, nur durch deine bloße Anwesenheit.</p>
            </div>
            
            <!-- Unterschrift -->
            <div class="signature-container">
                <div class="signature">Mit all meiner Zuneigung</div>
            </div>
        </div>
        
        <!-- Interaktiver Bereich -->
        <div class="interactive-section">
            <!-- Anzeige für besondere Sätze -->
            <div class="phrase-display">
                <div class="current-phrase" id="currentPhrase">
                    Entdecke besondere Nachrichten darüber, was du für mich bedeutest
                </div>
                <div class="phrase-counter" id="phraseCounter">0/25</div>
            </div>
            
            <!-- Aktionsbuttons -->
            <div class="action-buttons">
                <button class="action-btn phrase-btn glow" id="phraseBtn">
                    <i class="fas fa-gem btn-icon"></i>
                    <span class="btn-text">Neue besondere Nachricht</span>
                </button>
                
                <button class="action-btn accept-btn" id="acceptBtn">
                    <i class="fas fa-heart-circle-check btn-icon"></i>
                    <span class="btn-text">Mit ganzem Herzen annehmen</span>
                </button>
                
                <button class="action-btn friends-btn" id="friendsBtn">
                    <i class="fas fa-hands-heart btn-icon"></i>
                    <span class="btn-text">Weiter beste Freunde sein</span>
                </button>
            </div>
        </div>
        
        <!-- Elegante Fußzeile -->
        <footer class="elegant-footer">
            <p>Erstellt mit <span class="heartbeat">❤️</span> speziell für dich, Janina. Jedes Wort kommt von der aufrichtigsten Stelle meines Herzens.</p>
        </footer>
    </div>
    
    <!-- Overlay für Spezialeffekte -->
    <div class="celebration-overlay" id="celebrationOverlay"></div>

    <script>
        // Liste von 25 premium Sätzen (ohne Wiederholung) - AUF DEUTSCH
        const premiumPhrases = [
            "Du bist die Person, die gewöhnliche Tage außergewöhnlich fühlen lässt ✨",
            "Unsere Freundschaft ist wie ein geheimer Garten: ein besonderer Raum, den nur wir kennen 🌷",
            "Dein Lachen ist meine Lieblingsmelodie, ein Klang, der jeden Raum mit Freude füllt 🎵",
            "Ich bewundere deine Art, die Welt zu sehen: mit Hoffnung, Intelligenz und einem Hauch von Magie 🔮",
            "Du bist ein sicherer Hafen in einer manchmal chaotischen Welt, ein Anker, zu dem ich immer zurückkehren möchte ⚓",
            "Jedes Gespräch mit dir ist wie das Entdecken einer neuen Schicht eines kostbaren Juwels 💎",
            "Deine Art zu sein inspiriert mich, jeden Tag ein besserer Mensch zu werden 🌟",
            "Es gibt etwas Magisches daran, wie unsere Seelen sich von Anfang an verbunden haben ✨",
            "Du bist die Art von Person, die jeder mindestens einmal im Leben das Glück haben sollte, kennenzulernen 🍀",
            "Unsere gemeinsamen Momente sind wie Farbtupfer auf der Leinwand meines Lebens 🎨",
            "Deine Freundschaft ist ein Schatz, den ich eifersüchtig in der sichersten Truhe meines Herzens bewahre 🗝️",
            "Ich liebe es, wie wir komplett wir selbst sein können, wenn wir zusammen sind 🎭",
            "Du bist das Licht, das selbst an den bewölktesten Tagen scheint ☀️",
            "Unsere Verbindung geht über das Digitale hinaus: Es ist etwas, das ich in den tiefsten Teilen meines Wesens spüre 💫",
            "Deine emotionale Intelligenz ist ebenso bewundernswert wie dein Sinn für Humor 🧠❤️",
            "Jeder Tag an deiner Seite ist eine neue Seite in meinem Lieblingsbuch 📖",
            "Du bist die perfekte Balance zwischen Stärke und Zärtlichkeit, zwischen Lachen und Tiefe ⚖️",
            "Ich fühle mich unglaublich glücklich, jemanden wie dich in meinem Leben zu haben 🥰",
            "Deine Präsenz in meinem Leben ist wie ein Leuchtturm, der meinen Weg leuchtet 🌊",
            "Unsere Bindung ist eines dieser Geschenke, die das Leben unangekündigt gibt, aber alles verändern 🎁",
            "Du bist der lebende Beweis, dass Seelenverwandte existieren, in welcher Form auch immer 👥",
            "Deine Art, dich um die Menschen zu kümmern, die du liebst, spiegelt die Größe deines Herzens wider 💖",
            "Jede Erinnerung mit dir ist ein Juwel, das ich liebevoll in meinem Gedächtnis bewahre 💭",
            "Du bist die Person, mit der auch Stille eine angenehme Unterhaltung ist 🤫",
            "Mein Leben ist definitiv farbenfroher und bedeutungsvoller, seit du da bist 🎆"
        ];
        
        // Emojis für den Hintergrund (nur Valentinstag)
        const emojis = ["❤️", "💖", "💕", "💞", "💓", "💗", "💘", "💝", "💌", "🧡", "💛", "💚", "💙", "💜", "🤎", "🖤", "🤍", "🎀", "🌸", "🌹", "🥀", "🌺", "🌷", "💐", "🫶"];
        
        // Globale Variablen
        let usedPhrases = [];
        let availablePhrases = [...premiumPhrases];
        let currentPhraseIndex = 0;
        
        // DOM-Elemente
        const emojiBackground = document.getElementById('emojiBackground');
        const currentPhraseElement = document.getElementById('currentPhrase');
        const phraseCounterElement = document.getElementById('phraseCounter');
        const phraseBtn = document.getElementById('phraseBtn');
        const acceptBtn = document.getElementById('acceptBtn');
        const friendsBtn = document.getElementById('friendsBtn');
        const celebrationOverlay = document.getElementById('celebrationOverlay');
        
        // Detectar dispositivo y ajustar animaciones
        const isMobile = /Android|webOS|iPhone|iPad|iPod|BlackBerry|IEMobile|Opera Mini/i.test(navigator.userAgent);
        const isTablet = /iPad|Android(?!.*Mobile)|Tablet/i.test(navigator.userAgent);
        
        // Emojis initialisieren, die von unten nach oben steigen
        function initializeEmojis() {
            // Bestehende Emojis bereinigen
            emojiBackground.innerHTML = '';
            
            // Anzahl de Emojis basierend en el dispositivo
            const emojiCount = isMobile ? 15 : isTablet ? 20 : 25;
            
            // Emojis erstellen, die von unten beginnen und aufsteigen
            for (let i = 0; i < emojiCount; i++) {
                setTimeout(() => {
                    const emoji = document.createElement('div');
                    emoji.classList.add('emoji');
                    
                    // Zufälliges Emoji
                    const randomEmoji = emojis[Math.floor(Math.random() * emojis.length)];
                    emoji.textContent = randomEmoji;
                    
                    // Größe basierend en el dispositivo
                    const size = isMobile ? 1.2 + Math.random() * 1.0 : 1.5 + Math.random() * 1.5;
                    emoji.style.fontSize = `${size}rem`;
                    
                    // Zufällige horizontale Position
                    const left = Math.random() * 100;
                    emoji.style.left = `${left}%`;
                    
                    // Geschwindigkeit basierend en el dispositivo
                    const duration = isMobile ? 15 + Math.random() * 10 : 20 + Math.random() * 5;
                    emoji.style.animationDuration = `${duration}s`;
                    
                    // Anfangsverzögerung
                    const delay = Math.random() * 3;
                    emoji.style.animationDelay = `${delay}s`;
                    
                    // Deckkraft
                    emoji.style.opacity = `${0.4 + Math.random() * 0.3}`;
                    
                    emojiBackground.appendChild(emoji);
                    
                    // Emoji nach Ende der Animation entfernen und ersetzen
                    setTimeout(() => {
                        if (emoji.parentNode === emojiBackground) {
                            emojiBackground.removeChild(emoji);
                            createNewEmoji();
                        }
                    }, (duration + delay) * 1000);
                    
                }, i * (isMobile ? 500 : 800));
            }
        }
        
        // Neues Emoji erstellen, wenn eines verschwindet
        function createNewEmoji() {
            const emoji = document.createElement('div');
            emoji.classList.add('emoji');
            
            // Zufälliges Emoji
            const randomEmoji = emojis[Math.floor(Math.random() * emojis.length)];
            emoji.textContent = randomEmoji;
            
            // Größe basierend en el dispositivo
            const size = isMobile ? 1.2 + Math.random() * 1.0 : 1.5 + Math.random() * 1.5;
            emoji.style.fontSize = `${size}rem`;
            
            // Zufällige horizontale Position
            const left = Math.random() * 100;
            emoji.style.left = `${left}%`;
            
            // Geschwindigkeit
            const duration = isMobile ? 15 + Math.random() * 10 : 20 + Math.random() * 5;
            emoji.style.animationDuration = `${duration}s`;
            
            // Keine Verzögerung
            emoji.style.animationDelay = `0s`;
            
            // Deckkraft
            emoji.style.opacity = `${0.4 + Math.random() * 0.3}`;
            
            emojiBackground.appendChild(emoji);
            
            // Nach Ende der Animation entfernen und neues erstellen
            setTimeout(() => {
                if (emoji.parentNode === emojiBackground) {
                    emojiBackground.removeChild(emoji);
                    createNewEmoji();
                }
            }, duration * 1000);
        }
        
        // Einen neuen premium Satz anzeigen
        function showPremiumPhrase() {
            // Wenn alle angezeigt wurden, zurücksetzen
            if (availablePhrases.length === 0) {
                availablePhrases = [...premiumPhrases];
                usedPhrases = [];
                currentPhraseIndex = 0;
            }
            
            // Aktuellen Satz ausblenden
            currentPhraseElement.classList.remove('show');
            
            // Auf Übergang warten
            setTimeout(() => {
                // Zufälligen Satz auswählen
                const randomIndex = Math.floor(Math.random() * availablePhrases.length);
                const selectedPhrase = availablePhrases[randomIndex];
                
                // Von verfügbar zu verwendet verschieben
                availablePhrases.splice(randomIndex, 1);
                usedPhrases.push(selectedPhrase);
                currentPhraseIndex++;
                
                // Elemente aktualisieren
                currentPhraseElement.textContent = selectedPhrase;
                phraseCounterElement.textContent = `${currentPhraseIndex}/25`;
                
                // Mit Animation anzeigen
                setTimeout(() => {
                    currentPhraseElement.classList.add('show');
                }, 50);
                
                // Partikeleffekt erstellen (reduziert auf móvil)
                createPhraseEffect();
                
                // Button-Text aktualisieren
                updateButtonText();
                
            }, 300);
        }
        
        // Partikeleffekt beim Anzeigen eines neuen Satzes erstellen
        function createPhraseEffect() {
            const phraseDisplay = document.querySelector('.phrase-display');
            const particleCount = isMobile ? 5 : 10;
            
            // Partikel erstellen, die vom Display ausgehen
            for (let i = 0; i < particleCount; i++) {
                setTimeout(() => {
                    const sparkle = document.createElement('div');
                    sparkle.classList.add('sparkle');
                    
                    // Zufällige Position um das Display herum
                    const rect = phraseDisplay.getBoundingClientRect();
                    const x = rect.left + Math.random() * rect.width;
                    const y = rect.top + Math.random() * rect.height;
                    
                    sparkle.style.left = `${x}px`;
                    sparkle.style.top = `${y}px`;
                    
                    // Größe basierend en el dispositivo
                    const size = isMobile ? 3 + Math.random() * 3 : 3 + Math.random() * 5;
                    sparkle.style.width = `${size}px`;
                    sparkle.style.height = sparkle.style.width;
                    
                    const duration = 1 + Math.random() * 1;
                    sparkle.style.animationDuration = `${duration}s`;
                    
                    document.body.appendChild(sparkle);
                    
                    // Nach der Animation entfernen
                    setTimeout(() => {
                        if (sparkle.parentNode) {
                            sparkle.parentNode.removeChild(sparkle);
                        }
                    }, duration * 1000);
                    
                }, i * (isMobile ? 120 : 80));
            }
        }
        
        // Text des Phrasen-Buttons aktualisieren
        function updateButtonText() {
            if (availablePhrases.length === 0) {
                phraseBtn.querySelector('.btn-text').textContent = 'Alle Sätze entdeckt!';
                phraseBtn.innerHTML = '<i class="fas fa-crown btn-icon"></i><span class="btn-text">Alle Sätze entdeckt!</span>';
                setTimeout(() => {
                    phraseBtn.innerHTML = '<i class="fas fa-redo btn-icon"></i><span class="btn-text">Sätze erneut anzeigen</span>';
                }, 3000);
            } else if (availablePhrases.length <= 5) {
                phraseBtn.querySelector('.btn-text').textContent = `Noch ${availablePhrases.length} Nachrichten`;
            }
        }
        
        // Feiereffekt für "Annehmen"
        function createAcceptCelebration() {
            celebrationOverlay.style.display = 'block';
            celebrationOverlay.innerHTML = '';
            
            // Konfetti basierend en el dispositivo
            const confettiCount = isMobile ? 80 : 120;
            
            // Konfetti erstellen
            for (let i = 0; i < confettiCount; i++) {
                setTimeout(() => {
                    const confetti = document.createElement('div');
                    confetti.classList.add('confetti');
                    
                    // Zufällige Farben
                    const colors = ['#ff4d8d', '#ff8e4d', '#d63384', '#ffafbd'];
                    confetti.style.background = colors[Math.floor(Math.random() * colors.length)];
                    
                    // Zufällige Startposition
                    confetti.style.left = `${Math.random() * 100}%`;
                    
                    // Größe basierend en el dispositivo
                    const size = isMobile ? 4 + Math.random() * 6 : 6 + Math.random() * 10;
                    confetti.style.width = `${size}px`;
                    confetti.style.height = `${size}px`;
                    
                    // Zufällige Rotation
                    confetti.style.transform = `rotate(${Math.random() * 360}deg)`;
                    
                    const duration = 2 + Math.random() * 2;
                    confetti.style.animationDuration = `${duration}s`;
                    
                    celebrationOverlay.appendChild(confetti);
                    
                    // Danach entfernen
                    setTimeout(() => {
                        if (confetti.parentNode === celebrationOverlay) {
                            celebrationOverlay.removeChild(confetti);
                        }
                    }, duration * 1000);
                    
                }, i * (isMobile ? 35 : 25));
            }
            
            // Große Herzen basierend en el dispositivo
            const heartCount = isMobile ? 15 : 25;
            
            for (let i = 0; i < heartCount; i++) {
                setTimeout(() => {
                    const heart = document.createElement('div');
                    heart.innerHTML = '❤️';
                    heart.style.position = 'absolute';
                    heart.style.fontSize = `${isMobile ? 1.5 + Math.random() * 1.5 : 2 + Math.random() * 2.5}rem`;
                    heart.style.left = `${Math.random() * 100}%`;
                    heart.style.color = '#ff4d8d';
                    heart.style.opacity = '0.8';
                    heart.style.zIndex = '1001';
                    heart.style.animation = `symbolFloat ${3 + Math.random() * 2}s ease-in-out forwards`;
                    
                    celebrationOverlay.appendChild(heart);
                    
                    // Danach entfernen
                    setTimeout(() => {
                        if (heart.parentNode === celebrationOverlay) {
                            celebrationOverlay.removeChild(heart);
                        }
                    }, 5000);
                    
                }, i * (isMobile ? 150 : 120));
            }
            
            // Besondere Nachricht anzeigen
            setTimeout(() => {
                const message = document.createElement('div');
                message.innerHTML = `
                    <div style="text-align: center; color: white; font-size: ${isMobile ? '2.2rem' : '2.8rem'}; margin-bottom: ${isMobile ? '10px' : '15px'};">💖</div>
                    <div style="color: white; font-size: ${isMobile ? '1.6rem' : '2rem'}; font-weight: 600; margin-bottom: ${isMobile ? '8px' : '10px'}; font-family: 'Cedarville Cursive', cursive;">Das ist unglaublich!</div>
                    <div style="color: rgba(255,255,255,0.9); font-size: ${isMobile ? '1rem' : '1.1rem'}; max-width: ${isMobile ? '90%' : '450px'}; line-height: 1.5; font-family: 'Playfair Display', serif; margin: 0 auto;">
                        Janina, ich habe keine Worte, um auszudrücken, wie glücklich du mich machst. Ich verspreche, diesen Moment für immer zu schätzen.
                    </div>
                `;
                
                message.style.position = 'fixed';
                message.style.top = '50%';
                message.style.left = '50%';
                message.style.transform = 'translate(-50%, -50%)';
                message.style.backgroundColor = 'rgba(214, 51, 132, 0.95)';
                message.style.padding = isMobile ? '25px 20px' : '35px 40px';
                message.style.borderRadius = '20px';
                message.style.boxShadow = '0 15px 40px rgba(0, 0, 0, 0.25)';
                message.style.zIndex = '1002';
                message.style.textAlign = 'center';
                message.style.backdropFilter = 'blur(10px)';
                message.style.border = '2px solid rgba(255, 255, 255, 0.2)';
                message.style.width = isMobile ? '85%' : 'auto';
                message.style.maxWidth = '500px';
                
                celebrationOverlay.appendChild(message);
                
                // Schließen-Button
                const closeBtn = document.createElement('button');
                closeBtn.innerHTML = 'Schließen';
                closeBtn.style.marginTop = isMobile ? '15px' : '20px';
                closeBtn.style.padding = isMobile ? '10px 20px' : '10px 25px';
                closeBtn.style.background = 'white';
                closeBtn.style.color = '#d63384';
                closeBtn.style.border = 'none';
                closeBtn.style.borderRadius = '50px';
                closeBtn.style.fontSize = isMobile ? '0.95rem' : '1rem';
                closeBtn.style.fontWeight = '600';
                closeBtn.style.cursor = 'pointer';
                closeBtn.style.transition = 'all 0.3s ease';
                closeBtn.style.fontFamily = "'Poppins', sans-serif";
                closeBtn.style.width = isMobile ? '100%' : 'auto';
                
                closeBtn.onmouseover = () => {
                    if (!isMobile) {
                        closeBtn.style.transform = 'scale(1.05)';
                        closeBtn.style.boxShadow = '0 5px 15px rgba(0, 0, 0, 0.2)';
                    }
                };
                
                closeBtn.onmouseout = () => {
                    if (!isMobile) {
                        closeBtn.style.transform = 'scale(1)';
                        closeBtn.style.boxShadow = 'none';
                    }
                };
                
                closeBtn.onclick = () => {
                    celebrationOverlay.style.display = 'none';
                    celebrationOverlay.innerHTML = '';
                };
                
                // Para móviles, agregar evento táctil
                if (isMobile) {
                    closeBtn.ontouchstart = () => {
                        closeBtn.style.transform = 'scale(0.95)';
                    };
                    
                    closeBtn.ontouchend = () => {
                        closeBtn.style.transform = 'scale(1)';
                        celebrationOverlay.style.display = 'none';
                        celebrationOverlay.innerHTML = '';
                    };
                }
                
                message.appendChild(closeBtn);
                
                // Automatisch nach 8 Sekunden schließen
                setTimeout(() => {
                    if (message.parentNode === celebrationOverlay) {
                        celebrationOverlay.style.display = 'none';
                        celebrationOverlay.innerHTML = '';
                    }
                }, 8000);
                
            }, 1500);
        }
        
        // Effekt für "Weiter beste Freunde sein"
        function createFriendshipEffect() {
            celebrationOverlay.style.display = 'block';
            celebrationOverlay.innerHTML = '';
            
            // Freundschaftssymbole basierend en el dispositivo
            const symbolCount = isMobile ? 40 : 60;
            
            // Freundschaftssymbole erstellen
            for (let i = 0; i < symbolCount; i++) {
                setTimeout(() => {
                    const symbol = document.createElement('div');
                    symbol.classList.add('friendship-symbol');
                    
                    const symbols = ['🤝', '👫', '💞', '👭', '🫂', '💒', '💖', '❤️'];
                    symbol.textContent = symbols[Math.floor(Math.random() * symbols.length)];
                    
                    // Zufällige Startposition
                    symbol.style.left = `${Math.random() * 100}%`;
                    
                    // Zufällige Farbe
                    const colors = ['#ff8e4d', '#ffafbd', '#d63384'];
                    symbol.style.color = colors[Math.floor(Math.random() * colors.length)];
                    
                    // Größe basierend en el dispositivo
                    const fontSize = isMobile ? 1.5 + Math.random() * 1.5 : 1.8 + Math.random() * 2;
                    symbol.style.fontSize = `${fontSize}rem`;
                    
                    const duration = 3 + Math.random() * 3;
                    symbol.style.animationDuration = `${duration}s`;
                    
                    celebrationOverlay.appendChild(symbol);
                    
                    // Danach entfernen
                    setTimeout(() => {
                        if (symbol.parentNode === celebrationOverlay) {
                            celebrationOverlay.removeChild(symbol);
                        }
                    }, duration * 1000);
                    
                }, i * (isMobile ? 90 : 70));
            }
            
            // Freundschaftsnachricht anzeigen
            setTimeout(() => {
                const message = document.createElement('div');
                message.innerHTML = `
                    <div style="text-align: center; color: white; font-size: ${isMobile ? '2.2rem' : '2.8rem'}; margin-bottom: ${isMobile ? '10px' : '15px'};">🤝</div>
                    <div style="color: white; font-size: ${isMobile ? '1.6rem' : '2rem'}; font-weight: 600; margin-bottom: ${isMobile ? '8px' : '10px'}; font-family: 'Cedarville Cursive', cursive;">Es ehrt mich, dein bester Freund zu sein</div>
                    <div style="color: rgba(255,255,255,0.9); font-size: ${isMobile ? '1rem' : '1.1rem'}; max-width: ${isMobile ? '90%' : '450px'}; line-height: 1.5; font-family: 'Playfair Display', serif; margin: 0 auto;">
                        Unsere Freundschaft ist ein Schatz, den ich zutiefst schätze. Danke, dass du mir erlaubst, Teil deines Lebens zu sein.
                    </div>
                `;
                
                message.style.position = 'fixed';
                message.style.top = '50%';
                message.style.left = '50%';
                message.style.transform = 'translate(-50%, -50%)';
                message.style.backgroundColor = 'rgba(122, 28, 74, 0.95)';
                message.style.padding = isMobile ? '25px 20px' : '35px 40px';
                message.style.borderRadius = '20px';
                message.style.boxShadow = '0 15px 40px rgba(0, 0, 0, 0.25)';
                message.style.zIndex = '1002';
                message.style.textAlign = 'center';
                message.style.backdropFilter = 'blur(10px)';
                message.style.border = '2px solid rgba(255, 255, 255, 0.2)';
                message.style.width = isMobile ? '85%' : 'auto';
                message.style.maxWidth = '500px';
                
                celebrationOverlay.appendChild(message);
                
                // Schließen-Button
                const closeBtn = document.createElement('button');
                closeBtn.innerHTML = 'Verstanden';
                closeBtn.style.marginTop = isMobile ? '15px' : '20px';
                closeBtn.style.padding = isMobile ? '10px 20px' : '10px 25px';
                closeBtn.style.background = 'white';
                closeBtn.style.color = '#7a1c4a';
                closeBtn.style.border = 'none';
                closeBtn.style.borderRadius = '50px';
                closeBtn.style.fontSize = isMobile ? '0.95rem' : '1rem';
                closeBtn.style.fontWeight = '600';
                closeBtn.style.cursor = 'pointer';
                closeBtn.style.transition = 'all 0.3s ease';
                closeBtn.style.fontFamily = "'Poppins', sans-serif";
                closeBtn.style.width = isMobile ? '100%' : 'auto';
                
                closeBtn.onmouseover = () => {
                    if (!isMobile) {
                        closeBtn.style.transform = 'scale(1.05)';
                        closeBtn.style.boxShadow = '0 5px 15px rgba(0, 0, 0, 0.2)';
                    }
                };
                
                closeBtn.onmouseout = () => {
                    if (!isMobile) {
                        closeBtn.style.transform = 'scale(1)';
                        closeBtn.style.boxShadow = 'none';
                    }
                };
                
                closeBtn.onclick = () => {
                    celebrationOverlay.style.display = 'none';
                    celebrationOverlay.innerHTML = '';
                };
                
                // Para móviles, agregar evento táctil
                if (isMobile) {
                    closeBtn.ontouchstart = () => {
                        closeBtn.style.transform = 'scale(0.95)';
                    };
                    
                    closeBtn.ontouchend = () => {
                        closeBtn.style.transform = 'scale(1)';
                        celebrationOverlay.style.display = 'none';
                        celebrationOverlay.innerHTML = '';
                    };
                }
                
                message.appendChild(closeBtn);
                
                // Automatisch nach 8 Sekunden schließen
                setTimeout(() => {
                    if (message.parentNode === celebrationOverlay) {
                        celebrationOverlay.style.display = 'none';
                        celebrationOverlay.innerHTML = '';
                    }
                }, 8000);
                
            }, 1500);
        }
        
        // Event Listener optimiert para móviles
        phraseBtn.addEventListener('click', showPremiumPhrase);
        phraseBtn.addEventListener('touchstart', function(e) {
            e.preventDefault();
            this.style.transform = 'scale(0.98)';
        });
        phraseBtn.addEventListener('touchend', function(e) {
            e.preventDefault();
            this.style.transform = '';
            showPremiumPhrase();
        });
        
        acceptBtn.addEventListener('click', function() {
            createAcceptCelebration();
            // Buttons temporär deaktivieren
            acceptBtn.disabled = true;
            friendsBtn.disabled = true;
            setTimeout(() => {
                acceptBtn.disabled = false;
                friendsBtn.disabled = false;
            }, isMobile ? 3000 : 4000);
        });
        
        acceptBtn.addEventListener('touchstart', function(e) {
            e.preventDefault();
            this.style.transform = 'scale(0.98)';
        });
        acceptBtn.addEventListener('touchend', function(e) {
            e.preventDefault();
            this.style.transform = '';
        });
        
        friendsBtn.addEventListener('click', function() {
            createFriendshipEffect();
            // Buttons temporär deaktivieren
            acceptBtn.disabled = true;
            friendsBtn.disabled = true;
            setTimeout(() => {
                acceptBtn.disabled = false;
                friendsBtn.disabled = false;
            }, isMobile ? 3000 : 4000);
        });
        
        friendsBtn.addEventListener('touchstart', function(e) {
            e.preventDefault();
            this.style.transform = 'scale(0.98)';
        });
        friendsBtn.addEventListener('touchend', function(e) {
            e.preventDefault();
            this.style.transform = '';
        });
        
        // Enter-Taste für neuen Satz
        document.addEventListener('keydown', function(event) {
            if (event.key === 'Enter' || event.key === ' ') {
                event.preventDefault();
                showPremiumPhrase();
            }
        });
        
        // Para móviles: evitar zoom con doble tap
        document.addEventListener('touchstart', function(event) {
            if (event.touches.length > 1) {
                event.preventDefault();
            }
        }, { passive: false });
        
        // Evitar scroll en overlay
        document.addEventListener('touchmove', function(event) {
            if (celebrationOverlay.style.display === 'block') {
                event.preventDefault();
            }
        }, { passive: false });
        
        // Initialisieren, wenn die Seite geladen ist
        window.addEventListener('load', function() {
            // Emojis initialisieren, die von unten nach oben steigen
            initializeEmojis();
            
            // Ersten Satz nach einem Moment anzeigen
            setTimeout(() => {
                currentPhraseElement.classList.add('show');
                phraseCounterElement.textContent = `0/25`;
            }, 1000);
            
            // Eingangseffekt für Elemente
            setTimeout(() => {
                document.querySelectorAll('.highlight').forEach((el, index) => {
                    setTimeout(() => {
                        el.style.animation = 'none';
                        setTimeout(() => {
                            el.style.animation = '';
                        }, 10);
                    }, index * 300);
                });
            }, 3500);
            
            // Ajustar para cambio de orientación
            window.addEventListener('resize', function() {
                // Reajustar emojis en cambio de tamaño
                setTimeout(initializeEmojis, 300);
            });
            
            // Ajustar para iOS
            if (/iPhone|iPad|iPod/.test(navigator.userAgent)) {
                document.body.style.WebkitOverflowScrolling = 'touch';
            }
        });
        
        // Ajustar para cuando la página vuelve a ser visible
        document.addEventListener('visibilitychange', function() {
            if (!document.hidden) {
                setTimeout(initializeEmojis, 500);
            }
        });
    </script>
</body>
</html>
