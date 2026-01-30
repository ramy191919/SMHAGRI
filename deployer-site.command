#!/bin/bash

# ====================================
# Script de déploiement SMHAGRI
# Crée index.html et contact.html
# ====================================

cd "$(dirname "$0")"
clear

echo "==================================="
echo "  SMHAGRI - Déploiement du site"
echo "==================================="
echo ""

# Créer index.html
echo "📄 Création de index.html..."
cat > index.html << 'INDEXEOF'
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>SMHAGRI – Solutions agronomiques durables</title>
  <meta name="description" content="Solutions agronomiques durables – SMHAGRI" />
  <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
  <style>
    :root {
      --primary: #2d5a27;
      --primary-dark: #1e3f1a;
      --secondary: #8b5a2b;
      --accent: #c4d6b0;
      --bg: #fdfbf7;
      --surface: #ffffff;
      --text: #2c3e2c;
      --text-light: #6b7c6b;
      --font: 'Outfit', sans-serif;
      --xs: 0.5rem;
      --sm: 1rem;
      --md: 2rem;
      --lg: 4rem;
      --radius: 8px;
      --shadow-sm: 0 2px 4px rgba(45, 90, 39, 0.05);
      --shadow-md: 0 4px 12px rgba(45, 90, 39, 0.1);
      --shadow-lg: 0 8px 24px rgba(45, 90, 39, 0.15);
    }
    * { margin: 0; padding: 0; box-sizing: border-box; }
    html { scroll-behavior: smooth; }
    body {
      font-family: var(--font);
      background: var(--bg);
      color: var(--text);
      line-height: 1.6;
      min-height: 100vh;
      display: flex;
      flex-direction: column;
    }
    .container { max-width: 1200px; margin: 0 auto; padding: 0 var(--sm); }
    a { color: inherit; text-decoration: none; transition: color .3s; }
    ul { list-style: none; }
    .header {
      background: var(--surface);
      box-shadow: var(--shadow-sm);
      position: sticky;
      top: 0;
      z-index: 100;
    }
    .header-container {
      height: 80px;
      display: flex;
      align-items: center;
      justify-content: space-between;
    }
    .logo { display: flex; align-items: center; gap: 0.75rem; }
    .logo-img { height: 50px; width: auto; }
    .nav-list { display: flex; gap: var(--md); }
    .nav-link { font-weight: 500; position: relative; }
    .nav-link:hover { color: var(--primary); }
    .contact-btn {
      background: var(--primary);
      color: white;
      padding: .5rem 1.25rem;
      border-radius: 50px;
    }
    .contact-btn:hover { background: var(--primary-dark); }
    .nav-item { position: relative; }
    .dropdown-menu {
      position: absolute;
      top: 100%;
      left: 0;
      min-width: 220px;
      background: var(--surface);
      box-shadow: var(--shadow-md);
      border-radius: var(--radius);
      opacity: 0;
      visibility: hidden;
      transform: translateY(10px);
      transition: .3s;
    }
    .nav-item:hover .dropdown-menu {
      opacity: 1;
      visibility: visible;
      transform: translateY(0);
    }
    .dropdown-menu a { display: block; padding: .75rem 1.5rem; }
    .dropdown-menu a:hover { background: var(--accent); }
    .menu-toggle {
      display: none;
      background: none;
      border: none;
      cursor: pointer;
      padding: 0.5rem;
    }
    .hamburger {
      display: block;
      width: 25px;
      height: 2px;
      background: var(--primary);
      position: relative;
    }
    .hamburger::before,
    .hamburger::after {
      content: '';
      position: absolute;
      width: 25px;
      height: 2px;
      background: var(--primary);
      left: 0;
    }
    .hamburger::before { top: -8px; }
    .hamburger::after { top: 8px; }
    .main-content { flex: 1; }
    .hero {
      text-align: center;
      padding: var(--lg) var(--sm);
      background: linear-gradient(135deg, var(--bg) 0%, #f0f4ec 100%);
    }
    .production-badge {
      background: var(--accent);
      color: var(--primary-dark);
      padding: .5rem 1rem;
      border-radius: 50px;
      font-size: .85rem;
      margin-bottom: var(--sm);
      display: inline-block;
    }
    .construction-text {
      font-size: clamp(1.5rem, 3vw, 2.5rem);
      color: var(--secondary);
      font-weight: 600;
      margin: var(--md) 0;
      letter-spacing: 2px;
    }
    .hero-text {
      max-width: 600px;
      margin: auto;
      color: var(--text-light);
      margin-bottom: var(--md);
    }
    .catalogue-hero {
      width: 100%;
      margin: var(--lg) 0;
      position: relative;
      overflow: hidden;
      border-radius: var(--radius);
      box-shadow: var(--shadow-lg);
    }
    .catalogue-hero img { width: 100%; height: auto; display: block; }
    .btn {
      display: inline-block;
      padding: .75rem 1.75rem;
      border-radius: 50px;
      font-weight: 600;
      transition: .3s;
      cursor: pointer;
    }
    .btn-download {
      background: var(--primary);
      color: white;
      display: inline-flex;
      align-items: center;
      gap: 0.5rem;
    }
    .btn-download:hover {
      background: var(--primary-dark);
      transform: translateY(-2px);
      box-shadow: var(--shadow-md);
    }
    .download-icon { width: 20px; height: 20px; }
    .products-preview { padding: var(--lg) 0; background: var(--surface); }
    .section-title {
      text-align: center;
      font-size: clamp(2rem, 4vw, 3rem);
      color: var(--primary);
      margin-bottom: var(--md);
    }
    .products-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
      gap: var(--md);
      margin-top: var(--md);
    }
    .product-card {
      background: var(--bg);
      border-radius: var(--radius);
      padding: var(--md);
      box-shadow: var(--shadow-md);
      transition: transform .3s, box-shadow .3s;
      text-align: center;
    }
    .product-card:hover {
      transform: translateY(-5px);
      box-shadow: var(--shadow-lg);
    }
    .product-icon {
      width: 60px;
      height: 60px;
      background: var(--accent);
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      margin: 0 auto var(--sm);
      font-size: 2rem;
    }
    .product-title {
      font-size: 1.25rem;
      font-weight: 600;
      color: var(--primary);
      margin-bottom: var(--xs);
    }
    .product-desc { color: var(--text-light); font-size: 0.95rem; }
    .cta-section {
      text-align: center;
      margin-top: var(--lg);
      padding: var(--md);
      background: var(--accent);
      border-radius: var(--radius);
    }
    .cta-text {
      font-size: 1.1rem;
      color: var(--primary-dark);
      margin-bottom: var(--sm);
    }
    .footer {
      background: var(--primary-dark);
      color: rgba(255,255,255,.8);
      text-align: center;
      padding: var(--md) 0;
    }
    @media (max-width: 768px) {
      .menu-toggle { display: block; }
      .nav {
        position: fixed;
        top: 80px;
        left: 0;
        width: 100%;
        background: var(--surface);
        transform: translateY(-150%);
        transition: .3s;
        box-shadow: var(--shadow-md);
      }
      .nav.active { transform: translateY(0); }
      .nav-list {
        flex-direction: column;
        gap: var(--sm);
        padding: var(--sm);
      }
      .dropdown-menu {
        position: static;
        opacity: 1;
        visibility: visible;
        transform: none;
        box-shadow: none;
        margin-top: var(--xs);
      }
      .products-grid { grid-template-columns: 1fr; }
    }
  </style>
</head>
<body>
<header class="header">
  <div class="container header-container">
    <a class="logo" href="index.html">
      <img src="logo.png" alt="SMHAGRI Logo" class="logo-img">
    </a>
    <nav class="nav">
      <ul class="nav-list">
        <li class="nav-item">
          <a class="nav-link" href="#">L'entreprise</a>
          <ul class="dropdown-menu">
            <li><a href="#">Manifeste</a></li>
            <li><a href="#">Équipe</a></li>
            <li><a href="#">Partenaires</a></li>
          </ul>
        </li>
        <li><a class="nav-link contact-btn" href="contact.html">Contact</a></li>
      </ul>
    </nav>
    <button class="menu-toggle" aria-label="Menu">
      <span class="hamburger"></span>
    </button>
  </div>
</header>
<main class="main-content">
  <section class="hero">
    <div class="production-badge">Développement</div>
    <div class="construction-text">SITE EN COURS DE CONSTRUCTION</div>
    <p class="hero-text">Nous préparons notre nouvelle plateforme agronomique. En attendant, découvrez notre catalogue de produits.</p>
    <a class="btn btn-download" href="Catalogue produit SMH Agri.pdf" download="Catalogue_produit_SMH_Agri.pdf">
      <svg class="download-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 10v6m0 0l-3-3m3 3l3-3m2 8H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
      </svg>
      Télécharger le catalogue
    </a>
  </section>
  <section class="products-preview">
    <div class="container">
      <div class="catalogue-hero">
        <img src="catalogue-hero.jpg" alt="Catalogue Produit SMHAGRI - We Make Grow">
      </div>
      <h2 class="section-title">Nos Solutions Agronomiques</h2>
      <div class="products-grid">
        <div class="product-card">
          <div class="product-icon">🌱</div>
          <h3 class="product-title">Semences Premium</h3>
          <p class="product-desc">Semences certifiées et adaptées à votre terroir pour des rendements optimaux</p>
        </div>
        <div class="product-card">
          <div class="product-icon">🧪</div>
          <h3 class="product-title">Fertilisants Bio</h3>
          <p class="product-desc">Solutions de fertilisation naturelles et respectueuses de l'environnement</p>
        </div>
        <div class="product-card">
          <div class="product-icon">🛡️</div>
          <h3 class="product-title">Protection des Cultures</h3>
          <p class="product-desc">Produits phytosanitaires efficaces pour protéger vos cultures</p>
        </div>
        <div class="product-card">
          <div class="product-icon">📊</div>
          <h3 class="product-title">Conseil Agronomique</h3>
          <p class="product-desc">Accompagnement personnalisé pour maximiser vos performances</p>
        </div>
      </div>
      <div class="cta-section">
        <p class="cta-text">Découvrez l'ensemble de nos produits et services</p>
        <a class="btn btn-download" href="Catalogue produit SMH Agri.pdf" download="Catalogue_produit_SMH_Agri.pdf">
          <svg class="download-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 10v6m0 0l-3-3m3 3l3-3m2 8H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
          </svg>
          Télécharger le catalogue complet
        </a>
      </div>
    </div>
  </section>
</main>
<footer class="footer">
  <p>© 2025 SMHAGRI – Tous droits réservés</p>
</footer>
<script>
  document.addEventListener('DOMContentLoaded', () => {
    const menuButton = document.querySelector('.menu-toggle');
    const nav = document.querySelector('.nav');
    if (menuButton && nav) {
      menuButton.addEventListener('click', () => {
        nav.classList.toggle('active');
      });
      document.addEventListener('click', (e) => {
        if (!nav.contains(e.target) && !menuButton.contains(e.target)) {
          nav.classList.remove('active');
        }
      });
    }
  });
</script>
</body>
</html>
INDEXEOF

echo "✓ index.html créé"

# Créer contact.html
echo "📄 Création de contact.html..."
cat > contact.html << 'CONTACTEOF'
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Contact – SMHAGRI</title>
  <meta name="description" content="Contactez SMHAGRI pour vos besoins agronomiques" />
  <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
  <style>
    :root {
      --primary: #2d5a27;
      --primary-dark: #1e3f1a;
      --secondary: #8b5a2b;
      --accent: #c4d6b0;
      --bg: #fdfbf7;
      --surface: #ffffff;
      --text: #2c3e2c;
      --text-light: #6b7c6b;
      --font: 'Outfit', sans-serif;
      --xs: 0.5rem;
      --sm: 1rem;
      --md: 2rem;
      --lg: 4rem;
      --radius: 8px;
      --shadow-sm: 0 2px 4px rgba(45, 90, 39, 0.05);
      --shadow-md: 0 4px 12px rgba(45, 90, 39, 0.1);
      --shadow-lg: 0 8px 24px rgba(45, 90, 39, 0.15);
    }
    * { margin: 0; padding: 0; box-sizing: border-box; }
    html { scroll-behavior: smooth; }
    body {
      font-family: var(--font);
      background: var(--bg);
      color: var(--text);
      line-height: 1.6;
      min-height: 100vh;
      display: flex;
      flex-direction: column;
    }
    .container { max-width: 1200px; margin: 0 auto; padding: 0 var(--sm); }
    a { color: inherit; text-decoration: none; transition: color .3s; }
    ul { list-style: none; }
    .header {
      background: var(--surface);
      box-shadow: var(--shadow-sm);
      position: sticky;
      top: 0;
      z-index: 100;
    }
    .header-container {
      height: 80px;
      display: flex;
      align-items: center;
      justify-content: space-between;
    }
    .logo { display: flex; align-items: center; gap: 0.75rem; }
    .logo-img { height: 50px; width: auto; }
    .nav-list { display: flex; gap: var(--md); }
    .nav-link { font-weight: 500; position: relative; }
    .nav-link:hover { color: var(--primary); }
    .contact-btn {
      background: var(--primary);
      color: white;
      padding: .5rem 1.25rem;
      border-radius: 50px;
    }
    .contact-btn:hover { background: var(--primary-dark); }
    .nav-item { position: relative; }
    .dropdown-menu {
      position: absolute;
      top: 100%;
      left: 0;
      min-width: 220px;
      background: var(--surface);
      box-shadow: var(--shadow-md);
      border-radius: var(--radius);
      opacity: 0;
      visibility: hidden;
      transform: translateY(10px);
      transition: .3s;
    }
    .nav-item:hover .dropdown-menu {
      opacity: 1;
      visibility: visible;
      transform: translateY(0);
    }
    .dropdown-menu a { display: block; padding: .75rem 1.5rem; }
    .dropdown-menu a:hover { background: var(--accent); }
    .menu-toggle {
      display: none;
      background: none;
      border: none;
      cursor: pointer;
      padding: 0.5rem;
    }
    .hamburger {
      display: block;
      width: 25px;
      height: 2px;
      background: var(--primary);
      position: relative;
    }
    .hamburger::before,
    .hamburger::after {
      content: '';
      position: absolute;
      width: 25px;
      height: 2px;
      background: var(--primary);
      left: 0;
    }
    .hamburger::before { top: -8px; }
    .hamburger::after { top: 8px; }
    .main-content {
      flex: 1;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: var(--lg) var(--sm);
    }
    .contact-container {
      max-width: 600px;
      width: 100%;
      background: var(--surface);
      padding: var(--lg);
      border-radius: var(--radius);
      box-shadow: var(--shadow-lg);
      text-align: center;
    }
    .contact-title {
      font-size: clamp(2rem, 4vw, 3rem);
      color: var(--primary);
      margin-bottom: var(--sm);
    }
    .contact-subtitle {
      color: var(--text-light);
      margin-bottom: var(--md);
      font-size: 1.1rem;
    }
    .contact-info {
      background: var(--accent);
      padding: var(--md);
      border-radius: var(--radius);
      margin: var(--md) 0;
    }
    .email-display {
      font-size: 1.5rem;
      font-weight: 600;
      color: var(--primary-dark);
      margin: var(--sm) 0;
      word-break: break-all;
    }
    .contact-icon {
      width: 60px;
      height: 60px;
      margin: 0 auto var(--sm);
      background: var(--primary);
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
    }
    .contact-icon svg {
      width: 30px;
      height: 30px;
      stroke: white;
    }
    .btn {
      display: inline-block;
      padding: .75rem 1.75rem;
      border-radius: 50px;
      font-weight: 600;
      transition: .3s;
      cursor: pointer;
      margin-top: var(--sm);
    }
    .btn-primary {
      background: var(--primary);
      color: white;
    }
    .btn-primary:hover {
      background: var(--primary-dark);
      transform: translateY(-2px);
      box-shadow: var(--shadow-md);
    }
    .btn-secondary {
      background: var(--secondary);
      color: white;
      margin-left: var(--sm);
    }
    .btn-secondary:hover {
      background: #6d4621;
      transform: translateY(-2px);
      box-shadow: var(--shadow-md);
    }
    .footer {
      background: var(--primary-dark);
      color: rgba(255,255,255,.8);
      text-align: center;
      padding: var(--md) 0;
    }
    @media (max-width: 768px) {
      .menu-toggle { display: block; }
      .nav {
        position: fixed;
        top: 80px;
        left: 0;
        width: 100%;
        background: var(--surface);
        transform: translateY(-150%);
        transition: .3s;
        box-shadow: var(--shadow-md);
      }
      .nav.active { transform: translateY(0); }
      .nav-list {
        flex-direction: column;
        gap: var(--sm);
        padding: var(--sm);
      }
      .dropdown-menu {
        position: static;
        opacity: 1;
        visibility: visible;
        transform: none;
        box-shadow: none;
        margin-top: var(--xs);
      }
      .btn-secondary {
        margin-left: 0;
        margin-top: var(--xs);
      }
      .contact-container { padding: var(--md); }
    }
  </style>
</head>
<body>
<header class="header">
  <div class="container header-container">
    <a class="logo" href="index.html">
      <img src="logo.png" alt="SMHAGRI Logo" class="logo-img">
    </a>
    <nav class="nav">
      <ul class="nav-list">
        <li class="nav-item">
          <a class="nav-link" href="#">L'entreprise</a>
          <ul class="dropdown-menu">
            <li><a href="#">Manifeste</a></li>
            <li><a href="#">Équipe</a></li>
            <li><a href="#">Partenaires</a></li>
          </ul>
        </li>
        <li><a class="nav-link contact-btn" href="contact.html">Contact</a></li>
      </ul>
    </nav>
    <button class="menu-toggle" aria-label="Menu">
      <span class="hamburger"></span>
    </button>
  </div>
</header>
<main class="main-content">
  <div class="contact-container">
    <div class="contact-icon">
      <svg fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
      </svg>
    </div>
    <h1 class="contact-title">Contactez-nous</h1>
    <p class="contact-subtitle">Notre équipe est à votre écoute pour répondre à toutes vos questions</p>
    <div class="contact-info">
      <p style="color: var(--text-light); margin-bottom: var(--xs);">Adresse email :</p>
      <div class="email-display">contact@smhagri.fr</div>
    </div>
    <a class="btn btn-primary" href="mailto:contact@smhagri.fr">Envoyer un email</a>
    <a class="btn btn-secondary" href="index.html">Retour à l'accueil</a>
  </div>
</main>
<footer class="footer">
  <p>© 2025 SMHAGRI – Tous droits réservés</p>
</footer>
<script>
  document.addEventListener('DOMContentLoaded', () => {
    const menuButton = document.querySelector('.menu-toggle');
    const nav = document.querySelector('.nav');
    if (menuButton && nav) {
      menuButton.addEventListener('click', () => {
        nav.classList.toggle('active');
      });
      document.addEventListener('click', (e) => {
        if (!nav.contains(e.target) && !menuButton.contains(e.target)) {
          nav.classList.remove('active');
        }
      });
    }
  });
</script>
</body>
</html>
CONTACTEOF

echo "✓ contact.html créé"
echo ""
echo "==================================="
echo "  ✅ Déploiement terminé !"
echo "==================================="
echo ""
echo "Fichiers créés :"
echo "  - index.html"
echo "  - contact.html"
echo ""
echo "🚀 Lancement du serveur..."
echo ""

if command -v python3 &> /dev/null; then
    echo "Serveur lancé sur http://localhost:8000"
    echo "Appuyez sur Ctrl+C pour arrêter"
    echo ""
    (sleep 2 && open http://localhost:8000) &
    python3 -m http.server 8000
else
    echo "❌ Python non installé"
    read -p "Appuyez sur Entrée pour fermer..."
fi
