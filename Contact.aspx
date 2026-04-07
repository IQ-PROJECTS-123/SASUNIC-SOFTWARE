<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="SASUNIC_SOFTWARE.Contact" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <meta name="description" content="Contact Sasunic Software for custom software development, web application development, mobile app solutions, and business technology support." />
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" >
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300..800&family=Instrument+Serif:ital@0;1&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
    <style>
        :root {
            --color-bg: #f7f8fc;
            --color-surface: #ffffff;
            --color-surface-2: #f1f4fb;
            --color-border: rgba(30, 50, 120, 0.10);
            --color-text: #1a1d2e;
            --color-text-muted: #5a6080;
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
            --space-2: 0.5rem; --space-3: 0.75rem; --space-4: 1rem; --space-5: 1.25rem; --space-6: 1.5rem;
            --space-8: 2rem; --space-10: 2.5rem; --space-12: 3rem; --space-16: 4rem; --space-20: 5rem;
            --radius-md: 0.625rem; --radius-lg: 1rem; --radius-xl: 1.5rem; --radius-full: 9999px;
            --shadow-md: 0 6px 18px rgba(30,50,120,0.10);
            --shadow-lg: 0 14px 38px rgba(30,50,120,0.14);
            --transition: 220ms cubic-bezier(0.16, 1, 0.3, 1);
        }

        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
        html { scroll-behavior: smooth; }
        body { font-family: var(--font-body); font-size: var(--text-base); color: var(--color-text); background: var(--color-bg); line-height: 1.75; }
        a { color: inherit; text-decoration: none; }
        .container { max-width: 1180px; margin-inline: auto; padding-inline: var(--space-6); }
        .section-tag { font-size: var(--text-xs); font-weight: 700; letter-spacing: 0.1em; text-transform: uppercase; color: var(--color-primary); margin-bottom: var(--space-3); }
        .section-title { font-family: var(--font-display); font-size: var(--text-2xl); font-weight: 400; margin-bottom: var(--space-4); }
        .section-desc { color: var(--color-text-muted); max-width: 64ch; }
        .btn { display: inline-flex; align-items: center; justify-content: center; gap: var(--space-2); font-size: var(--text-sm); font-weight: 600; padding: 0.95rem 1.55rem; border-radius: var(--radius-md); transition: all var(--transition); }
        .btn-primary { background: var(--color-primary); color: #fff; border: none; }
        .btn-primary:hover { background: var(--color-primary-hover); transform: translateY(-1px); }
        .btn-outline { border: 1.5px solid var(--color-primary); color: var(--color-primary); background: transparent; }
        .btn-outline:hover { background: var(--color-primary-light); }

        .hero { position: relative; overflow: hidden; padding: clamp(var(--space-16), 10vw, 9rem) 0 var(--space-16); }
        .hero::before {
            content: ''; position: absolute; inset: 0;
            background: radial-gradient(ellipse 75% 72% at 78% 18%, rgba(35,72,212,0.08) 0%, transparent 58%), linear-gradient(180deg, #eef2ff 0%, #f7f8fc 100%);
        }
        .hero-grid { position: relative; z-index: 1; display: grid; grid-template-columns: 1.02fr 0.98fr; gap: var(--space-12); align-items: start; }
        .hero-label { display: inline-flex; align-items: center; gap: var(--space-2); padding: 0.45rem 0.95rem; background: var(--color-accent-light); color: var(--color-accent); border-radius: var(--radius-full); font-size: var(--text-xs); font-weight: 700; letter-spacing: 0.06em; text-transform: uppercase; margin-bottom: var(--space-6); }
        .hero-title { font-family: var(--font-display); font-size: var(--text-3xl); font-weight: 400; line-height: 1.08; margin-bottom: var(--space-6); }
        .hero-title em { color: var(--color-primary); font-style: italic; }
        .hero-desc { font-size: var(--text-lg); color: var(--color-text-muted); max-width: 56ch; margin-bottom: var(--space-8); }
        .contact-layout, .help-section, .faq-section { padding: clamp(var(--space-12), 7vw, var(--space-20)) 0; }

        .contact-grid { display: grid; grid-template-columns: 1.05fr 0.95fr; gap: var(--space-10); }
        .contact-form-card, .contact-info-card { background: var(--color-surface); border: 1px solid var(--color-border); border-radius: var(--radius-xl); padding: var(--space-8); box-shadow: var(--shadow-md); }
        .card-title { font-size: var(--text-lg); margin-bottom: var(--space-3); }
        .card-text { color: var(--color-text-muted); margin-bottom: var(--space-6); }
        .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: var(--space-5); }
        .form-group { display: flex; flex-direction: column; gap: 0.55rem; }
        .form-group.full { grid-column: 1 / -1; }
        .form-label { font-size: var(--text-sm); font-weight: 600; color: var(--color-text); }
        .form-control {
            width: 100%; border: 1px solid var(--color-border); background: var(--color-surface-2);
            border-radius: var(--radius-md); padding: 0.95rem 1rem; font-size: var(--text-sm); color: var(--color-text);
            outline: none; transition: all var(--transition);
        }
        .form-control:focus { border-color: var(--color-primary); background: #fff; box-shadow: 0 0 0 4px rgba(35,72,212,0.10); }
        textarea.form-control { min-height: 150px; resize: vertical; }
        .form-note { margin-top: var(--space-4); font-size: var(--text-xs); color: var(--color-text-muted); }

        .info-list { display: grid; gap: var(--space-5); }
        .info-item { display: flex; gap: var(--space-4); align-items: flex-start; }
        .info-icon { width: 48px; height: 48px; border-radius: 16px; background: var(--color-primary-light); color: var(--color-primary); display: flex; align-items: center; justify-content: center; flex-shrink: 0; font-size: 1.1rem; }
        .info-item h4 { font-size: var(--text-base); margin-bottom: 4px; }
        .info-item p, .info-item a { font-size: var(--text-sm); color: var(--color-text-muted); line-height: 1.7; }
        .info-item a:hover { color: var(--color-primary); }
        .info-box { margin-top: var(--space-6); padding: var(--space-5); border-radius: var(--radius-lg); background: var(--color-surface-2); border: 1px solid var(--color-border); }
        .info-box strong { display: block; margin-bottom: 6px; }
        .info-box span { font-size: var(--text-sm); color: var(--color-text-muted); }

        .help-section { background: var(--color-surface); }
        .help-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: var(--space-6); margin-top: var(--space-10); }
        .help-card { background: #fff; border: 1px solid var(--color-border); border-radius: var(--radius-xl); padding: var(--space-8); transition: all var(--transition); }
        .help-card:hover { transform: translateY(-4px); box-shadow: var(--shadow-md); }
        .help-icon { width: 54px; height: 54px; border-radius: 18px; display: flex; align-items: center; justify-content: center; background: var(--color-primary-light); color: var(--color-primary); margin-bottom: var(--space-5); font-size: 1.2rem; }
        .help-card h3 { font-size: var(--text-lg); margin-bottom: var(--space-3); }
        .help-card p { color: var(--color-text-muted); font-size: var(--text-sm); }

        .faq-wrap { display: grid; gap: var(--space-5); margin-top: var(--space-10); }
        .faq-item { background: var(--color-surface); border: 1px solid var(--color-border); border-radius: var(--radius-xl); padding: var(--space-6); }
        .faq-item h3 { font-size: var(--text-base); margin-bottom: 10px; }
        .faq-item p { font-size: var(--text-sm); color: var(--color-text-muted); }

        @media (max-width: 980px) {
            .hero-grid, .contact-grid, .help-grid { grid-template-columns: 1fr; }
        }
        @media (max-width: 768px) {
            .form-grid { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <section class="hero" aria-label="Contact Hero Section">
        <div class="container">
            <div class="hero-grid">
                <div>
                    <span class="hero-label"><i class="fa-solid fa-envelope-open-text"></i> Contact Sasunic Software</span>
                    <h1 class="hero-title">Let’s Connect and Discuss Your <em>Business Requirement</em></h1>
                    <p class="hero-desc">
                        Whether you need a business website, custom software, web portal, backend system, mobile application, or long-term technical support, our team is ready to understand your requirement and guide you toward the right solution. We believe every good project starts with a clear conversation.
                    </p>
                    <p class="section-desc">
                        Strong contact pages usually work best when they make communication easy, show direct contact options clearly, and help visitors understand how to reach the business without confusion. [web:65][web:43][web:66]
                    </p>
                </div>
                <div class="contact-info-card">
                    <h2 class="card-title">Contact Information</h2>
                    <p class="card-text">You can contact Sasunic Software directly using the details below. We keep communication simple, professional, and responsive.</p>
                    <div class="info-list">
                        <div class="info-item">
                            <div class="info-icon"><i class="fa-solid fa-envelope"></i></div>
                            <div>
                                <h4>Email Address</h4>
                                <a href="mailto:info@sasunicsoft.com">info@sasunicsoft.com</a>
                            </div>
                        </div>
                        <div class="info-item">
                            <div class="info-icon"><i class="fa-solid fa-location-dot"></i></div>
                            <div>
                                <h4>Office Address</h4>
                                <p>D1/338, New Kondli, Mayur Vihar Phase 3, New Delhi 110096</p>
                            </div>
                        </div>
                        <div class="info-item">
                            <div class="info-icon"><i class="fa-solid fa-laptop-code"></i></div>
                            <div>
                                <h4>Service Focus</h4>
                                <p>Custom software development, web applications, mobile apps, backend systems, deployment support, and technical maintenance.</p>
                            </div>
                        </div>
                    </div>
                    <div class="info-box">
                        <strong>Response Approach</strong>
                        <span>Contact pages are generally more effective when they clearly show available contact methods and help people know how to start the conversation. [web:65][web:69]</span>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="contact-layout" aria-labelledby="formHeading">
        <div class="container">
            <div class="contact-grid">
                <div class="contact-form-card">
                    <h2 class="card-title" id="formHeading">Send Us a Message</h2>
                    <p class="card-text">
                        A contact page often performs better when visitors can choose between direct contact details and a simple enquiry form, because different users prefer different ways of reaching a company. [web:65][web:66][web:68]
                    </p>
                    <div class="form-grid">
                        <div class="form-group">
                            <label class="form-label" for="txtName">Full Name</label>
                            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter your full name"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label class="form-label" for="txtEmail">Email Address</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="Enter your email address"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label class="form-label" for="txtPhone">Phone Number</label>
                            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Enter your phone number"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label class="form-label" for="txtSubject">Subject</label>
                            <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" placeholder="Enter message subject"></asp:TextBox>
                        </div>
                        <div class="form-group full">
                            <label class="form-label" for="txtMessage">Your Message</label>
                            <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" TextMode="MultiLine" placeholder="Tell us about your project, requirement, or business challenge"></asp:TextBox>
                        </div>
                        <div class="form-group full">
                            <asp:Button ID="btnSubmit" runat="server" Text="Submit Enquiry" CssClass="btn btn-primary" />
                            <div class="form-note">You can connect for software development, website design, dashboards, portals, support work, and business automation solutions.</div>
                        </div>
                    </div>
                </div>

                <div class="contact-info-card">
                    <h2 class="card-title">Why Contact Us</h2>
                    <p class="card-text">
                        We understand that businesses usually want quick clarity before starting a project. That is why our communication approach is straightforward. You share the requirement, we review the need properly, and then we guide you toward the most suitable service path.
                    </p>
                    <div class="info-list">
                        <div class="info-item">
                            <div class="info-icon"><i class="fa-solid fa-comments"></i></div>
                            <div>
                                <h4>Requirement Discussion</h4>
                                <p>Tell us what you want to build, improve, or fix, and we will help you shape the direction clearly.</p>
                            </div>
                        </div>
                        <div class="info-item">
                            <div class="info-icon"><i class="fa-solid fa-diagram-project"></i></div>
                            <div>
                                <h4>Project Guidance</h4>
                                <p>If you are unsure which technology or service fits your idea, we can help you understand the options in simple language.</p>
                            </div>
                        </div>
                        <div class="info-item">
                            <div class="info-icon"><i class="fa-solid fa-handshake"></i></div>
                            <div>
                                <h4>Professional Communication</h4>
                                <p>We value clarity, timely response, and practical discussion so the project begins on the right foundation.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="help-section" aria-labelledby="helpHeading">
        <div class="container">
            <p class="section-tag">How We Help</p>
            <h2 class="section-title" id="helpHeading">Common Reasons Businesses Contact Us</h2>
            <p class="section-desc">
                Good contact pages are easier to use when they give visitors confidence that their enquiry is relevant and that the company is ready to handle it. [web:43][web:66][web:68]
            </p>
            <div class="help-grid">
                <div class="help-card">
                    <div class="help-icon"><i class="fa-solid fa-display"></i></div>
                    <h3>New Website or Portal</h3>
                    <p>Businesses often contact us when they need a modern company website, admin panel, client portal, or internal web system that feels more structured and professional.</p>
                </div>
                <div class="help-card">
                    <div class="help-icon"><i class="fa-solid fa-screwdriver-wrench"></i></div>
                    <h3>Existing System Improvement</h3>
                    <p>Some enquiries come from companies that already have software but need upgrades, redesign, performance fixes, or better usability for their teams.</p>
                </div>
                <div class="help-card">
                    <div class="help-icon"><i class="fa-solid fa-arrows-rotate"></i></div>
                    <h3>Ongoing Support</h3>
                    <p>Businesses also reach out for maintenance, issue resolution, deployment help, and long-term technical support after launch.</p>
                </div>
            </div>
        </div>
    </section>

    <section class="faq-section" aria-labelledby="faqHeading">
        <div class="container">
            <p class="section-tag">Quick Information</p>
            <h2 class="section-title" id="faqHeading">Before You Reach Out</h2>
            <p class="section-desc">
                Contact page guidance commonly recommends setting clear expectations and making the communication path easy for visitors who are ready to connect. [web:65][web:43][web:69]
            </p>
            <div class="faq-wrap">
                <div class="faq-item">
                    <h3>What should you include in your message?</h3>
                    <p>You can share your business type, required service, current challenge, and any specific goal you want to achieve. This helps us understand the requirement more clearly from the beginning.</p>
                </div>
                <div class="faq-item">
                    <h3>Can you contact us for both new and existing projects?</h3>
                    <p>Yes. You can contact us for a completely new idea, an existing system upgrade, a design refresh, a backend issue, or support for a running application.</p>
                </div>
                <div class="faq-item">
                    <h3>What kind of businesses can contact Sasunic Software?</h3>
                    <p>We welcome enquiries from startups, service providers, institutions, growing businesses, and organizations looking for dependable digital solutions.</p>
                </div>
            </div>
        </div>
    </section>
</asp:Content>
