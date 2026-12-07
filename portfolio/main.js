document.addEventListener('DOMContentLoaded', () => {

    // ============================================================
    // 0. REDUCED MOTION GUARD
    // ============================================================
    const prefersReducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;


    // ============================================================
    // 1. MOUSE-TRACKING GLOW  (rAF-throttled)
    // ============================================================
    let mouseX = window.innerWidth / 2;
    let mouseY = window.innerHeight / 2;
    let rafPending = false;

    document.addEventListener('mousemove', (e) => {
        mouseX = e.clientX;
        mouseY = e.clientY;
        if (!rafPending) {
            rafPending = true;
            requestAnimationFrame(() => {
                document.documentElement.style.setProperty('--mouse-x', `${mouseX}px`);
                document.documentElement.style.setProperty('--mouse-y', `${mouseY}px`);
                rafPending = false;
            });
        }
    });


    // ============================================================
    // 2. FLOATING PARTICLE CANVAS  (lightweight, rAF-driven)
    // ============================================================
    if (!prefersReducedMotion) {
        const canvas = document.getElementById('particles-canvas');
        const ctx    = canvas ? canvas.getContext('2d') : null;

        if (canvas && ctx) {
            function resizeCanvas() {
                canvas.width  = window.innerWidth;
                canvas.height = window.innerHeight;
            }
            resizeCanvas();
            window.addEventListener('resize', resizeCanvas, { passive: true });

            function getParticleColor() {
                const style = getComputedStyle(document.body);
                return style.getPropertyValue('--particle-color').trim() || 'rgba(167,139,250,0.45)';
            }

            class Particle {
                constructor() { this.reset(); }
                reset() {
                    this.x       = Math.random() * canvas.width;
                    this.y       = Math.random() * canvas.height;
                    this.vx      = (Math.random() - 0.5) * 0.22;
                    this.vy      = (Math.random() - 0.5) * 0.22 - 0.08;
                    this.radius  = Math.random() * 1.4 + 0.3;
                    this.alpha   = Math.random() * 0.45 + 0.1;
                    this.life    = 0;
                    this.maxLife = Math.random() * 320 + 180;
                }
                update() {
                    this.x    += this.vx;
                    this.y    += this.vy;
                    this.life += 1;
                    if (this.life > this.maxLife || this.y < -10) this.reset();
                }
                draw() {
                    const progress = this.life / this.maxLife;
                    const fade = progress < 0.1 ? progress / 0.1 : progress > 0.8 ? (1 - progress) / 0.2 : 1;
                    ctx.beginPath();
                    ctx.arc(this.x, this.y, this.radius, 0, Math.PI * 2);
                    ctx.fillStyle = getParticleColor().replace(/[\d.]+\)$/, `${this.alpha * fade})`);
                    ctx.fill();
                }
            }

            const PARTICLE_COUNT = 55;
            const particles = [];
            for (let i = 0; i < PARTICLE_COUNT; i++) {
                const p = new Particle();
                p.life = Math.random() * p.maxLife; // stagger initial positions
                particles.push(p);
            }

            function animateParticles() {
                ctx.clearRect(0, 0, canvas.width, canvas.height);
                particles.forEach(p => { p.update(); p.draw(); });
                requestAnimationFrame(animateParticles);
            }
            animateParticles();
        }
    }


    // ============================================================
    // 3. THEME SWITCHING
    // ============================================================
    const themeBtn      = document.getElementById('theme-toggle-btn');
    const themeDropdown = document.getElementById('theme-dropdown');
    const themeOptions  = document.querySelectorAll('.theme-option');

    if (themeBtn && themeDropdown) {
        themeBtn.addEventListener('click', (e) => {
            e.stopPropagation();
            const isOpen = themeDropdown.classList.toggle('show');
            themeBtn.setAttribute('aria-expanded', String(isOpen));
        });

        document.addEventListener('click', () => {
            themeDropdown.classList.remove('show');
            themeBtn.setAttribute('aria-expanded', 'false');
        });

        themeDropdown.addEventListener('click', (e) => e.stopPropagation());
    }

    themeOptions.forEach(option => {
        option.addEventListener('click', () => {
            applyTheme(option.getAttribute('data-theme'));
            if (themeDropdown) {
                themeDropdown.classList.remove('show');
            }
            if (themeBtn) {
                themeBtn.setAttribute('aria-expanded', 'false');
            }
        });
    });

    function applyTheme(name) {
        document.body.classList.remove('theme-cosmic', 'theme-cyber', 'theme-light');
        document.body.classList.add(`theme-${name}`);
        localStorage.setItem('alex-portfolio-theme', name);
        themeOptions.forEach(opt => {
            const isActive = opt.getAttribute('data-theme') === name;
            opt.style.fontWeight = isActive ? '700' : '400';
            opt.style.color      = isActive ? 'var(--accent-primary)' : '';
        });
    }

    applyTheme(localStorage.getItem('alex-portfolio-theme') || 'cosmic');


    // ============================================================
    // 4. FLOATING ISLAND NAVBAR  (IntersectionObserver)
    // ============================================================
    const header       = document.getElementById('main-header');
    const backToTopBtn = document.getElementById('back-to-top-btn');

    if (header) {
        const scrollObserver = new IntersectionObserver(
            ([entry]) => header.classList.toggle('navbar-shrink', !entry.isIntersecting),
            { rootMargin: '-1px 0px 0px 0px', threshold: 0 }
        );
        const sentinel = document.createElement('div');
        sentinel.style.cssText = 'position:absolute;top:0;height:1px;width:100%;pointer-events:none;';
        document.body.prepend(sentinel);
        scrollObserver.observe(sentinel);
    }

    if (backToTopBtn) {
        const heroSection = document.getElementById('hero');
        if (heroSection) {
            const backTopObserver = new IntersectionObserver(
                ([entry]) => {
                    backToTopBtn.style.opacity      = entry.isIntersecting ? '0' : '1';
                    backToTopBtn.style.pointerEvents = entry.isIntersecting ? 'none' : 'auto';
                },
                { threshold: 0 }
            );
            backTopObserver.observe(heroSection);
        }
    }


    // ============================================================
    // 5. MOBILE MENU — slide reveal
    // ============================================================
    const mobileMenuToggle = document.getElementById('mobile-menu-toggle');
    const navMenu          = document.getElementById('nav-menu');
    const navLinks         = document.querySelectorAll('.nav-link');

    if (mobileMenuToggle && navMenu) {
        mobileMenuToggle.addEventListener('click', () => {
            const isOpen = navMenu.classList.toggle('active');
            mobileMenuToggle.classList.toggle('active', isOpen);
            mobileMenuToggle.setAttribute('aria-expanded', String(isOpen));
            document.body.style.overflow = isOpen ? 'hidden' : '';
        });

        navLinks.forEach(link => {
            link.addEventListener('click', () => {
                navMenu.classList.remove('active');
                mobileMenuToggle.classList.remove('active');
                mobileMenuToggle.setAttribute('aria-expanded', 'false');
                document.body.style.overflow = '';
            });
        });
    }


    // ============================================================
    // 6. SCROLL REVEAL — IntersectionObserver with stagger
    // ============================================================
    const allRevealEls = document.querySelectorAll(
        '.reveal-on-scroll, .reveal-left, .reveal-right'
    );

    const revealObserver = new IntersectionObserver((entries, obs) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.classList.add('revealed');
                // Trigger skill bar fills when about section reveals
                const fills = entry.target.querySelectorAll('.skill-fill');
                fills.forEach(fill => {
                    fill.style.transform = `scaleX(${parseFloat(fill.style.getPropertyValue('--target-width')) / 100 || 1})`;
                });
                obs.unobserve(entry.target);
            }
        });
    }, { threshold: 0.12, rootMargin: '0px 0px -60px 0px' });

    allRevealEls.forEach(el => {
        if (prefersReducedMotion) {
            el.classList.add('revealed');
        } else {
            revealObserver.observe(el);
        }
    });


    // ============================================================
    // 7. SKILL BARS — animate on tab switch
    // ============================================================
    const tabBtns  = document.querySelectorAll('.skills-tab-btn');
    const tabPanes = document.querySelectorAll('.skills-pane');

    function animateSkillBars(pane) {
        const fills = pane.querySelectorAll('.skill-fill');
        fills.forEach((fill, i) => {
            const target = fill.style.getPropertyValue('--target-width') || '80%';
            fill.style.transform = 'scaleX(0)';
            setTimeout(() => {
                fill.style.transform = `scaleX(${parseFloat(target) / 100})`;
            }, i * 80 + 50);
        });
    }

    tabBtns.forEach(btn => {
        btn.addEventListener('click', () => {
            tabBtns.forEach(b => b.classList.remove('active'));
            tabPanes.forEach(p => p.classList.remove('active'));
            btn.classList.add('active');
            const pane = document.getElementById(`pane-${btn.getAttribute('data-tab')}`);
            if (pane) {
                pane.classList.add('active');
                animateSkillBars(pane);
            }
        });
    });

    // Animate initial active pane when about section enters view
    const aboutGrid = document.getElementById('about-grid');
    if (aboutGrid) {
        const aboutObserver = new IntersectionObserver(([entry], obs) => {
            if (entry.isIntersecting) {
                const activePane = document.querySelector('.skills-pane.active');
                if (activePane) animateSkillBars(activePane);
                obs.unobserve(entry.target);
            }
        }, { threshold: 0.3 });
        aboutObserver.observe(aboutGrid);
    }


    // ============================================================
    // 8. PROJECT FILTERS — smooth transitions
    // ============================================================
    const filterBtns   = document.querySelectorAll('.filter-btn');
    const projectCards  = document.querySelectorAll('.project-card');

    filterBtns.forEach(btn => {
        btn.addEventListener('click', () => {
            filterBtns.forEach(b => b.classList.remove('active'));
            btn.classList.add('active');
            const filter = btn.getAttribute('data-filter');

            projectCards.forEach((card) => {
                const match = filter === 'all' || card.getAttribute('data-category') === filter;

                if (match) {
                    card.style.display = 'flex';
                    // Small delay to let display:flex render before fading in
                    requestAnimationFrame(() => card.classList.remove('filtered-out'));
                } else {
                    card.classList.add('filtered-out');
                    setTimeout(() => {
                        if (card.classList.contains('filtered-out')) card.style.display = 'none';
                    }, 420);
                }
            });
        });
    });


    // ============================================================
    // 9. HERO PARALLAX — subtle depth shift on mouse (desktop only)
    // ============================================================
    if (!prefersReducedMotion && window.innerWidth > 1024) {
        const heroVisual = document.getElementById('hero-interactive-card');
        let heroParallaxRaf = null;
        let targetX = 0, targetY = 0;
        let currentX = 0, currentY = 0;

        document.addEventListener('mousemove', (e) => {
            const cx = window.innerWidth  / 2;
            const cy = window.innerHeight / 2;
            targetX = (e.clientX - cx) / cx * 8;   // ±8px
            targetY = (e.clientY - cy) / cy * 5;   // ±5px

            if (!heroParallaxRaf) {
                heroParallaxRaf = requestAnimationFrame(updateParallax);
            }
        });

        function updateParallax() {
            currentX += (targetX - currentX) * 0.05;
            currentY += (targetY - currentY) * 0.05;
            if (heroVisual) {
                heroVisual.style.transform = `translate(${currentX}px, ${currentY}px)`;
            }
            heroParallaxRaf = null;
            if (Math.abs(targetX - currentX) > 0.01 || Math.abs(targetY - currentY) > 0.01) {
                heroParallaxRaf = requestAnimationFrame(updateParallax);
            }
        }
    }


    // ============================================================
    // 10. CONTACT FORM — state machine with animations
    // ============================================================
    const contactForm  = document.getElementById('contact-form');
    const submitBtn    = document.getElementById('contact-submit-btn');

    if (contactForm && submitBtn) {
        const btnText      = submitBtn.querySelector('.btn-text');
        const btnSpinner   = submitBtn.querySelector('.btn-spinner');
        const successAlert = document.getElementById('form-alert-success');

        contactForm.addEventListener('submit', (e) => {
            e.preventDefault();
            if (!contactForm.checkValidity()) {
                contactForm.reportValidity();
                return;
            }

            // Sending state
            submitBtn.disabled     = true;
            btnText.textContent    = 'Sending…';
            if (btnSpinner) btnSpinner.classList.remove('hidden');
            submitBtn.style.opacity = '0.82';

            setTimeout(() => {
                // Success state
                if (btnSpinner) btnSpinner.classList.add('hidden');
                btnText.textContent = 'Message Sent!';
                submitBtn.style.background = 'linear-gradient(135deg, #34d399, #22d3ee)';
                submitBtn.style.opacity    = '1';
                if (successAlert) successAlert.classList.remove('hidden');
                contactForm.reset();

                // Restore default state
                setTimeout(() => {
                    if (successAlert) successAlert.classList.add('hidden');
                    submitBtn.disabled         = false;
                    btnText.textContent        = 'Send Message';
                    submitBtn.style.background = '';
                    submitBtn.style.opacity    = '';
                }, 4500);
            }, 1600);
        });
    }


    // ============================================================
    // 11. ACTIVE NAV LINK HIGHLIGHT ON SCROLL
    // ============================================================
    const sections   = document.querySelectorAll('section[id]');
    const navLinkMap = {};
    navLinks.forEach(link => {
        const href = link.getAttribute('href').slice(1);
        navLinkMap[href] = link;
    });

    const sectionObserver = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                Object.values(navLinkMap).forEach(l => l.style.color = '');
                const activeLink = navLinkMap[entry.target.id];
                if (activeLink) activeLink.style.color = 'var(--accent-primary)';
            }
        });
    }, { rootMargin: '-40% 0px -50% 0px', threshold: 0 });

    sections.forEach(sec => sectionObserver.observe(sec));

});
