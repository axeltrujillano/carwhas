<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="notificaciones" />
<%@ include file="/WEB-INF/views/layout/menu-cliente.jspf" %>

<div class="page-header">
    <div>
        <h3 class="page-title">Notificaciones</h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${ctx}/mi-panel">Inicio</a></li>
                <li class="breadcrumb-item active" aria-current="page">Notificaciones</li>
            </ol>
        </nav>
    </div>
    <div class="page-header-acciones">
        <c:if test="${sinLeer > 0}">
            <form method="post" action="${ctx}/cliente/notificaciones" data-cargando>
                <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                <input type="hidden" name="accion" value="leer_todas">
                <button type="submit" class="btn btn-primary">
                    <i class="fa-solid fa-check-double me-1"></i>Marcar todas como leídas
                </button>
            </form>
        </c:if>
        <a href="${ctx}/mi-panel" class="btn btn-outline-secondary">
            <i class="fa-solid fa-arrow-left me-1"></i>Mi panel
        </a>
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

<div class="row g-3 mb-3">
    <div class="col-12 col-sm-6 col-xl-4">
        <div class="card card-stat card-stat--info h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-bell fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${fn:length(notificaciones)}" /></div>
                    <div class="card-stat-etiqueta">Notificaciones recibidas</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-4">
        <div class="card card-stat card-stat--warning h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-envelope-open-text fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${sinLeer}" /></div>
                    <div class="card-stat-etiqueta">Sin leer</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
</div>

<div class="card">
    <div class="card-header">
        <span class="card-header-tabla"><i class="fa-solid fa-inbox text-primary me-2"></i>Bandeja de avisos</span>
    </div>
    <div class="card-body p-0">
        <c:choose>
            <c:when test="${empty notificaciones}">
                <div class="empty-state py-5">
                    <i class="fa-solid fa-bell-slash"></i>
                    <span class="empty-state-titulo">No tienes notificaciones</span>
                    <span class="empty-state-texto">Aquí verás los avisos sobre el estado de tus reservas y servicios.</span>
                    <a href="${ctx}/cliente/reservas" class="btn btn-sm btn-primary mt-2">
                        <i class="fa-solid fa-calendar-check me-1"></i>Ver mis reservas
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <ul class="list-group list-group-flush">
                    <c:forEach var="n" items="${notificaciones}">
                        <li class="list-group-item px-3 py-3 ${n.leido ? '' : 'bg-light'}">
                            <div class="d-flex gap-3">
                                <span class="flex-shrink-0">
                                    <span class="rounded-circle d-inline-flex align-items-center justify-content-center ${n.leido ? 'bg-secondary-subtle text-secondary' : 'bg-primary-subtle text-primary'}"
                                          style="width:42px;height:42px;">
                                        <i class="fa-solid ${n.icono}"></i>
                                    </span>
                                </span>
                                <div class="flex-grow-1 min-w-0">
                                    <div class="d-flex flex-wrap align-items-center gap-2">
                                        <h6 class="mb-0"><c:out value="${n.titulo}" /></h6>
                                        <c:choose>
                                            <c:when test="${n.leido}">
                                                <span class="badge badge-secondary">Leída</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge badge-primary">Sin leer</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                    <div class="text-muted small mt-1"><c:out value="${n.mensaje}" /></div>
                                    <div class="d-flex flex-wrap align-items-center gap-3 mt-2">
                                        <span class="small text-muted"><i class="fa-regular fa-clock me-1"></i><c:out value="${n.fechaTexto}" /></span>
                                        <c:if test="${not empty n.idReserva}">
                                            <a href="${ctx}/cliente/reservas" class="small text-decoration-none">
                                                <i class="fa-solid fa-calendar-check me-1"></i>Ver reserva #<c:out value="${n.idReserva}" />
                                            </a>
                                        </c:if>
                                        <c:if test="${not n.leido}">
                                            <form method="post" action="${ctx}/cliente/notificaciones" class="d-inline">
                                                <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                                                <input type="hidden" name="accion" value="leer">
                                                <input type="hidden" name="id" value="${n.id}">
                                                <button type="submit" class="btn btn-sm btn-link p-0">
                                                    <i class="fa-solid fa-check me-1"></i>Marcar como leída
                                                </button>
                                            </form>
                                        </c:if>
                                    </div>
                                </div>
                            </div>
                        </li>
                    </c:forEach>
                </ul>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
