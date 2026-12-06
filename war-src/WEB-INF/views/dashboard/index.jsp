<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="dashboard" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<div class="page-header">
    <div>
        <h3 class="page-title">Inicio</h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${ctx}/dashboard">Inicio</a></li>
                <li class="breadcrumb-item active" aria-current="page">Dashboard</li>
            </ol>
        </nav>
    </div>
    <div class="page-header-acciones">
        <a href="${ctx}/reportes" class="btn btn-outline-secondary">
            <i class="fa-solid fa-chart-bar me-1"></i>Reportes
        </a>
        <a href="${ctx}/reservas?nueva=1" class="btn btn-primary">
            <i class="fa-solid fa-plus me-1"></i>Nueva reserva
        </a>
    </div>
</div>

<%-- Bienvenida con el pulso del dia --%>
<div class="dashboard-hero mb-3">
    <div class="dashboard-hero-texto">
        <span class="dashboard-hero-saludo">
            <i class="fa-solid fa-wand-magic-sparkles me-1"></i><c:out value="${saludo}" /><c:if test="${not empty nombrePila}">, <c:out value="${nombrePila}" /></c:if>
        </span>
        <h2 class="dashboard-hero-titulo">Así va tu carwash hoy</h2>
        <p class="dashboard-hero-fecha"><c:out value="${hoyTexto}" /> · <c:out value="${horaActual}" /></p>
        <div class="dashboard-hero-acciones">
            <a href="${ctx}/reservas?nueva=1" class="btn btn-light btn-sm">
                <i class="fa-solid fa-calendar-check me-1"></i>Agendar servicio
            </a>
            <a href="${ctx}/clientes?nueva=1" class="btn btn-outline-light btn-sm">
                <i class="fa-solid fa-users me-1"></i>Registrar cliente
            </a>
        </div>
    </div>
    <div class="dashboard-hero-datos">
        <div class="hero-dato">
            <span class="hero-dato-valor"><c:out value="${reservasHoy}" /></span>
            <span class="hero-dato-etiqueta">Reservas hoy</span>
        </div>
        <div class="hero-dato">
            <span class="hero-dato-valor"><c:out value="${ingresosHoyTexto}" /></span>
            <span class="hero-dato-etiqueta">Ingresos hoy</span>
        </div>
        <div class="hero-dato">
            <span class="hero-dato-valor"><c:out value="${ocupacionMes}" />%</span>
            <span class="hero-dato-etiqueta">Ocupación del mes</span>
        </div>
    </div>
</div>

<%-- Tarjetas superiores: el pulso operativo del dia y del mes --%>
<div class="row g-3 mb-3">
    <div class="col-12 col-sm-6 col-md-4 col-xl-2">
        <div class="card card-stat card-stat--primary h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-calendar-day fs-5"></i></span>
                <div>
                    <div class="card-stat-valor" data-contador="${reservasHoy}" data-formato="entero"><c:out value="${reservasHoy}" /></div>
                    <div class="card-stat-etiqueta">Reservas para hoy</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-md-4 col-xl-2">
        <div class="card card-stat card-stat--warning h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-hourglass-half fs-5"></i></span>
                <div>
                    <div class="card-stat-valor" data-contador="${reservasPendientes}" data-formato="entero"><c:out value="${reservasPendientes}" /></div>
                    <div class="card-stat-etiqueta">Reservas pendientes</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-md-4 col-xl-2">
        <div class="card card-stat card-stat--info h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-car-side fs-5"></i></span>
                <div>
                    <div class="card-stat-valor" data-contador="${vehiculosAtendidosHoy}" data-formato="entero"><c:out value="${vehiculosAtendidosHoy}" /></div>
                    <div class="card-stat-etiqueta">Vehículos atendidos hoy</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-md-4 col-xl-2">
        <div class="card card-stat card-stat--success h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-user-plus fs-5"></i></span>
                <div>
                    <div class="card-stat-valor" data-contador="${clientesNuevosMes}" data-formato="entero"><c:out value="${clientesNuevosMes}" /></div>
                    <div class="card-stat-etiqueta">Clientes nuevos este mes</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-md-4 col-xl-2">
        <div class="card card-stat card-stat--success h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-money-bill-wave fs-5"></i></span>
                <div>
                    <div class="card-stat-valor" data-contador="${ingresosHoyValor}" data-formato="moneda"><c:out value="${ingresosHoyTexto}" /></div>
                    <div class="card-stat-etiqueta">Ingresos del día</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-md-4 col-xl-2">
        <div class="card card-stat card-stat--info h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-sack-dollar fs-5"></i></span>
                <div>
                    <div class="card-stat-valor" data-contador="${ingresosMesValor}" data-formato="moneda"><c:out value="${ingresosMesTexto}" /></div>
                    <div class="card-stat-etiqueta">Ingresos del mes</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
</div>

<%-- Accesos rápidos: las acciones que más usa el administrador --%>
<div class="dashboard-acciones-rapidas mb-3">
    <a href="${ctx}/reservas?nueva=1" class="dashboard-accion dashboard-accion--primary">
        <i class="fa-solid fa-calendar-plus"></i><span>Nueva reserva</span>
    </a>
    <a href="${ctx}/clientes?nueva=1" class="dashboard-accion dashboard-accion--success">
        <i class="fa-solid fa-user-plus"></i><span>Nuevo cliente</span>
    </a>
    <a href="${ctx}/vehiculos?nuevo=1" class="dashboard-accion dashboard-accion--info">
        <i class="fa-solid fa-car-side"></i><span>Registrar vehículo</span>
    </a>
    <a href="${ctx}/reservas" class="dashboard-accion dashboard-accion--warning"
       title="Selecciona la reserva y confirma su estado para registrar el pago">
        <i class="fa-solid fa-money-check-dollar"></i><span>Registrar pago</span>
    </a>
</div>

<%-- Calendario central + panel lateral --%>
<div class="row g-3 mb-3">
    <div class="col-12 col-xxl-8">
        <div class="card dashboard-calendario h-100" id="dashboardCalendario"
             data-endpoint="${ctx}/dashboard/api/calendario"
             data-ctx="${ctx}"
             data-mes="${mesActual}"
             data-fecha="${hoyIso}"
             data-hoy="${hoyIso}"
             data-vista="mes"
             data-umbral="${umbralAlerta}">
            <div class="card-header dashboard-calendario-header">
                <div>
                    <span class="card-header-tabla"><i class="fa-regular fa-calendar-days text-primary me-2"></i>Calendario de reservas</span>
                    <div class="small text-muted mt-1">Reservas del mes visible · se actualiza automáticamente</div>
                </div>
                <div class="btn-group cal-vistas" role="group" aria-label="Vista del calendario">
                    <button type="button" class="btn btn-sm btn-outline-primary" data-vista="dia">Día</button>
                    <button type="button" class="btn btn-sm btn-outline-primary" data-vista="semana">Semana</button>
                    <button type="button" class="btn btn-sm btn-primary active" data-vista="mes">Mes</button>
                </div>
            </div>
            <div class="card-body">
                <div class="cal-toolbar">
                    <div class="cal-navegacion">
                        <button type="button" class="btn btn-sm btn-light" id="calPrev" aria-label="Periodo anterior">
                            <i class="fa-solid fa-chevron-left"></i>
                        </button>
                        <button type="button" class="btn btn-sm btn-outline-secondary" id="calHoy">Hoy</button>
                        <button type="button" class="btn btn-sm btn-light" id="calNext" aria-label="Periodo siguiente">
                            <i class="fa-solid fa-chevron-right"></i>
                        </button>
                        <h4 class="cal-titulo-mes" id="calTitulo"><c:out value="${mesTexto}" /></h4>
                    </div>
                    <div class="cal-filtros">
                        <div class="cal-buscador">
                            <i class="fa-solid fa-magnifying-glass" aria-hidden="true"></i>
                            <input type="search" id="calBuscar" placeholder="Buscar cliente o placa…" aria-label="Buscar reserva por cliente o placa">
                        </div>
                        <select id="calEstado" class="form-select form-select-sm" aria-label="Filtrar por estado">
                            <option value="">Todos los estados</option>
                            <option value="Pendiente">Pendiente</option>
                            <option value="En proceso">En proceso</option>
                            <option value="Finalizado">Finalizado</option>
                            <option value="Cancelado">Cancelado</option>
                        </select>
                        <select id="calServicio" class="form-select form-select-sm" aria-label="Filtrar por servicio">
                            <option value="">Todos los servicios</option>
                            <c:forEach var="s" items="${serviciosCalendario}">
                                <option value="${s.id}"><c:out value="${s.nombre}" /></option>
                            </c:forEach>
                        </select>
                        <select id="calEmpleado" class="form-select form-select-sm" aria-label="Filtrar por empleado">
                            <option value="">Todos los empleados</option>
                            <c:forEach var="emp" items="${empleadosCalendario}">
                                <option value="${emp.idUsuario}"><c:out value="${emp.nombreCompleto}" /></option>
                            </c:forEach>
                        </select>
                    </div>
                </div>

                <div class="cal-resumen" id="calResumen" aria-live="polite"></div>
                <div class="cal-alerta" id="calAlerta" role="status" hidden></div>
                <div class="cal-cargando" id="calCargando" hidden>
                    <span class="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span>
                    Cargando calendario…
                </div>

                <div id="calGrid" class="cal-grid" aria-live="polite"></div>
                <div class="cal-lista-contenedor" id="calLista"></div>
            </div>
        </div>
    </div>

    <div class="col-12 col-xxl-4">
        <div class="d-flex flex-column gap-3 h-100">
            <div class="card">
                <div class="card-header d-flex align-items-center justify-content-between">
                    <span class="card-header-tabla"><i class="fa-regular fa-clock text-primary me-2"></i>Próximas reservas</span>
                    <a href="${ctx}/reservas" class="btn btn-sm btn-outline-primary">Ver agenda</a>
                </div>
                <div class="card-body p-0">
                    <c:choose>
                        <c:when test="${empty proximasReservas}">
                            <div class="empty-state py-4">
                                <i class="fa-solid fa-mug-hot"></i>
                                <span class="empty-state-titulo">Sin reservas próximas</span>
                                <span class="empty-state-texto">Agenda la siguiente cita de un cliente.</span>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <ul class="agenda-lista agenda-lista--compacta">
                                <c:forEach var="r" items="${proximasReservas}">
                                    <li class="agenda-item">
                                        <span class="agenda-hora"><c:out value="${r.hora}" /></span>
                                        <div class="agenda-detalle">
                                            <span class="agenda-cliente"><c:out value="${empty r.nombreCliente ? 'Cliente eliminado' : r.nombreCliente}" /></span>
                                            <span class="agenda-servicio">
                                                <c:out value="${r.fechaCortaTexto}" /> · <c:out value="${empty r.nombreServicio ? 'Servicio eliminado' : r.nombreServicio}" />
                                                <c:if test="${not empty r.placaVehiculo}"> · <c:out value="${r.placaVehiculo}" /></c:if>
                                            </span>
                                        </div>
                                        <span class="cal-badge cal-badge--${r.estadoCalendarioClase}"><c:out value="${r.estadoCalendario}" /></span>
                                    </li>
                                </c:forEach>
                            </ul>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

            <div class="card">
                <div class="card-header d-flex align-items-center justify-content-between">
                    <span class="card-header-tabla"><i class="fa-solid fa-user-plus text-primary me-2"></i>Clientes nuevos</span>
                    <a href="${ctx}/clientes" class="btn btn-sm btn-outline-primary">Ver todos</a>
                </div>
                <div class="card-body p-0">
                    <c:choose>
                        <c:when test="${empty clientesNuevos}">
                            <div class="empty-state py-4">
                                <i class="fa-solid fa-users"></i>
                                <span class="empty-state-titulo">Aún no hay clientes</span>
                                <span class="empty-state-texto">Los últimos registros aparecerán aquí.</span>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <ul class="clientes-nuevos-lista">
                                <c:forEach var="c" items="${clientesNuevos}">
                                    <li class="cliente-nuevo-item">
                                        <span class="cliente-avatar"><c:out value="${fn:toUpperCase(fn:substring(c.nombres, 0, 1))}" /></span>
                                        <div class="cliente-nuevo-datos">
                                            <span class="cliente-nuevo-nombre"><c:out value="${c.nombreCompleto}" /></span>
                                            <span class="cliente-nuevo-fecha"><c:out value="${c.fechaTexto}" /></span>
                                        </div>
                                        <i class="fa-solid fa-circle-check text-success small" title="Cliente activo"></i>
                                    </li>
                                </c:forEach>
                            </ul>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

            <div class="card flex-grow-1">
                <div class="card-header">
                    <span class="card-header-tabla"><i class="fa-solid fa-wave-square text-primary me-2"></i>Actividad reciente</span>
                </div>
                <div class="card-body">
                    <c:choose>
                        <c:when test="${empty actividadReciente}">
                            <div class="empty-state py-4">
                                <i class="fa-solid fa-clock-rotate-left"></i>
                                <span class="empty-state-titulo">Sin actividad todavía</span>
                                <span class="empty-state-texto">Las acciones del sistema se registrarán aquí.</span>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <ul class="actividad-lista">
                                <c:forEach var="a" items="${actividadReciente}">
                                    <li class="actividad-item">
                                        <span class="actividad-icono actividad-icono--${a.clase}"><i class="fa-solid ${a.icono}"></i></span>
                                        <div class="actividad-detalle">
                                            <span class="actividad-titulo"><c:out value="${a.titulo}" /></span>
                                            <span class="actividad-texto"><c:out value="${a.detalle}" /></span>
                                            <span class="actividad-fecha"><c:out value="${a.fechaTexto}" /></span>
                                        </div>
                                    </li>
                                </c:forEach>
                            </ul>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>

<%-- Gráficos mensuales + ocupación --%>
<div class="row g-3 mb-3">
    <div class="col-12 col-xl-7">
        <div class="card h-100">
            <div class="card-header d-flex flex-wrap align-items-center justify-content-between gap-2">
                <div>
                    <span class="card-header-tabla"><i class="fa-solid fa-chart-column text-primary me-2"></i>Reservas por mes</span>
                    <div class="small text-muted mt-1">Comparativo del año <c:out value="${fn:substring(mesActual, 0, 4)}" /></div>
                </div>
                <div class="d-flex align-items-center gap-3">
                    <span class="badge badge-primary"><c:out value="${totalAnio}" /> reservas</span>
                    <span class="text-success fw-semibold small"><c:out value="${ingresosAnioTexto}" /></span>
                </div>
            </div>
            <div class="card-body">
                <div class="grafico-barras grafico-barras--mensual" role="img" aria-label="Reservas por mes del año">
                    <c:forEach var="m" items="${serieMensual}">
                        <div class="grafico-columna" title="${m.etiqueta}: ${m.total} reservas · ${m.ingresosTexto}">
                            <span class="grafico-valor"><c:out value="${m.total}" /></span>
                            <div class="grafico-pista">
                                <span class="grafico-barra" style="--altura: ${m.altura}%"></span>
                            </div>
                            <span class="grafico-etiqueta"><c:out value="${m.etiqueta}" /></span>
                        </div>
                    </c:forEach>
                    <c:if test="${empty serieMensual}">
                        <div class="empty-state py-4 w-100">
                            <i class="fa-solid fa-chart-simple"></i>
                            <span class="empty-state-titulo">Sin datos todavía</span>
                            <span class="empty-state-texto">Registra reservas para ver el comparativo mensual.</span>
                        </div>
                    </c:if>
                </div>
            </div>
            <div class="card-footer bg-transparent d-flex flex-wrap justify-content-between gap-2 small text-muted">
                <span><i class="fa-solid fa-calculator me-1"></i>Promedio mensual: <strong class="text-body"><c:out value="${promedioMes}" /></strong></span>
                <span><i class="fa-solid fa-calendar-check me-1 text-primary"></i>Mes actual: <strong class="text-body"><c:out value="${reservasMes}" /> reservas</strong></span>
            </div>
        </div>
    </div>

    <div class="col-12 col-xl-5">
        <div class="card mb-3">
            <div class="card-header">
                <span class="card-header-tabla"><i class="fa-solid fa-money-bill-trend-up text-success me-2"></i>Ingresos mensuales</span>
            </div>
            <div class="card-body">
                <div class="grafico-barras grafico-barras--mensual grafico-barras--ingresos" role="img" aria-label="Ingresos mensuales del año">
                    <c:forEach var="m" items="${serieMensual}">
                        <div class="grafico-columna" title="${m.etiqueta}: ${m.ingresosTexto}">
                            <span class="grafico-valor"><c:out value="${m.total}" /></span>
                            <div class="grafico-pista">
                                <span class="grafico-barra grafico-barra--ingresos" style="--altura: ${m.alturaIngresos}%"></span>
                            </div>
                            <span class="grafico-etiqueta"><c:out value="${m.etiqueta}" /></span>
                        </div>
                    </c:forEach>
                </div>
            </div>
            <div class="card-footer bg-transparent small text-muted">
                <i class="fa-solid fa-circle-info me-1"></i>Las barras representan ingresos confirmados; el número superior indica reservas del mes.
            </div>
        </div>

        <div class="card">
            <div class="card-header d-flex align-items-center justify-content-between">
                <span class="card-header-tabla"><i class="fa-solid fa-gauge-high text-primary me-2"></i>Ocupación del car wash</span>
                <span class="badge badge-primary"><c:out value="${ocupacionMes}" />%</span>
            </div>
            <div class="card-body">
                <div class="d-flex justify-content-between small text-muted mb-1">
                    <span>Mes actual</span>
                    <span><strong class="text-body"><c:out value="${reservasMes}" /></strong> / <c:out value="${capacidadMes}" /> cupos estimados</span>
                </div>
                <div class="progress progress-xs mb-3">
                    <div class="progress-bar bg-success" style="width: ${ocupacionMes}%"></div>
                </div>
                <div class="d-flex flex-wrap gap-2 small text-muted mb-3">
                    <span><i class="fa-regular fa-clock me-1"></i><c:out value="${aperturaTexto}" />–<c:out value="${cierreTexto}" /></span>
                    <span><i class="fa-solid fa-layer-group me-1"></i><c:out value="${capacidadDia}" /> cupos/día</span>
                </div>
                <c:choose>
                    <c:when test="${not empty alertasOcupacion}">
                        <div class="alert alert-warning mb-0 py-2 px-3">
                            <div class="fw-semibold mb-1"><i class="fa-solid fa-triangle-exclamation me-1"></i>Días con alta demanda</div>
                            <div class="small">
                                <c:forEach var="a" items="${alertasOcupacion}" varStatus="estado">
                                    <c:if test="${!estado.first}"> · </c:if><c:out value="${a.fechaTexto}" /> (<c:out value="${a.total}" />)
                                </c:forEach>
                            </div>
                            <div class="small text-muted mt-1">Umbral de alerta: <c:out value="${umbralAlerta}" /> reservas en un día.</div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="alert alert-success mb-0 py-2 px-3 small">
                            <i class="fa-solid fa-circle-check me-1"></i>Sin días sobrecargados este mes.
                        </div>
                    </c:otherwise>
                </c:choose>
                <c:if test="${not empty diasMasOcupados}">
                    <div class="dias-top mt-3">
                        <div class="dias-top-titulo"><i class="fa-solid fa-fire me-1"></i>Días más ocupados del mes</div>
                        <c:forEach var="d" items="${diasMasOcupados}">
                            <div class="dias-top-fila">
                                <span class="dias-top-fecha"><c:out value="${d.fechaTexto}" /></span>
                                <div class="progress progress-xs flex-grow-1">
                                    <div class="progress-bar ${d.total >= umbralAlerta ? 'bg-warning' : ''}"
                                         style="width: ${d.total * 100 / diasMasOcupados[0].total}%"></div>
                                </div>
                                <span class="dias-top-total"><c:out value="${d.total}" /></span>
                            </div>
                        </c:forEach>
                    </div>
                </c:if>
            </div>
        </div>
    </div>
</div>

<%-- Grafico semanal + estado de reservas (widgets existentes) --%>
<div class="row g-3 mb-3">
    <div class="col-12 col-xl-8">
        <div class="card h-100">
            <div class="card-header d-flex flex-wrap align-items-center justify-content-between gap-2">
                <div>
                    <span class="card-header-tabla"><i class="fa-solid fa-chart-column text-primary me-2"></i>Actividad de los últimos 7 días</span>
                    <div class="small text-muted mt-1">Reservas registradas por día</div>
                </div>
                <div class="d-flex align-items-center gap-3">
                    <span class="badge badge-primary"><c:out value="${totalSemana}" /> reservas</span>
                    <span class="text-success fw-semibold small"><c:out value="${ingresosSemanaTexto}" /></span>
                </div>
            </div>
            <div class="card-body">
                <div class="grafico-barras" role="img" aria-label="Reservas de los últimos 7 días">
                    <c:forEach var="d" items="${serieSemana}">
                        <div class="grafico-columna" title="${d.etiqueta}: ${d.total} reservas · ${d.ingresosTexto}">
                            <span class="grafico-valor"><c:out value="${d.total}" /></span>
                            <div class="grafico-pista">
                                <span class="grafico-barra" style="--altura: ${d.altura}%"></span>
                            </div>
                            <span class="grafico-etiqueta"><c:out value="${d.etiqueta}" /></span>
                        </div>
                    </c:forEach>
                    <c:if test="${empty serieSemana}">
                        <div class="empty-state py-4 w-100">
                            <i class="fa-solid fa-chart-simple"></i>
                            <span class="empty-state-titulo">Sin datos todavía</span>
                            <span class="empty-state-texto">Registra reservas para ver la actividad semanal.</span>
                        </div>
                    </c:if>
                </div>
            </div>
            <div class="card-footer bg-transparent d-flex flex-wrap justify-content-between gap-2 small text-muted">
                <span><i class="fa-solid fa-calculator me-1"></i>Promedio diario: <strong class="text-body"><c:out value="${promedioDia}" /></strong></span>
                <span><i class="fa-solid fa-circle-check me-1 text-success"></i>Tasa de confirmación: <strong class="text-body"><c:out value="${tasaConfirmacion}" />%</strong></span>
            </div>
        </div>
    </div>

    <div class="col-12 col-xl-4">
        <div class="card h-100">
            <div class="card-header">
                <span class="card-header-tabla"><i class="fa-solid fa-chart-pie text-primary me-2"></i>Estado de reservas</span>
            </div>
            <div class="card-body">
                <div class="donut-contenedor">
                    <div class="donut-reserva" style="${donutStyle}">
                        <div class="donut-centro">
                            <span class="donut-total"><c:out value="${totalReservas}" /></span>
                            <span class="donut-total-etiqueta">reservas</span>
                        </div>
                    </div>
                </div>
                <ul class="donut-leyenda">
                    <li>
                        <span class="donut-punto donut-punto--success"></span>
                        <span class="donut-leyenda-texto">Confirmadas</span>
                        <span class="donut-leyenda-cifra"><c:out value="${reservasConfirmadas}" /> <span class="text-muted">(<c:out value="${pctConfirmadas}" />%)</span></span>
                    </li>
                    <li>
                        <span class="donut-punto donut-punto--warning"></span>
                        <span class="donut-leyenda-texto">Pendientes</span>
                        <span class="donut-leyenda-cifra"><c:out value="${reservasPendientes}" /> <span class="text-muted">(<c:out value="${pctPendientes}" />%)</span></span>
                    </li>
                    <li>
                        <span class="donut-punto donut-punto--danger"></span>
                        <span class="donut-leyenda-texto">Canceladas</span>
                        <span class="donut-leyenda-cifra"><c:out value="${reservasCanceladas}" /> <span class="text-muted">(<c:out value="${pctCanceladas}" />%)</span></span>
                    </li>
                </ul>
            </div>
            <div class="card-footer bg-transparent">
                <div class="d-flex justify-content-between small text-muted mb-1">
                    <span>Ingresos confirmados totales</span>
                    <span class="fw-semibold text-success"><c:out value="${ingresosTotalesTexto}" /></span>
                </div>
                <div class="progress progress-xs">
                    <div class="progress-bar bg-success" style="width: ${tasaConfirmacion}%"></div>
                </div>
            </div>
        </div>
    </div>
</div>

<%-- Top servicios + agenda de hoy (widgets existentes) --%>
<div class="row g-3 mb-3">
    <div class="col-12 col-xl-5">
        <div class="card h-100">
            <div class="card-header d-flex align-items-center justify-content-between">
                <span class="card-header-tabla"><i class="fa-solid fa-ranking-star text-primary me-2"></i>Servicios más solicitados</span>
                <a href="${ctx}/servicios" class="btn btn-sm btn-outline-primary">Gestionar</a>
            </div>
            <div class="card-body">
                <c:forEach var="s" items="${topServicios}">
                    <div class="servicio-fila">
                        <div class="d-flex justify-content-between align-items-center gap-2">
                            <span class="fw-semibold text-truncate"><c:out value="${s.nombre}" /></span>
                            <span class="badge badge-primary"><c:out value="${s.total}" /></span>
                        </div>
                        <div class="progress progress-xs my-1">
                            <div class="progress-bar" style="width: ${s.porcentaje}%"></div>
                        </div>
                        <span class="small text-muted"><c:out value="${s.ingresosTexto}" /> generados</span>
                    </div>
                </c:forEach>
                <c:if test="${empty topServicios}">
                    <div class="empty-state py-4">
                        <i class="fa-solid fa-ranking-star"></i>
                        <span class="empty-state-titulo">Sin ranking aún</span>
                        <span class="empty-state-texto">El ranking se arma con las reservas registradas.</span>
                    </div>
                </c:if>
            </div>
        </div>
    </div>

    <div class="col-12 col-xl-7">
        <div class="card h-100">
            <div class="card-header d-flex align-items-center justify-content-between">
                <div>
                    <span class="card-header-tabla"><i class="fa-solid fa-clock text-primary me-2"></i>Agenda de hoy</span>
                    <div class="small text-muted mt-1"><c:out value="${reservasHoy}" /> reserva(s) programada(s)</div>
                </div>
                <a href="${ctx}/reservas" class="btn btn-sm btn-outline-primary">Ver todas</a>
            </div>
            <div class="card-body p-0">
                <c:choose>
                    <c:when test="${empty agendaHoy}">
                        <div class="empty-state py-5">
                            <i class="fa-solid fa-mug-hot"></i>
                            <span class="empty-state-titulo">Sin reservas para hoy</span>
                            <span class="empty-state-texto">Aprovecha para registrar la próxima cita de un cliente.</span>
                            <a href="${ctx}/reservas?nueva=1" class="btn btn-sm btn-primary mt-2"><i class="fa-solid fa-plus me-1"></i>Nueva reserva</a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <ul class="agenda-lista">
                            <c:forEach var="r" items="${agendaHoy}">
                                <li class="agenda-item">
                                    <span class="agenda-hora"><c:out value="${empty r.hora ? '--:--' : r.hora}" /></span>
                                    <div class="agenda-detalle">
                                        <span class="agenda-cliente"><c:out value="${empty r.nombreCliente ? 'Cliente eliminado' : r.nombreCliente}" /></span>
                                        <span class="agenda-servicio">
                                            <c:out value="${empty r.nombreServicio ? 'Servicio eliminado' : r.nombreServicio}" />
                                            <c:if test="${not empty r.placaVehiculo}"> · <c:out value="${r.placaVehiculo}" /></c:if>
                                        </span>
                                    </div>
                                    <div class="agenda-derecha">
                                        <span class="badge ${r.estadoClase}"><c:out value="${r.estado_reserva}" /></span>
                                        <span class="agenda-monto"><c:out value="${r.montoFormateado}" /></span>
                                    </div>
                                </li>
                            </c:forEach>
                        </ul>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</div>

<%-- Ultimas reservas + accesos rápidos (widgets existentes) --%>
<div class="row g-3 mb-3">
    <div class="col-12 col-xl-8">
        <div class="table-card h-100">
            <div class="table-header">
                <span class="card-header-tabla"><i class="fa-solid fa-clock-rotate-left text-primary me-2"></i>Últimas reservas</span>
                <a href="${ctx}/reservas" class="btn btn-sm btn-outline-primary">Ver todas</a>
            </div>
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0 tabla-plantilla">
                    <thead>
                    <tr>
                        <th>Cliente</th>
                        <th>Servicio</th>
                        <th>Fecha y hora</th>
                        <th>Estado</th>
                        <th class="text-end">Monto</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="r" items="${reservasRecientes}">
                        <tr>
                            <td>
                                <div class="fw-semibold"><c:out value="${empty r.nombreCliente ? 'Cliente eliminado' : r.nombreCliente}" /></div>
                                <div class="text-muted small"><c:out value="${empty r.placaVehiculo ? '—' : r.placaVehiculo}" /></div>
                            </td>
                            <td><c:out value="${empty r.nombreServicio ? 'Servicio eliminado' : r.nombreServicio}" /></td>
                            <td><c:out value="${r.fechaHoraTexto}" /></td>
                            <td><span class="badge ${r.estadoClase}"><c:out value="${r.estado_reserva}" /></span></td>
                            <td class="text-end fw-semibold"><c:out value="${r.montoFormateado}" /></td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty reservasRecientes}">
                        <tr>
                            <td colspan="5">
                                <div class="empty-state">
                                    <i class="fa-solid fa-calendar-check"></i>
                                    <span class="empty-state-titulo">Aún no hay reservas</span>
                                    <span class="empty-state-texto">Crea la primera reserva desde el botón “Nueva reserva”.</span>
                                </div>
                            </td>
                        </tr>
                    </c:if>
                    </tbody>
                </table>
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
                    <a href="${ctx}/reservas?nueva=1" class="acceso-rapido acceso-rapido--primary">
                        <i class="fa-solid fa-calendar-check"></i><span>Reservas</span>
                    </a>
                    <a href="${ctx}/clientes" class="acceso-rapido acceso-rapido--success">
                        <i class="fa-solid fa-users"></i><span>Clientes</span>
                    </a>
                    <a href="${ctx}/vehiculos" class="acceso-rapido acceso-rapido--info">
                        <i class="fa-solid fa-car-side"></i><span>Vehículos</span>
                    </a>
                    <a href="${ctx}/servicios" class="acceso-rapido acceso-rapido--warning">
                        <i class="fa-solid fa-spray-can"></i><span>Servicios</span>
                    </a>
                    <a href="${ctx}/reportes" class="acceso-rapido acceso-rapido--secondary">
                        <i class="fa-solid fa-chart-simple"></i><span>Reportes</span>
                    </a>
                    <c:if test="${sessionScope.usuario.administrador}">
                        <a href="${ctx}/usuarios" class="acceso-rapido acceso-rapido--danger">
                            <i class="fa-solid fa-user-gear"></i><span>Usuarios</span>
                        </a>
                    </c:if>
                </div>
            </div>
            <div class="card-footer bg-transparent">
                <div class="d-flex justify-content-between small text-muted">
                    <span>Total reservas</span>
                    <span class="fw-semibold text-body"><c:out value="${totalReservas}" /></span>
                </div>
                <div class="d-flex justify-content-between small text-muted mt-1">
                    <span>Confirmadas</span>
                    <span class="fw-semibold text-success"><c:out value="${reservasConfirmadas}" /></span>
                </div>
                <div class="d-flex justify-content-between small text-muted mt-1">
                    <span>Pendientes</span>
                    <span class="fw-semibold text-warning"><c:out value="${reservasPendientes}" /></span>
                </div>
                <div class="d-flex justify-content-between small text-muted mt-1">
                    <span>Canceladas</span>
                    <span class="fw-semibold text-danger"><c:out value="${reservasCanceladas}" /></span>
                </div>
            </div>
        </div>
    </div>
</div>

<%-- Indicadores generales (se conservan las tarjetas históricas) --%>
<div class="row g-3">
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--primary h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-users fs-5"></i></span>
                <div>
                    <div class="card-stat-valor" data-contador="${totalClientes}" data-formato="entero"><c:out value="${totalClientes}" /></div>
                    <div class="card-stat-etiqueta">Clientes activos</div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--info h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-car-side fs-5"></i></span>
                <div>
                    <div class="card-stat-valor" data-contador="${totalVehiculos}" data-formato="entero"><c:out value="${totalVehiculos}" /></div>
                    <div class="card-stat-etiqueta">Vehículos activos</div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--warning h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-spray-can fs-5"></i></span>
                <div>
                    <div class="card-stat-valor" data-contador="${totalServicios}" data-formato="entero"><c:out value="${totalServicios}" /></div>
                    <div class="card-stat-etiqueta">Servicios activos</div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--success h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-receipt fs-5"></i></span>
                <div>
                    <div class="card-stat-valor" data-contador="${ticketPromedioValor}" data-formato="moneda"><c:out value="${ticketPromedioTexto}" /></div>
                    <div class="card-stat-etiqueta">Ticket promedio</div>
                </div>
            </div>
        </div>
    </div>
</div>

<%-- Modal de detalle de una reserva del calendario --%>
<div class="modal fade" id="modalDetalleReservaCalendario" tabindex="-1" aria-labelledby="calDetalleTitulo" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <div>
                    <h5 class="modal-title" id="calDetalleTitulo">Detalle de la reserva</h5>
                    <div class="small text-muted" id="calDetalleSubtitulo"></div>
                </div>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
            </div>
            <div class="modal-body">
                <div class="cal-detalle-estado" id="calDetalleEstado"></div>
                <div class="row g-3 mt-1">
                    <div class="col-12 col-md-6">
                        <div class="cal-detalle-campo">
                            <span class="cal-detalle-etiqueta"><i class="fa-regular fa-clock me-1"></i>Hora</span>
                            <span class="cal-detalle-valor" id="calDetalleHora">—</span>
                        </div>
                    </div>
                    <div class="col-12 col-md-6">
                        <div class="cal-detalle-campo">
                            <span class="cal-detalle-etiqueta"><i class="fa-solid fa-user me-1"></i>Cliente</span>
                            <span class="cal-detalle-valor" id="calDetalleCliente">—</span>
                        </div>
                    </div>
                    <div class="col-12 col-md-6">
                        <div class="cal-detalle-campo">
                            <span class="cal-detalle-etiqueta"><i class="fa-solid fa-car-side me-1"></i>Vehículo</span>
                            <span class="cal-detalle-valor" id="calDetalleVehiculo">—</span>
                        </div>
                    </div>
                    <div class="col-12 col-md-6">
                        <div class="cal-detalle-campo">
                            <span class="cal-detalle-etiqueta"><i class="fa-solid fa-hashtag me-1"></i>Placa</span>
                            <span class="cal-detalle-valor" id="calDetallePlaca">—</span>
                        </div>
                    </div>
                    <div class="col-12 col-md-6">
                        <div class="cal-detalle-campo">
                            <span class="cal-detalle-etiqueta"><i class="fa-solid fa-spray-can me-1"></i>Servicio</span>
                            <span class="cal-detalle-valor" id="calDetalleServicio">—</span>
                        </div>
                    </div>
                    <div class="col-12 col-md-6">
                        <div class="cal-detalle-campo">
                            <span class="cal-detalle-etiqueta"><i class="fa-solid fa-user-tie me-1"></i>Empleado</span>
                            <span class="cal-detalle-valor" id="calDetalleEmpleado">—</span>
                        </div>
                    </div>
                    <div class="col-12 col-md-6">
                        <div class="cal-detalle-campo">
                            <span class="cal-detalle-etiqueta"><i class="fa-solid fa-money-bill-wave me-1"></i>Monto</span>
                            <span class="cal-detalle-valor" id="calDetalleMonto">—</span>
                        </div>
                    </div>
                    <div class="col-12 col-md-6">
                        <div class="cal-detalle-campo">
                            <span class="cal-detalle-etiqueta"><i class="fa-solid fa-list-check me-1"></i>Seguimiento</span>
                            <span class="cal-detalle-valor" id="calDetalleSeguimiento">—</span>
                        </div>
                    </div>
                    <div class="col-12">
                        <div class="cal-detalle-campo">
                            <span class="cal-detalle-etiqueta"><i class="fa-solid fa-pen me-1"></i>Indicaciones</span>
                            <span class="cal-detalle-valor" id="calDetalleIndicaciones">—</span>
                        </div>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <a href="${ctx}/reservas" class="btn btn-outline-primary">
                    <i class="fa-solid fa-arrow-up-right-from-square me-1"></i>Ir a reservas
                </a>
                <button type="button" class="btn btn-primary" data-bs-dismiss="modal">Cerrar</button>
            </div>
        </div>
    </div>
</div>

<script>
    // Contadores animados del dashboard. Se ejecuta también en la navegación SPA porque
    // navegacion-spa.js recrea los <script> del contenido reemplazado.
    (function () {
        var reducir = window.matchMedia && window.matchMedia("(prefers-reduced-motion: reduce)").matches;
        var formatoMoneda = new Intl.NumberFormat("es-PE", { minimumFractionDigits: 2, maximumFractionDigits: 2 });
        var formatoEntero = new Intl.NumberFormat("es-PE");

        function pintar(el, valor) {
            if (el.dataset.formato === "moneda") {
                el.textContent = "S/ " + formatoMoneda.format(valor);
            } else {
                el.textContent = formatoEntero.format(Math.round(valor));
            }
        }

        document.querySelectorAll("[data-contador]").forEach(function (el) {
            var valor = parseFloat(el.dataset.contador);
            if (!isFinite(valor)) {
                return;
            }
            if (reducir || valor === 0) {
                pintar(el, valor);
                return;
            }
            var inicio = null;
            var duracion = 900;
            function paso(ts) {
                if (inicio === null) {
                    inicio = ts;
                }
                var avance = Math.min((ts - inicio) / duracion, 1);
                var suave = 1 - Math.pow(1 - avance, 3);
                pintar(el, valor * suave);
                if (avance < 1) {
                    requestAnimationFrame(paso);
                }
            }
            requestAnimationFrame(paso);
        });
    })();
</script>

<script src="${ctx}/assets/js/dashboard-calendario.js"></script>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
