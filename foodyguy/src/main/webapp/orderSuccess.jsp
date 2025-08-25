<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Success - FoodExpress</title>
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        background: linear-gradient(-45deg, #667eea, #764ba2, #f093fb, #f5576c, #4facfe, #00f2fe);
        background-size: 400% 400%;
        animation: gradientShift 8s ease infinite;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        overflow: hidden;
        position: relative;
    }

    @keyframes gradientShift {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }

    body::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background-image: 
            radial-gradient(circle at 20% 80%, rgba(255, 255, 255, 0.1) 0%, transparent 50%),
            radial-gradient(circle at 80% 20%, rgba(255, 255, 255, 0.1) 0%, transparent 50%),
            radial-gradient(circle at 40% 40%, rgba(255, 255, 255, 0.1) 0%, transparent 50%);
        animation: floatParticles 20s ease-in-out infinite;
        pointer-events: none;
    }

    @keyframes floatParticles {
        0%, 100% { transform: translateY(0px) rotate(0deg); }
        33% { transform: translateY(-30px) rotate(120deg); }
        66% { transform: translateY(30px) rotate(240deg); }
    }

    .success-container {
        text-align: center;
        background: rgba(255, 255, 255, 0.95);
        backdrop-filter: blur(20px);
        padding: 60px 50px;
        border-radius: 30px;
        box-shadow: 
            0 25px 50px rgba(0, 0, 0, 0.2),
            0 0 50px rgba(255, 255, 255, 0.1);
        animation: slideInScale 1.2s cubic-bezier(0.68, -0.55, 0.265, 1.55) forwards;
        position: relative;
        z-index: 10;
        max-width: 500px;
        width: 90%;
        border: 1px solid rgba(255, 255, 255, 0.3);
    }

    @keyframes slideInScale {
        0% {
            opacity: 0;
            transform: translateY(100px) scale(0.7);
        }
        100% {
            opacity: 1;
            transform: translateY(0) scale(1);
        }
    }

    .success-icon {
        font-size: 100px;
        color: #28a745;
        margin-bottom: 30px;
        animation: 
            bounceIn 1s ease-out 0.5s both,
            pulse 2s ease-in-out 1.5s infinite,
            glow 3s ease-in-out 2s infinite;
        position: relative;
        display: inline-block;
    }

    .success-icon::after {
        content: '';
        position: absolute;
        top: 50%;
        left: 50%;
        width: 120px;
        height: 120px;
        background: radial-gradient(circle, rgba(40, 167, 69, 0.3) 0%, transparent 70%);
        border-radius: 50%;
        transform: translate(-50%, -50%);
        animation: rippleExpand 2s ease-out infinite 1s;
        z-index: -1;
    }

    @keyframes bounceIn {
        0% { transform: scale(0.3); opacity: 0; }
        50% { transform: scale(1.05); }
        70% { transform: scale(0.9); }
        100% { transform: scale(1); opacity: 1; }
    }

    @keyframes pulse {
        0%, 100% { transform: scale(1); }
        50% { transform: scale(1.1); }
    }

    @keyframes glow {
        0%, 100% { text-shadow: 0 0 20px rgba(40, 167, 69, 0.5); }
        50% { text-shadow: 0 0 30px rgba(40, 167, 69, 0.8), 0 0 40px rgba(40, 167, 69, 0.6); }
    }

    @keyframes rippleExpand {
        0% {
            width: 0;
            height: 0;
            opacity: 1;
        }
        100% {
            width: 200px;
            height: 200px;
            opacity: 0;
        }
    }

    .success-title {
        font-size: 3rem;
        color: #333;
        margin-bottom: 20px;
        font-weight: 800;
        animation: slideInLeft 1s ease-out 0.8s both;
        background: linear-gradient(45deg, #667eea, #764ba2);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
    }

    .success-message {
        font-size: 1.3rem;
        color: #555;
        margin-bottom: 40px;
        line-height: 1.6;
        animation: slideInRight 1s ease-out 1.1s both;
    }

    @keyframes slideInLeft {
        0% { opacity: 0; transform: translateX(-50px); }
        100% { opacity: 1; transform: translateX(0); }
    }

    @keyframes slideInRight {
        0% { opacity: 0; transform: translateX(50px); }
        100% { opacity: 1; transform: translateX(0); }
    }

    .home-btn {
        padding: 18px 40px;
        background: linear-gradient(45deg, #667eea, #764ba2);
        color: white;
        border: none;
        border-radius: 50px;
        font-size: 1.2rem;
        font-weight: 700;
        cursor: pointer;
        text-decoration: none;
        transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        display: inline-flex;
        align-items: center;
        gap: 12px;
        animation: fadeInUp 1s ease-out 1.4s both;
        position: relative;
        overflow: hidden;
        text-shadow: 0 2px 4px rgba(0, 0, 0, 0.2);
        box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
    }

    .home-btn::before {
        content: '';
        position: absolute;
        top: 50%;
        left: 50%;
        width: 0;
        height: 0;
        background: rgba(255, 255, 255, 0.3);
        border-radius: 50%;
        transform: translate(-50%, -50%);
        transition: width 0.6s, height 0.6s;
    }

    .home-btn:hover::before {
        width: 300px;
        height: 300px;
    }

    .home-btn:hover {
        transform: translateY(-3px) scale(1.05);
        box-shadow: 0 15px 35px rgba(102, 126, 234, 0.6);
        background: linear-gradient(45deg, #764ba2, #667eea);
    }

    .home-btn:active {
        transform: translateY(-1px) scale(1.02);
    }

    @keyframes fadeInUp {
        0% { opacity: 0; transform: translateY(30px); }
        100% { opacity: 1; transform: translateY(0); }
    }

    .celebration-element {
        position: absolute;
        font-size: 2rem;
        opacity: 0.8;
        animation: celebrationFloat 12s linear infinite;
        pointer-events: none;
    }

    @keyframes celebrationFloat {
        0% {
            transform: translateY(100vh) rotate(0deg);
            opacity: 0;
        }
        10%, 90% {
            opacity: 0.8;
        }
        100% {
            transform: translateY(-100px) rotate(360deg);
            opacity: 0;
        }
    }

    .confetti {
        position: absolute;
        width: 10px;
        height: 10px;
        background: #f39c12;
        animation: confettiFall 3s linear infinite;
    }

    .confetti:nth-child(odd) { background: #e74c3c; }
    .confetti:nth-child(3n) { background: #3498db; }
    .confetti:nth-child(4n) { background: #2ecc71; }
    .confetti:nth-child(5n) { background: #9b59b6; }

    @keyframes confettiFall {
        0% {
            transform: translateY(-100vh) rotate(0deg);
            opacity: 1;
        }
        100% {
            transform: translateY(100vh) rotate(720deg);
            opacity: 0;
        }
    }

    @media (max-width: 768px) {
        .success-container {
            padding: 40px 30px;
            margin: 20px;
        }

        .success-title {
            font-size: 2.5rem;
        }

        .success-message {
            font-size: 1.1rem;
        }

        .success-icon {
            font-size: 80px;
        }

        .home-btn {
            padding: 15px 30px;
            font-size: 1.1rem;
        }
    }
</style>
</head>
<body>
    <div class="celebration-element" style="left: 10%; animation-delay: 0s;">🎉</div>
    <div class="celebration-element" style="left: 20%; animation-delay: 2s;">🎊</div>
    <div class="celebration-element" style="left: 30%; animation-delay: 4s;">✨</div>
    <div class="celebration-element" style="left: 40%; animation-delay: 6s;">🎈</div>
    <div class="celebration-element" style="left: 50%; animation-delay: 8s;">🎁</div>
    <div class="celebration-element" style="left: 60%; animation-delay: 1s;">🌟</div>
    <div class="celebration-element" style="left: 70%; animation-delay: 3s;">🎀</div>
    <div class="celebration-element" style="left: 80%; animation-delay: 5s;">💫</div>
    <div class="celebration-element" style="left: 90%; animation-delay: 7s;">🎊</div>

    <div class="confetti" style="left: 10%; animation-delay: 0s;"></div>
    <div class="confetti" style="left: 20%; animation-delay: 0.5s;"></div>
    <div class="confetti" style="left: 30%; animation-delay: 1s;"></div>
    <div class="confetti" style="left: 40%; animation-delay: 1.5s;"></div>
    <div class="confetti" style="left: 50%; animation-delay: 2s;"></div>
    <div class="confetti" style="left: 60%; animation-delay: 0.3s;"></div>
    <div class="confetti" style="left: 70%; animation-delay: 0.8s;"></div>
    <div class="confetti" style="left: 80%; animation-delay: 1.3s;"></div>
    <div class="confetti" style="left: 90%; animation-delay: 1.8s;"></div>

    <div class="success-container">
        <div class="success-icon">✅</div>
        <h1 class="success-title">Order Successful!</h1>
        <p class="success-message">
            🎉 Your delicious meal is on its way! <br>
            Thank you for choosing FoodExpress. We hope you enjoy your food!
        </p>
        
        <a href="<%= request.getContextPath() %>/GetAllRestaurantServlet" class="home-btn">
            🏠 Back to Home
        </a>
    </div>

    <script>
        function createConfetti() {
            const colors = ['#f39c12', '#e74c3c', '#3498db', '#2ecc71', '#9b59b6', '#f1c40f'];
            
            setInterval(() => {
                const confetti = document.createElement('div');
                confetti.className = 'confetti';
                confetti.style.left = Math.random() * 100 + '%';
                confetti.style.backgroundColor = colors[Math.floor(Math.random() * colors.length)];
                confetti.style.animationDuration = (Math.random() * 3 + 2) + 's';
                confetti.style.width = confetti.style.height = (Math.random() * 10 + 5) + 'px';
                document.body.appendChild(confetti);
                
                setTimeout(() => confetti.remove(), 5000);
            }, 300);
        }

        function createCelebrationElements() {
            const celebrationEmojis = ['🎉', '🎊', '✨', '🎈', '🎁', '🌟', '🎀', '💫', '🥳', '🎆'];
            
            setInterval(() => {
                const element = document.createElement('div');
                element.className = 'celebration-element';
                element.textContent = celebrationEmojis[Math.floor(Math.random() * celebrationEmojis.length)];
                element.style.left = Math.random() * 100 + '%';
                element.style.animationDuration = (Math.random() * 8 + 8) + 's';
                element.style.fontSize = (Math.random() * 1 + 1.5) + 'rem';
                document.body.appendChild(element);
                
                setTimeout(() => element.remove(), 12000);
            }, 2000);
        }

        window.addEventListener('load', () => {
            createConfetti();
            createCelebrationElements();
        });
    </script>
</body>
</html>