<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="mi-panel" />
<%@ include file="/WEB-INF/views/layout/menu-cliente.jspf" %>

<div class="page-header">
    <div>
        <h3 class="page-title">Mi panel</h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${ctx}/mi-panel">Inicio</a></li>
                <li class="breadcrumb-item active" aria-current="page">Mi panel</li>
            </ol>
        </nav>
    </div>
    <div class="page-header-acciones">
        <a href="${ctx}/cliente/reservas" class="btn btn-primary">
            <i class="fa-solid fa-calendar-check me-1"></i>Nueva reserva
        </a>
    </div>
</div>

<%-- La navegación SPA no reemplaza el sidebar: si venimos de una página admin, recargamos
     una vez para que se monte el menú de cliente. No se ejecuta en el menú cliente normal. --%>
<script>
    (function () {
        var sidebar = document.querySelector(".sidebar");
        if (sidebar && sidebar.querySelector('a[href$="/dashboard"], a[href$="/usuarios"]')) {
            window.location.reload();
        }
    })();
</script>

<div class="dashboard-hero mb-3">
    <div class="dashboard-hero-texto">
        <span class="dashboard-hero-saludo"><i class="fa-solid fa-hand-wave me-1"></i>Hola</span>
        <h2 class="dashboard-hero-titulo">
            <c:out value="${empty cliente.nombres ? 'Bienvenido' : cliente.nombres}" />
            <c:out value="${cliente.apellidos}" />
        </h2>
        <p class="dashboard-hero-fecha"><i class="fa-solid fa-envelope me-1"></i><c:out value="${cliente.email}" /></p>
        <div class="dashboard-hero-acciones">
            <a href="${ctx}/cliente/vehiculos" class="btn btn-light btn-sm">
                <i class="fa-solid fa-car-side me-1"></i>Administrar mis vehículos
            </a>
            <a href="${ctx}/cliente/perfil" class="btn btn-outline-light btn-sm">
                <i class="fa-solid fa-id-card me-1"></i>Actualizar mis datos
            </a>
        </div>
    </div>
    <div class="dashboard-hero-datos">
        <div class="hero-dato">
            <span class="hero-dato-valor"><c:out value="${sinLeer}" /></span>
            <span class="hero-dato-etiqueta">Sin leer</span>
        </div>
        <div class="hero-dato">
            <span class="hero-dato-valor"><c:out value="${reservasActivas}" /></span>
            <span class="hero-dato-etiqueta">Reservas activas</span>
        </div>
        <div class="hero-dato">
            <span class="hero-dato-valor"><c:out value="${reservasFinalizadas}" /></span>
            <span class="hero-dato-etiqueta">Finalizadas</span>
        </div>
    </div>
</div>

<div class="row g-3 mb-3">
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--primary h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-car-side fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${fn:length(vehiculos)}" /></div>
                    <div class="card-stat-etiqueta">Mis vehículos</div>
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
                    <div class="card-stat-valor"><c:out value="${reservasActivas}" /></div>
                    <div class="card-stat-etiqueta">Reservas activas</div>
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
                    <div class="card-stat-valor"><c:out value="${reservasFinalizadas}" /></div>
                    <div class="card-stat-etiqueta">Reservas finalizadas</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--info h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-bell fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${sinLeer}" /></div>
                    <div class="card-stat-etiqueta">Notificaciones sin leer</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
</div>

<div class="row g-3 mb-3">
    <div class="col-12 col-xl-8">
        <div class="card h-100">
            <div class="card-header d-flex align-items-center justify-content-between">
                <span class="card-header-tabla"><i class="fa-solid fa-calendar-day text-primary me-2"></i>Tu próxima reserva</span>
                <a href="${ctx}/cliente/reservas" class="btn btn-sm btn-outline-primary">Ver todas</a>
            </div>
            <div class="card-body">
                <c:choose>
                    <c:when test="${empty proximaReserva}">
                        <div class="empty-state py-4">
                            <i class="fa-solid fa-calendar-check"></i>
                            <span class="empty-state-titulo">No tienes reservas programadas</span>
                            <span class="empty-state-texto">Elige un servicio y una hora para agendar tu próxima visita.</span>
                            <a href="${ctx}/cliente/reservas" class="btn btn-sm btn-primary mt-2">
                                <i class="fa-solid fa-plus me-1"></i>Agendar servicio
                            </a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="d-flex flex-column flex-sm-row gap-3 align-items-sm-center">
                            <div class="flex-shrink-0 text-center rounded bg-light p-3" style="min-width:96px;">
                                <i class="fa-solid fa-calendar-check fa-2x text-primary"></i>
                                <div class="small text-muted mt-1"><c:out value="${proximaReserva.fecha_reserva}" /></div>
                            </div>
                            <div class="flex-grow-1">
                                <div class="d-flex flex-wrap align-items-center gap-2">
                                    <h5 class="mb-0"><c:out value="${proximaReserva.nombreServicio}" /></h5>
                                    <span class="badge ${proximaReserva.estadoClase}"><c:out value="${proximaReserva.estadoServicioTexto}" /></span>
                                </div>
                                <div class="text-muted small mt-1">
                                    <i class="fa-regular fa-clock me-1"></i><c:out value="${proximaReserva.hora}" />
                                    <span class="mx-1">·</span>
                                    <i class="fa-solid fa-car-side me-1"></i><c:out value="${proximaReserva.placaVehiculo}" />
                                    <c:if test="${not empty proximaReserva.descripcionVehiculo}">
                                        <span class="mx-1">·</span><c:out value="${proximaReserva.descripcionVehiculo}" />
                                    </c:if>
                                </div>
                                <c:if test="${not empty proximaReserva.indicaciones}">
                                    <div class="small mt-2"><strong>Indicaciones:</strong> <c:out value="${proximaReserva.indicaciones}" /></div>
                                </c:if>
                            </div>
                            <div class="text-sm-end flex-shrink-0">
                                <div class="fw-semibold fs-5"><c:out value="${proximaReserva.montoFormateado}" /></div>
                                <a href="${ctx}/cliente/reservas" class="btn btn-sm btn-outline-primary mt-1">
                                    <i class="fa-solid fa-arrow-right me-1"></i>Ver seguimiento
                                </a>
                            </div>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <div class="col-12 col-xl-4">
        <div class="card h-100">
            <div class="card-header">
                <span class="card-header-tabla"><i class="fa-solid fa-bolt text-primary me-2"></i>Accesos rápidos</span>
            </div>
            <div class="card-body">
                <div class="accesos-grid">
                    <a href="${ctx}/cliente/reservas" class="acceso-rapido acceso-rapido--primary">
                        <i class="fa-solid fa-calendar-check"></i><span>Reservar</span>
                    </a>
                    <a href="${ctx}/cliente/vehiculos" class="acceso-rapido acceso-rapido--info">
                        <i class="fa-solid fa-car-side"></i><span>Vehículos</span>
                    </a>
                    <a href="${ctx}/cliente/notificaciones" class="acceso-rapido acceso-rapido--warning">
                        <i class="fa-solid fa-bell"></i><span>Avisos</span>
                    </a>
                    <a href="${ctx}/cliente/perfil" class="acceso-rapido acceso-rapido--success">
                        <i class="fa-solid fa-user-pen"></i><span>Mi perfil</span>
                    </a>
                </div>
            </div>
            <div class="card-footer bg-transparent">
                <div class="d-flex justify-content-between small text-muted">
                    <span>Datos de contacto</span>
                    <a href="${ctx}/cliente/perfil">Editar</a>
                </div>
                <div class="d-flex justify-content-between small text-muted mt-1">
                    <span>Teléfono</span>
                    <span class="fw-semibold text-body"><c:out value="${empty cliente.telefono ? '—' : cliente.telefono}" /></span>
                </div>
                <div class="d-flex justify-content-between small text-muted mt-1">
                    <span>DNI</span>
                    <span class="fw-semibold text-body"><c:out value="${cliente.dni}" /></span>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="row g-3 mb-3">
    <div class="col-12 col-xl-7">
        <div class="card h-100">
            <div class="card-header d-flex align-items-center justify-content-between">
                <span class="card-header-tabla"><i class="fa-solid fa-car-side text-primary me-2"></i>Mis vehículos</span>
                <a href="${ctx}/cliente/vehiculos" class="btn btn-sm btn-outline-primary">Gestionar</a>
            </div>
            <div class="card-body p-0">
                <c:choose>
                    <c:when test="${empty vehiculos}">
                        <div class="empty-state py-4">
                            <i class="fa-solid fa-car-side"></i>
                            <span class="empty-state-titulo">Aún no registras vehículos</span>
                            <span class="empty-state-texto">Regístralos para poder agendar servicios.</span>
                            <a href="${ctx}/cliente/vehiculos" class="btn btn-sm btn-primary mt-2">
                                <i class="fa-solid fa-plus me-1"></i>Nuevo vehículo
                            </a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="table-responsive">
                            <table class="table table-hover align-middle mb-0">
                                <thead>
                                <tr>
                                    <th>Vehículo</th>
                                    <th>Placa</th>
                                    <th>Tipo</th>
                                    <th>Año</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach var="v" items="${vehiculos}" varStatus="fila">
                                    <c:if test="${fila.index lt 5}">
                                        <tr>
                                            <td>
                                                <div class="d-flex align-items-center gap-2">
                                                    <c:choose>
                                                        <c:when test="${not empty v.foto}">
                                                            <img src="${ctx}/archivos?nombre=${fn:escapeXml(v.foto)}"
                                                                 width="42" height="42" class="rounded object-fit-cover" alt="Foto de ${fn:escapeXml(v.placa)}" loading="lazy">
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="rounded d-inline-flex align-items-center justify-content-center bg-light text-secondary" style="width:42px;height:42px;">
                                                                <i class="fa-solid fa-car-side"></i>
                                                            </span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                    <div>
                                                        <div class="fw-semibold"><c:out value="${v.descripcion}" /></div>
                                                        <div class="text-muted small"><c:out value="${v.color}" /></div>
                                                    </div>
                                                </div>
                                            </td>
                                            <td><span class="badge badge-info"><c:out value="${v.placa}" /></span></td>
                                            <td><c:out value="${empty v.tipo ? '—' : v.tipo}" /></td>
                                            <td><c:out value="${v.anio}" /></td>
                                        </tr>
                                    </c:if>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <div class="col-12 col-xl-5">
        <div class="card h-100">
            <div class="card-header d-flex align-items-center justify-content-between">
                <span class="card-header-tabla"><i class="fa-solid fa-clock-rotate-left text-primary me-2"></i>Reservas recientes</span>
                <a href="${ctx}/cliente/reservas" class="btn btn-sm btn-outline-primary">Ver todas</a>
            </div>
            <div class="card-body p-0">
                <c:choose>
                    <c:when test="${empty reservas}">
                        <div class="empty-state py-4">
                            <i class="fa-solid fa-calendar-check"></i>
                            <span class="empty-state-titulo">Todavía no tienes reservas</span>
                            <span class="empty-state-texto">Agenda tu primer servicio desde “Nueva reserva”.</span>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <ul class="list-group list-group-flush">
                            <c:forEach var="r" items="${reservas}" varStatus="fila">
                                <c:if test="${fila.index lt 5}">
                                    <li class="list-group-item d-flex justify-content-between gap-2 align-items-center">
                                        <div class="min-w-0">
                                            <div class="fw-semibold text-truncate"><c:out value="${r.nombreServicio}" /></div>
                                            <div class="small text-muted">
                                                <c:out value="${r.fechaHoraTexto}" />
                                                <c:if test="${not empty r.placaVehiculo}"> · <c:out value="${r.placaVehiculo}" /></c:if>
                                            </div>
                                        </div>
                                        <div class="text-end flex-shrink-0">
                                            <span class="badge ${r.estadoClase}"><c:out value="${r.estadoServicioTexto}" /></span>
                                            <div class="small fw-semibold mt-1"><c:out value="${r.montoFormateado}" /></div>
                                        </div>
                                    </li>
                                </c:if>
                            </c:forEach>
                        </ul>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</div>

<div class="card">
    <div class="card-header d-flex align-items-center justify-content-between">
        <span class="card-header-tabla"><i class="fa-solid fa-bell text-primary me-2"></i>Notificaciones</span>
        <div class="d-flex align-items-center gap-2">
            <c:if test="${sinLeer > 0}">
                <form method="post" action="${ctx}/cliente/notificaciones" class="d-inline">
                    <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                    <input type="hidden" name="accion" value="leer_todas">
                    <button type="submit" class="btn btn-sm btn-outline-primary">
                        <i class="fa-solid fa-check-double me-1"></i>Marcar todas como leídas
                    </button>
                </form>
            </c:if>
            <a href="${ctx}/cliente/notificaciones" class="btn btn-sm btn-outline-secondary">Ver todas</a>
        </div>
    </div>
    <div class="card-body p-0">
        <c:choose>
            <c:when test="${empty notificaciones}">
                <div class="empty-state py-4">
                    <i class="fa-solid fa-bell-slash"></i>
                    <span class="empty-state-titulo">Sin notificaciones</span>
                    <span class="empty-state-texto">Cuando haya novedades sobre tus reservas las verás aquí.</span>
                </div>
            </c:when>
            <c:otherwise>
                <ul class="list-group list-group-flush">
                    <c:forEach var="n" items="${notificaciones}" varStatus="fila">
                        <c:if test="${fila.index lt 5}">
                            <li class="list-group-item d-flex gap-3 align-items-start">
                                <span class="flex-shrink-0 mt-1 text-${n.leido ? 'secondary' : 'primary'}">
                                    <i class="fa-solid ${n.icono}"></i>
                                </span>
                                <div class="flex-grow-1 min-w-0">
                                    <div class="fw-semibold">
                                        <c:out value="${n.titulo}" />
                                        <c:if test="${not n.leido}"><span class="badge badge-primary ms-1">Nueva</span></c:if>
                                    </div>
                                    <div class="small text-muted"><c:out value="${n.mensaje}" /></div>
                                    <div class="small text-muted mt-1"><i class="fa-regular fa-clock me-1"></i><c:out value="${n.fechaTexto}" /></div>
                                </div>
                            </li>
                        </c:if>
                    </c:forEach>
                </ul>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
