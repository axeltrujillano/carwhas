<%-- Módulo SERVICIOS: catálogo completo alimentado por el catálogo activo de la BD. --%>
<% request.setAttribute("tituloPagina", "Servicios | WashControl"); request.setAttribute("paginaActiva", "catalogo"); %>
<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<%@ include file="/WEB-INF/views/layout/publica-css.jspf" %>

<div class="sitio-publico">
    <%@ include file="/WEB-INF/views/layout/publica-nav.jspf" %>

    <header class="ln-page-head">
        <div class="container">
            <div class="ln-migas">
                <a href="${ctx}/inicio">Inicio</a><i class="fa-solid fa-chevron-right" aria-hidden="true"></i><span>Servicios</span>
            </div>
            <span class="ln-kicker"><i class="fa-solid fa-broom" aria-hidden="true"></i> Catálogo</span>
            <h1>Servicios para cada necesidad</h1>
            <p>Precios y duraciones tomados directamente del catálogo de WashControl. Elige el que necesitas y reserva en el horario que mejor te quede.</p>
        </div>
    </header>

    <main>
        <section class="ln-seccion">
            <div class="container">
                <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">
                    <div class="ln-buscar w-100">
                        <i class="fa-solid fa-magnifying-glass" aria-hidden="true"></i>
                        <input type="search" class="form-control" id="buscarServicio" placeholder="Buscar por nombre o descripción…" aria-label="Buscar servicios">
                    </div>
                    <div class="d-flex flex-wrap gap-2" role="group" aria-label="Filtros rápidos">
                        <button type="button" class="btn btn-sm btn-outline-secondary filtro-servicio activo" data-filtro="todos">Todos</button>
                        <button type="button" class="btn btn-sm btn-outline-secondary filtro-servicio" data-filtro="rapido">Rápidos</button>
                        <button type="button" class="btn btn-sm btn-outline-secondary filtro-servicio" data-filtro="detalle">Detailing</button>
                        <button type="button" class="btn btn-sm btn-outline-secondary filtro-servicio" data-filtro="proteccion">Protección</button>
                    </div>
                </div>

                <c:choose>
                    <c:when test="${not empty servicios}">
                        <div class="row g-4" id="grillaServicios">
                            <c:forEach var="s" items="${servicios}">
                                <c:set var="nombreServicio" value="${s.nombre}" />
                                <c:set var="textoBusqueda" value="${fn:toLowerCase(s.nombre)} ${fn:toLowerCase(s.descripcion)}" />
                                <c:set var="categoria" value="rapido" />
                                <c:if test="${fn:containsIgnoreCase(s.nombre, 'detall') or fn:containsIgnoreCase(s.nombre, 'interior') or fn:containsIgnoreCase(s.descripcion, 'detall')}">
                                    <c:set var="categoria" value="detalle" />
                                </c:if>
                                <c:if test="${fn:containsIgnoreCase(s.nombre, 'cera') or fn:containsIgnoreCase(s.nombre, 'protec') or fn:containsIgnoreCase(s.nombre, 'sellante')}">
                                    <c:set var="categoria" value="proteccion" />
                                </c:if>
                                <div class="col-12 col-md-6 col-lg-4 tarjeta-servicio" data-busqueda="${fn:escapeXml(textoBusqueda)}" data-categoria="${categoria}">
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
                            </c:forEach>
                        </div>
                        <p class="text-center text-muted mt-4 d-none" id="sinResultados">No encontramos servicios con ese filtro. Prueba con otra palabra.</p>
                    </c:when>
                    <c:otherwise>
                        <div class="text-center py-5">
                            <i class="fa-solid fa-spray-can fa-3x mb-3" style="color:#0e7490" aria-hidden="true"></i>
                            <p class="fw-bold mb-2">Todavía no hay servicios publicados.</p>
                            <p class="text-muted mb-3">Vuelve a consultar pronto o pregúntale a WashControl AI.</p>
                            <button type="button" class="btn ln-btn ln-btn-outline" data-ia-open>
                                <i class="fa-solid fa-wand-magic-sparkles" aria-hidden="true"></i> Abrir WashControl AI
                            </button>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </section>

        <section class="ln-seccion ln-seccion--suave">
            <div class="container">
                <div class="ln-cabecera">
                    <span class="ln-kicker">Cómo trabajamos</span>
                    <h2>Un proceso claro de principio a fin</h2>
                    <p>No importa el servicio que elijas: siempre sigue el mismo flujo.</p>
                </div>
                <div class="row g-4">
                    <div class="col-12 col-md-4">
                        <article class="ln-paso">
                            <span class="ln-paso-num">1</span>
                            <h3>Elige y reserva</h3>
                            <p>Consulta precio y duración, selecciona una franja libre y confirma con tus datos.</p>
                        </article>
                    </div>
                    <div class="col-12 col-md-4">
                        <article class="ln-paso">
                            <span class="ln-paso-num">2</span>
                            <h3>Te atendemos</h3>
                            <p>El equipo aplica el servicio en la sede elegida y actualiza el estado desde el panel.</p>
                        </article>
                    </div>
                    <div class="col-12 col-md-4">
                        <article class="ln-paso">
                            <span class="ln-paso-num">3</span>
                            <h3>Recibes y calificas</h3>
                            <p>Revisas el resultado, recibes la notificación y puedes calificar el servicio.</p>
                        </article>
                    </div>
                </div>
            </div>
        </section>

        <section class="ln-seccion">
            <div class="container">
                <div class="ln-cta">
                    <h2>¿Ya sabes cuál necesitas?</h2>
                    <p>Reserva en línea en menos de dos minutos. Si aún tienes dudas, pregúntale a WashControl AI o revisa las preguntas frecuentes.</p>
                    <div class="ln-cta-acciones">
                        <a class="btn ln-btn ln-btn-light" href="${ctx}/reservar">
                            <i class="fa-solid fa-calendar-check" aria-hidden="true"></i> Reservar ahora</a>
                        <a class="btn ln-btn ln-btn-light" href="${ctx}/preguntas">
                            <i class="fa-solid fa-circle-question" aria-hidden="true"></i> Ver preguntas</a>
                    </div>
                </div>
            </div>
        </section>
    </main>

    <script>
        (function () {
            var input = document.getElementById('buscarServicio');
            var tarjetas = Array.prototype.slice.call(document.querySelectorAll('.tarjeta-servicio'));
            var botones = Array.prototype.slice.call(document.querySelectorAll('.filtro-servicio'));
            var vacio = document.getElementById('sinResultados');
            var categoria = 'todos';

            function aplicar() {
                var texto = input ? input.value.trim().toLowerCase() : '';
                var visibles = 0;
                tarjetas.forEach(function (tarjeta) {
                    var coincideTexto = !texto || tarjeta.dataset.busqueda.indexOf(texto) !== -1;
                    var coincideCategoria = categoria === 'todos' || tarjeta.dataset.categoria === categoria;
                    var mostrar = coincideTexto && coincideCategoria;
                    tarjeta.classList.toggle('d-none', !mostrar);
                    if (mostrar) { visibles++; }
                });
                if (vacio) { vacio.classList.toggle('d-none', visibles !== 0); }
            }

            if (input) { input.addEventListener('input', aplicar); }
            botones.forEach(function (boton) {
                boton.addEventListener('click', function () {
                    categoria = boton.dataset.filtro;
                    botones.forEach(function (b) { b.classList.remove('activo', 'btn-primary', 'btn-outline-secondary'); b.classList.add('btn-outline-secondary'); });
                    boton.classList.remove('btn-outline-secondary');
                    boton.classList.add('btn-primary', 'activo');
                    aplicar();
                });
            });
        })();
    </script>

    <%@ include file="/WEB-INF/views/layout/publica-footer.jspf" %>
