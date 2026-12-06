<%-- Módulo INICIO. Cada ítem de la barra abre su propia página; aquí solo se resume la entrada. --%>
<% request.setAttribute("tituloPagina", "Inicio | WashControl"); request.setAttribute("paginaActiva", "inicio"); %>
<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<%@ include file="/WEB-INF/views/layout/publica-css.jspf" %>

<div class="sitio-publico">
    <%@ include file="/WEB-INF/views/layout/publica-nav.jspf" %>

    <main>
        <section class="ln-hero" id="inicio" aria-labelledby="tituloHero">
            <div class="container">
                <div class="row g-4">
                    <div class="col-lg-6">
                        <div class="ln-hero-copy">
                            <span class="ln-kicker"><i class="fa-solid fa-droplet" aria-hidden="true"></i> Lavado y cuidado automotriz</span>
                            <h1 id="tituloHero">Tu vehículo merece <span>más que un lavado.</span></h1>
                            <p>Lavado, limpieza profunda y protección automotriz con profesionales. Reserva en línea en minutos y sigue todo el proceso desde tu cuenta WashControl.</p>
                            <div class="ln-hero-acciones">
                                <a class="btn ln-btn ln-btn-primary" href="${ctx}/reservar">
                                    <i class="fa-solid fa-calendar-check" aria-hidden="true"></i> Reservar ahora</a>
                                <a class="btn ln-btn ln-btn-outline" href="${ctx}/catalogo">
                                    <i class="fa-solid fa-list-check" aria-hidden="true"></i> Ver servicios</a>
                            </div>
                            <div class="ln-confianza">
                                <span><i class="fa-solid fa-shield-halved" aria-hidden="true"></i> Personal capacitado</span>
                                <span><i class="fa-solid fa-clock" aria-hidden="true"></i> Horarios reales</span>
                                <span><i class="fa-solid fa-mobile-screen-button" aria-hidden="true"></i> Reserva 100% online</span>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-6">
                        <div class="ln-hero-foto">
                            <img src="${ctx}/assets/img/generated/hero-carwash-pro.jpg"
                                 alt="Detallado profesional de un vehículo" loading="eager">
                            <div class="ln-badge-foto">
                                <i class="fa-solid fa-star" aria-hidden="true"></i>
                                <div>
                                    <strong>Cuidado profesional</strong>
                                    <small>Cada detalle cuenta</small>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section class="ln-franja" aria-label="Beneficios rápidos">
            <div class="container">
                <div class="row g-3">
                    <div class="col-6 col-lg-3">
                        <div class="ln-franja-item">
                            <i class="fa-solid fa-broom" aria-hidden="true"></i>
                            <div><strong>Servicios reales</strong><small>Precios y tiempos de la BD</small></div>
                        </div>
                    </div>
                    <div class="col-6 col-lg-3">
                        <div class="ln-franja-item">
                            <i class="fa-solid fa-calendar-day" aria-hidden="true"></i>
                            <div><strong>Reserva primero</strong><small>Sin crear cuenta antes</small></div>
                        </div>
                    </div>
                    <div class="col-6 col-lg-3">
                        <div class="ln-franja-item">
                            <i class="fa-solid fa-user-lock" aria-hidden="true"></i>
                            <div><strong>Cuenta automática</strong><small>La recibes al confirmar</small></div>
                        </div>
                    </div>
                    <div class="col-6 col-lg-3">
                        <div class="ln-franja-item">
                            <i class="fa-solid fa-bell" aria-hidden="true"></i>
                            <div><strong>Seguimiento</strong><small>Estados en tu panel</small></div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section class="ln-seccion" aria-labelledby="tituloModulos">
            <div class="container">
                <div class="ln-cabecera">
                    <span class="ln-kicker">Explora WashControl</span>
                    <h2 id="tituloModulos">Elige el módulo que necesitas</h2>
                    <p>Cada opción de la barra abre su propia página. Entra, revisa y vuelve cuando quieras.</p>
                </div>
                <div class="row g-4">
                    <div class="col-12 col-sm-6 col-lg-4">
                        <a class="ln-modulo" href="${ctx}/reservar">
                            <span class="ln-modulo-icono"><i class="fa-solid fa-calendar-check" aria-hidden="true"></i></span>
                            <h3>Reservar</h3>
                            <p>Elige servicio, fecha y horario libre. Tu cuenta se crea al confirmar.</p>
                            <small>Ir a reservar <i class="fa-solid fa-arrow-right" aria-hidden="true"></i></small>
                        </a>
                    </div>
                    <div class="col-12 col-sm-6 col-lg-4">
                        <a class="ln-modulo" href="${ctx}/catalogo">
                            <span class="ln-modulo-icono"><i class="fa-solid fa-broom" aria-hidden="true"></i></span>
                            <h3>Servicios</h3>
                            <p>Catálogo completo con precios, duración y descripción de cada servicio.</p>
                            <small>Ver catálogo <i class="fa-solid fa-arrow-right" aria-hidden="true"></i></small>
                        </a>
                    </div>
                    <div class="col-12 col-sm-6 col-lg-4">
                        <a class="ln-modulo" href="${ctx}/sedes">
                            <span class="ln-modulo-icono"><i class="fa-solid fa-location-dot" aria-hidden="true"></i></span>
                            <h3>Sedes</h3>
                            <p>Dónde atendemos, horarios y cómo llegar a cada punto de servicio.</p>
                            <small>Ver sedes <i class="fa-solid fa-arrow-right" aria-hidden="true"></i></small>
                        </a>
                    </div>
                    <div class="col-12 col-sm-6 col-lg-4">
                        <a class="ln-modulo" href="${ctx}/preguntas">
                            <span class="ln-modulo-icono"><i class="fa-solid fa-circle-question" aria-hidden="true"></i></span>
                            <h3>Preguntas</h3>
                            <p>Respuestas sobre reservas, DNI, pagos, cancelaciones y seguimiento.</p>
                            <small>Ver preguntas <i class="fa-solid fa-arrow-right" aria-hidden="true"></i></small>
                        </a>
                    </div>
                    <div class="col-12 col-sm-6 col-lg-4">
                        <a class="ln-modulo" href="${ctx}/contacto">
                            <span class="ln-modulo-icono"><i class="fa-solid fa-message" aria-hidden="true"></i></span>
                            <h3>Contacto</h3>
                            <p>Escríbenos o usa el chat lateral con WashControl AI para obtener ayuda.</p>
                            <small>Ir a contacto <i class="fa-solid fa-arrow-right" aria-hidden="true"></i></small>
                        </a>
                    </div>
                    <div class="col-12 col-sm-6 col-lg-4">
                        <a class="ln-modulo" href="${ctx}/login">
                            <span class="ln-modulo-icono"><i class="fa-solid fa-right-to-bracket" aria-hidden="true"></i></span>
                            <h3>Mi cuenta</h3>
                            <p>Ingresa con tu DNI y contraseña para ver reservas, vehículos y avisos.</p>
                            <small>Ingresar <i class="fa-solid fa-arrow-right" aria-hidden="true"></i></small>
                        </a>
                    </div>
                </div>
            </div>
        </section>

        <section class="ln-seccion ln-seccion--suave" aria-labelledby="tituloDestacados">
            <div class="container">
                <div class="d-flex flex-wrap justify-content-between align-items-end gap-3 mb-4">
                    <div>
                        <span class="ln-kicker">Servicios destacados</span>
                        <h2 id="tituloDestacados" class="mb-0">Lo más solicitado</h2>
                    </div>
                    <a class="btn ln-btn ln-btn-outline" href="${ctx}/catalogo">
                        Ver todos los servicios <i class="fa-solid fa-arrow-right" aria-hidden="true"></i>
                    </a>
                </div>

                <c:choose>
                    <c:when test="${not empty servicios}">
                        <div class="row g-4">
                            <c:forEach var="s" items="${servicios}" varStatus="st">
                                <c:if test="${st.index lt 3}">
                                    <c:set var="nombreServicio" value="${s.nombre}" />
                                    <div class="col-12 col-md-6 col-lg-4">
                                        <article class="ln-tarjeta">
                                            <img class="ln-tarjeta-img" src="${ctx}${s.imagenODefecto}"
                                                 alt="Servicio: ${fn:escapeXml(nombreServicio)}" loading="lazy">
                                            <div class="ln-tarjeta-cuerpo">
                                                <h3><c:out value="${s.nombre}" /></h3>
                                                <p><c:out value="${s.descripcion}" /></p>
                                                <div class="ln-tarjeta-meta">
                                                    <span class="ln-tarjeta-precio"><i class="fa-solid fa-tag" aria-hidden="true"></i><c:out value="${s.precioFormateado}" /></span>
                                                    <span><i class="fa-solid fa-clock" aria-hidden="true"></i><c:out value="${s.duracionTexto}" /></span>
                                                </div>
                                                <a class="btn ln-btn ln-btn-primary" href="${ctx}/reservar?id_servicio=${s.id}">
                                                    <i class="fa-solid fa-calendar-check" aria-hidden="true"></i> Reservar este servicio
                                                </a>
                                            </div>
                                        </article>
                                    </div>
                                </c:if>
                            </c:forEach>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="text-center py-5">
                            <i class="fa-solid fa-spray-can fa-3x mb-3" style="color:#0e7490" aria-hidden="true"></i>
                            <p class="fw-bold mb-2">Todavía no hay servicios publicados.</p>
                            <button type="button" class="btn ln-btn ln-btn-outline" data-ia-open>
                                <i class="fa-solid fa-wand-magic-sparkles" aria-hidden="true"></i> Abrir WashControl AI
                            </button>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </section>

        <section class="ln-seccion" aria-labelledby="tituloCta">
            <div class="container">
                <div class="ln-cta">
                    <h2 id="tituloCta">Listo para darle el cuidado que merece</h2>
                    <p>Elige tu servicio, selecciona un horario real y recibe tu cuenta WashControl al confirmar. Sin pasos extra, sin esperas.</p>
                    <div class="ln-cta-acciones">
                        <a class="btn ln-btn ln-btn-light" href="${ctx}/reservar">
                            <i class="fa-solid fa-calendar-check" aria-hidden="true"></i> Reservar ahora</a>
                        <button type="button" class="btn ln-btn ln-btn-light" data-ia-open>
                            <i class="fa-solid fa-wand-magic-sparkles" aria-hidden="true"></i> Hablar con WashControl AI</button>
                    </div>
                </div>
            </div>
        </section>
    </main>

    <%@ include file="/WEB-INF/views/layout/publica-footer.jspf" %>
