class SiteFooter extends HTMLElement {
  connectedCallback() {
    this.innerHTML = `
    
    <style>
    /* ============================================
       FOOTER STYLES - Sri Solutions
    ============================================ */

    .footer {
        background: var(--gray-900);
        color: var(--white);
        padding: 80px 0 32px;
    }

    .footer-grid {
        display: grid;
        grid-template-columns: 2fr 1fr 1fr 1.5fr;
        gap: 48px;
        margin-bottom: 48px;
    }

    .footer-brand { max-width: 280px; }

    .footer-logo {
        display: flex;
        align-items: center;
        gap: 12px;
        margin-bottom: 20px;
    }

    .footer-brand p {
        color: var(--gray-400);
        font-size: 15px;
        line-height: 1.7;
        text-align: left;
    }

    .social-links {
        display: flex;
        gap: 12px;
        margin-top: 24px;
    }

    .social-link {
        width: 44px;
        height: 44px;
        background: rgba(255, 255, 255, 0.1);
        border-radius: 12px;
        display: flex;
        align-items: center;
        justify-content: center;
        color: var(--white);
        text-decoration: none;
        transition: all 0.3s ease;
    }

    .social-link:hover {
        background: var(--accent);
        transform: translateY(-3px);
    }

    .footer-column h4 {
        font-size: 16px;
        font-weight: 600;
        margin-bottom: 24px;
        color: var(--accent);
    }

    .footer-links {
        list-style: none;
        display: flex;
        flex-direction: column;
        gap: 12px;
    }

    .footer-links a {
        color: var(--gray-400);
        text-decoration: none;
        font-size: 15px;
        transition: all 0.3s ease;
    }

    .footer-links a:hover {
        color: var(--white);
        padding-left: 4px;
    }

    .footer-bottom {
        padding-top: 32px;
        border-top: 1px solid rgba(255, 255, 255, 0.1);
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .footer-bottom p {
        color: var(--gray-500);
        font-size: 14px;
    }

    .footer-bottom-links {
        display: flex;
        gap: 32px;
    }

    .footer-bottom-links a {
        color: var(--gray-500);
        text-decoration: none;
        font-size: 14px;
    }

    .footer-bottom-links a:hover {
        color: var(--white);
    }

    /* Responsive */
    @media (max-width: 992px) {
        .footer-grid {
            grid-template-columns: repeat(2, 1fr);
        }
    }

    @media (max-width: 768px) {
        .footer-grid {
            grid-template-columns: 1fr;
            text-align: center;
        }

        .footer-bottom {
            flex-direction: column;
            gap: 16px;
        }

        .social-links {
            justify-content: center;
        }
    }
    </style>

    <!-- Footer HTML -->
    
    
    
    
        <footer class="footer">
        <div class="container">
            <div class="footer-grid">
                <div class="footer-brand">
                    <div class="footer-logo">
                         <img src="Group_5.svg" alt="Sri Solutions Logo" class="logo-img logo-default">

                    </div>
                    <p>Your trusted partner for all financial needs. Quick approvals and competitive rates.</p>
     <div class="social-links">
                        <!-- Facebook -->
                        <a href="https://www.facebook.com/people/Sri-Solutions/61587305350544/" 
                           class="social-link" target="_blank">
                           <i class="fab fa-facebook-f"></i>
                        </a>

                        <!-- Instagram -->
                        <a href="https://www.instagram.com/ssloansofficial/" 
                           class="social-link" target="_blank">
                           <i class="fab fa-instagram"></i>
                        </a>

                        <!-- LinkedIn -->
                        <a href="https://www.linkedin.com/company/111864993/" 
                           class="social-link" target="_blank">
                           <i class="fab fa-linkedin-in"></i>
                        </a>

                        <!-- WhatsApp -->
                        <a href="https://wa.me/919391367216" 
                           class="social-link" target="_blank">
                           <i class="fab fa-whatsapp"></i>
                        </a>
                    </div>
                </div>
                <div class="footer-column">
                    <h4>Quick Links</h4>
                    <ul class="footer-links">
           <li><a href="sri-solutions-lovable.html#home">Home</a></li>
        <li><a href="sri-solutions-lovable.html#services">Services</a></li>
        <li><a href="sri-solutions-lovable.html#features">About Us</a></li>
        <li><a href="sri-solutions-lovable.html#coverage">Coverage</a></li>
        <li><a href="sri-solutions-lovable.html#contact">Contact</a></li>
                    </ul>
                </div>
                <div class="footer-column">
                    <h4>Loan Products</h4>
                    <ul class="footer-links">
        <li><a href="personal-loan.html">Personal Loan</a></li>
        <li><a href="business-loan-vertical.html">Business Loan</a></li>
        <li><a href="home-loan-vertical.html">Home Loan</a></li>
        <li><a href="auto-loan.html">Auto Loan</a></li>
        <li><a href="working-capital-loan.html">Working Capital</a></li>
                    </ul>
                </div>
                <div class="footer-column">
                    <h4>Contact Info</h4>
                    <ul class="footer-links">
                        <li><i class="fas fa-map-marker-alt" style="margin-right: 8px; color: var(--accent);"></i> Your Office Address</li>
                        <li><i class="fas fa-phone-alt" style="margin-right: 8px; color: var(--accent);"></i> +91 9700528282</li>
                        <li><i class="fas fa-envelope" style="margin-right: 8px; color: var(--accent);"></i> info@srisolutions.com</li>
                    </ul>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2025 Sri Solutions. All Rights Reserved.</p>
                <div class="footer-bottom-links">
                    <a href="#">Privacy Policy</a>
                    <a href="#">Terms of Service</a>
                    <a href="#">Disclaimer</a>
                </div>
            </div>
        </div>
    </footer>
    
    
    `;
  }
}

customElements.define("site-footer", SiteFooter);

