<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="reportes" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<div class="page-header">
    <div>
        <h3 class="page-title">Reportes</h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${ctx}/dashboard">Inicio</a></li>
                <li class="breadcrumb-item active" aria-current="page">Reportes</li>
            </ol>
        </nav>
    </div>
    <div class="page-header-acciones">
        <a href="${ctx}/reservas" class="btn btn-outline-primary">
            <i class="fa-solid fa-calendar-check me-1"></i>Ver reservas
        </a>
    </div>
</div>

<div class="table-card mb-3">
    <div class="table-header">
        <span class="card-header-tabla"><i class="fa-solid fa-file-export text-primary me-2"></i>Exportar reportes</span>
        <span class="text-muted small">
            <i class="fa-solid fa-circle-info me-1"></i>Descarga los datos reales del sistema en el formato que necesites.
        </span>
    </div>
    <div class="card-body">
        <form method="get" action="${ctx}/reportes/exportar" class="row g-3 align-items-end">
            <div class="col-12 col-md-6 col-xl-3">
                <label class="form-label" for="tipoReporte">Tipo de reporte</label>
                <select class="form-select" id="tipoReporte" name="tipo" required>
                    <option value="reservas">Reservas</option>
                    <option value="clientes">Clientes</option>
                    <option value="vehiculos">Vehículos</option>
                    <option value="servicios">Servicios</option>
                    <option value="ingresos">Ingresos y montos</option>
                    <option value="historial">Historial de atención</option>
                </select>
            </div>
            <div class="col-12 col-md-6 col-xl-2">
                <label class="form-label" for="reporteDesde">Fecha inicial</label>
                <input type="date" class="form-control" id="reporteDesde" name="desde">
            </div>
            <div class="col-12 col-md-6 col-xl-2">
                <label class="form-label" for="reporteHasta">Fecha final</label>
                <input type="date" class="form-control" id="reporteHasta" name="hasta">
            </div>
            <div class="col-12 col-md-6 col-xl-3">
                <label class="form-label" for="reporteCliente">Cliente</label>
                <select class="form-select" id="reporteCliente" name="idCliente">
                    <option value="0">Todos los clientes</option>
                    <c:forEach var="cl" items="${clientes}">
                        <option value="${cl.id}">
                            <c:out value="${cl.nombreCompleto}" /> — <c:out value="${cl.dni}" />
                        </option>
                    </c:forEach>
                </select>
            </div>
            <div class="col-12 col-md-6 col-xl-2">
                <label class="form-label" for="reporteEstado">Estado reserva</label>
                <select class="form-select" id="reporteEstado" name="estado">
                    <option value="">Todos</option>
                    <option value="Pendiente">Pendiente</option>
                    <option value="Confirmada">Confirmada</option>
                    <option value="Cancelada">Cancelada</option>
                </select>
            </div>
            <div class="col-12 col-md-6 col-xl-3">
                <label class="form-label" for="reporteServicio">Servicio</label>
                <select class="form-select" id="reporteServicio" name="idServicio">
                    <option value="0">Todos los servicios</option>
                    <c:forEach var="s" items="${servicios}">
                        <option value="${s.id}"><c:out value="${s.nombre}" /></option>
                    </c:forEach>
                </select>
            </div>
            <div class="col-12">
                <div class="d-flex flex-wrap gap-2">
                    <button type="submit" name="formato" value="csv" class="btn btn-outline-primary">
                        <i class="fa-solid fa-file-csv me-1"></i>Descargar CSV
                    </button>
                    <button type="submit" name="formato" value="xlsx" class="btn btn-outline-success">
                        <i class="fa-solid fa-file-excel me-1"></i>Descargar Excel
                    </button>
                    <button type="submit" name="formato" value="pdf" class="btn btn-outline-danger">
                        <i class="fa-solid fa-file-pdf me-1"></i>Descargar PDF
                    </button>
                </div>
                <div class="form-text mt-2">
                    Los archivos incluyen el título WASHCONTROL, la fecha de generación y los filtros aplicados.
                    No contienen contraseñas ni hashes.
                </div>
            </div>
        </form>
    </div>
</div>

<div class="row g-3 mb-3">
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--primary h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-users fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${totalClientes}" /></div>
                    <div class="card-stat-etiqueta">Clientes activos</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--success h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-car-side fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${totalVehiculos}" /></div>
                    <div class="card-stat-etiqueta">Vehículos activos</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--info h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-spray-can fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${totalServicios}" /></div>
                    <div class="card-stat-etiqueta">Servicios activos</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--warning h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-calendar-check fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${totalReservas}" /></div>
                    <div class="card-stat-etiqueta">Reservas totales</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
</div>

<div class="row g-3 mb-3">
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--success h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-sack-dollar fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${ingresosTotalesTexto}" /></div>
                    <div class="card-stat-etiqueta">Ingresos confirmados</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--primary h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-money-bill-trend-up fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${ingresosHoyTexto}" /></div>
                    <div class="card-stat-etiqueta">Ingresos de hoy</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--info h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-chart-simple fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${ingresosSemanaTexto}" /></div>
                    <div class="card-stat-etiqueta">Últimos 7 días</div>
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
                    <div class="card-stat-etiqueta">Reservas pendientes</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
</div>

<div class="row g-3 mb-3">
    <div class="col-12 col-lg-5">
        <div class="table-card h-100">
            <div class="table-header">
                <span class="card-header-tabla"><i class="fa-solid fa-chart-pie text-primary me-2"></i>Reservas por estado</span>
            </div>
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead>
                    <tr><th>Estado</th><th class="text-end">Cantidad</th></tr>
                    </thead>
                    <tbody>
                    <tr>
                        <td><span class="badge badge-warning">Pendiente</span></td>
                        <td class="text-end fw-semibold"><c:out value="${reservasPendientes}" /></td>
                    </tr>
                    <tr>
                        <td><span class="badge badge-success">Confirmada</span></td>
                        <td class="text-end fw-semibold"><c:out value="${reservasConfirmadas}" /></td>
                    </tr>
                    <tr>
                        <td><span class="badge badge-danger">Cancelada</span></td>
                        <td class="text-end fw-semibold"><c:out value="${reservasCanceladas}" /></td>
                    </tr>
                    <tr class="table-light">
                        <td class="fw-semibold">Total</td>
                        <td class="text-end fw-bold"><c:out value="${reservasPendientes + reservasConfirmadas + reservasCanceladas}" /></td>
                    </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    <div class="col-12 col-lg-7">
        <div class="table-card h-100">
            <div class="table-header">
                <span class="card-header-tabla"><i class="fa-solid fa-ranking-star text-primary me-2"></i>Servicios más solicitados</span>
            </div>
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead>
                    <tr><th>Servicio</th><th class="text-end">Reservas</th><th class="text-end">Monto</th></tr>
                    </thead>
                    <tbody>
                    <c:forEach var="item" items="${topServicios}">
                        <tr>
                            <td class="fw-semibold"><c:out value="${item.nombre}" /></td>
                            <td class="text-end"><span class="badge badge-info"><c:out value="${item.cantidad}" /></span></td>
                            <td class="text-end fw-semibold"><c:out value="${item.montoTexto}" /></td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty topServicios}">
                        <tr>
                            <td colspan="3">
                                <div class="empty-state py-3">
                                    <i class="fa-solid fa-chart-simple"></i>
                                    <span class="empty-state-titulo">Aún no hay reservas</span>
                                    <span class="empty-state-texto">Los servicios aparecerán aquí cuando se registren reservas.</span>
                                </div>
                            </td>
                        </tr>
                    </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<div class="table-card">
    <div class="table-header">
        <span class="card-header-tabla"><i class="fa-solid fa-table-list text-primary me-2"></i>Detalle de reservas</span>
        <span class="text-muted small"><i class="fa-solid fa-circle-info me-1"></i>Historial completo registrado en el sistema.</span>
    </div>
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0 tabla-plantilla" id="tablaReportes">
            <thead>
            <tr>
                <th>N°</th>
                <th>Cliente</th>
                <th>Vehículo</th>
                <th>Servicio</th>
                <th>Fecha y hora</th>
                <th>Estado</th>
                <th class="text-end">Monto</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="r" items="${reservas}" varStatus="fila">
                <tr>
                    <td><c:out value="${fila.index + 1}" /></td>
                    <td><c:out value="${empty r.nombreCliente ? 'Cliente eliminado' : r.nombreCliente}" /></td>
                    <td>
                        <div class="fw-semibold"><c:out value="${empty r.placaVehiculo ? '—' : r.placaVehiculo}" /></div>
                        <div class="text-muted small"><c:out value="${r.descripcionVehiculo}" /></div>
                    </td>
                    <td><c:out value="${empty r.nombreServicio ? 'Servicio eliminado' : r.nombreServicio}" /></td>
                    <td><c:out value="${r.fechaHoraTexto}" /></td>
                    <td><span class="badge ${r.estadoClase}"><c:out value="${r.estado_reserva}" /></span></td>
                    <td class="text-end fw-semibold"><c:out value="${r.montoFormateado}" /></td>
                </tr>
            </c:forEach>
            <c:if test="${empty reservas}">
                <tr>
                    <td colspan="7">
                        <div class="empty-state">
                            <i class="fa-solid fa-chart-bar"></i>
                            <span class="empty-state-titulo">Todavía no hay datos</span>
                            <span class="empty-state-texto">Registra reservas para ver el detalle en este reporte.</span>
                        </div>
                    </td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<c:if test="${not empty reservas}">
    <script>
        function inicializarTablaReportes() {
            $("#tablaReportes").DataTable({
                language: DATATABLES_ES,
                pageLength: 10,
                lengthMenu: [10, 25, 50, 100],
                responsive: true,
                autoWidth: false,
                order: [],
                columnDefs: [
                    { orderable: false, targets: [0] },
                    { responsivePriority: 1, targets: 1 },
                    { responsivePriority: 2, targets: 4 },
                    { responsivePriority: 3, targets: 5 },
                    { responsivePriority: 4, targets: 6 },
                    { responsivePriority: 5, targets: 3 },
                    { responsivePriority: 6, targets: 2 },
                    { responsivePriority: 7, targets: 0 }
                ]
            });
        }

        if (document.readyState === "loading") {
            document.addEventListener("DOMContentLoaded", inicializarTablaReportes);
        } else {
            inicializarTablaReportes();
        }
    </script>
</c:if>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
