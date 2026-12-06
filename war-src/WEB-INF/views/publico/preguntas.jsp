<%-- Módulo PREGUNTAS: FAQ completo con acceso rápido a reserva, contacto y AI. --%>
<% request.setAttribute("tituloPagina", "Preguntas frecuentes | WashControl"); request.setAttribute("paginaActiva", "preguntas"); %>
<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<%@ include file="/WEB-INF/views/layout/publica-css.jspf" %>

<div class="sitio-publico">
    <%@ include file="/WEB-INF/views/layout/publica-nav.jspf" %>

    <header class="ln-page-head">
        <div class="container">
            <div class="ln-migas">
                <a href="${ctx}/inicio">Inicio</a><i class="fa-solid fa-chevron-right" aria-hidden="true"></i><span>Preguntas</span>
            </div>
            <span class="ln-kicker"><i class="fa-solid fa-circle-question" aria-hidden="true"></i> Ayuda</span>
            <h1>Preguntas frecuentes</h1>
            <p>Resolvemos las dudas más comunes antes de que reserves. Si no encuentras lo que buscas, usa el chat de WashControl AI o escríbenos.</p>
        </div>
    </header>

    <main>
        <section class="ln-seccion ln-faq">
            <div class="container">
                <div class="row justify-content-center">
                    <div class="col-lg-10">
                        <div class="accordion" id="faqWashControl">
                            <div class="accordion-item">
                                <h2 class="accordion-header">
                                    <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#faq1" aria-expanded="true" aria-controls="faq1">
                                        ¿Necesito una cuenta para reservar?
                                    </button>
                                </h2>
                                <div id="faq1" class="accordion-collapse collapse show" data-bs-parent="#faqWashControl">
                                    <div class="accordion-body">No. Puedes reservar como invitado. Al confirmar, WashControl crea tu cuenta automáticamente con una contraseña temporal que se muestra una sola vez en la pantalla de confirmación.</div>
                                </div>
                            </div>
                            <div class="accordion-item">
                                <h2 class="accordion-header">
                                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq2" aria-expanded="false" aria-controls="faq2">
                                        ¿Cómo sé que el horario está disponible?
                                    </button>
                                </h2>
                                <div id="faq2" class="accordion-collapse collapse" data-bs-parent="#faqWashControl">
                                    <div class="accordion-body">La web consulta el horario de atención, la duración real del servicio y las reservas ya registradas. Solo se muestran franjas libres; las ocupadas aparecen deshabilitadas.</div>
                                </div>
                            </div>
                            <div class="accordion-item">
                                <h2 class="accordion-header">
                                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq3" aria-expanded="false" aria-controls="faq3">
                                        ¿Para qué se verifica el DNI?
                                    </button>
                                </h2>
                                <div id="faq3" class="accordion-collapse collapse" data-bs-parent="#faqWashControl">
                                    <div class="accordion-body">El botón <strong>Verificar</strong> consulta un servicio externo y completa nombres y apellidos reales. Es opcional: si no lo usas, puedes digitar tus datos manualmente. El token del servicio nunca se muestra en el navegador.</div>
                                </div>
                            </div>
                            <div class="accordion-item">
                                <h2 class="accordion-header">
                                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq4" aria-expanded="false" aria-controls="faq4">
                                        ¿Qué hago con la contraseña temporal?
                                    </button>
                                </h2>
                                <div id="faq4" class="accordion-collapse collapse" data-bs-parent="#faqWashControl">
                                    <div class="accordion-body">Úsala para ingresar con tu DNI en la opción <strong>Ingresar</strong>. Desde Mi panel puedes ver reservas, vehículos y notificaciones. Cámbiala cuando lo consideres necesario desde Perfil.</div>
                                </div>
                            </div>
                            <div class="accordion-item">
                                <h2 class="accordion-header">
                                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq5" aria-expanded="false" aria-controls="faq5">
                                        ¿Cómo se calcula el precio?
                                    </button>
                                </h2>
                                <div id="faq5" class="accordion-collapse collapse" data-bs-parent="#faqWashControl">
                                    <div class="accordion-body">El precio sale del catálogo vigente de WashControl, no del formulario. Al guardar la reserva se copia el monto correspondiente al servicio elegido.</div>
                                </div>
                            </div>
                            <div class="accordion-item">
                                <h2 class="accordion-header">
                                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq6" aria-expanded="false" aria-controls="faq6">
                                        ¿Puedo cambiar o cancelar mi reserva?
                                    </button>
                                </h2>
                                <div id="faq6" class="accordion-collapse collapse" data-bs-parent="#faqWashControl">
                                    <div class="accordion-body">Sí. Después de ingresar, entra a <strong>Reservas</strong> desde Mi panel y gestiona el estado mientras esté pendiente o confirmada.</div>
                                </div>
                            </div>
                            <div class="accordion-item">
                                <h2 class="accordion-header">
                                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq7" aria-expanded="false" aria-controls="faq7">
                                        ¿Qué pasa si llego tarde?
                                    </button>
                                </h2>
                                <div id="faq7" class="accordion-collapse collapse" data-bs-parent="#faqWashControl">
                                    <div class="accordion-body">Te recomendamos llegar cinco minutos antes. Si hay un retraso, avisa por el módulo de Contacto o al chat de IA para que el equipo pueda reorganizar la agenda.</div>
                                </div>
                            </div>
                            <div class="accordion-item">
                                <h2 class="accordion-header">
                                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq8" aria-expanded="false" aria-controls="faq8">
                                        ¿Puedo pagar en línea?
                                    </button>
                                </h2>
                                <div id="faq8" class="accordion-collapse collapse" data-bs-parent="#faqWashControl">
                                    <div class="accordion-body">Esta versión registra la reserva y muestra el monto estimado; el pago se coordina con la sede. Las opciones de pago digital quedan como mejora futura.</div>
                                </div>
                            </div>
                            <div class="accordion-item">
                                <h2 class="accordion-header">
                                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq9" aria-expanded="false" aria-controls="faq9">
                                        ¿Qué puede responder WashControl AI?
                                    </button>
                                </h2>
                                <div id="faq9" class="accordion-collapse collapse" data-bs-parent="#faqWashControl">
                                    <div class="accordion-body">El asistente responde preguntas sobre servicios, precios, horarios y uso del sistema usando datos reales. Si inicias sesión, además ve tus vehículos, reservas y estados. Nunca modifica datos por su cuenta.</div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section class="ln-seccion ln-seccion--suave">
            <div class="container">
                <div class="row g-4">
                    <div class="col-12 col-md-6">
                        <div class="ln-mini">
                            <i class="fa-solid fa-message" aria-hidden="true"></i>
                            <div><strong>¿Necesitas hablar con nosotros?</strong><span>Usa el formulario de contacto o el chat lateral.</span></div>
                        </div>
                    </div>
                    <div class="col-12 col-md-6">
                        <div class="ln-mini">
                            <i class="fa-solid fa-calendar-check" aria-hidden="true"></i>
                            <div><strong>¿Listo para reservar?</strong><span>Elige servicio y horario en el módulo de reserva.</span></div>
                        </div>
                    </div>
                </div>
                <div class="d-flex flex-wrap justify-content-center gap-3 mt-4">
                    <a class="btn ln-btn ln-btn-primary" href="${ctx}/contacto">
                        <i class="fa-solid fa-message" aria-hidden="true"></i> Ir a contacto
                    </a>
                    <a class="btn ln-btn ln-btn-outline" href="${ctx}/reservar">
                        <i class="fa-solid fa-calendar-check" aria-hidden="true"></i> Reservar ahora
                    </a>
                    <button type="button" class="btn ln-btn ln-btn-outline" data-ia-open>
                        <i class="fa-solid fa-wand-magic-sparkles" aria-hidden="true"></i> Abrir WashControl AI
                    </button>
                </div>
            </div>
        </section>
    </main>

    <%@ include file="/WEB-INF/views/layout/publica-footer.jspf" %>
