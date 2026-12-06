<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="reservas" />
<%@ include file="/WEB-INF/views/layout/menu-cliente.jspf" %>

<div class="page-header">
    <div>
        <h3 class="page-title">Mis reservas</h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${ctx}/mi-panel">Inicio</a></li>
                <li class="breadcrumb-item active" aria-current="page">Mis reservas</li>
            </ol>
        </nav>
    </div>
    <div class="page-header-acciones">
        <button type="button" class="btn btn-primary" id="btnNuevaReserva"
                data-bs-toggle="modal" data-bs-target="#modalReserva"
                data-id="0" data-accion="crear"
                data-id_vehiculo="" data-id_servicio=""
                data-fecha_reserva="${fn:escapeXml(fechaSeleccionada)}" data-hora=""
                data-indicaciones="">
            <i class="fa-solid fa-calendar-check me-1"></i>Nueva reserva
        </button>
    </div>
</div>

<script>
    (function () {
        var sidebar = document.querySelector(".sidebar");
        if (sidebar && sidebar.querySelector('a[href$="/dashboard"], a[href$="/usuarios"]')) {
            window.location.reload();
        }
    })();
</script>

<style>
    .timeline-cliente {
        display: flex; gap: .15rem; overflow-x: auto; padding: .75rem .25rem .25rem;
        scrollbar-width: thin;
    }
    .timeline-paso {
        position: relative; flex: 1 0 88px; min-width: 88px; text-align: center;
    }
    .timeline-paso:not(:last-child)::after {
        content: ""; position: absolute; top: 16px; left: 50%; width: 100%; height: 2px;
        background: var(--vz-gray-300, #e9ebec); z-index: 0;
    }
    .timeline-icono {
        position: relative; z-index: 1; width: 34px; height: 34px; border-radius: 50%;
        display: inline-flex; align-items: center; justify-content: center;
        box-shadow: 0 0 0 3px var(--vz-white, #fff);
    }
    .timeline-etiqueta {
        display: block; margin-top: .4rem; font-size: .72rem; line-height: 1.15;
        color: var(--vz-gray-600, #878a99);
    }
    .timeline-paso.actual .timeline-etiqueta {
        font-weight: 700; color: var(--vz-primary, #0e7490);
    }
    .timeline-paso.completado .timeline-etiqueta { color: var(--vz-success, #059669); }
    .min-w-0 { min-width: 0; }
</style>

<div class="card mb-3">
    <div class="card-body">
        <form method="get" action="${ctx}/cliente/reservas" class="row g-2 align-items-end">
            <div class="col-12 col-sm-6 col-lg-4">
                <label class="form-label small mb-1" for="filtroFecha">Fecha</label>
                <input type="date" class="form-control form-control-sm" id="filtroFecha" name="fecha"
                       value="${fn:escapeXml(fechaSeleccionada)}">
            </div>
            <div class="col-12 col-sm-6 col-lg-4">
                <label class="form-label small mb-1" for="filtroServicio">Servicio</label>
                <select class="form-select form-select-sm" id="filtroServicio" name="id_servicio">
                    <option value="">Todos los servicios</option>
                    <c:forEach var="s" items="${servicios}">
                        <option value="${s.id}" ${s.id == idServicioSeleccionado ? 'selected' : ''}>
                            <c:out value="${s.nombre}" />
                        </option>
                    </c:forEach>
                </select>
            </div>
            <div class="col-12 col-lg-4 d-flex gap-2">
                <button type="submit" class="btn btn-sm btn-primary">
                    <i class="fa-solid fa-magnifying-glass me-1"></i>Filtrar
                </button>
                <a href="${ctx}/cliente/reservas" class="btn btn-sm btn-outline-secondary">Ver todas</a>
            </div>
        </form>
    </div>
</div>

<div class="row g-3 mb-3">
    <div class="col-12 col-sm-4">
        <div class="card card-stat card-stat--primary h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-calendar-check fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${fn:length(reservas)}" /></div>
                    <div class="card-stat-etiqueta">Mis reservas</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
    <div class="col-12 col-sm-4">
        <div class="card card-stat card-stat--info h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-car-side fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${fn:length(vehiculos)}" /></div>
                    <div class="card-stat-etiqueta">Vehículos disponibles</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
    <div class="col-12 col-sm-4">
        <div class="card card-stat card-stat--success h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-spray-can fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${fn:length(servicios)}" /></div>
                    <div class="card-stat-etiqueta">Servicios ofrecidos</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
</div>

<c:choose>
    <c:when test="${empty reservas}">
        <div class="card">
            <div class="empty-state py-5">
                <i class="fa-solid fa-calendar-check"></i>
                <span class="empty-state-titulo">No hay reservas para mostrar</span>
                <span class="empty-state-texto">Agenda un servicio o cambia los filtros para ver otras fechas.</span>
                <button type="button" class="btn btn-primary mt-2" data-bs-toggle="modal" data-bs-target="#modalReserva"
                        data-id="0" data-accion="crear" data-id_vehiculo="" data-id_servicio=""
                        data-fecha_reserva="${fn:escapeXml(fechaSeleccionada)}" data-hora="" data-indicaciones="">
                    <i class="fa-solid fa-plus me-1"></i>Nueva reserva
                </button>
            </div>
        </div>
    </c:when>
    <c:otherwise>
        <c:forEach var="r" items="${reservas}" varStatus="fila">
            <c:set var="esCancelada" value="${r.estadoServicioTexto eq 'Reserva cancelada'}" />
            <%-- El servlet calcula la línea de tiempo por reserva. 'estados' se usa solo si
                 no hay entrada para esta reserva (compatibilidad / fallback). --%>
            <c:set var="desdeMapa" value="${not empty estadosPorReserva[r.id]}" />
            <c:set var="pasosReserva" value="${desdeMapa ? estadosPorReserva[r.id] : estados}" />
            <c:set var="pasoActual" value="0" />
            <c:if test="${not desdeMapa}">
                <c:forEach var="p" items="${pasosReserva}" varStatus="iBusca">
                    <c:if test="${p.nombre eq r.estadoServicioTexto}">
                        <c:set var="pasoActual" value="${iBusca.index + 1}" />
                    </c:if>
                </c:forEach>
            </c:if>

            <div class="card mb-3">
                <div class="card-header d-flex flex-wrap justify-content-between align-items-center gap-2">
                    <div class="d-flex align-items-center gap-2">
                        <span class="badge badge-primary">Reserva #<c:out value="${r.id}" /></span>
                        <span class="badge ${r.estadoClase}"><c:out value="${r.estadoServicioTexto}" /></span>
                    </div>
                    <span class="fw-semibold"><c:out value="${r.montoFormateado}" /></span>
                </div>
                <div class="card-body">
                    <c:if test="${esCancelada}">
                        <div class="alert alert-danger py-2 small mb-3" role="alert">
                            <i class="fa-solid fa-circle-xmark me-1"></i>
                            Esta reserva fue cancelada. No se puede modificar ni calificar.
                        </div>
                    </c:if>

                    <div class="row g-3">
                        <div class="col-12 col-lg-4">
                            <h6 class="mb-2"><i class="fa-solid fa-circle-info text-primary me-1"></i>Detalles</h6>
                            <ul class="list-unstyled small mb-0">
                                <li class="mb-1"><i class="fa-regular fa-calendar me-1 text-muted"></i><c:out value="${r.fechaHoraTexto}" /></li>
                                <li class="mb-1"><i class="fa-solid fa-spray-can me-1 text-muted"></i><c:out value="${r.nombreServicio}" /></li>
                                <li class="mb-1">
                                    <i class="fa-solid fa-car-side me-1 text-muted"></i>
                                    <c:out value="${r.placaVehiculo}" />
                                    <c:if test="${not empty r.descripcionVehiculo}">
                                        <span class="text-muted">— <c:out value="${r.descripcionVehiculo}" /></span>
                                    </c:if>
                                </li>
                                <c:if test="${not empty r.indicaciones}">
                                    <li class="mt-2"><strong>Indicaciones:</strong> <c:out value="${r.indicaciones}" /></li>
                                </c:if>
                                <c:if test="${r.calificacion > 0}">
                                    <li class="mt-2">
                                        <strong>Tu calificación:</strong>
                                        <span class="text-warning">
                                            <c:forEach begin="1" end="5" var="estrella">
                                                <i class="fa-${estrella le r.calificacion ? 'solid' : 'regular'} fa-star"></i>
                                            </c:forEach>
                                        </span>
                                        <c:if test="${not empty r.comentario}">— <c:out value="${r.comentario}" /></c:if>
                                    </li>
                                </c:if>
                            </ul>
                        </div>

                        <div class="col-12 col-lg-8">
                            <c:if test="${not empty pasosReserva and not esCancelada}">
                                <h6 class="mb-0"><i class="fa-solid fa-route text-primary me-1"></i>Seguimiento del servicio</h6>
                                <div class="timeline-cliente" role="list" aria-label="Progreso de la reserva #${r.id}">
                                    <c:forEach var="p" items="${pasosReserva}" varStatus="iPaso">
                                        <c:set var="esActual" value="${desdeMapa ? p.actual : (pasoActual > 0 ? (iPaso.index + 1 == pasoActual) : p.actual)}" />
                                        <c:set var="esCompletado" value="${desdeMapa ? p.completado : (pasoActual > 0 ? (iPaso.index + 1 < pasoActual) : p.completado)}" />
                                        <div class="timeline-paso ${esActual ? 'actual' : ''} ${esCompletado ? 'completado' : ''}" role="listitem">
                                            <span class="badge ${p.clase} timeline-icono" title="${fn:escapeXml(p.nombre)}">
                                                <i class="fa-solid ${fn:escapeXml(p.icono)}" aria-hidden="true"></i>
                                            </span>
                                            <span class="timeline-etiqueta"><c:out value="${p.nombre}" /></span>
                                        </div>
                                    </c:forEach>
                                </div>
                            </c:if>
                        </div>
                    </div>
                </div>

                <div class="card-footer bg-transparent d-flex flex-wrap gap-2">
                    <a href="${ctx}/cliente/reservas" class="btn btn-sm btn-outline-secondary">
                        <i class="fa-solid fa-rotate-right me-1"></i>Actualizar lista
                    </a>
                    <c:if test="${not esCancelada and not r.finalizada}">
                        <button type="button" class="btn btn-sm btn-outline-primary"
                                data-bs-toggle="modal" data-bs-target="#modalReserva"
                                data-id="${r.id}" data-accion="modificar"
                                data-id_vehiculo="${r.id_vehiculo}"
                                data-id_servicio="${r.id_servicio}"
                                data-fecha_reserva="${fn:escapeXml(r.fecha_reserva)}"
                                data-hora="${fn:escapeXml(r.hora)}"
                                data-indicaciones="${fn:escapeXml(r.indicaciones)}">
                            <i class="fa-solid fa-pen-to-square me-1"></i>Modificar
                        </button>
                        <button type="button" class="btn btn-sm btn-outline-danger"
                                data-bs-toggle="modal" data-bs-target="#modalCancelar"
                                data-id="${r.id}">
                            <i class="fa-solid fa-xmark me-1"></i>Cancelar
                        </button>
                    </c:if>
                    <c:if test="${r.finalizada}">
                        <button type="button" class="btn btn-sm btn-outline-warning"
                                data-bs-toggle="modal" data-bs-target="#modalCalificar"
                                data-id="${r.id}"
                                data-calificacion="${r.calificacion}"
                                data-comentario="${fn:escapeXml(r.comentario)}">
                            <i class="fa-solid fa-star me-1"></i>${r.calificacion > 0 ? 'Editar calificación' : 'Calificar servicio'}
                        </button>
                    </c:if>
                </div>
            </div>
        </c:forEach>
    </c:otherwise>
</c:choose>

<%-- Modificar / crear reserva --%>
<div class="modal fade" id="modalReserva" tabindex="-1" aria-labelledby="modalReservaTitulo" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <form method="post" action="${ctx}/cliente/reservas" autocomplete="off" data-cargando novalidate>
                <div class="modal-header">
                    <h5 class="modal-title" id="modalReservaTitulo">
                        <c:out value="${reserva.id > 0 ? 'Modificar reserva' : 'Nueva reserva'}" />
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                    <input type="hidden" name="accion" value="${reserva.id > 0 ? 'modificar' : 'crear'}">
                    <input type="hidden" name="id" value="${reserva.id > 0 ? reserva.id : 0}">

                    <div class="row g-3">
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="id_vehiculo">Vehículo</label>
                            <select class="form-select" id="id_vehiculo" name="id_vehiculo" required>
                                <option value="">Selecciona un vehículo</option>
                                <c:forEach var="v" items="${vehiculos}">
                                    <option value="${v.id}" ${v.id == reserva.id_vehiculo ? 'selected' : ''}>
                                        <c:out value="${v.placa}" /> · <c:out value="${v.descripcion}" />
                                    </option>
                                </c:forEach>
                            </select>
                            <c:if test="${empty vehiculos}">
                                <div class="form-text text-danger">Registra un vehículo antes de agendar una reserva.</div>
                            </c:if>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="id_servicio">Servicio</label>
                            <select class="form-select" id="id_servicio" name="id_servicio" required>
                                <option value="">Selecciona un servicio</option>
                                <c:forEach var="s" items="${servicios}">
                                    <option value="${s.id}"
                                            data-precio="${fn:escapeXml(s.precioNumerico)}"
                                            data-duracion="${fn:escapeXml(s.duracion_minutos)}"
                                            ${(reserva.id_servicio > 0 ? reserva.id_servicio : idServicioSeleccionado) == s.id ? 'selected' : ''}>
                                        <c:out value="${s.nombre}" /> — <c:out value="${s.precioFormateado}" />
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="col-12">
                            <div class="alert alert-light border mb-0" role="status" aria-live="polite">
                                <div class="d-flex justify-content-between gap-2">
                                    <span>Precio del servicio</span>
                                    <strong id="resumenPrecio">Selecciona un servicio</strong>
                                </div>
                                <div class="d-flex justify-content-between gap-2 mt-1">
                                    <span>Duración del servicio</span>
                                    <strong id="resumenDuracion">—</strong>
                                </div>
                            </div>
                        </div>

                        <div class="col-12 col-md-6">
                            <label class="form-label" for="fecha_reserva">Fecha</label>
                            <input type="date" class="form-control" id="fecha_reserva" name="fecha_reserva"
                                   value="${fn:escapeXml(not empty reserva.fecha_reserva ? reserva.fecha_reserva : fechaSeleccionada)}" required>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="hora">Hora disponible</label>
                            <select class="form-select" id="hora" name="hora" required>
                                <option value="">Selecciona una hora</option>
                                <c:forEach var="f" items="${franjas}">
                                    <c:if test="${f.libre}">
                                        <option value="${fn:escapeXml(f.hora)}" ${f.hora == reserva.hora ? 'selected' : ''}>
                                            <c:out value="${f.hora}" />
                                        </option>
                                    </c:if>
                                </c:forEach>
                            </select>
                            <div id="horasAyuda" class="form-text">Las horas se consultan según el servicio y la fecha elegidos.</div>
                        </div>
                        <div class="col-12">
                            <label class="form-label" for="indicaciones">Indicaciones para el lavado <span class="text-muted small">(opcional)</span></label>
                            <textarea class="form-control" id="indicaciones" name="indicaciones" rows="2" maxlength="300"
                                      placeholder="Ej. Presta especial atención a los rines"><c:out value="${reserva.indicaciones}" /></textarea>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cerrar</button>
                    <button type="submit" class="btn btn-primary" id="btnGuardarReserva">
                        <i class="fa-solid fa-floppy-disk me-1"></i>Guardar reserva
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<c:if test="${abrirModal}">
    <span class="d-none" data-modal-autoabrir="modalReserva"></span>
</c:if>

<%-- Cancelar reserva --%>
<div class="modal fade" id="modalCancelar" tabindex="-1" aria-labelledby="modalCancelarTitulo" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <form method="post" action="${ctx}/cliente/reservas" data-confirmar="¿Confirmas la cancelación de esta reserva?"
                  data-confirmar-tipo="peligro" data-cargando>
                <div class="modal-header">
                    <h5 class="modal-title" id="modalCancelarTitulo">Cancelar reserva</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                    <input type="hidden" name="accion" value="cancelar">
                    <input type="hidden" name="id" value="0">
                    <p class="mb-0">La reserva quedará cancelada y ya no ocupará un horario. Esta acción no se puede deshacer.</p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Volver</button>
                    <button type="submit" class="btn btn-danger"><i class="fa-solid fa-xmark me-1"></i>Cancelar reserva</button>
                </div>
            </form>
        </div>
    </div>
</div>

<%-- Calificar servicio finalizado --%>
<div class="modal fade" id="modalCalificar" tabindex="-1" aria-labelledby="modalCalificarTitulo" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <form method="post" action="${ctx}/cliente/reservas" autocomplete="off" data-cargando novalidate>
                <div class="modal-header">
                    <h5 class="modal-title" id="modalCalificarTitulo">Calificar servicio</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                    <input type="hidden" name="accion" value="calificar">
                    <input type="hidden" name="id" value="0">

                    <div class="mb-3">
                        <label class="form-label" for="calificacion">Calificación</label>
                        <select class="form-select" id="calificacion" name="calificacion" min="1" max="5" required>
                            <option value="">Selecciona una puntuación</option>
                            <option value="1">1 — Deficiente</option>
                            <option value="2">2 — Regular</option>
                            <option value="3">3 — Aceptable</option>
                            <option value="4">4 — Bueno</option>
                            <option value="5">5 — Excelente</option>
                        </select>
                    </div>
                    <div class="mb-0">
                        <label class="form-label" for="comentario">Comentario <span class="text-muted small">(opcional)</span></label>
                        <textarea class="form-control" id="comentario" name="comentario" rows="3" maxlength="300"
                                  placeholder="Cuéntanos cómo fue el servicio"></textarea>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cerrar</button>
                    <button type="submit" class="btn btn-warning"><i class="fa-solid fa-star me-1"></i>Enviar calificación</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    (function () {
        var modal = document.getElementById("modalReserva");
        if (!modal) {
            return;
        }
        var titulo = document.getElementById("modalReservaTitulo");
        var btnGuardar = document.getElementById("btnGuardarReserva");
        var idEl = modal.querySelector('input[name="id"]');
        var accionEl = modal.querySelector('input[name="accion"]');
        var vehiculoEl = document.getElementById("id_vehiculo");
        var servicioEl = document.getElementById("id_servicio");
        var fechaEl = document.getElementById("fecha_reserva");
        var horaEl = document.getElementById("hora");
        var horasAyuda = document.getElementById("horasAyuda");
        var resumenPrecio = document.getElementById("resumenPrecio");
        var resumenDuracion = document.getElementById("resumenDuracion");
        var secuencia = 0;
        var horaPreseleccionada = "";
        var formatoMoneda = new Intl.NumberFormat("es-PE", {
            style: "currency", currency: "PEN", minimumFractionDigits: 2, maximumFractionDigits: 2
        });

        function hoyIso() {
            var hoy = new Date();
            return hoy.getFullYear() + "-"
                + String(hoy.getMonth() + 1).padStart(2, "0") + "-"
                + String(hoy.getDate()).padStart(2, "0");
        }

        // Precio y duración salen de los data-* generados con los getters reales del servicio.
        function actualizarResumen() {
            var opcion = servicioEl.options[servicioEl.selectedIndex];
            var precio = opcion ? opcion.getAttribute("data-precio") : null;
            var duracion = opcion ? opcion.getAttribute("data-duracion") : null;
            resumenPrecio.textContent = precio ? formatoMoneda.format(Number(precio)) : "Selecciona un servicio";
            resumenDuracion.textContent = duracion && Number(duracion) > 0 ? Number(duracion) + " min" : "—";
        }

        function cargarDisponibilidad() {
            var fecha = fechaEl.value;
            var idServicio = servicioEl.value;
            var horaDeseada = horaPreseleccionada || horaEl.value;

            if (!fecha || !idServicio) {
                horaEl.innerHTML = '<option value="">Selecciona una hora</option>';
                horasAyuda.textContent = "Elige fecha y servicio para ver los horarios libres.";
                return;
            }

            var params = new URLSearchParams();
            params.set("fecha", fecha);
            params.set("id_servicio", idServicio);
            params.set("id", idEl.value && idEl.value !== "0" ? idEl.value : "0");
            var actual = ++secuencia;

            fetch("${ctx}/cliente/disponibilidad?" + params.toString(), {
                headers: { "X-Requested-With": "fetch" }
            })
                .then(function (respuesta) {
                    if (!respuesta.ok) {
                        throw new Error("Error al consultar disponibilidad");
                    }
                    return respuesta.json();
                })
                .then(function (datos) {
                    if (actual !== secuencia) {
                        return;
                    }
                    var libres = (datos.franjas || []).filter(function (f) {
                        return f.libre;
                    });
                    horaEl.innerHTML = '<option value="">Selecciona una hora</option>';
                    libres.forEach(function (f) {
                        var opcion = document.createElement("option");
                        opcion.value = f.hora;
                        opcion.textContent = f.hora;
                        horaEl.appendChild(opcion);
                    });
                    if (horaDeseada && libres.some(function (f) { return f.hora === horaDeseada; })) {
                        horaEl.value = horaDeseada;
                    }
                    horaPreseleccionada = "";
                    horasAyuda.textContent = libres.length
                        ? libres.length + " horario(s) disponible(s) para la duración de este servicio."
                        : "No hay horarios libres para la fecha y el servicio elegidos.";
                })
                .catch(function () {
                    if (window.Alerta) {
                        window.Alerta.error("No se pudo consultar la disponibilidad. Inténtalo de nuevo.");
                    }
                });
        }

        document.querySelectorAll('[data-bs-target="#modalReserva"]').forEach(function (boton) {
            boton.addEventListener("click", function () {
                var esNuevo = !boton.dataset.id || boton.dataset.id === "0";
                // app.js ya copia data-hora al select, pero si esa hora no está entre las
                // opciones iniciales el navegador la descarta: la conservamos hasta que
                // llegue la respuesta de disponibilidad.
                horaPreseleccionada = boton.dataset.hora || "";
                if (titulo) {
                    titulo.textContent = esNuevo ? "Nueva reserva" : "Modificar reserva #" + boton.dataset.id;
                }
                if (btnGuardar) {
                    btnGuardar.innerHTML = esNuevo
                        ? '<i class="fa-solid fa-floppy-disk me-1"></i>Guardar reserva'
                        : '<i class="fa-solid fa-floppy-disk me-1"></i>Guardar cambios';
                }
            });
        });

        modal.addEventListener("shown.bs.modal", function () {
            var esNuevo = !idEl.value || idEl.value === "0";
            if (accionEl) {
                accionEl.value = esNuevo ? "crear" : "modificar";
            }
            if (esNuevo) {
                var hoy = hoyIso();
                fechaEl.min = hoy;
                if (!fechaEl.value || fechaEl.value < hoy) {
                    fechaEl.value = hoy;
                }
            } else {
                fechaEl.removeAttribute("min");
            }
            actualizarResumen();
            cargarDisponibilidad();
        });

        servicioEl.addEventListener("change", function () {
            actualizarResumen();
            cargarDisponibilidad();
        });
        fechaEl.addEventListener("change", cargarDisponibilidad);
    })();
</script>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
