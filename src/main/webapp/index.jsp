<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>NexusShop | Beyond the Ordinary</title>

<link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>

:root {
    --bg: #0b0b12;
    --surface: #14141f;
    --card: #191925;
    --text: #f8f7ff;
    --muted: #a3a3b8;
    --accent: #b39aff;
    --accent2: #7c3aed;
    --border: rgba(255,255,255,.09);
    --shadow: 0 15px 40px rgba(0,0,0,.2);
}

body.light {
    --bg: #f5f4fa;
    --surface: #ffffff;
    --card: #ffffff;
    --text: #171522;
    --muted: #646477;
    --accent: #7044d4;
    --accent2: #5b21b6;
    --border: rgba(0,0,0,.09);
    --shadow: 0 15px 40px rgba(0,0,0,.06);
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html {
    scroll-behavior: smooth;
    scroll-padding-top: 130px;
}

body {
    font-family: 'Outfit', sans-serif;
    background: var(--bg);
    color: var(--text);
    transition: background .3s, color .3s;
}

button, input, select {
    font: inherit;
}

button {
    cursor: pointer;
    border: none;
}

a {
    text-decoration: none;
    color: inherit;
}

button:focus-visible, a:focus-visible,
input:focus-visible, select:focus-visible {
    outline: 2px solid var(--accent);
    outline-offset: 4px;
}

.container {
    max-width: 1320px;
    margin: auto;
    padding: 0 30px;
}

.accent {
    color: var(--accent);
}

.announcement {
    background: linear-gradient(90deg,#4c1d95,#7c3aed,#4c1d95);
    color: white;
    padding: 10px;
    text-align: center;
    font-size: 12px;
    letter-spacing: 1.5px;
}

header {
    position: sticky;
    top: 0;
    z-index: 100;
    background: var(--surface);
    border-bottom: 1px solid var(--border);
    backdrop-filter: blur(20px);
}

.navbar {
    display: flex;
    align-items: center;
    justify-content: space-between;
    min-height: 80px;
    gap: 20px;
}

.logo {
    font-size: 26px;
    font-weight: 800;
    letter-spacing: -1.5px;
    white-space: nowrap;
}

.logo i {
    color: var(--accent);
    margin-right: 7px;
}

nav {
    display: flex;
    gap: 25px;
}

nav a {
    color: var(--muted);
    font-size: 14px;
    transition: .25s;
}

nav a:hover {
    color: var(--accent);
}

.nav-actions {
    display: flex;
    gap: 9px;
    align-items: center;
}

.icon-btn {
    width: 42px;
    height: 42px;
    border-radius: 14px;
    background: var(--card);
    border: 1px solid var(--border);
    color: var(--text);
    position: relative;
    transition: .25s;
}

.icon-btn:hover {
    background: var(--accent2);
    color: white;
    transform: translateY(-3px);
}

.counter {
    position: absolute;
    top: -5px;
    right: -5px;
    min-width: 19px;
    height: 19px;
    border-radius: 20px;
    background: #a78bfa;
    color: #151020;
    display: grid;
    place-items: center;
    font-size: 10px;
    font-weight: 700;
}

.search-bar {
    display: flex;
    align-items: center;
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 14px;
    padding: 11px 15px;
    gap: 10px;
    color: var(--muted);
}

.search-bar input {
    width: 160px;
    background: transparent;
    border: none;
    outline: none;
    color: var(--text);
}

.hero {
    min-height: 560px;
    margin-top: 25px;
    border-radius: 32px;
    overflow: hidden;
    position: relative;
    display: flex;
    align-items: center;
    background:
        linear-gradient(90deg,
        rgba(10,8,22,.98) 0%,
        rgba(25,14,48,.85) 42%,
        rgba(10,8,22,.15) 100%),
        url('https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=1600&q=85')
        center right/cover;
    color: white;
}

.hero-content {
    padding: 65px;
    max-width: 730px;
    animation: fadeUp .8s ease both;
}

.eyebrow {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 9px 16px;
    border: 1px solid rgba(179,154,255,.35);
    background: rgba(179,154,255,.1);
    border-radius: 50px;
    color: #c4b5fd;
    font-size: 12px;
    letter-spacing: 2px;
    margin-bottom: 25px;
}

.live-dot {
    width: 7px;
    height: 7px;
    border-radius: 50%;
    background: #a78bfa;
    box-shadow: 0 0 15px #a78bfa;
    animation: pulse 2s infinite;
}

.hero h1 {
    font-size: clamp(44px,6vw,82px);
    line-height: 1.02;
    font-weight: 800;
    letter-spacing: -3px;
    margin-bottom: 22px;
}

.gradient-text {
    background: linear-gradient(90deg,#e9d5ff,#a78bfa,#818cf8);
    background-clip: text;
    -webkit-background-clip: text;
    color: transparent;
}

.hero p {
    font-size: 17px;
    line-height: 1.8;
    color: #ccc6dd;
    max-width: 450px;
    margin-bottom: 30px;
}

.hero-buttons {
    display: flex;
    flex-wrap: wrap;
    gap: 14px;
}

.btn {
    display: inline-flex;
    justify-content: center;
    align-items: center;
    gap: 10px;
    padding: 14px 24px;
    border-radius: 13px;
    font-weight: 600;
    transition: .3s;
}

.btn-primary {
    background: linear-gradient(135deg,#a78bfa,#7c3aed);
    color: white;
    box-shadow: 0 8px 30px rgba(124,58,237,.25);
}

.btn-primary:hover {
    transform: translateY(-4px);
    box-shadow: 0 12px 35px rgba(124,58,237,.45);
}

.btn-outline {
    background: rgba(255,255,255,.08);
    border: 1px solid rgba(255,255,255,.25);
    color: white;
}

.btn-outline:hover {
    background: rgba(255,255,255,.18);
}

.hero-label {
    position: absolute;
    bottom: 25px;
    right: 30px;
    padding: 15px 22px;
    border-radius: 16px;
    background: rgba(10,10,20,.55);
    backdrop-filter: blur(20px);
    border: 1px solid rgba(255,255,255,.15);
}

.hero-label small {
    color: #c4b5fd;
    letter-spacing: 2px;
}

.hero-label h3 {
    margin-top: 5px;
}

.benefits {
    display: grid;
    grid-template-columns: repeat(4,1fr);
    gap: 15px;
    margin-top: 25px;
}

.benefit {
    display: flex;
    align-items: center;
    gap: 15px;
    padding: 22px;
    border: 1px solid var(--border);
    background: var(--surface);
    border-radius: 18px;
}

.benefit i {
    color: var(--accent);
    font-size: 23px;
}

.benefit h4 {
    font-size: 14px;
    font-weight: 600;
}

.benefit p {
    color: var(--muted);
    font-size: 12px;
    margin-top: 3px;
}

section {
    padding: 55px 0;
}

.section-header {
    display: flex;
    align-items: flex-end;
    justify-content: space-between;
    gap: 20px;
    margin-bottom: 28px;
    flex-wrap: wrap;
}

.section-tag {
    color: var(--accent);
    text-transform: uppercase;
    font-size: 11px;
    letter-spacing: 3px;
    font-weight: 600;
}

.section-header h2 {
    font-size: 36px;
    letter-spacing: -1px;
    margin-top: 8px;
}

.section-header p {
    color: var(--muted);
    margin-top: 6px;
    font-size: 14px;
}

.text-btn {
    background: transparent;
    color: var(--accent);
    font-weight: 600;
}

.categories-grid {
    display: grid;
    grid-template-columns: repeat(6,1fr);
    gap: 16px;
}

.category-card {
    padding: 28px 15px;
    border-radius: 20px;
    background: var(--surface);
    border: 1px solid var(--border);
    text-align: center;
    color: var(--text);
    transition: .3s;
}

.category-card:hover,
.category-card.active {
    border-color: var(--accent);
    transform: translateY(-5px);
    box-shadow: 0 10px 30px rgba(124,58,237,.12);
}

.category-icon {
    display: grid;
    place-items: center;
    width: 65px;
    height: 65px;
    margin: 0 auto 16px;
    border-radius: 20px;
    background: rgba(124,58,237,.13);
    color: var(--accent);
    font-size: 26px;
}

.category-card h4 {
    font-size: 15px;
}

.category-card p {
    font-size: 12px;
    color: var(--muted);
    margin-top: 5px;
}

.filters {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
    margin-bottom: 25px;
}

.filter-buttons {
    display: flex;
    gap: 8px;
    flex-wrap: wrap;
}

.filter-btn {
    padding: 10px 19px;
    border-radius: 50px;
    color: var(--muted);
    background: var(--surface);
    border: 1px solid var(--border);
    transition: .2s;
}

.filter-btn:hover,
.filter-btn.active {
    background: var(--accent2);
    color: white;
    border-color: var(--accent2);
}

.sort-select {
    background: var(--surface);
    color: var(--text);
    border: 1px solid var(--border);
    border-radius: 12px;
    padding: 10px 15px;
}

.products-grid {
    display: grid;
    grid-template-columns: repeat(4,1fr);
    gap: 22px;
}

.product-card {
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 22px;
    overflow: hidden;
    transition: .35s;
    box-shadow: var(--shadow);
    animation: fadeUp .45s ease both;
}

.product-card:hover {
    transform: translateY(-7px);
    border-color: var(--accent);
}

.product-image {
    position: relative;
    aspect-ratio: 1/1;
    overflow: hidden;
    background: #242431;
}

.product-image img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    transition: transform .6s;
}

.product-card:hover img {
    transform: scale(1.08);
}

.product-badge {
    position: absolute;
    top: 14px;
    left: 14px;
    background: #a78bfa;
    color: #171022;
    padding: 6px 12px;
    border-radius: 30px;
    font-size: 11px;
    font-weight: 700;
}

.product-badge.sale {
    background: #fbbf24;
    color: #251700;
}

.wish-btn {
    position: absolute;
    top: 12px;
    right: 12px;
    width: 38px;
    height: 38px;
    border-radius: 50%;
    background: rgba(15,15,25,.65);
    color: white;
    backdrop-filter: blur(10px);
    transition: .25s;
}

.wish-btn:hover {
    transform: scale(1.12);
}

.wish-btn.active {
    color: #fb7185;
    background: rgba(15,15,25,.9);
}

.product-info {
    padding: 20px;
}

.product-category {
    color: var(--accent);
    text-transform: uppercase;
    font-size: 10px;
    letter-spacing: 1.7px;
}

.product-info h3 {
    font-size: 17px;
    font-weight: 600;
    margin: 8px 0;
}

.rating {
    color: #fbbf24;
    font-size: 13px;
    letter-spacing: 1px;
}

.rating span {
    color: var(--muted);
    letter-spacing: 0;
    margin-left: 4px;
}

.product-bottom {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 8px;
    margin-top: 18px;
}

.price {
    font-size: 23px;
    font-weight: 700;
}

.old-price {
    color: var(--muted);
    font-size: 12px;
    text-decoration: line-through;
    margin-left: 5px;
}

.add-btn {
    width: 42px;
    height: 42px;
    flex-shrink: 0;
    border-radius: 13px;
    background: var(--accent2);
    color: white;
    font-size: 16px;
    transition: .25s;
}

.add-btn:hover {
    transform: scale(1.1);
    background: #9333ea;
}

.deal-card {
    display: grid;
    grid-template-columns: 1fr 1fr;
    overflow: hidden;
    border-radius: 28px;
    background: var(--surface);
    border: 1px solid var(--border);
}

.deal-image {
    min-height: 420px;
}

.deal-image img {
    width: 100%;
    height: 100%;
    object-fit: cover;
}

.deal-content {
    padding: 45px;
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.deal-content h2 {
    font-size: 40px;
    margin: 14px 0;
    letter-spacing: -1px;
}

.deal-content p {
    color: var(--muted);
    line-height: 1.7;
}

.deal-price {
    font-size: 40px;
    font-weight: 800;
    margin: 20px 0 10px;
}

.deal-price del {
    color: var(--muted);
    font-size: 21px;
    font-weight: 400;
}

.stock-bar {
    background: var(--border);
    height: 6px;
    border-radius: 20px;
    margin: 12px 0;
    overflow: hidden;
}

.stock-bar div {
    height: 100%;
    width: 76%;
    background: linear-gradient(90deg,#7c3aed,#c4b5fd);
    border-radius: 20px;
}

.timer {
    display: flex;
    gap: 12px;
    margin: 25px 0;
}

.timer-box {
    flex: 1;
    padding: 14px 8px;
    border-radius: 15px;
    text-align: center;
    background: var(--card);
    border: 1px solid var(--border);
}

.timer-box strong {
    display: block;
    font-size: 27px;
    color: var(--accent);
    font-variant-numeric: tabular-nums;
}

.timer-box span {
    font-size: 10px;
    text-transform: uppercase;
    letter-spacing: 1px;
    color: var(--muted);
}

.reviews-grid {
    display: grid;
    grid-template-columns: repeat(3,1fr);
    gap: 20px;
}

.review-card {
    padding: 27px;
    border: 1px solid var(--border);
    border-radius: 22px;
    background: var(--surface);
}

.review-card .quote {
    font-size: 35px;
    color: var(--accent);
    margin-bottom: 10px;
}

.review-card p {
    color: var(--muted);
    line-height: 1.8;
    margin: 15px 0 22px;
}

.reviewer {
    display: flex;
    align-items: center;
    gap: 12px;
}

.reviewer img {
    width: 45px;
    height: 45px;
    border-radius: 50%;
    object-fit: cover;
}

.reviewer small {
    color: var(--muted);
}

.newsletter {
    padding: 65px 25px;
    border-radius: 28px;
    text-align: center;
    background:
        radial-gradient(ellipse at top,#4c1d95,transparent 75%),
        #171026;
    color: white;
    border: 1px solid rgba(167,139,250,.2);
}

.newsletter h2 {
    font-size: 38px;
    margin: 14px 0;
}

.newsletter p {
    color: #c4bdd7;
    margin-bottom: 25px;
}

.newsletter form {
    display: flex;
    gap: 10px;
    max-width: 500px;
    margin: auto;
}

.newsletter input {
    flex: 1;
    min-width: 0;
    border: 1px solid rgba(255,255,255,.15);
    background: rgba(255,255,255,.08);
    padding: 15px;
    border-radius: 12px;
    color: white;
}

#newsletterMsg {
    margin-top: 15px;
    color: #c4b5fd;
}

footer {
    background: var(--surface);
    border-top: 1px solid var(--border);
    padding: 50px 0 20px;
}

.footer-grid {
    display: grid;
    grid-template-columns: 2fr 1fr 1fr 1fr;
    gap: 35px;
}

.footer-grid p {
    color: var(--muted);
    line-height: 1.8;
    font-size: 14px;
    margin: 15px 0;
    max-width: 320px;
}

.footer-grid h4 {
    margin-bottom: 18px;
}

.footer-links {
    display: flex;
    flex-direction: column;
    gap: 12px;
    font-size: 14px;
    color: var(--muted);
}

.footer-links a:hover {
    color: var(--accent);
}

.socials {
    display: flex;
    gap: 10px;
}

.copyright {
    border-top: 1px solid var(--border);
    margin-top: 35px;
    padding-top: 22px;
    text-align: center;
    color: var(--muted);
    font-size: 13px;
}

.overlay {
    position: fixed;
    inset: 0;
    background: rgba(0,0,0,.6);
    backdrop-filter: blur(5px);
    z-index: 199;
    opacity: 0;
    visibility: hidden;
    transition: .3s;
}

.overlay.active {
    opacity: 1;
    visibility: visible;
}

.cart-drawer {
    position: fixed;
    right: 0;
    top: 0;
    height: 100dvh;
    width: min(430px,100%);
    background: var(--surface);
    z-index: 200;
    transform: translateX(100%);
    transition: transform .35s ease;
    display: flex;
    flex-direction: column;
    border-left: 1px solid var(--border);
}

.cart-drawer.active {
    transform: translateX(0);
}

.drawer-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 25px;
    border-bottom: 1px solid var(--border);
}

.cart-items {
    flex: 1;
    overflow-y: auto;
    padding: 20px;
}

.cart-item {
    display: flex;
    align-items: center;
    gap: 14px;
    padding: 15px 0;
    border-bottom: 1px solid var(--border);
}

.cart-item img {
    width: 75px;
    height: 75px;
    object-fit: cover;
    border-radius: 12px;
}

.cart-item-info {
    flex: 1;
}

.cart-item-info h4 {
    font-size: 14px;
}

.cart-item-info p {
    color: var(--accent);
    margin: 5px 0;
}

.quantity {
    display: flex;
    align-items: center;
    gap: 12px;
}

.quantity button {
    width: 27px;
    height: 27px;
    border-radius: 8px;
    background: var(--card);
    border: 1px solid var(--border);
    color: var(--text);
}

.remove-btn {
    background: transparent;
    color: #fb7185;
    padding: 8px;
}

.cart-summary {
    padding: 25px;
    border-top: 1px solid var(--border);
}

.total-row {
    display: flex;
    justify-content: space-between;
    margin-bottom: 20px;
    font-size: 21px;
    font-weight: 600;
}

.cart-summary .btn {
    width: 100%;
}

.empty-state {
    grid-column: 1/-1;
    text-align: center;
    color: var(--muted);
    padding: 60px 15px;
}

.empty-state i {
    display: block;
    font-size: 40px;
    color: var(--accent);
    margin-bottom: 18px;
}

.toast {
    position: fixed;
    bottom: 25px;
    right: 25px;
    max-width: calc(100% - 50px);
    background: var(--surface);
    color: var(--text);
    border: 1px solid var(--accent);
    box-shadow: var(--shadow);
    border-radius: 15px;
    padding: 17px 22px;
    z-index: 300;
    transform: translateY(150px);
    opacity: 0;
    transition: .3s;
}

.toast.show {
    transform: translateY(0);
    opacity: 1;
}

.toast i {
    color: #34d399;
    margin-right: 8px;
}

.back-top {
    position: fixed;
    bottom: 25px;
    left: 25px;
    z-index: 90;
    background: var(--accent2);
    color: white;
    width: 43px;
    height: 43px;
    border-radius: 14px;
    opacity: 0;
    visibility: hidden;
    transition: .3s;
}

.back-top.visible {
    opacity: 1;
    visibility: visible;
}

.mobile-menu-btn {
    display: none;
}

@keyframes fadeUp {
    from {
        opacity: 0;
        transform: translateY(20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes pulse {
    50% {
        box-shadow: 0 0 22px #c4b5fd;
    }
}

@media(max-width:1100px) {
    nav {
        gap: 14px;
    }

    .search-bar input {
        width: 110px;
    }

    .products-grid {
        grid-template-columns: repeat(3,1fr);
    }

    .categories-grid {
        grid-template-columns: repeat(3,1fr);
    }

    .benefits {
        grid-template-columns: repeat(2,1fr);
    }
}

@media(max-width:850px) {
    .navbar {
        flex-wrap: wrap;
        padding: 15px 0;
        gap: 12px;
    }

    nav {
        display: none;
        width: 100%;
        order: 4;
        padding: 15px 0;
    }

    nav.open {
        display: flex;
        flex-wrap: wrap;
    }

    .mobile-menu-btn {
        display: inline-block;
    }

    .search-bar {
        order: 3;
        width: 100%;
    }

    .search-bar input {
        width: 100%;
    }

    .hero-content {
        padding: 40px;
    }

    .hero {
        min-height: 490px;
    }

    .deal-card {
        grid-template-columns: 1fr;
    }

    .deal-image {
        min-height: 0;
        height: 320px;
    }

    .reviews-grid {
        grid-template-columns: 1fr;
    }

    .footer-grid {
        grid-template-columns: repeat(2,1fr);
    }
}

@media(max-width:600px) {
    .container {
        padding: 0 15px;
    }

    .logo {
        font-size: 21px;
    }

    .nav-actions {
        gap: 5px;
    }

    .icon-btn {
        width: 34px;
        height: 34px;
        border-radius: 10px;
    }

    .announcement {
        font-size: 9px;
    }

    .hero {
        min-height: 450px;
        border-radius: 22px;
        background-position: center;
    }

    .hero-content {
        padding: 27px;
    }

    .hero h1 {
        font-size: 46px;
        letter-spacing: -2px;
    }

    .hero p {
        font-size: 14px;
    }

    .hero-label {
        display: none;
    }

    .btn {
        padding: 12px 17px;
        font-size: 13px;
    }

    .benefit {
        padding: 15px;
        gap: 9px;
    }

    .benefit i {
        font-size: 18px;
    }

    .benefit h4 {
        font-size: 12px;
    }

    .benefit p {
        font-size: 10px;
    }

    .categories-grid {
        grid-template-columns: repeat(3,1fr);
        gap: 8px;
    }

    .category-card {
        padding: 18px 7px;
    }

    .category-card h4 {
        font-size: 12px;
    }

    .category-icon {
        width: 45px;
        height: 45px;
        font-size: 20px;
        border-radius: 13px;
    }

    .products-grid {
        grid-template-columns: repeat(2,minmax(0,1fr));
        gap: 12px;
    }

    .product-info {
        padding: 13px;
    }

    .product-info h3 {
        font-size: 14px;
    }

    .price {
        font-size: 18px;
    }

    .old-price {
        display: block;
        margin: 0;
    }

    .add-btn {
        width: 34px;
        height: 34px;
    }

    .section-header h2 {
        font-size: 29px;
    }

    section {
        padding: 35px 0;
    }

    .deal-content {
        padding: 25px;
    }

    .deal-content h2 {
        font-size: 30px;
    }

    .timer {
        gap: 7px;
    }

    .timer-box strong {
        font-size: 21px;
    }

    .newsletter h2 {
        font-size: 28px;
    }

    .newsletter form {
        flex-direction: column;
    }

    .footer-grid {
        gap: 25px;
    }

    .footer-grid > div:first-child {
        grid-column: 1/-1;
    }
}

@media(prefers-reduced-motion:reduce) {
    *, *::before, *::after {
        animation: none !important;
        transition: none !important;
        scroll-behavior: auto !important;
    }
}

</style>
</head>

<body>

<div class="announcement">
    <i class="fa-solid fa-bolt"></i>
    THE 2026 COLLECTION IS LIVE • EXPLORE EXCLUSIVE DEALS
</div>

<header>
    <div class="container navbar">

        <a href="#" class="logo">
            <i class="fa-solid fa-bag-shopping"></i>
            NEXUS<span class="accent">SHOP.</span>
        </a>

        <nav id="navigation">
            <a href="#">Home</a>
            <a href="#categories">Categories</a>
            <a href="#products">Trending</a>
            <a href="#deals">Deals</a>
            <a href="#reviews">Reviews</a>
        </nav>

        <div class="search-bar">
            <i class="fa-solid fa-magnifying-glass"></i>
            <input type="search" id="searchInput"
                placeholder="Find your next obsession..."
                aria-label="Search products">
        </div>

        <div class="nav-actions">

            <button class="icon-btn" id="themeBtn"
                aria-label="Switch theme">
                <i class="fa-solid fa-sun"></i>
            </button>

            <button class="icon-btn" id="wishlistBtn"
                aria-label="View wishlist">
                <i class="fa-regular fa-heart"></i>
                <span class="counter" id="wishCount">0</span>
            </button>

            <button class="icon-btn" id="cartBtn"
                aria-label="Open shopping cart">
                <i class="fa-solid fa-bag-shopping"></i>
                <span class="counter" id="cartCount">0</span>
            </button>

            <button class="icon-btn mobile-menu-btn"
                id="menuBtn" aria-label="Toggle menu">
                <i class="fa-solid fa-bars"></i>
            </button>

        </div>
    </div>
</header>

<main class="container">

    <div class="hero">
        <div class="hero-content">

            <div class="eyebrow">
                <span class="live-dot"></span>
                THE NEW ERA OF SHOPPING
            </div>

            <h1>
                Beyond the<br>
                <span class="gradient-text">ordinary.</span>
            </h1>

            <p>
                Discover exceptional technology, fashion and
                lifestyle essentials. Curated for your taste.
                Designed for your everyday.
            </p>

            <div class="hero-buttons">
                <a href="#products" class="btn btn-primary">
                    Explore Collection
                    <i class="fa-solid fa-arrow-up-right-from-square"></i>
                </a>

                <a href="#deals" class="btn btn-outline">
                    <i class="fa-solid fa-bolt"></i>
                    Flash Deals
                </a>
            </div>

        </div>

        <div class="hero-label">
            <small>FEATURED COLLECTION</small>
            <h3>Sound without limits.</h3>
        </div>
    </div>

    <div class="benefits">

        <div class="benefit">
            <i class="fa-solid fa-truck-fast"></i>
            <div>
                <h4>Fast Delivery</h4>
                <p>Delivered to your doorstep</p>
            </div>
        </div>

        <div class="benefit">
            <i class="fa-solid fa-shield-halved"></i>
            <div>
                <h4>Secure Shopping</h4>
                <p>Designed for peace of mind</p>
            </div>
        </div>

        <div class="benefit">
            <i class="fa-solid fa-rotate-left"></i>
            <div>
                <h4>Easy Returns</h4>
                <p>Hassle-free experience</p>
            </div>
        </div>

        <div class="benefit">
            <i class="fa-solid fa-headset"></i>
            <div>
                <h4>Customer Support</h4>
                <p>We're here to help</p>
            </div>
        </div>

    </div>

    <section id="categories">

        <div class="section-header">
            <div>
                <span class="section-tag">Discover your style</span>
                <h2>Shop by category.</h2>
                <p>Everything you love, all in one place.</p>
            </div>

            <button class="text-btn" onclick="resetFilters()">
                Explore all <i class="fa-solid fa-arrow-right"></i>
            </button>
        </div>

        <div class="categories-grid" id="categoriesGrid"></div>

    </section>

    <section id="products">

        <div class="section-header">
            <div>
                <span class="section-tag">The hot list</span>
                <h2 id="productHeading">Trending now.</h2>
                <p id="resultCount">Discover our most popular picks.</p>
            </div>
        </div>

        <div class="filters">

            <div class="filter-buttons">
                <button class="filter-btn active" data-filter="all">
                    All Products
                </button>

                <button class="filter-btn" data-filter="new">
                    New Arrivals
                </button>

                <button class="filter-btn" data-filter="sale">
                    On Sale
                </button>

                <button class="filter-btn" data-filter="wishlist">
                    <i class="fa-regular fa-heart"></i> Wishlist
                </button>
            </div>

            <select class="sort-select" id="sortSelect"
                aria-label="Sort products">
                <option value="default">Sort: Featured</option>
                <option value="low">Price: Low to High</option>
                <option value="high">Price: High to Low</option>
                <option value="rating">Top Rated</option>
            </select>

        </div>

        <div class="products-grid" id="productsGrid"
            aria-live="polite"></div>

    </section>

    <section id="deals">

        <div class="section-header">
            <div>
                <span class="section-tag">Limited edition offers</span>
                <h2>Deals worth the hype.</h2>
                <p>Discover our featured promotional offer.</p>
            </div>
        </div>

        <div class="deal-card">

            <div class="deal-image">
                <img
                    src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=1000&q=85"
                    alt="MacBook laptop"
                    loading="lazy">
            </div>

            <div class="deal-content">

                <span class="section-tag">
                    <i class="fa-solid fa-bolt"></i>
                    FLASH SALE
                </span>

                <h2>MacBook Air M2.</h2>

                <p>
                    Remarkably thin. Incredibly powerful.
                    Take your creativity and productivity
                    to the next level.
                </p>

                <div class="deal-price">
                    $999 <del>$1,199</del>
                </div>

                <p>Demo offer • Save $200</p>

                <div class="stock-bar">
                    <div></div>
                </div>

                <div class="timer">

                    <div class="timer-box">
                        <strong id="days">00</strong>
                        <span>Days</span>
                    </div>

                    <div class="timer-box">
                        <strong id="hours">00</strong>
                        <span>Hours</span>
                    </div>

                    <div class="timer-box">
                        <strong id="minutes">00</strong>
                        <span>Mins</span>
                    </div>

                    <div class="timer-box">
                        <strong id="seconds">00</strong>
                        <span>Secs</span>
                    </div>

                </div>

                <button class="btn btn-primary" id="dealBtn"
                    onclick="addToCart(9)">
                    <i class="fa-solid fa-bag-shopping"></i>
                    Grab This Deal
                </button>

            </div>
        </div>

    </section>

    <section id="reviews">

        <div class="section-header">
            <div>
                <span class="section-tag">Community</span>
                <h2>Loved by shoppers.</h2>
                <p>Sample customer testimonials.</p>
            </div>
        </div>

        <div class="reviews-grid" id="reviewsGrid"></div>

    </section>

    <section>

        <div class="newsletter">

            <span class="eyebrow">
                <i class="fa-solid fa-envelope"></i>
                THE NEXUS CLUB
            </span>

            <h2>Good things come to your inbox.</h2>

            <p>
                Exclusive drops, fresh collections and
                offers you won't want to miss.
            </p>

            <form id="newsletterForm">

                <input type="email" id="newsletterEmail"
                    placeholder="Your email address"
                    aria-label="Email address" required>

                <button type="submit" class="btn btn-primary">
                    Join the Club
                    <i class="fa-solid fa-arrow-right"></i>
                </button>

            </form>

            <div id="newsletterMsg" aria-live="polite"></div>

        </div>

    </section>

</main>

<footer>

    <div class="container">

        <div class="footer-grid">

            <div>

                <a href="#" class="logo">
                    NEXUS<span class="accent">SHOP.</span>
                </a>

                <p>
                    A modern destination for technology,
                    fashion and everyday essentials.
                    Shopping, reimagined.
                </p>

                <div class="socials">
                    <button class="icon-btn" aria-label="Instagram"
                        onclick="demoNotice()">
                        <i class="fa-brands fa-instagram"></i>
                    </button>

                    <button class="icon-btn" aria-label="Facebook"
                        onclick="demoNotice()">
                        <i class="fa-brands fa-facebook-f"></i>
                    </button>

                    <button class="icon-btn" aria-label="YouTube"
                        onclick="demoNotice()">
                        <i class="fa-brands fa-youtube"></i>
                    </button>
                </div>

            </div>

            <div>
                <h4>Explore</h4>
                <div class="footer-links">
                    <a href="#categories">Categories</a>
                    <a href="#products">New Arrivals</a>
                    <a href="#products">Best Sellers</a>
                    <a href="#deals">Flash Deals</a>
                </div>
            </div>

            <div>
                <h4>Support</h4>
                <div class="footer-links">
                    <a href="#" data-demo>Help Center</a>
                    <a href="#" data-demo>Shipping</a>
                    <a href="#" data-demo>Returns</a>
                    <a href="#" data-demo>Contact Us</a>
                </div>
            </div>

            <div>
                <h4>Company</h4>
                <div class="footer-links">
                    <a href="#" data-demo>About Us</a>
                    <a href="#" data-demo>Careers</a>
                    <a href="#" data-demo>Privacy Policy</a>
                    <a href="#" data-demo>Terms of Service</a>
                </div>
            </div>

        </div>

        <div class="copyright">
            &copy; <span id="year"></span> Prem.
            All rights reserved. | NexusShop Demo
        </div>

    </div>

</footer>

<div class="overlay" id="overlay"></div>

<aside class="cart-drawer" id="cartDrawer"
    aria-label="Shopping cart" inert>

    <div class="drawer-header">

        <h2>
            <i class="fa-solid fa-bag-shopping accent"></i>
            Your Bag
        </h2>

        <button class="icon-btn" id="closeCart"
            aria-label="Close cart">
            <i class="fa-solid fa-xmark"></i>
        </button>

    </div>

    <div class="cart-items" id="cartItems"></div>

    <div class="cart-summary">

        <div class="total-row">
            <span>Subtotal</span>
            <span id="cartTotal">$0</span>
        </div>

        <button class="btn btn-primary" onclick="checkout()">
            Proceed to Checkout
            <i class="fa-solid fa-arrow-right"></i>
        </button>

    </div>

</aside>

<div class="toast" id="toast" role="status"></div>

<button class="back-top" id="backTop"
    aria-label="Back to top">
    <i class="fa-solid fa-arrow-up"></i>
</button>

<script>

// ==========================================
// PRODUCT DATA
// ==========================================

const CATEGORIES = [
    {name:"Smartphones", icon:"fa-mobile-screen-button", count:24},
    {name:"Laptops", icon:"fa-laptop", count:18},
    {name:"Clothing", icon:"fa-shirt", count:42},
    {name:"Gadgets", icon:"fa-headphones", count:31},
    {name:"Footwear", icon:"fa-shoe-prints", count:27},
    {name:"Accessories", icon:"fa-clock", count:39}
];

const PRODUCTS = [
    {
        id:1,
        title:"iPhone 14 Pro Max",
        price:1099,
        oldPrice:1199,
        rating:5,
        reviews:128,
        badge:"New",
        category:"Smartphones",
        img:"https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb?auto=format&fit=crop&w=600&q=80"
    },
    {
        id:2,
        title:'MacBook Pro 14"',
        price:1999,
        rating:4,
        reviews:86,
        badge:"",
        category:"Laptops",
        img:"https://images.unsplash.com/photo-1593642632823-8f785ba67e45?auto=format&fit=crop&w=600&q=80"
    },
    {
        id:3,
        title:"Apple Watch Series 8",
        price:349,
        oldPrice:399,
        rating:5,
        reviews:214,
        badge:"Sale",
        category:"Accessories",
        img:"https://images.unsplash.com/photo-1544117519-31a4b719223d?auto=format&fit=crop&w=600&q=80"
    },
    {
        id:4,
        title:"Nike Air Max 270",
        price:150,
        rating:4,
        reviews:53,
        badge:"",
        category:"Footwear",
        img:"https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=600&q=80"
    },
    {
        id:5,
        title:"Sony A7 IV Camera",
        price:2499,
        rating:5,
        reviews:42,
        badge:"New",
        category:"Gadgets",
        img:"https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?auto=format&fit=crop&w=600&q=80"
    },
    {
        id:6,
        title:"Chanel No. 5",
        price:120,
        rating:5,
        reviews:189,
        badge:"",
        category:"Accessories",
        img:"https://images.unsplash.com/photo-1585386959984-a4155224a1ad?auto=format&fit=crop&w=600&q=80"
    },
    {
        id:7,
        title:"Travel Backpack",
        price:79,
        oldPrice:99,
        rating:4,
        reviews:67,
        badge:"Sale",
        category:"Accessories",
        img:"https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=600&q=80"
    },
    {
        id:8,
        title:"Sony WH-1000XM5",
        price:399,
        rating:5,
        reviews:156,
        badge:"",
        category:"Gadgets",
        img:"https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=600&q=80"
    }
];

const DEAL = {
    id:9,
    title:"MacBook Air M2",
    price:999,
    oldPrice:1199,
    category:"Laptops",
    img:"https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=600&q=80"
};

const ALL_PRODUCTS = [...PRODUCTS, DEAL];

const REVIEWS = [
    {
        name:"Ava Martin",
        role:"Verified Buyer",
        stars:5,
        text:"Fast shipping and excellent support. The product exceeded my expectations!",
        avatar:"https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=100&q=80"
    },
    {
        name:"Michael Lee",
        role:"Frequent Shopper",
        stars:4,
        text:"Great selection and smooth checkout. Will definitely shop again.",
        avatar:"https://images.unsplash.com/photo-1546456073-6712f79251bb?auto=format&fit=crop&w=100&q=80"
    },
    {
        name:"Sophia Chen",
        role:"Designer",
        stars:5,
        text:"Love the quality and the packaging. Everything arrived in perfect condition.",
        avatar:"https://images.unsplash.com/photo-1494790108378-be9c29b29330?auto=format&fit=crop&w=100&q=80"
    },
    {
        name:"James Wilson",
        role:"Tech Enthusiast",
        stars:5,
        text:"Amazing prices on electronics. The M2 MacBook deal was unbeatable.",
        avatar:"https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=100&q=80"
    }
];

// ==========================================
// STATE AND LOCAL STORAGE
// ==========================================

function readStorage(key, fallback) {
    try {
        return JSON.parse(localStorage.getItem(key)) ?? fallback;
    } catch {
        return fallback;
    }
}

function saveStorage(key, value) {
    try {
        localStorage.setItem(key, JSON.stringify(value));
    } catch {
        // Application still works without storage.
    }
}

let cart = readStorage("nexusCart", {});
let wishlist = readStorage("nexusWishlist", []);
let currentFilter = "all";
let currentCategory = "";
let toastTimer;

const $ = id => document.getElementById(id);

function money(value) {
    return "$" + value.toLocaleString("en-US");
}

function escapeHTML(value) {
    return String(value).replace(/[&<>"']/g, char => ({
        "&":"&amp;",
        "<":"&lt;",
        ">":"&gt;",
        '"':"&quot;",
        "'":"&#39;"
    })[char]);
}

// ==========================================
// CATEGORIES
// ==========================================

function renderCategories() {

    $("categoriesGrid").innerHTML = CATEGORIES.map(cat => `
        <button class="category-card
            ${currentCategory === cat.name ? "active" : ""}"
            onclick="selectCategory('${cat.name}')">

            <div class="category-icon">
                <i class="fa-solid ${cat.icon}"></i>
            </div>

            <h4>${cat.name}</h4>
            <p>Explore collection</p>

        </button>
    `).join("");
}

function selectCategory(category) {
    currentCategory = category;
    currentFilter = "all";
    $("searchInput").value = "";
    renderCategories();
    renderProducts();
    $("products").scrollIntoView({behavior:"smooth"});
}

function resetFilters() {
    currentCategory = "";
    currentFilter = "all";
    $("searchInput").value = "";
    $("sortSelect").value = "default";
    renderCategories();
    renderProducts();
    $("products").scrollIntoView({behavior:"smooth"});
}

// ==========================================
// PRODUCT RENDERING
// ==========================================

function renderProducts() {

    let list = [...PRODUCTS];
    const search = $("searchInput").value.toLowerCase().trim();

    if(currentCategory) {
        list = list.filter(p => p.category === currentCategory);
    }

    if(search) {
        list = list.filter(p =>
            p.title.toLowerCase().includes(search) ||
            p.category.toLowerCase().includes(search)
        );
    }

    if(currentFilter === "new") {
        list = list.filter(p => p.badge === "New");
    }

    if(currentFilter === "sale") {
        list = list.filter(p => p.oldPrice > p.price);
    }

    if(currentFilter === "wishlist") {
        list = list.filter(p => wishlist.includes(p.id));
    }

    const sort = $("sortSelect").value;

    if(sort === "low") {
        list.sort((a,b) => a.price - b.price);
    }

    if(sort === "high") {
        list.sort((a,b) => b.price - a.price);
    }

    if(sort === "rating") {
        list.sort((a,b) =>
            b.rating - a.rating || b.reviews - a.reviews
        );
    }

    document.querySelectorAll(".filter-btn").forEach(btn => {
        btn.classList.toggle(
            "active",
            btn.dataset.filter === currentFilter
        );
    });

    $("productHeading").textContent =
        currentFilter === "wishlist" ? "Your wishlist." :
        currentCategory ? currentCategory + "." :
        "Trending now.";

    $("resultCount").textContent =
        `${list.length} product${list.length === 1 ? "" : "s"} found`;

    if(!list.length) {
        $("productsGrid").innerHTML = `
            <div class="empty-state">
                <i class="fa-solid fa-box-open"></i>
                <h3>No products found</h3>
                <p>Try another search or explore our collection.</p>
                <br>
                <button class="btn btn-primary"
                    onclick="resetFilters()">
                    View All Products
                </button>
            </div>
        `;
        return;
    }

    $("productsGrid").innerHTML = list.map((p,index) => {

        const liked = wishlist.includes(p.id);

        const badge = p.badge
            ? `<span class="product-badge
                ${p.badge === "Sale" ? "sale" : ""}">
                ${p.badge}
               </span>`
            : "";

        return `
            <article class="product-card"
                style="animation-delay:${index * 45}ms">

                <div class="product-image">

                    <img src="${p.img}"
                        alt="${escapeHTML(p.title)}"
                        loading="lazy">

                    ${badge}

                    <button class="wish-btn ${liked ? "active" : ""}"
                        onclick="toggleWishlist(${p.id})"
                        aria-label="${liked ? "Remove from" : "Add to"} wishlist"
                        aria-pressed="${liked}">

                        <i class="${liked ? "fa-solid" : "fa-regular"} fa-heart"></i>

                    </button>

                </div>

                <div class="product-info">

                    <span class="product-category">
                        ${p.category}
                    </span>

                    <h3>${escapeHTML(p.title)}</h3>

                    <div class="rating">
                        ${"★".repeat(p.rating)}
                        ${"☆".repeat(5-p.rating)}
                        <span>(${p.reviews})</span>
                    </div>

                    <div class="product-bottom">

                        <div>
                            <span class="price">
                                ${money(p.price)}
                            </span>

                            ${p.oldPrice
                                ? `<span class="old-price">
                                    ${money(p.oldPrice)}
                                   </span>`
                                : ""}
                        </div>

                        <button class="add-btn"
                            onclick="addToCart(${p.id})"
                            aria-label="Add ${escapeHTML(p.title)} to cart">

                            <i class="fa-solid fa-plus"></i>

                        </button>

                    </div>

                </div>

            </article>
        `;

    }).join("");
}

// ==========================================
// WISHLIST
// ==========================================

function toggleWishlist(id) {

    if(wishlist.includes(id)) {
        wishlist = wishlist.filter(item => item !== id);
        showToast("Removed from your wishlist");
    } else {
        wishlist.push(id);
        showToast("Saved to your wishlist");
    }

    saveStorage("nexusWishlist", wishlist);

    updateCounters();
    renderProducts();
}

$("wishlistBtn").addEventListener("click", () => {
    currentCategory = "";
    currentFilter = "wishlist";
    $("searchInput").value = "";
    renderCategories();
    renderProducts();
    $("products").scrollIntoView({behavior:"smooth"});
});

// ==========================================
// SHOPPING CART
// ==========================================

function addToCart(id) {

    const product = ALL_PRODUCTS.find(p => p.id === id);

    if(!product) return;

    if(id === 9 && Date.now() >= dealEnd) {
        showToast("This demo offer has expired");
        return;
    }

    cart[id] = (cart[id] || 0) + 1;

    saveStorage("nexusCart", cart);

    updateCounters();
    renderCart();

    showToast(product.title + " added to your bag");
}

function updateCounters() {

    $("cartCount").textContent =
        Object.values(cart).reduce((sum,qty) => sum + qty,0);

    $("wishCount").textContent = wishlist.length;
}

function changeQuantity(id, amount) {

    cart[id] = (cart[id] || 0) + amount;

    if(cart[id] <= 0) {
        delete cart[id];
    }

    saveStorage("nexusCart", cart);
    updateCounters();
    renderCart();
}

function removeFromCart(id) {

    delete cart[id];

    saveStorage("nexusCart", cart);
    updateCounters();
    renderCart();

    showToast("Item removed from your bag");
}

function renderCart() {

    let total = 0;

    const items = Object.entries(cart)
        .map(([id,qty]) => ({
            product:ALL_PRODUCTS.find(p => p.id === Number(id)),
            qty
        }))
        .filter(item => item.product && item.qty > 0);

    if(!items.length) {

        $("cartItems").innerHTML = `
            <div class="empty-state">
                <i class="fa-solid fa-bag-shopping"></i>
                <h3>Your bag is empty</h3>
                <p>Find something you love.</p>
                <br>
                <button class="btn btn-primary"
                    onclick="closeCart()">
                    Continue Shopping
                </button>
            </div>
        `;

    } else {

        $("cartItems").innerHTML = items.map(({product:p,qty}) => {

            total += p.price * qty;

            return `
                <div class="cart-item">

                    <img src="${p.img}"
                        alt="${escapeHTML(p.title)}">

                    <div class="cart-item-info">

                        <h4>${escapeHTML(p.title)}</h4>
                        <p>${money(p.price)}</p>

                        <div class="quantity">

                            <button onclick="changeQuantity(${p.id},-1)"
                                aria-label="Decrease quantity">
                                -
                            </button>

                            <span>${qty}</span>

                            <button onclick="changeQuantity(${p.id},1)"
                                aria-label="Increase quantity">
                                +
                            </button>

                        </div>

                    </div>

                    <button class="remove-btn"
                        onclick="removeFromCart(${p.id})"
                        aria-label="Remove item">

                        <i class="fa-solid fa-trash"></i>

                    </button>

                </div>
            `;

        }).join("");

    }

    $("cartTotal").textContent = money(total);
}

function openCart() {

    renderCart();

    $("cartDrawer").inert = false;
    $("cartDrawer").classList.add("active");
    $("overlay").classList.add("active");

    document.body.style.overflow = "hidden";

    $("closeCart").focus();
}

function closeCart() {

    $("cartDrawer").classList.remove("active");
    $("overlay").classList.remove("active");
    $("cartDrawer").inert = true;

    document.body.style.overflow = "";

    $("cartBtn").focus();
}

function checkout() {

    if(!Object.keys(cart).length) {
        showToast("Your shopping bag is empty");
        return;
    }

    showToast("Demo checkout. Payment gateway not connected.");
}

$("cartBtn").addEventListener("click",openCart);
$("closeCart").addEventListener("click",closeCart);
$("overlay").addEventListener("click",closeCart);

document.addEventListener("keydown",event => {

    if(!$("cartDrawer").classList.contains("active")) return;

    if(event.key === "Escape") {
        closeCart();
    }

    if(event.key === "Tab") {

        const focusable = [...$("cartDrawer")
            .querySelectorAll("button:not([disabled])")];

        const first = focusable[0];
        const last = focusable[focusable.length - 1];

        if(event.shiftKey && document.activeElement === first) {
            event.preventDefault();
            last.focus();
        } else if(!event.shiftKey && document.activeElement === last) {
            event.preventDefault();
            first.focus();
        }
    }

});

// ==========================================
// DARK AND LIGHT MODE
// ==========================================

function applyTheme(theme) {

    document.body.classList.toggle("light",theme === "light");

    $("themeBtn").innerHTML = theme === "light"
        ? '<i class="fa-solid fa-moon"></i>'
        : '<i class="fa-solid fa-sun"></i>';

    saveStorage("nexusTheme",theme);
}

$("themeBtn").addEventListener("click",() => {

    const theme = document.body.classList.contains("light")
        ? "dark"
        : "light";

    applyTheme(theme);
});

applyTheme(readStorage("nexusTheme","dark"));

// ==========================================
// SEARCH AND FILTERS
// ==========================================

$("searchInput").addEventListener("input",() => {

    currentCategory = "";
    currentFilter = "all";

    renderCategories();
    renderProducts();
});

$("searchInput").addEventListener("keydown",event => {

    if(event.key === "Enter") {
        $("products").scrollIntoView({behavior:"smooth"});
    }
});

$("sortSelect").addEventListener("change",renderProducts);

document.querySelectorAll(".filter-btn").forEach(btn => {

    btn.addEventListener("click",() => {

        currentFilter = btn.dataset.filter;
        currentCategory = "";

        $("searchInput").value = "";

        renderCategories();
        renderProducts();
    });

});

// ==========================================
// FLASH DEAL COUNTDOWN
// ==========================================

const dealEnd = readStorage(
    "nexusDealEnd",
    Date.now() + 48 * 60 * 60 * 1000
);

saveStorage("nexusDealEnd",dealEnd);

function updateTimer() {

    const remaining = Math.max(0,dealEnd - Date.now());

    const days = Math.floor(remaining / 86400000);

    const hours = Math.floor(
        (remaining % 86400000) / 3600000
    );

    const minutes = Math.floor(
        (remaining % 3600000) / 60000
    );

    const seconds = Math.floor(
        (remaining % 60000) / 1000
    );

    $("days").textContent = String(days).padStart(2,"0");
    $("hours").textContent = String(hours).padStart(2,"0");
    $("minutes").textContent = String(minutes).padStart(2,"0");
    $("seconds").textContent = String(seconds).padStart(2,"0");

    if(remaining === 0) {
        $("dealBtn").disabled = true;
        $("dealBtn").textContent = "Offer Ended";
        $("dealBtn").style.opacity = ".5";
    }
}

updateTimer();
setInterval(updateTimer,1000);

// ==========================================
// TESTIMONIALS
// ==========================================

function renderReviews() {

    $("reviewsGrid").innerHTML = REVIEWS.map(review => `

        <div class="review-card">

            <i class="fa-solid fa-quote-left quote"></i>

            <div class="rating">
                ${"★".repeat(review.stars)}
                ${"☆".repeat(5-review.stars)}
            </div>

            <p>${escapeHTML(review.text)}</p>

            <div class="reviewer">

                <img src="${review.avatar}"
                    alt=""
                    loading="lazy">

                <div>
                    <h4>${escapeHTML(review.name)}</h4>
                    <small>${review.role}</small>
                </div>

            </div>

        </div>

    `).join("");
}

// ==========================================
// NEWSLETTER
// ==========================================

$("newsletterForm").addEventListener("submit",event => {

    event.preventDefault();

    $("newsletterMsg").textContent =
        "Thanks for your interest! This is a demo; no subscription was sent.";

    $("newsletterEmail").value = "";

    showToast("Newsletter form completed");
});

// ==========================================
// TOAST NOTIFICATIONS
// ==========================================

function showToast(message) {

    clearTimeout(toastTimer);

    $("toast").innerHTML = `
        <i class="fa-solid fa-circle-info"></i>
        ${escapeHTML(message)}
    `;

    $("toast").classList.add("show");

    toastTimer = setTimeout(() => {
        $("toast").classList.remove("show");
    },3000);
}

function demoNotice() {
    showToast("This feature is not connected in the demo.");
}

document.querySelectorAll("[data-demo]").forEach(link => {

    link.addEventListener("click",event => {
        event.preventDefault();
        demoNotice();
    });

});

// ==========================================
// MOBILE MENU
// ==========================================

$("menuBtn").addEventListener("click",() => {

    const open = $("navigation").classList.toggle("open");

    $("menuBtn").setAttribute("aria-expanded",open);

    $("menuBtn").innerHTML = open
        ? '<i class="fa-solid fa-xmark"></i>'
        : '<i class="fa-solid fa-bars"></i>';
});

document.querySelectorAll("nav a").forEach(link => {

    link.addEventListener("click",() => {

        $("navigation").classList.remove("open");

        $("menuBtn").setAttribute("aria-expanded","false");

        $("menuBtn").innerHTML =
            '<i class="fa-solid fa-bars"></i>';

    });

});

// ==========================================
// BACK TO TOP
// ==========================================

window.addEventListener("scroll",() => {

    $("backTop").classList.toggle(
        "visible",
        window.scrollY > 500
    );

});

$("backTop").addEventListener("click",() => {

    window.scrollTo({
        top:0,
        behavior:"smooth"
    });

});

// ==========================================
// INITIALIZATION
// ==========================================

$("year").textContent = new Date().getFullYear();

renderCategories();
renderProducts();
renderReviews();
renderCart();
updateCounters();

</script>

</body>
</html>
