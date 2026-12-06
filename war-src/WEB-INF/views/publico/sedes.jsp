<%-- Módulo SEDES: puntos de atención, horarios y guía antes de venir. --%>
<% request.setAttribute("tituloPagina", "Sedes | WashControl"); request.setAttribute("paginaActiva", "sedes"); %>
<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<%@ include file="/WEB-INF/views/layout/publica-css.jspf" %>

<div class="sitio-publico">
    <%@ include file="/WEB-INF/views/layout/publica-nav.jspf" %>

    <header class="ln-page-head">
        <div class="container">
            <div class="ln-migas">
                <a href="${ctx}/inicio">Inicio</a><i class="fa-solid fa-chevron-right" aria-hidden="true"></i><span>Sedes</span>
            </div>
            <span class="ln-kicker"><i class="fa-solid fa-location-dot" aria-hidden="true"></i> Puntos de atención</span>
            <h1>Encuéntranos cerca de ti</h1>
            <p>Atendemos en tres sedes con el mismo estándar de calidad. Reserva primero para asegurar tu horario y llega con todo listo.</p>
        </div>
    </header>

    <main>
        <section class="ln-seccion">
            <div class="container">
                <div class="row g-4">
                    <div class="col-12 col-lg-4">
                        <article class="ln-sede">
                            <div class="ln-sede-cabecera">
                                <span>Sede principal</span>
                                <h3>WashControl Centro</h3>
                            </div>
                            <div class="ln-sede-cuerpo">
                                <div class="ln-sede-fila"><i class="fa-solid fa-location-dot" aria-hidden="true"></i><span><strong>Av. Progreso y Ferrocarril, Huancayo</strong>Junín — Perú</span></div>
                                <div class="ln-sede-fila"><i class="fa-solid fa-clock" aria-hidden="true"></i><span><strong>Lunes a sábado</strong>9:00 a 18:00</span></div>
                                <div class="ln-sede-fila"><i class="fa-solid fa-phone" aria-hidden="true"></i><span><strong>Atención al cliente</strong>(01) 555-0123</span></div>
                                <div class="ln-sede-fila"><i class="fa-solid fa-car" aria-hidden="true"></i><span><strong>Estacionamiento</strong>Disponible para clientes</span></div>
                                <a class="btn ln-btn ln-btn-primary w-100 mt-3" href="https://www.google.com/maps/search/?api=1&query=Av.+Progreso+y+Ferrocarril+Huancayo" target="_blank" rel="noopener">
                                    <i class="fa-solid fa-route" aria-hidden="true"></i> Cómo llegar
                                </a>
                            </div>
                        </article>
                    </div>
                    <div class="col-12 col-lg-4">
                        <article class="ln-sede">
                            <div class="ln-sede-cabecera">
                                <span>Sede norte</span>
                                <h3>WashControl Norte</h3>
                            </div>
                            <div class="ln-sede-cuerpo">
                                <div class="ln-sede-fila"><i class="fa-solid fa-location-dot" aria-hidden="true"></i><span><strong>Av. Elmier 456, San Isidro</strong>Lima — Perú</span></div>
                                <div class="ln-sede-fila"><i class="fa-solid fa-clock" aria-hidden="true"></i><span><strong>Lunes a viernes</strong>9:00 a 18:00</span></div>
                                <div class="ln-sede-fila"><i class="fa-solid fa-phone" aria-hidden="true"></i><span><strong>Atención al cliente</strong>(01) 555-0124</span></div>
                                <div class="ln-sede-fila"><i class="fa-solid fa-broom" aria-hidden="true"></i><span><strong>Especialidad</strong>Lavado y detailing ligero</span></div>
                                <a class="btn ln-btn ln-btn-primary w-100 mt-3" href="https://www.google.com/maps/search/?api=1&query=Av.+Elmier+456+San+Isidro" target="_blank" rel="noopener">
                                    <i class="fa-solid fa-route" aria-hidden="true"></i> Cómo llegar
                                </a>
                            </div>
                        </article>
                    </div>
                    <div class="col-12 col-lg-4">
                        <article class="ln-sede">
                            <div class="ln-sede-cabecera">
                                <span>Sede sur</span>
                                <h3>WashControl Sur</h3>
                            </div>
                            <div class="ln-sede-cuerpo">
                                <div class="ln-sede-fila"><i class="fa-solid fa-location-dot" aria-hidden="true"></i><span><strong>Av. Benavides 789, Miraflores</strong>Lima — Perú</span></div>
                                <div class="ln-sede-fila"><i class="fa-solid fa-clock" aria-hidden="true"></i><span><strong>Lunes a sábado</strong>10:00 a 19:00</span></div>
                                <div class="ln-sede-fila"><i class="fa-solid fa-phone" aria-hidden="true"></i><span><strong>Atención al cliente</strong>(01) 555-0125</span></div>
                                <div class="ln-sede-fila"><i class="fa-solid fa-shield-halved" aria-hidden="true"></i><span><strong>Especialidad</strong>Protección y sellado</span></div>
                                <a class="btn ln-btn ln-btn-primary w-100 mt-3" href="https://www.google.com/maps/search/?api=1&query=Av.+Benavides+789+Miraflores" target="_blank" rel="noopener">
                                    <i class="fa-solid fa-route" aria-hidden="true"></i> Cómo llegar
                                </a>
                            </div>
                        </article>
                    </div>
                </div>
            </div>
        </section>

        <section class="ln-seccion ln-seccion--suave ln-ventajas">
            <div class="container">
                <div class="row g-5 align-items-center">
                    <div class="col-lg-5">
                        <div class="ln-ventajas-foto">
                            <img src="${ctx}/assets/img/generated/registro-carwash.jpg"
                                 alt="Profesional atendiendo un vehículo en la sede" loading="lazy">
                        </div>
                    </div>
                    <div class="col-lg-7">
                        <span class="ln-kicker">Antes de venir</span>
                        <h2 class="mb-4">Todo listo para tu llegada</h2>
                        <div class="ln-ventaja">
                            <span class="ln-ventaja-icono"><i class="fa-solid fa-calendar-check" aria-hidden="true"></i></span>
                            <div><h3>Reserva con anticipación</h3><p>Los horarios se calculan con la duración real del servicio y las reservas ya registradas.</p></div>
                        </div>
                        <div class="ln-ventaja">
                            <span class="ln-ventaja-icono"><i class="fa-solid fa-id-card" aria-hidden="true"></i></span>
                            <div><h3>Ten tu DNI a la mano</h3><p>Lo usamos para identificarte y, si lo verificaste en la web, para completar tus datos automáticamente.</p></div>
                        </div>
                        <div class="ln-ventaja">
                            <span class="ln-ventaja-icono"><i class="fa-solid fa-bell" aria-hidden="true"></i></span>
                            <div><h3>Revisa tus notificaciones</h3><p>Desde Mi panel ves el estado de tu reserva y cualquier aviso del equipo.</p></div>
                        </div>
                        <a class="btn ln-btn ln-btn-primary mt-2" href="${ctx}/reservar">
                            <i class="fa-solid fa-calendar-check" aria-hidden="true"></i> Reservar en una sede
                        </a>
                    </div>
                </div>
            </div>
        </section>

        <section class="ln-seccion">
            <div class="container">
                <div class="ln-cta">
                    <h2>¿No sabes qué servicio elegir?</h2>
                    <p>Revisa el catálogo o pregúntale a WashControl AI. Te ayudamos a decidir según tu vehículo y el resultado que buscas.</p>
                    <div class="ln-cta-acciones">
                        <a class="btn ln-btn ln-btn-light" href="${ctx}/catalogo">
                            <i class="fa-solid fa-broom" aria-hidden="true"></i> Ver servicios</a>
                        <button type="button" class="btn ln-btn ln-btn-light" data-ia-open>
                            <i class="fa-solid fa-wand-magic-sparkles" aria-hidden="true"></i> Hablar con WashControl AI</button>
                    </div>
                </div>
            </div>
        </section>
    </main>

    <%@ include file="/WEB-INF/views/layout/publica-footer.jspf" %>
