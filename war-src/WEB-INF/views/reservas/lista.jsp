<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="reservas" />
<c:set var="esNuevo" value="${reserva.id == 0}" />
<c:set var="estadoServicioSeleccionado" value="${empty reserva.estadoServicioTexto ? 'Reserva pendiente' : reserva.estadoServicioTexto}" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<div class="page-header">
    <div>
        <h3 class="page-title">Reservas</h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${ctx}/dashboard">Inicio</a></li>
                <li class="breadcrumb-item active" aria-current="page">Reservas</li>
            </ol>
        </nav>
    </div>
    <div class="page-header-acciones">
        <button type="button" class="btn btn-primary" id="btnNuevaReserva"
                data-bs-toggle="modal" data-bs-target="#modalReserva"
                data-id="0" data-id_cliente="" data-id_vehiculo="" data-id_servicio=""
                data-fecha_reserva="" data-hora="" data-estado_reserva="Pendiente" data-monto=""
                data-id_empleado="" data-estado_servicio="Reserva pendiente" data-indicaciones="">
            <i class="fa-solid fa-plus me-1"></i>Nueva reserva
        </button>
    </div>
</div>

<div class="row g-3 mb-3">
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--primary h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-calendar-check fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${totalReservas}" /></div>
                    <div class="card-stat-etiqueta">Reservas registradas</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--warning h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-hourglass-half fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${reservasPendientes}" /></div>
                    <div class="card-stat-etiqueta">Pendientes</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--success h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-circle-check fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${reservasConfirmadas}" /></div>
                    <div class="card-stat-etiqueta">Confirmadas</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--info h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-sack-dollar fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${ingresosTexto}" /></div>
                    <div class="card-stat-etiqueta">Ingresos confirmados</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
</div>

<div class="table-card">
    <div class="table-header">
        <span class="card-header-tabla"><i class="fa-solid fa-calendar-check text-primary me-2"></i>Agenda de reservas</span>
        <span class="text-muted small">
            <i class="fa-solid fa-circle-info me-1"></i>El monto vacío toma automáticamente el precio del servicio.
        </span>
    </div>
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0 tabla-plantilla" id="tablaReservas">
            <thead>
            <tr>
                <th>N°</th>
                <th>Cliente</th>
                <th>Vehículo</th>
                <th>Servicio</th>
                <th>Fecha y hora</th>
                <th>Estado</th>
                <th>Monto</th>
                <th class="text-end">Acción</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="r" items="${reservas}" varStatus="fila">
                <tr>
                    <td><c:out value="${fila.index + 1}" /></td>
                    <td>
                        <div class="fw-semibold"><c:out value="${empty r.nombreCliente ? 'Cliente eliminado' : r.nombreCliente}" /></div>
                        <div class="text-muted small">Reserva #<c:out value="${r.id}" /></div>
                    </td>
                    <td>
                        <div class="fw-semibold"><c:out value="${empty r.placaVehiculo ? '—' : r.placaVehiculo}" /></div>
                        <div class="text-muted small"><c:out value="${r.descripcionVehiculo}" /></div>
                    </td>
                    <td><c:out value="${empty r.nombreServicio ? 'Servicio eliminado' : r.nombreServicio}" /></td>
                    <td>
                        <div><i class="fa-regular fa-calendar me-1 text-muted"></i><c:out value="${r.fecha_reserva}" /></div>
                        <div class="text-muted small"><i class="fa-regular fa-clock me-1"></i><c:out value="${r.hora}" /></div>
                    </td>
                    <td><span class="badge ${r.estadoClase}"><c:out value="${r.estado_reserva}" /></span></td>
                    <td class="fw-semibold"><c:out value="${r.montoFormateado}" /></td>
                    <td class="text-end">
                        <div class="acciones-tabla">
                        <button type="button" class="btn btn-accion btn-accion-primary btn-editar-reserva"
                                data-bs-toggle="modal" data-bs-target="#modalReserva"
                                data-id="${r.id}"
                                data-id_cliente="${r.id_cliente}"
                                data-id_vehiculo="${r.id_vehiculo}"
                                data-id_servicio="${r.id_servicio}"
                                data-id_empleado="${r.id_empleado}"
                                data-fecha_reserva="${fn:escapeXml(r.fecha_reserva)}"
                                data-hora="${fn:escapeXml(r.hora)}"
                                data-estado_reserva="${fn:escapeXml(r.estado_reserva)}"
                                data-monto="${r.monto}"
                                data-estado_servicio="${fn:escapeXml(r.estadoServicioTexto)}"
                                data-indicaciones="${fn:escapeXml(r.indicaciones)}"
                                title="Editar reserva">
                            <i class="fa-solid fa-pen-to-square"></i>
                        </button>
                        <form method="post" action="${ctx}/reservas" class="d-inline"
                              data-confirmar="¿Eliminar la reserva #${r.id}?"
                              data-confirmar-tipo="peligro">
                            <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                            <input type="hidden" name="accion" value="eliminar">
                            <input type="hidden" name="id" value="${r.id}">
                            <button type="submit" class="btn btn-accion btn-accion-danger" title="Eliminar reserva">
                                <i class="fa-solid fa-trash"></i>
                            </button>
                        </form>
                        </div>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty reservas}">
                <tr>
                    <td colspan="8">
                        <div class="empty-state">
                            <i class="fa-solid fa-calendar-check"></i>
                            <span class="empty-state-titulo">No hay reservas registradas</span>
                            <span class="empty-state-texto">Agenda la primera reserva con el botón “Nueva reserva”.</span>
                        </div>
                    </td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<div class="modal fade" id="modalReserva" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <form method="post" action="${ctx}/reservas" autocomplete="off" data-cargando novalidate>
                <div class="modal-header">
                    <h5 class="modal-title" id="modalReservaTitulo">${esNuevo ? 'Nueva reserva' : 'Editar reserva'}</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                    <input type="hidden" name="accion" value="guardar">
                    <input type="hidden" name="id" value="${reserva.id}">

                    <div class="row g-3">
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="id_cliente">Cliente</label>
                            <select class="form-select" id="id_cliente" name="id_cliente" required>
                                <option value="">Selecciona un cliente</option>
                                <c:forEach var="cl" items="${clientes}">
                                    <option value="${cl.id}">
                                        <c:out value="${cl.nombreCompleto}" /> — <c:out value="${cl.dni}" />
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="id_vehiculo">Vehículo</label>
                            <select class="form-select" id="id_vehiculo" name="id_vehiculo" required>
                                <option value="">Selecciona un vehículo</option>
                                <c:forEach var="v" items="${vehiculos}">
                                    <option value="${v.id}">
                                        <c:out value="${v.placa}" /> · <c:out value="${v.descripcion}" />
                                        — <c:out value="${empty v.nombreCliente ? 'Sin cliente' : v.nombreCliente}" />
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="id_servicio">Servicio</label>
                            <select class="form-select" id="id_servicio" name="id_servicio" required>
                                <option value="">Selecciona un servicio</option>
                                <c:forEach var="s" items="${servicios}">
                                    <option value="${s.id}" data-precio="${fn:escapeXml(s.precio)}">
                                        <c:out value="${s.nombre}" /> (S/ <c:out value="${s.precio}" />)
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="id_empleado">Empleado asignado <span class="text-muted small">(opcional)</span></label>
                            <select class="form-select" id="id_empleado" name="id_empleado">
                                <option value="">Sin asignar</option>
                                <c:forEach var="emp" items="${empleados}">
                                    <option value="${emp.idUsuario}"><c:out value="${emp.nombreCompleto}" /></option>
                                </c:forEach>
                            </select>
                            <div class="form-text">Se usa para filtrar el calendario por empleado.</div>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="estado_reserva">Estado</label>
                            <select class="form-select" id="estado_reserva" name="estado_reserva">
                                <option value="Pendiente">Pendiente</option>
                                <option value="Confirmada">Confirmada</option>
                                <option value="Cancelada">Cancelada</option>
                            </select>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="estado_servicio">Estado de seguimiento</label>
                            <select class="form-select" id="estado_servicio" name="estado_servicio" required>
                                <c:forEach var="est" items="${estadosServicio}">
                                    <option value="${fn:escapeXml(est)}" ${est eq estadoServicioSeleccionado ? 'selected' : ''}><c:out value="${est}" /></option>
                                </c:forEach>
                            </select>
                            <div class="form-text">
                                Este estado es el que ve el cliente en su panel.
                                <span id="estadoServicioActual" class="d-block mt-1 fw-semibold"></span>
                            </div>
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="fecha_reserva">Fecha</label>
                            <input type="date" class="form-control" id="fecha_reserva" name="fecha_reserva" required>
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="hora">Hora</label>
                            <input type="time" class="form-control" id="hora" name="hora" required>
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="monto">Monto (S/)</label>
                            <input type="number" class="form-control" id="monto" name="monto"
                                   min="0.01" max="99999.99" step="0.01" placeholder="10.00"
                                   title="El monto debe ser un número mayor que cero, con hasta 2 decimales.">
                            <div class="form-text">Si lo dejas vacío se usa el precio del servicio.</div>
                        </div>
                        <div class="col-12">
                            <label class="form-label" for="indicaciones">Indicaciones para el lavado <span class="text-muted small">(opcional)</span></label>
                            <textarea class="form-control" id="indicaciones" name="indicaciones" rows="2" maxlength="500"
                                      placeholder="Indicaciones que el cliente quiere para su vehículo">${fn:escapeXml(reserva.indicaciones)}</textarea>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancelar</button>
                    <button type="submit" class="btn btn-primary">
                        <i class="fa-solid fa-floppy-disk me-1"></i>Guardar
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<c:if test="${abrirModal}">
    <span class="d-none" data-modal-autoabrir="modalReserva"></span>
</c:if>

<script>
    (function () {
        var tituloEl = document.getElementById("modalReservaTitulo");
        var btnNueva = document.getElementById("btnNuevaReserva");
        var servicioEl = document.getElementById("id_servicio");
        var montoEl = document.getElementById("monto");
        var estadoServicioEl = document.getElementById("estado_servicio");
        var estadoActualEl = document.getElementById("estadoServicioActual");

        if (btnNueva) {
            btnNueva.addEventListener("click", function () {
                tituloEl.textContent = "Nueva reserva";
                if (estadoActualEl) estadoActualEl.textContent = "";
            });
        }

        document.querySelectorAll(".btn-editar-reserva").forEach(function (boton) {
            boton.addEventListener("click", function () {
                tituloEl.textContent = "Editar reserva";
                var estado = boton.dataset.estado_servicio || "";
                if (estadoServicioEl && estado) {
                    estadoServicioEl.value = estado;
                }
                if (estadoActualEl) {
                    estadoActualEl.textContent = estado ? "Estado actual: " + estado : "";
                }
            });
        });

        if (estadoServicioEl && estadoActualEl) {
            estadoServicioEl.addEventListener("change", function () {
                if (estadoActualEl.textContent) {
                    estadoActualEl.textContent = "Nuevo estado: " + estadoServicioEl.value;
                }
            });
        }

        // Al elegir un servicio se propone su precio como monto.
        if (servicioEl && montoEl) {
            servicioEl.addEventListener("change", function () {
                var opcion = servicioEl.options[servicioEl.selectedIndex];
                var precio = opcion ? opcion.getAttribute("data-precio") : null;
                if (precio) {
                    montoEl.value = precio;
                }
            });
        }

        // Al abrir "Nueva reserva" se propone la fecha de hoy y se impide elegir fechas pasadas.
        // Al editar se permite conservar la fecha histórica de la reserva.
        var modalEl = document.getElementById("modalReserva");
        if (modalEl) {
            modalEl.addEventListener("shown.bs.modal", function () {
                var idEl = modalEl.querySelector('input[name="id"]');
                var fechaEl = document.getElementById("fecha_reserva");
                if (!idEl || !fechaEl) {
                    return;
                }
                var hoy = new Date();
                var mes = String(hoy.getMonth() + 1).padStart(2, "0");
                var dia = String(hoy.getDate()).padStart(2, "0");
                var hoyIso = hoy.getFullYear() + "-" + mes + "-" + dia;

                if (idEl.value === "0") {
                    fechaEl.min = hoyIso;
                    if (!fechaEl.value) {
                        fechaEl.value = hoyIso;
                    }
                } else {
                    fechaEl.removeAttribute("min");
                }
            });
        }
    })();
</script>

<c:if test="${not empty reservas}">
    <script>
        function inicializarTablaReservas() {
            $("#tablaReservas").DataTable({
                language: DATATABLES_ES,
                pageLength: 10,
                lengthMenu: [10, 25, 50, 100],
                responsive: true,
                autoWidth: false,
                columnDefs: [
                    { orderable: false, targets: [0, 7] },
                    { responsivePriority: 1, targets: 1 },
                    { responsivePriority: 1, targets: 7 },
                    { responsivePriority: 2, targets: 4 },
                    { responsivePriority: 2, targets: 5 },
                    { responsivePriority: 3, targets: 6 },
                    { responsivePriority: 4, targets: 3 },
                    { responsivePriority: 5, targets: 2 },
                    { responsivePriority: 6, targets: 0 }
                ]
            });
        }

        if (document.readyState === "loading") {
            document.addEventListener("DOMContentLoaded", inicializarTablaReservas);
        } else {
            inicializarTablaReservas();
        }
    </script>
</c:if>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
