<%-- 
    Document   : index
    Created on : Jul 20, 2025, 4:19:08 PM
    Author     : Sasa
--%>


<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sugar&Spice Catering</title>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <jsp:include page="/header.jsp"/>
    <main>
        <!-- Hero Banner -->
        <section class="hero-banner">
            <div class="hero-content">
                <h1>Sugar&Spice ketering za sve Vaše Proslave</h1>
                <p>Ukusna hrana i besprekorna usluga za sve vaše posebne prilike</p>
                <a href="<%= request.getContextPath() %>/MenuServlet" class="btn btn-primary">Pogledajte naš meni</a>
            </div>
        </section>
        <section class="services-section container">
            <h2>Naši Paketi</h2>
            <div class="services-grid">
                <div class="service-card">
                    <i class="fas fa-glass-cheers"></i>
                    <h3>Venčanja</h3>
                    <p>Kompletno organizovanje keteringa za vaš veliki dan</p>
                </div>
                <div class="service-card">
                    <i class="fas fa-birthday-cake"></i>
                    <h3>Rođendani</h3>
                    <p>Proslave svih vrsta i veličina</p>
                </div>
                <div class="service-card">
                    <i class="fas fa-briefcase"></i>
                    <h3>Poslovni događaji</h3>
                    <p>Profesionalni catering za korporativne klijente</p>
                </div>
            </div>
        </section>
        <section class="featured-menu">
            <div class="container">
                <h2>Izdvajamo iz menija</h2>
                <div class="menu-highlights">
                    <div class="menu-item">
                        <img src="<%= request.getContextPath() %>/images/gur.jpg" alt="Gurmanska predjela">
                        <h3>Gurmanska predjela</h3>
                        <p>Odabir najkvalitetnijih predjela</p>
                    </div>
                    <div class="menu-item">
                        <img src="<%= request.getContextPath() %>/images/glavnojelo.jpg" alt="Glavna jela">
                        <h3>Glavna jela</h3>
                        <p>Tradicionalna i moderna priprema</p>
                    </div>
                    <div class="menu-item">
                        <img src="<%= request.getContextPath() %>/images/dezert.jpg" alt="Dezerti">
                        <h3>Premium dezerti</h3>
                        <p>Ručno pripremljeni slatkiši</p>
                    </div>
                </div>
                <div style="text-align: center; margin-top: 20px;">
                    <a href="<%= request.getContextPath() %>/PaketServlet" class="btn btn-secondary">Ponuda paketa</a>
                </div>
            </div>
        </section>
        <section class="testimonials">
            <div class="container">
                <h2>Šta kažu naši klijenti</h2>
                <div class="testimonial-slider">
                    <div class="testimonial">
                        <p>"Najbolji catering u Beogradu! Hrana je bila savršena za naše venčanje."</p>
                        <span>- Ana i Marko</span>
                    </div>
                </div>
            </div>
        </section>
       <section class="cta-section">
    <div class="container">
        <h2>Spremni za vašu proslavu?</h2>

        <div class="contact-info">
            <p><strong>Telefon:</strong> <a href="tel:+381112223344" class="btn btn-secondary">
                <i class="fas fa-phone"></i> +381 11 222 3344
            </a></p>

            <p><strong>Email:</strong> <a href="mailto:info@sugarandspice.com">info@sugarandspice.com</a></p>

            <p><strong>Adresa:</strong> Kneza Mihaila 15, Beograd, 11000</p>
        </div>

        <div class="map" style="margin-top: 30px; text-align: center;">
            <iframe 
                src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d2830.268658264457!2d20.456009275722586!3d44.81609117644837!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x475a7ab2f387f0af%3A0x5261004b31202a2a!2z0JrQvdC10LfQsCDQnNC40YXQsNC40LvQsCAxNSwg0JHQtdC-0LPRgNCw0LQgMTA0MTAy!5e0!3m2!1ssr!2srs!4v1753207275987!5m2!1ssr!2srs" 
                width="100%" 
                height="450" 
                style="border:0; max-width: 600px;" 
                allowfullscreen="" 
                loading="lazy" 
                referrerpolicy="no-referrer-when-downgrade">
            </iframe>
        </div>
    </div>
</section>
    </main>
    <jsp:include page="/footer.jsp"/>
</body>
</html>