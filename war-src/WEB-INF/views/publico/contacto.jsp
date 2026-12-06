<%-- Módulo CONTACTO: formulario validado por ContactoServlet + canales directos. --%>
<% request.setAttribute("tituloPagina", "Contacto | WashControl"); request.setAttribute("paginaActiva", "contacto"); %>
<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<%@ include file="/WEB-INF/views/layout/publica-css.jspf" %>

<div class="sitio-publico">
    <%@ include file="/WEB-INF/views/layout/publica-nav.jspf" %>

    <header class="ln-page-head">
        <div class="container">
            <div class="ln-migas">
                <a href="${ctx}/inicio">Inicio</a><i class="fa-solid fa-chevron-right" aria-hidden="true"></i><span>Contacto</span>
            </div>
            <span class="ln-kicker"><i class="fa-solid fa-message" aria-hidden="true"></i> Atención al cliente</span>
            <h1>Hablemos</h1>
            <p>Déjanos tu mensaje o usa uno de los canales directos. Para dudas rápidas, WashControl AI está disponible las 24 horas en el chat lateral.</p>
        </div>
    </header>

    <main>
        <section class="ln-seccion">
            <div class="container">
                <div class="row g-4">
                    <div class="col-lg-7">
                        <div class="ln-tarjeta p-4 p-md-5">
                            <h2 class="h4 mb-2">Envíanos un mensaje</h2>
                            <p class="text-muted mb-4">Completa los datos y te responderemos a la brevedad.</p>

                            <form method="post" action="${ctx}/contacto" class="ln-form" id="formContacto">
                                <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                                <div class="row g-3">
                                    <div class="col-md-6">
                                        <label for="nombre" class="form-label">Nombre</label>
                                        <input type="text" class="form-control" id="nombre" name="nombre"
                                               placeholder="Tu nombre" value="${fn:escapeXml(param.nombre)}" required>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="email" class="form-label">Correo electrónico</label>
                                        <input type="email" class="form-control" id="email" name="email"
                                               placeholder="nombre@ejemplo.com" value="${fn:escapeXml(param.email)}" required>
                                    </div>
                                    <div class="col-12">
                                        <label for="asunto" class="form-label">Asunto</label>
                                        <select class="form-select" id="asunto" name="asunto" required>
                                            <option value="">Selecciona un asunto</option>
                                            <option value="Consulta general" ${param.asunto == 'Consulta general' ? 'selected' : ''}>Consulta general</option>
                                            <option value="Reservas" ${param.asunto == 'Reservas' ? 'selected' : ''}>Reservas</option>
                                            <option value="Servicios" ${param.asunto == 'Servicios' ? 'selected' : ''}>Servicios</option>
                                            <option value="Sedes y horarios" ${param.asunto == 'Sedes y horarios' ? 'selected' : ''}>Sedes y horarios</option>
                                            <option value="Mi cuenta" ${param.asunto == 'Mi cuenta' ? 'selected' : ''}>Mi cuenta</option>
                                        </select>
                                    </div>
                                    <div class="col-12">
                                        <label for="mensaje" class="form-label">Mensaje</label>
                                        <textarea class="form-control" id="mensaje" name="mensaje" rows="5"
                                                  maxlength="800" placeholder="Cuéntanos en qué podemos ayudarte…" required>${fn:escapeXml(param.mensaje)}</textarea>
                                        <div class="form-text">Máximo 800 caracteres.</div>
                                    </div>
                                </div>
                                <button type="submit" class="btn ln-btn ln-btn-primary w-100 mt-4" id="btnContacto">
                                    <i class="fa-solid fa-paper-plane" aria-hidden="true"></i> Enviar mensaje
                                </button>
                                <p class="text-muted small text-center mt-3 mb-0">
                                    <i class="fa-solid fa-circle-info" aria-hidden="true"></i>
                                    Esta versión es demostrativa: el formulario valida tu mensaje pero no envía correo real. Para atención inmediata usa WhatsApp o WashControl AI.
                                </p>
                            </form>
                        </div>
                    </div>

                    <div class="col-lg-5">
                        <div class="ln-tarjeta p-4 mb-4">
                            <h2 class="h5 mb-3">Canales directos</h2>
                            <div class="ln-sede-fila">
                                <i class="fa-solid fa-phone" aria-hidden="true"></i>
                                <span><strong>Teléfono</strong>(01) 555-0123</span>
                            </div>
                            <div class="ln-sede-fila">
                                <i class="fa-brands fa-whatsapp" aria-hidden="true"></i>
                                <span><strong>WhatsApp</strong>+51 987 654 321</span>
                            </div>
                            <div class="ln-sede-fila">
                                <i class="fa-solid fa-envelope" aria-hidden="true"></i>
                                <span><strong>Correo</strong>contacto@washcontrol.pe</span>
                            </div>
                            <div class="ln-sede-fila">
                                <i class="fa-solid fa-clock" aria-hidden="true"></i>
                                <span><strong>Horario</strong>Lunes a sábado, 9:00 a 18:00</span>
                            </div>
                        </div>

                        <div class="ln-tarjeta p-4 mb-4">
                            <h2 class="h5 mb-3">Módulos útiles</h2>
                            <div class="d-grid gap-2">
                                <a class="btn ln-btn ln-btn-outline" href="${ctx}/preguntas">
                                    <i class="fa-solid fa-circle-question" aria-hidden="true"></i> Preguntas frecuentes
                                </a>
                                <a class="btn ln-btn ln-btn-outline" href="${ctx}/sedes">
                                    <i class="fa-solid fa-location-dot" aria-hidden="true"></i> Ver sedes
                                </a>
                                <a class="btn ln-btn ln-btn-outline" href="${ctx}/reservar">
                                    <i class="fa-solid fa-calendar-check" aria-hidden="true"></i> Reservar ahora
                                </a>
                            </div>
                        </div>

                        <div class="ln-tarjeta p-4" style="background:linear-gradient(135deg,#e0f2f6,#e3f0f6)">
                            <span class="ln-modulo-icono"><i class="fa-solid fa-wand-magic-sparkles" aria-hidden="true"></i></span>
                            <h2 class="h5 mb-2">¿Duda rápida?</h2>
                            <p class="text-muted small mb-3">Pregúntale a WashControl AI sobre servicios, precios, horarios o el uso del sistema.</p>
                            <button type="button" class="btn ln-btn ln-btn-primary w-100" data-ia-open>
                                <i class="fa-solid fa-wand-magic-sparkles" aria-hidden="true"></i> Abrir WashControl AI
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </main>

    <script>
        document.getElementById('formContacto').addEventListener('submit', function () {
            document.getElementById('btnContacto').disabled = true;
        });
    </script>

    <%@ include file="/WEB-INF/views/layout/publica-footer.jspf" %>
