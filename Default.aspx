<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="SASUNIC_SOFTWARE.Default" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <meta name="description" content="Sasunic Software is a modern software development company delivering custom software, web applications, mobile apps, cloud solutions, and enterprise technology services." />
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300..800&family=Instrument+Serif:ital@0;1&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
    <style>
        :root {
            --color-bg: #f7f8fc;
            --color-surface: #ffffff;
            --color-surface-2: #f0f2fa;
            --color-border: rgba(30, 50, 120, 0.10);
            --color-text: #1a1d2e;
            --color-text-muted: #5a6080;
            --color-text-faint: #98a1ba;
            --color-primary: #2348d4;
            --color-primary-hover: #1838b0;
            --color-primary-light: #eaf0ff;
            --color-accent: #f06a00;
            --color-accent-light: #fff3e8;
            --font-display: 'Instrument Serif', Georgia, serif;
            --font-body: 'Plus Jakarta Sans', 'Segoe UI', sans-serif;
            --text-xs: clamp(0.75rem, 0.7rem + 0.25vw, 0.875rem);
            --text-sm: clamp(0.875rem, 0.8rem + 0.35vw, 1rem);
            --text-base: clamp(1rem, 0.95rem + 0.25vw, 1.125rem);
            --text-lg: clamp(1.125rem, 1rem + 0.75vw, 1.5rem);
            --text-xl: clamp(1.5rem, 1.2rem + 1.25vw, 2.25rem);
            --text-2xl: clamp(2rem, 1.2rem + 2.5vw, 3.5rem);
            --text-3xl: clamp(2.5rem, 1rem + 4vw, 5rem);
            --space-2: 0.5rem; --space-3: 0.75rem; --space-4: 1rem; --space-6: 1.5rem;
            --space-8: 2rem; --space-10: 2.5rem; --space-12: 3rem; --space-16: 4rem; --space-20: 5rem;
            --radius-md: 0.625rem; --radius-lg: 1rem; --radius-xl: 1.5rem; --radius-full: 9999px;
            --shadow-md: 0 4px 16px rgba(30,50,120,0.10);
            --shadow-lg: 0 12px 40px rgba(30,50,120,0.14);
            --transition: 200ms cubic-bezier(0.16, 1, 0.3, 1);
        }
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
        html { scroll-behavior: smooth; }
        body { font-family: var(--font-body); font-size: var(--text-base); color: var(--color-text); background: var(--color-bg); line-height: 1.65; }
        a { color: inherit; text-decoration: none; }
        .container { max-width: 1180px; margin-inline: auto; padding-inline: var(--space-6); }
        .btn { display: inline-flex; align-items: center; gap: var(--space-2); font-size: var(--text-sm); font-weight: 600; padding: 0.85rem 1.5rem; border-radius: var(--radius-md); transition: all var(--transition); }
        .btn-primary { background: var(--color-primary); color: #fff; }
        .btn-primary:hover { background: var(--color-primary-hover); transform: translateY(-1px); }
        .btn-outline { border: 1.5px solid var(--color-primary); color: var(--color-primary); background: transparent; }
        .btn-outline:hover { background: var(--color-primary-light); }
        .section-tag { font-size: var(--text-xs); font-weight: 700; letter-spacing: 0.1em; text-transform: uppercase; color: var(--color-primary); margin-bottom: var(--space-3); }
        .section-title { font-family: var(--font-display); font-size: var(--text-2xl); font-weight: 400; margin-bottom: var(--space-4); }
        .section-desc { color: var(--color-text-muted); max-width: 62ch; line-height: 1.75; }

        .hero { position: relative; overflow: hidden; padding: clamp(var(--space-16), 10vw, 9rem) 0; }
        .hero::before {
            content: ''; position: absolute; inset: 0;
            background: radial-gradient(ellipse 80% 70% at 75% 25%, rgba(35,72,212,0.08) 0%, transparent 60%), linear-gradient(180deg, #eef2ff 0%, #f7f8fc 100%);
        }
        .hero-grid { position: relative; z-index: 1; display: grid; grid-template-columns: 1.15fr 0.85fr; gap: var(--space-12); align-items: center; }
        .hero-label { display: inline-flex; align-items: center; gap: var(--space-2); padding: 0.4rem 0.9rem; background: var(--color-accent-light); color: var(--color-accent); border-radius: var(--radius-full); font-size: var(--text-xs); font-weight: 700; letter-spacing: 0.06em; text-transform: uppercase; margin-bottom: var(--space-6); }
        .hero-title { font-family: var(--font-display); font-size: var(--text-3xl); font-weight: 400; line-height: 1.08; margin-bottom: var(--space-6); }
        .hero-title em { color: var(--color-primary); font-style: italic; }
        .hero-desc { font-size: var(--text-lg); color: var(--color-text-muted); max-width: 52ch; margin-bottom: var(--space-8); }
        .hero-actions { display: flex; gap: var(--space-4); flex-wrap: wrap; }
        .hero-points { display: grid; grid-template-columns: repeat(3, 1fr); gap: var(--space-4); margin-top: var(--space-10); }
        .hero-point { background: rgba(255,255,255,0.7); border: 1px solid var(--color-border); border-radius: var(--radius-lg); padding: var(--space-4); }
        .hero-point strong { display: block; font-size: var(--text-base); margin-bottom: 4px; }
        .hero-point span { font-size: var(--text-xs); color: var(--color-text-muted); }
        .hero-card { background: var(--color-surface); border: 1px solid var(--color-border); border-radius: var(--radius-xl); padding: var(--space-8); box-shadow: var(--shadow-lg); }
        .hero-card h3 { font-size: var(--text-lg); margin-bottom: var(--space-4); }
        .hero-card p { color: var(--color-text-muted); margin-bottom: var(--space-6); }
        .mini-list { display: grid; gap: var(--space-4); }
        .mini-item { display: flex; gap: var(--space-3); align-items: flex-start; }
        .mini-icon { width: 40px; height: 40px; border-radius: 12px; background: var(--color-primary-light); color: var(--color-primary); display: flex; align-items: center; justify-content: center; flex-shrink: 0; }
        .mini-item h4 { font-size: var(--text-sm); margin-bottom: 4px; }
        .mini-item p { font-size: var(--text-xs); color: var(--color-text-muted); margin: 0; }

        .services-section, .about-section, .whyus-section, .cta-section { padding: clamp(var(--space-12), 7vw, var(--space-20)) 0; }
        .services-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(min(320px, 100%), 1fr)); gap: var(--space-6); margin-top: var(--space-10); }
        .service-card { background: var(--color-surface); border: 1px solid var(--color-border); border-radius: var(--radius-xl); padding: var(--space-8); transition: all var(--transition); }
        .service-card:hover { transform: translateY(-4px); box-shadow: var(--shadow-lg); }
        .service-icon { width: 52px; height: 52px; border-radius: 16px; display: flex; align-items: center; justify-content: center; font-size: 1.3rem; margin-bottom: var(--space-5); background: var(--color-primary-light); color: var(--color-primary); }
        .service-title { font-size: var(--text-lg); font-weight: 700; margin-bottom: var(--space-3); }
        .service-desc { color: var(--color-text-muted); font-size: var(--text-sm); line-height: 1.75; }

        .about-wrap { display: grid; grid-template-columns: 1fr 1fr; gap: var(--space-12); align-items: center; }
        .about-card { background: var(--color-surface); border: 1px solid var(--color-border); border-radius: var(--radius-xl); padding: var(--space-8); box-shadow: var(--shadow-md); }
        .about-card-grid { display: grid; grid-template-columns: 1fr 1fr; gap: var(--space-4); margin-top: var(--space-6); }
        .about-mini { background: var(--color-surface-2); border-radius: var(--radius-lg); padding: var(--space-4); }
        .about-mini strong { display: block; margin-bottom: 4px; }
        .about-mini span { font-size: var(--text-xs); color: var(--color-text-muted); }

        .whyus-section { background: var(--color-surface); }
        .why-grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: var(--space-6); margin-top: var(--space-10); }
        .why-card { border: 1px solid var(--color-border); border-radius: var(--radius-xl); padding: var(--space-6); }
        .why-card h3 { font-size: var(--text-base); margin-bottom: var(--space-2); }
        .why-card p { font-size: var(--text-sm); color: var(--color-text-muted); }

        .cta-box { background: linear-gradient(135deg, #1c2d7c 0%, #2348d4 100%); color: #fff; border-radius: var(--radius-xl); padding: clamp(var(--space-8), 4vw, var(--space-12)); display: grid; grid-template-columns: 1fr auto; gap: var(--space-10); align-items: center; }
        .cta-box h2 { font-family: var(--font-display); font-size: var(--text-2xl); font-weight: 400; margin-bottom: var(--space-4); }
        .cta-box p { color: rgba(255,255,255,0.82); max-width: 58ch; }

        @media (max-width: 900px) {
            .hero-grid, .about-wrap, .cta-box { grid-template-columns: 1fr; }
            .hero-points, .why-grid { grid-template-columns: 1fr; }
        }
        @media (max-width: 600px) {
            .services-grid { grid-template-columns: 1fr; }
            .about-card-grid { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:Literal ID="lblContent" runat="server"></asp:Literal>
</asp:Content>
