<%@ Page Language="C#" MasterPageFile="~/Mobilepe.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="Mobilepe.Home" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
/* Scoped styles for Aamby Wallet UI to prevent interference with other projects */
@import url('https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700;800&display=swap');

#aamby-wallet-ui {
    font-family: 'Outfit', sans-serif;
    color: #1d1d1f;
    background-color: #fbfbfd;
    min-height: 100vh;
    position: relative;
    overflow-x: hidden;
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

#aamby-wallet-ui *, #aamby-wallet-ui *::before, #aamby-wallet-ui *::after {
    box-sizing: border-box;
}

/* Typography & Utilities */
#aamby-wallet-ui h1, #aamby-wallet-ui h2, #aamby-wallet-ui h3, #aamby-wallet-ui p {
    margin: 0;
    padding: 0;
}
#aamby-wallet-ui button {
    font-family: inherit;
    border: none;
    outline: none;
    background: none;
    cursor: pointer;
}
#aamby-wallet-ui input {
    font-family: inherit;
}

/* Background Glow */
.aw-bg-glow {
    position: fixed;
    inset: 0;
    background: radial-gradient(circle at 50% 50%, #f9f9f9 0%, #ffffff 100%);
    pointer-events: none;
    z-index: 0;
}

/* Particle Field */
.aw-particle-field {
    position: fixed;
    inset: 0;
    pointer-events: none;
    z-index: 1;
    overflow: hidden;
}
.aw-particle {
    position: absolute;
    border-radius: 50%;
    background-color: rgba(0, 0, 0, 0.03);
    animation: particle-float linear infinite;
}
@keyframes particle-float {
    0% { transform: translateY(0); opacity: 0; }
    50% { opacity: 0.4; }
    100% { transform: translateY(-150px); opacity: 0; }
}

/* Floating Alerts */
.aw-floating-alert {
    position: absolute;
    z-index: 50;
    border: 1px solid rgba(255, 255, 255, 0.1);
    backdrop-filter: blur(16px);
    box-shadow: 0 30px 60px rgba(0, 0, 0, 0.2);
    animation: float-alert 5s ease-in-out infinite;
}
@keyframes float-alert {
    0%, 100% { transform: translateY(0) rotate(-4deg); }
    50% { transform: translateY(-12px) rotate(-7deg); }
}
.aw-whatsapp-alert {
    position: absolute;
    right: -10px;
    top: -60px;
    transform: scale(0.65);
    background: rgba(29, 29, 31, 0.9);
    color: white;
    padding: 16px;
    border-radius: 16px;
    display: flex;
    gap: 16px;
    width: 290px;
}
@media (min-width: 1024px) {
    .aw-whatsapp-alert { right: -220px; top: -50px; transform: scale(0.8); }
}
/* Hero Section */
.aw-hero {
    position: relative;
    z-index: 10;
    min-height: 100vh;
    display: flex;
    align-items: flex-start;
    justify-content: center;
    padding: 100px 24px 24px 24px;
}
@media (min-width: 1024px) {
    .aw-hero { padding: 0 48px; align-items: center; }
}
.aw-hero-content {
    width: 100%;
    max-width: 1440px;
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 64px;
    padding: 64px 0;
}
@media (min-width: 1024px) {
    .aw-hero-content { flex-direction: row; justify-content: space-between; gap: 32px; padding: 0; }
}
.aw-hero-left { width: 100%; text-align: center; }
@media (min-width: 1024px) {
    .aw-hero-left { width: 30%; text-align: right; }
}
.aw-hero-center { width: 100%; display: flex; justify-content: center; transform: scale(1); margin: 40px 0; }
@media (min-width: 1024px) {
    .aw-hero-center { width: 40%; transform: scale(1.3); margin: 0; }
}
.aw-hero-right { width: 100%; display: flex; justify-content: center; margin-top: 40px; }
@media (min-width: 1024px) {
    .aw-hero-right { width: 30%; justify-content: flex-end; margin-top: 0; }
}

/* Places Section */
.aw-places {
    background: #ffffff;
    padding: 100px 24px;
    position: relative;
    z-index: 10;
}
@media (min-width: 1024px) {
    .aw-places { padding: 120px 48px; }
}
.aw-places-content {
    max-width: 1440px;
    margin: 0 auto;
}
.aw-places-title {
    font-size: 42px;
    font-weight: 800;
    line-height: 1.1;
    margin-bottom: 64px;
    color: #1d1d1f;
    letter-spacing: -0.02em;
    text-align: center;
}
@media (min-width: 768px) {
    .aw-places-title { font-size: 64px; text-align: left; }
}
.aw-places-grid {
    display: grid;
    grid-template-columns: 1fr;
    gap: 24px;
}
@media (min-width: 768px) {
    .aw-places-grid { grid-template-columns: repeat(2, 1fr); gap: 32px; }
}
@media (min-width: 1024px) {
    .aw-places-grid { grid-template-columns: repeat(4, 1fr); }
}
.aw-place-card {
    background: #fbfbfd;
    border-radius: 32px;
    padding: 24px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.03);
    border: 1px solid rgba(0,0,0,0.02);
    transition: transform 0.3s ease;
}
.aw-place-card:hover {
    transform: translateY(-5px);
}
.aw-place-card img {
    width: 100%;
    height: 160px;
    object-fit: cover;
    border-radius: 20px;
    margin-bottom: 24px;
}
.aw-place-info h3 {
    font-size: 20px;
    font-weight: 700;
    margin-bottom: 12px;
    color: #1d1d1f;
}
.aw-place-info p {
    font-size: 14px;
    color: #86868b;
    line-height: 1.5;
    font-weight: 500;
}

.aw-hero-title {
    font-size: 42px;
    line-height: 1.1;
    font-weight: 700;
    letter-spacing: -0.02em;
    display: flex;
    flex-direction: column;
}
@media (min-width: 768px) {
    .aw-hero-title { font-size: 72px; }
}

.aw-desc-card {
    width: 340px;
    background: white;
    padding: 32px;
    border-radius: 32px;
    box-shadow: 0 15px 40px rgba(0,0,0,0.06);
    border: 1px solid rgba(0,0,0,0.02);
    cursor: pointer;
    overflow: hidden;
    transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
    height: 160px;
}
.aw-desc-card.expanded {
    height: auto;
    transform: translateY(-10px);
}
.aw-desc-text {
    color: #86868b;
    font-size: 18px;
    line-height: 1.6;
    font-weight: 500;
}

/* Wallet 3D Scene */
.aw-wallet-scene {
    position: relative;
    width: 320px;
    height: 320px;
    display: flex;
    align-items: flex-end;
    justify-content: center;
    perspective: 1000px;
    cursor: pointer;
    transition: transform 0.1s;
}
.aw-wallet-back {
    position: absolute;
    bottom: 0;
    width: 280px;
    height: 200px;
    background: #1d1d1f;
    border-radius: 22px 22px 60px 60px;
    box-shadow: 0 20px 40px rgba(0,0,0,0.15);
    z-index: 0;
}
.aw-wallet-front {
    position: absolute;
    bottom: 0;
    width: 280px;
    height: 160px;
    z-index: 40;
    filter: drop-shadow(0 10px 20px rgba(0,0,0,0.2));
}
.aw-wallet-card {
    position: absolute;
    width: 260px;
    height: 140px;
    left: 10px;
    border-radius: 16px;
    padding: 18px;
    box-shadow: inset 0 1px 1px rgba(255,255,255,0.2), 0 -4px 15px rgba(0,0,0,0.1);
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    color: white;
    transition: all 0.5s cubic-bezier(0.175, 0.885, 0.32, 1.275);
}
.aw-wallet-card.hovered-scene {
    /* Transforms will be handled by JS */
}

/* Registration Modal */
.aw-modal-overlay {
    position: fixed;
    inset: 0;
    z-index: 1000;
    background: #fbfbfd;
    display: none; /* toggled via JS */
    opacity: 0;
    transition: opacity 0.5s ease;
}
.aw-modal-overlay.active {
    display: flex;
    opacity: 1;
}

.aw-modal-left {
    width: 42%;
    background: #09090b;
    position: relative;
    padding: 64px;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    overflow: hidden;
    border-right: 1px solid rgba(0,0,0,0.03);
}
.aw-modal-right {
    width: 58%;
    padding: 64px 80px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    overflow-y: auto;
}
.aw-input-group {
    display: flex;
    flex-direction: column;
    gap: 8px;
    margin-bottom: 20px;
}
.aw-input-group label {
    font-family: 'Outfit', sans-serif;
    font-size: 13px;
    font-weight: 700;
    color: #86868b;
    text-transform: uppercase;
    letter-spacing: 0.05em;
}
.aw-input-wrapper {
    position: relative;
}
.aw-input {
    font-family: 'Outfit', sans-serif;
    width: 100%;
    padding: 16px 16px 16px 44px;
    border-radius: 12px;
    border: 1px solid rgba(0,0,0,0.1);
    background: white;
    color: #1d1d1f;
    font-weight: 600;
    font-size: 16px;
    transition: all 0.2s;
}
.aw-input:focus {
    border-color: #1d1d1f;
    outline: none;
    box-shadow: 0 0 0 1px #1d1d1f;
}
.aw-icon {
    position: absolute;
    left: 16px;
    top: 50%;
    transform: translateY(-50%);
    font-size: 16px;
    color: #a0a0a0;
}
.aw-btn-primary {
    font-family: 'Outfit', sans-serif;
    width: 100%;
    padding: 18px;
    background: #1d1d1f;
    color: white;
    font-weight: 700;
    font-size: 16px;
    border-radius: 12px;
    margin-top: 16px;
    transition: all 0.2s;
    border: none;
    cursor: pointer;
}
.aw-btn-primary:hover {
    background: #333336;
    transform: scale(1.01);
}

.aw-gender-grid, .aw-payment-grid {
    display: grid;
    gap: 12px;
}
.aw-gender-grid { grid-template-columns: repeat(3, 1fr); }
.aw-payment-grid { grid-template-columns: repeat(2, 1fr); }

.aw-select-btn {
    font-family: 'Outfit', sans-serif;
    padding: 16px;
    border: 1px solid rgba(0,0,0,0.1);
    border-radius: 12px;
    background: white;
    font-weight: 700;
    font-size: 14px;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    transition: all 0.2s;
    cursor: pointer;
}
.aw-select-btn.active {
    background: #1d1d1f;
    color: white;
    border-color: #1d1d1f;
}
.aw-payment-btn.active-cash {
    background: rgba(29,29,31,0.05);
    color: #1d1d1f;
    border-color: #1d1d1f;
}
.aw-payment-btn.active-online {
    background: rgba(0,113,227,0.05);
    color: #0071e3;
    border-color: #0071e3;
}

/* Features Section */
.aw-features {
    padding: 100px 24px;
    background: #ffffff;
    position: relative;
    z-index: 10;
    overflow: hidden;
}
@media (min-width: 1024px) {
    .aw-features { padding: 140px 48px; }
}
.aw-features-content {
    max-width: 1200px;
    margin: 0 auto;
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 80px;
}
@media (min-width: 1024px) {
    .aw-features-content { flex-direction: row; justify-content: space-between; align-items: center; gap: 40px; }
}
.aw-features-text {
    width: 100%;
    text-align: center;
}
@media (min-width: 1024px) {
    .aw-features-text { width: 45%; text-align: left; padding-right: 40px; }
}
.aw-features-text h2 {
    font-size: 48px;
    font-weight: 800;
    line-height: 1.1;
    color: #1d1d1f;
    margin-bottom: 24px;
    letter-spacing: -0.02em;
}
@media (min-width: 768px) {
    .aw-features-text h2 { font-size: 64px; }
}
.aw-features-text p {
    font-size: 18px;
    line-height: 1.6;
    color: #86868b;
    font-weight: 500;
}
@media (min-width: 768px) {
    .aw-features-text p { font-size: 20px; }
}
.aw-features-visual {
    width: 100%;
    position: relative;
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 500px;
}
@media (min-width: 1024px) {
    .aw-features-visual { width: 50%; min-height: 600px; }
}
.aw-phone-frame {
    width: 320px;
    height: 650px;
    background: #fbfbfd;
    border-radius: 44px;
    border: 14px solid #1d1d1f;
    position: relative;
    box-shadow: inset 0 0 0 2px rgba(255,255,255,0.2), 0 40px 80px rgba(0,0,0,0.2);
    overflow: hidden;
    transform: rotate(5deg) translateY(-20px);
    z-index: 10;
    animation: float-phone 6s ease-in-out infinite;
}
@keyframes float-phone {
    0%, 100% { transform: rotate(5deg) translateY(-20px); }
    50% { transform: rotate(5deg) translateY(-35px); }
}
.aw-phone-notch {
    position: absolute;
    top: 8px;
    left: 50%;
    transform: translateX(-50%);
    width: 110px;
    height: 30px;
    background: #1d1d1f;
    border-radius: 15px;
    z-index: 100;
}
.aw-phone-screen {
    width: 100%;
    height: 100%;
    position: relative;
    display: flex;
    flex-direction: column;
    padding: 60px 20px 20px 20px;
    background: #fbfbfd;
    overflow: hidden;
}
.aw-phone-title {
    font-size: 28px;
    font-weight: 800;
    line-height: 1.1;
    color: #1d1d1f;
    margin-bottom: 24px;
    text-align: center;
    letter-spacing: -0.02em;
}
.aw-phone-title span {
    display: block;
}
.aw-phone-title span:nth-child(2) { color: rgba(29,29,31,0.9); font-size: 0.9em; }
.aw-phone-title span:nth-child(3) { color: rgba(29,29,31,0.7); font-size: 0.8em; }

.aw-phone-wallet-scene {
    position: absolute;
    bottom: -20px;
    left: 50%;
    transform: translateX(-50%) scale(0.9);
    width: 280px;
    height: 280px;
    display: flex;
    align-items: flex-end;
    justify-content: center;
}
.aw-phone-whatsapp-alert {
    position: absolute;
    top: 180px;
    left: 50%;
    transform: translateX(-50%);
    background: rgba(29, 29, 31, 0.95);
    color: white;
    padding: 14px;
    border-radius: 16px;
    display: flex;
    gap: 12px;
    width: 260px;
    z-index: 50;
    box-shadow: 0 20px 40px rgba(0,0,0,0.2);
}
.aw-float-card {
    position: absolute;
    background: rgba(255, 255, 255, 0.85);
    backdrop-filter: blur(25px);
    -webkit-backdrop-filter: blur(25px);
    border: 1px solid rgba(255,255,255,1);
    border-radius: 20px;
    padding: 20px;
    display: flex;
    align-items: center;
    gap: 16px;
    box-shadow: 0 20px 50px rgba(0,0,0,0.1);
    z-index: 20;
    width: max-content;
    max-width: 280px;
    animation: float-card 7s ease-in-out infinite;
}
.aw-float-card.fc-1 { top: 15%; left: -5%; animation-delay: 0s; }
.aw-float-card.fc-2 { bottom: 15%; left: -15%; animation-delay: -2s; }
.aw-float-card.fc-3 { bottom: 25%; right: -15%; animation-delay: -4s; }
@media (max-width: 768px) {
    .aw-float-card { transform: scale(0.85); max-width: 240px; }
    .aw-float-card.fc-1 { top: 0%; left: -5%; }
    .aw-float-card.fc-2 { bottom: 10%; left: -5%; }
    .aw-float-card.fc-3 { bottom: 0%; right: -5%; }
}
@keyframes float-card {
    0%, 100% { transform: translateY(0) rotate(0); }
    50% { transform: translateY(-12px) rotate(3deg); }
}
.aw-fc-icon {
    width: 48px;
    height: 48px;
    border-radius: 14px;
    background: #f5f5f7;
    display: flex;
    align-items: center;
    justify-content: center;
    color: #007aff;
    flex-shrink: 0;
}
.aw-fc-text h4 {
    font-size: 16px;
    font-weight: 700;
    color: #1d1d1f;
    margin-bottom: 4px;
}
.aw-fc-text p {
    font-size: 12px;
    color: #86868b;
    line-height: 1.4;
    margin: 0;
}

/* Utilities */
.aw-hidden { display: none !important; }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div id="aamby-wallet-ui">
    <div class="aw-bg-glow"></div>
    <div class="aw-particle-field" id="particleField"></div>

    <!-- Hero Section -->
    <section class="aw-hero">
        <div class="aw-hero-content">
            <div class="aw-hero-left">
                <h1 class="aw-hero-title">
                    <span style="color: #1d1d1f;">Spend without</span>
                    <span style="color: rgba(29,29,31,0.9); font-size: 0.8em;">reaching into</span>
                    <span style="color: rgba(29,29,31,0.7); font-size: 0.6em;">your pocket.</span>
                </h1>
            </div>
            
            <div class="aw-hero-center">
                <div class="aw-wallet-scene" id="walletScene">
                    <!-- Floating Alerts -->
                    <div class="aw-floating-alert aw-whatsapp-alert">
                        <div style="width:40px; height:40px; background:#25D366; border-radius:50%; display:flex; align-items:center; justify-content:center; box-shadow:0 0 20px rgba(37,211,102,0.3);">
                            <svg style="width:24px; height:24px; color:white;" fill="currentColor" viewBox="0 0 24 24">
                                <path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L.057 24l6.305-1.654a11.882 11.882 0 005.683 1.448h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 00-3.48-8.413z"/>
                            </svg>
                        </div>
                        <div style="flex:1;">
                            <div style="font-size:14px; font-weight:700;">Aamby Wallet</div>
                            <div style="font-size:13px; opacity:0.8; margin-top:2px;">&#8377;350 deducted at Water Sports</div>
                            <div style="font-size:10px; opacity:0.4; margin-top:6px;">Just now &bull; via WhatsApp</div>
                        </div>
                    </div>
                    
                    

                    <div class="aw-wallet-back"></div>
                    <div class="aw-wallet-card" id="card1" style="background:#635bff; bottom: 90px; z-index: 10;">
                        <div style="display:flex; justify-content:space-between; font-size:10px; font-weight:700; text-transform:uppercase;"><span>MobilePe</span></div>
                        <div style="display:flex; justify-content:space-between; align-items:flex-end;">
                            <div style="display:flex; flex-direction:column;"><span style="font-size:7px; opacity:0.6;">Holder</span><span style="font-size:10px; font-weight:600;">ALEX SMITH</span></div>
                            <span style="font-size:12px; font-family:monospace; letter-spacing:0.2em;">**** 4242</span>
                        </div>
                    </div>
                    <div class="aw-wallet-card" id="card2" style="background:#9bd86a; bottom: 65px; z-index: 20;">
                        <div style="display:flex; justify-content:space-between; font-size:10px; font-weight:700; text-transform:uppercase;"><span>MobilePe</span></div>
                        <div style="display:flex; justify-content:space-between; align-items:flex-end;">
                            <div style="display:flex; flex-direction:column;"><span style="font-size:7px; opacity:0.6;">Holder</span><span style="font-size:10px; font-weight:600;">STUDIO LLC</span></div>
                            <span style="font-size:12px; font-family:monospace; letter-spacing:0.2em;">**** 8810</span>
                        </div>
                    </div>
                    <div class="aw-wallet-card" id="card3" style="background:white; color:#003087; bottom: 40px; z-index: 30;">
                        <div style="display:flex; justify-content:space-between; font-size:10px; font-weight:700; text-transform:uppercase;"><span>MobilePe</span></div>
                        <div style="display:flex; justify-content:space-between; align-items:flex-end;">
                            <div style="display:flex; flex-direction:column;"><span style="font-size:7px; opacity:0.6;">Holder</span><span style="font-size:10px; font-weight:600;">hello@work.com</span></div>
                            <span style="font-size:12px; font-family:monospace; letter-spacing:0.2em;">**** 0094</span>
                        </div>
                    </div>
                    
                    <div class="aw-wallet-front">
                        <svg viewBox="0 0 280 160" fill="none">
                            <path d="M 0 20 C 0 10, 5 10, 10 10 C 20 10, 25 25, 40 25 L 240 25 C 255 25, 260 10, 270 10 C 275 10, 280 10, 280 20 L 280 120 C 280 155, 260 160, 240 160 L 40 160 C 20 160, 0 155, 0 120 Z" fill="#1d1d1f"/>
                            <path d="M 8 22 C 8 16, 12 16, 15 16 C 23 16, 27 29, 40 29 L 240 29 C 253 29, 257 16, 265 16 C 268 16, 272 16, 272 22 L 272 120 C 272 150, 255 152, 240 152 L 40 152 C 25 152, 8 152, 8 120 Z" stroke="#ffffff20" stroke-width="1" stroke-dasharray="4 4"/>
                        </svg>
                        <div style="position:absolute; top:45px; width:100%; text-align:center; display:flex; flex-direction:column; align-items:center;">
                            <div style="color:white; font-size:20px; font-weight:700; letter-spacing:6px; margin-bottom:8px; display:flex; gap:6px;">
                                * * * * * *
                            </div>
                            <div style="color:rgba(255,255,255,0.3); font-size:10px; font-weight:600; text-transform:uppercase; letter-spacing:0.1em; margin-bottom:8px;">Balance</div>
                            <svg style="width:18px; height:18px; color:rgba(255,255,255,0.4);" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13.875 18.825A10.05 10.05 0 0112 19c-4.478 0-8.268-2.943-9.543-7a9.97 9.97 0 011.563-3.029m5.858.908a3 3 0 114.243 4.243M9.878 9.878l4.242 4.242M9.88 9.88l-3.29-3.29m7.532 7.532l3.29 3.29M3 3l3.59 3.59m0 0A9.953 9.953 0 0112 5c4.478 0 8.268 2.943 9.543 7a10.025 10.025 0 01-4.132 5.411m0 0L21 21" />
                            </svg>
                        </div>
                    </div>
                </div>
            </div>

            <div class="aw-hero-right">
                <div class="aw-desc-card" id="descCard">
                    <p class="aw-desc-text" id="descText">Leave the cash anxiety at the gate. Load your wallet once at any outlet... more</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Places Section -->
    <section class="aw-places">
        <div class="aw-places-content">
            <h2 class="aw-places-title">Accepted everywhere<br/>inside the valley.</h2>
            <div class="aw-places-grid">
                <div class="aw-place-card">
                    <img src='<%= ResolveUrl("~/Images/avchotel.jpg") %>' alt="Golf and Games" />
                    <div class="aw-place-info">
                        <h3>Restaurants & Cafés</h3>
                        <p>All dining outlets, food courts, and cafeterias across Aamby Valley</p>
                    </div>
                </div>
                <div class="aw-place-card">
                   <img src='<%= ResolveUrl("~/Images/attractions.jpg") %>' alt="Golf and Games" />
                    <div class="aw-place-info">
                        <h3>Attractions & Parks</h3>
                        <p>Della Adventure, Water Park, Sports Arena, and more</p>
                    </div>
                </div>
                <div class="aw-place-card">
              <<img src='<%= ResolveUrl("~/Images/restaurant.jpeg") %>' alt="Hotels and Stays" />
                    <div class="aw-place-info">
                        <h3>Hotels & Stays</h3>
                        <p>Pay for your room, room service, and amenities seamlessly</p>
                    </div>
                </div>
                <div class="aw-place-card">
                   <img src='<%= ResolveUrl("~/Images/golf.jpg") %>' alt="Golf and Games" />
                    <div class="aw-place-info">
                        <h3>Golf and Games </h3>
                        <p>Experience the Thrill of Every Shot</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Why MobilePe Section -->
    <section class="aw-features">
        <div class="aw-features-content">
            <div class="aw-features-text">
                <h2>Why We Are<br/>Using MobilePe</h2>
                <p>MobilePe transforms how you experience Aamby Valley. It makes payments delightfully simple, ultra-secure, and instantly available. Leave the cash behind and enjoy pure, uninterrupted convenience.</p>
            </div>
            <div class="aw-features-visual">
                
                <div class="aw-phone-frame">
                    <div class="aw-phone-notch"></div>
                    <div class="aw-phone-screen">
                        <div style="display:flex; justify-content:space-between; font-size:12px; font-weight:700; margin-bottom:20px; padding:0 10px;">
                            <span>9:41</span>
                            <div style="display:flex; gap:4px;">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="currentColor"><path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm-1 17.93c-3.95-.49-7-3.85-7-7.93 0-.62.08-1.21.21-1.79L9 15v1c0 1.1.9 2 2 2v1.93zm6.9-2.54c-.26-.81-1-1.39-1.9-1.39h-1v-3c0-.55-.45-1-1-1H8v-2h2c.55 0 1-.45 1-1V7h2c1.1 0 2-.9 2-2v-.41c2.93 1.19 5 4.06 5 7.41 0 2.08-.8 3.97-2.1 5.39z"/></svg>
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="currentColor"><path d="M15.67 4H14V2h-4v2H8.33C7.6 4 7 4.6 7 5.33v15.33C7 21.4 7.6 22 8.33 22h7.33c.74 0 1.34-.6 1.34-1.33V5.33C17 4.6 16.4 4 15.67 4z"/></svg>
                            </div>
                        </div>

                        <div class="aw-phone-title">
                            <span style="color: #1d1d1f;">Spend without</span>
                            <span style="color: rgba(29,29,31,0.9);">reaching into</span>
                            <span style="color: rgba(29,29,31,0.7);">your pocket.</span>
                        </div>

                        <div class="aw-phone-whatsapp-alert">
                            <div style="width:36px; height:36px; background:#25D366; border-radius:50%; display:flex; align-items:center; justify-content:center; flex-shrink:0;">
                                <svg style="width:20px; height:20px; color:white;" fill="currentColor" viewBox="0 0 24 24"><path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L.057 24l6.305-1.654a11.882 11.882 0 005.683 1.448h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 00-3.48-8.413z"/></svg>
                            </div>
                            <div style="flex:1;">
                                <div style="font-size:12px; font-weight:700;">Aamby Wallet</div>
                                <div style="font-size:11px; opacity:0.8; margin-top:2px;">&#8377;350 deducted at Water Sports</div>
                                <div style="font-size:9px; opacity:0.4; margin-top:4px;">Just now &bull; via WhatsApp</div>
                            </div>
                        </div>

                        <div class="aw-phone-wallet-scene">
                            <div class="aw-wallet-back" style="width: 260px; height: 180px;"></div>
                            <div class="aw-wallet-card" style="width: 240px; height: 130px; background:#635bff; bottom: 80px; z-index: 10;">
                                <div style="display:flex; justify-content:space-between; font-size:10px; font-weight:700; text-transform:uppercase;"><span>MobilePe</span></div>
                            </div>
                            <div class="aw-wallet-card" style="width: 240px; height: 130px; background:#9bd86a; bottom: 55px; z-index: 20;">
                                <div style="display:flex; justify-content:space-between; font-size:10px; font-weight:700; text-transform:uppercase;"><span>MobilePe</span></div>
                            </div>
                            <div class="aw-wallet-card" style="width: 240px; height: 130px; background:white; color:#003087; bottom: 30px; z-index: 30;">
                                <div style="display:flex; justify-content:space-between; font-size:10px; font-weight:700; text-transform:uppercase;"><span>MobilePe</span></div>
                            </div>
                            
                            <div class="aw-wallet-front" style="width: 260px; height: 140px;">
                                <svg viewBox="0 0 280 160" fill="none">
                                    <path d="M 0 20 C 0 10, 5 10, 10 10 C 20 10, 25 25, 40 25 L 240 25 C 255 25, 260 10, 270 10 C 275 10, 280 10, 280 20 L 280 120 C 280 155, 260 160, 240 160 L 40 160 C 20 160, 0 155, 0 120 Z" fill="#1d1d1f"/>
                                    <path d="M 8 22 C 8 16, 12 16, 15 16 C 23 16, 27 29, 40 29 L 240 29 C 253 29, 257 16, 265 16 C 268 16, 272 16, 272 22 L 272 120 C 272 150, 255 152, 240 152 L 40 152 C 25 152, 8 152, 8 120 Z" stroke="#ffffff20" stroke-width="1" stroke-dasharray="4 4"/>
                                </svg>
                                <div style="position:absolute; top:40px; width:100%; text-align:center; display:flex; flex-direction:column; align-items:center;">
                                    <div style="color:white; font-size:18px; font-weight:700; letter-spacing:6px; margin-bottom:8px; display:flex; gap:6px;">
                                        * * * * * *
                                    </div>
                                    <div style="color:rgba(255,255,255,0.3); font-size:9px; font-weight:600; text-transform:uppercase; letter-spacing:0.1em; margin-bottom:6px;">Balance</div>
                                    <svg style="width:16px; height:16px; color:rgba(255,255,255,0.4);" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13.875 18.825A10.05 10.05 0 0112 19c-4.478 0-8.268-2.943-9.543-7a9.97 9.97 0 011.563-3.029m5.858.908a3 3 0 114.243 4.243M9.878 9.878l4.242 4.242M9.88 9.88l-3.29-3.29m7.532 7.532l3.29 3.29M3 3l3.59 3.59m0 0A9.953 9.953 0 0112 5c4.478 0 8.268 2.943 9.543 7a10.025 10.025 0 01-4.132 5.411m0 0L21 21" />
                                    </svg>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="aw-float-card fc-1">
                    <div class="aw-fc-icon">
                        <svg width="24" height="24" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path></svg>
                    </div>
                    <div class="aw-fc-text">
                        <h4>Secure Transactions</h4>
                        <p>Your payments are protected with bank-grade security.</p>
                    </div>
                </div>
                
                <div class="aw-float-card fc-2">
                    <div class="aw-fc-icon" style="color: #007aff;">
                        <svg width="24" height="24" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M13 2L3 14h9l-1 8 10-12h-9l1-8z"></path></svg>
                    </div>
                    <div class="aw-fc-text">
                        <h4>Instant Payments</h4>
                        <p>Pay and get confirmations instantly, every time.</p>
                    </div>
                </div>
                
                <div class="aw-float-card fc-3">
                    <div class="aw-fc-icon" style="color: #007aff;">
                        <svg width="24" height="24" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><rect x="5" y="2" width="14" height="20" rx="2" ry="2"></rect><path d="M12 18h.01"></path></svg>
                    </div>
                    <div class="aw-fc-text">
                        <h4>Cashless Convenience</h4>
                        <p>No cash, no hassle. Just seamless payments.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    
    <script>
document.addEventListener('DOMContentLoaded', () => {
    /* 1. Particle Field Generation */
    const particleField = document.getElementById('particleField');
    if (particleField) {
        for (let i = 0; i < 30; i++) {
            const p = document.createElement('div');
            p.className = 'aw-particle';
            const size = Math.random() * 1.5 + 0.5;
            p.style.width = size + 'px';
            p.style.height = size + 'px';
            p.style.left = (Math.random() * 100) + '%';
            p.style.top = (Math.random() * 100) + '%';
            p.style.animationDuration = (Math.random() * 30 + 20) + 's';
            p.style.animationDelay = (Math.random() * 10) + 's';
            particleField.appendChild(p);
        }
    }

    /* 2. Wallet Card 3D Tracking */
    const walletScene = document.getElementById('walletScene');
    if (walletScene) {
        walletScene.addEventListener('mousemove', (e) => {
            const rect = walletScene.getBoundingClientRect();
            const width = rect.width;
            const height = rect.height;
            const mouseX = e.clientX - rect.left - width / 2;
            const mouseY = e.clientY - rect.top - height / 2;

            const rotateX = (mouseY / (height / 2)) * -10;
            const rotateY = (mouseX / (width / 2)) * 10;

            walletScene.style.transform = `rotateX(${rotateX}deg) rotateY(${rotateY}deg)`;

            // Expanded cards
            document.getElementById('card1').style.transform = 'translateY(-75px) rotate(-3deg)';
            document.getElementById('card2').style.transform = 'translateY(-45px) rotate(2deg)';
            document.getElementById('card3').style.transform = 'translateY(-10px) rotate(0deg)';
        });

        walletScene.addEventListener('mouseleave', () => {
            walletScene.style.transform = 'rotateX(0deg) rotateY(0deg)';
            document.getElementById('card1').style.transform = 'translateY(0) rotate(0deg)';
            document.getElementById('card2').style.transform = 'translateY(0) rotate(0deg)';
            document.getElementById('card3').style.transform = 'translateY(0) rotate(0deg)';
        });
    }

    /* 3. Description Card Hover */
    const descCard = document.getElementById('descCard');
    const descText = document.getElementById('descText');
    if (descCard && descText) {
        descCard.addEventListener('mouseenter', () => {
            descCard.classList.add('expanded');
            descText.textContent = "Leave the cash anxiety at the gate. Load your wallet once at the Reception, and let your phone number do the talking. Every rupee you spend across Aamby Valley lands as a message on your WhatsApp. Simple. Secure. Seamless.";
        });
        descCard.addEventListener('mouseleave', () => {
            descCard.classList.remove('expanded');
            descText.textContent = "Leave the cash anxiety at the gate. Load your wallet once at any outlet... more";
        });
    }


});

    </script>
</div>
</asp:Content>

