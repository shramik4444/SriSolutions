class SiteNavbar extends HTMLElement {
  connectedCallback() {
    this.innerHTML = `

    <style>
    /* ===============================
       NAVBAR STYLES - Sri Solutions
    =============================== */

    .navbar {
        position: fixed;
        top: 0;
        left: 0;
        right: 0;
        z-index: 1000;
        background: transparent;
        backdrop-filter: blur(20px);
        padding: 12px 0;
        transition: all 0.3s ease;
    }

    .navbar.scrolled {
        background: var(--white);
        box-shadow: 0 4px 20px rgba(0,0,0,0.05);
    }

    .navbar .container {
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .logo-img {
        height: 48px;
    }

    .logo-scrolled { display: none; }

    .navbar.scrolled .logo-default { display: none; }
    .navbar.scrolled .logo-scrolled { display: block; }

    .nav-menu {
        display: flex;
        align-items: center;
        gap: 32px;
        list-style: none;
    }

    .nav-menu a {
        text-decoration: none;
        color: rgba(255,255,255,0.9);
        font-weight: 500;
        font-size: 15px;
        transition: color 0.3s;
    }

    .navbar.scrolled .nav-menu a {
        color: var(--gray-700);
    }

    .nav-menu a:hover { color: var(--accent); }

    .nav-buttons {
        display: flex;
        align-items: center;
        gap: 12px;
    }

    .mobile-menu-btn {
        display: none;
        background: none;
        border: none;
        font-size: 24px;
        color: var(--white);
        cursor: pointer;
    }

    .navbar.scrolled .mobile-menu-btn {
        color: var(--primary);
    }

    .mobile-menu {
        position: fixed;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        background: var(--white);
        z-index: 2000;
        padding: 24px;
        transform: translateX(100%);
        transition: transform 0.4s ease;
    }

    .mobile-menu.active { transform: translateX(0); }

    .mobile-nav-links {
        list-style: none;
        display: flex;
        flex-direction: column;
        gap: 16px;
        margin-top: 32px;
    }

    .mobile-nav-links a {
        text-decoration: none;
        color: var(--gray-800);
        font-size: 18px;
        font-weight: 500;
    }

    @media (max-width: 992px) {
        .nav-menu, .nav-buttons { display: none; }
        .mobile-menu-btn { display: block; }
    }
    </style>

    <nav class="navbar" id="navbar">
        <div class="container">
            <a href="sri-solutions-lovable.html" class="logo">
                <img src="Group_5.svg" class="logo-img logo-default">
                <img src="Group_6.svg" class="logo-img logo-scrolled">
            </a>

            <ul class="nav-menu">
                <li><a href="sri-solutions-lovable.html">Home</a></li>
                <li><a href="/#services">Services</a></li>
                <li><a href="/#features">Why Us</a></li>
                <li><a href="/#coverage">Coverage</a></li>
                <li><a href="/#contact">Contact</a></li>
            </ul>

            <div class="nav-buttons">
                <a href="tel:+919700528282" class="btn btn-outline">
                    <i class="fas fa-phone"></i> Call Now
                </a>
                <a href="/#contact" class="btn btn-primary">Apply Now</a>
            </div>

            <button class="mobile-menu-btn" id="menuBtn">
                <i class="fas fa-bars"></i>
            </button>
        </div>
    </nav>

    <div class="mobile-menu" id="mobileMenu">
        <button style="float:right;border:none;background:none;font-size:24px;" id="closeMenu">
            <i class="fas fa-times"></i>
        </button>

        <ul class="mobile-nav-links">
            <li><a href="/#home">Home</a></li>
            <li><a href="/#services">Services</a></li>
            <li><a href="/#features">Why Us</a></li>
            <li><a href="/#coverage">Coverage</a></li>
            <li><a href="/#contact">Contact</a></li>
        </ul>
    </div>
    `;

    // Scroll Effect
    window.addEventListener("scroll", () => {
      document
        .getElementById("navbar")
        .classList.toggle("scrolled", window.scrollY > 50);
    });

    // Mobile Menu Toggle
    const menuBtn = this.querySelector("#menuBtn");
    const closeBtn = this.querySelector("#closeMenu");
    const mobileMenu = this.querySelector("#mobileMenu");

    menuBtn.addEventListener("click", () => {
      mobileMenu.classList.add("active");
    });

    closeBtn.addEventListener("click", () => {
      mobileMenu.classList.remove("active");
    });
  }
}

customElements.define("site-navbar", SiteNavbar);

