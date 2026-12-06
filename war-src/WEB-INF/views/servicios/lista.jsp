<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="servicios" />
<c:set var="esNuevo" value="${servicio.id == 0}" />
<c:set var="imagenSeleccionada" value="${empty servicio.imagen ? '/assets/images/wash/detallado.jpg' : servicio.imagen}" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<div class="page-header">
    <div>
        <h3 class="page-title">Servicios</h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${ctx}/dashboard">Inicio</a></li>
                <li class="breadcrumb-item active" aria-current="page">Servicios</li>
            </ol>
        </nav>
    </div>
    <div class="page-header-acciones">
        <button type="button" class="btn btn-primary" id="btnNuevoServicio"
                data-bs-toggle="modal" data-bs-target="#modalServicio"
                data-id="0" data-nombre="" data-descripcion="" data-precio=""
                data-duracion_minutos="" data-estado="1" data-imagen="/assets/images/wash/detallado.jpg">
            <i class="fa-solid fa-plus me-1"></i>Nuevo servicio
        </button>
    </div>
</div>

<%-- Resumen rápido del catálogo: se calcula en ServicioServlet con los datos reales de la BD. --%>
<div class="row g-3 mb-3">
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--primary h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-list-check fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${totalServicios}" /></div>
                    <div class="card-stat-etiqueta">Servicios registrados</div>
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
                    <div class="card-stat-valor"><c:out value="${serviciosActivos}" /></div>
                    <div class="card-stat-etiqueta">Activos</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--warning h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-sack-dollar fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${precioPromedioTexto}" /></div>
                    <div class="card-stat-etiqueta">Precio promedio</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--info h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-regular fa-clock fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${duracionPromedioTexto}" /></div>
                    <div class="card-stat-etiqueta">Duración promedio</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
</div>

<div class="table-card">
    <div class="table-header">
        <span class="card-header-tabla"><i class="fa-solid fa-spray-can text-primary me-2"></i>Catálogo de servicios</span>
        <span class="text-muted small">
            <i class="fa-solid fa-circle-info me-1"></i>Los servicios inactivos no aparecen al crear una reserva.
        </span>
    </div>
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0 tabla-plantilla" id="tablaServicios">
            <thead>
            <tr>
                <th>N°</th>
                <th>Servicio</th>
                <th>Imagen</th>
                <th>Precio</th>
                <th>Duración</th>
                <th>Estado</th>
                <th>Última actualización</th>
                <th class="text-end">Acción</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="s" items="${servicios}" varStatus="fila">
                <tr>
                    <td><c:out value="${fila.index + 1}" /></td>
                    <td>
                        <div class="fw-semibold"><c:out value="${s.nombre}" /></div>
                        <div class="text-muted small"><c:out value="${s.descripcion}" /></div>
                    </td>
                    <td>
                        <img src="${ctx}${s.imagenODefecto}" width="56" height="42"
                             class="rounded object-fit-cover" alt="Imagen de ${fn:escapeXml(s.nombre)}" loading="lazy">
                    </td>
                    <td class="fw-semibold"><c:out value="${s.precioFormateado}" /></td>
                    <td><span class="badge badge-info"><i class="fa-regular fa-clock me-1"></i><c:out value="${s.duracionTexto}" /></span></td>
                    <td>
                        <c:choose>
                            <c:when test="${s.estado}">
                                <span class="badge badge-success">Activo</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge badge-danger">Inactivo</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td class="text-muted small"><c:out value="${s.fechaActualizacionTexto}" /></td>
                    <td class="text-end">
                        <button type="button" class="btn btn-accion btn-accion-primary btn-editar-servicio"
                                data-bs-toggle="modal" data-bs-target="#modalServicio"
                                data-id="${s.id}"
                                data-nombre="${fn:escapeXml(s.nombre)}"
                                data-descripcion="${fn:escapeXml(s.descripcion)}"
                                data-precio="${fn:escapeXml(s.precio)}"
                                data-duracion_minutos="${s.duracion_minutos}"
                                data-estado="${s.estado ? '1' : '0'}"
                                data-imagen="${fn:escapeXml(s.imagenODefecto)}"
                                title="Editar servicio">
                            <i class="fa-solid fa-pen-to-square"></i>
                        </button>
                        <c:if test="${s.estado}">
                            <form method="post" action="${ctx}/servicios" class="d-inline"
                                  data-confirmar="¿Desactivar el servicio ${fn:escapeXml(s.nombre)}?"
                                  data-confirmar-tipo="advertencia">
                                <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                                <input type="hidden" name="accion" value="eliminar">
                                <input type="hidden" name="id" value="${s.id}">
                                <button type="submit" class="btn btn-accion btn-accion-danger" title="Desactivar servicio">
                                    <i class="fa-solid fa-trash"></i>
                                </button>
                            </form>
                        </c:if>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty servicios}">
                <tr>
                    <td colspan="8">
                        <div class="empty-state">
                            <i class="fa-solid fa-spray-can"></i>
                            <span class="empty-state-titulo">No hay servicios registrados</span>
                            <span class="empty-state-texto">Crea tu primer servicio con el botón “Nuevo servicio”.</span>
                        </div>
                    </td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<%-- Un solo modal para crear y editar, igual que en clientes/lista.jsp. --%>
<div class="modal fade" id="modalServicio" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <form method="post" action="${ctx}/servicios" autocomplete="off" data-cargando novalidate>
                <div class="modal-header">
                    <h5 class="modal-title" id="modalServicioTitulo">${esNuevo ? 'Nuevo servicio' : 'Editar servicio'}</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                    <input type="hidden" name="accion" value="guardar">
                    <input type="hidden" name="id" value="${servicio.id}">

                    <div class="row g-3">
                        <div class="col-12 col-md-8">
                            <label class="form-label" for="nombre">Nombre del servicio</label>
                            <input type="text" class="form-control" id="nombre" name="nombre" maxlength="150"
                                   minlength="3" data-solo-letras
                                   pattern="[A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+([ '.-][A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+)*"
                                   title="El nombre del servicio solo puede tener letras y espacios, sin números."
                                   value="${fn:escapeXml(servicio.nombre)}" placeholder="Ej. Lavado premium" required>
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="estado">Estado</label>
                            <select class="form-select" id="estado" name="estado">
                                <option value="1" ${servicio.estado ? 'selected' : ''}>Activo</option>
                                <option value="0" ${servicio.estado ? '' : 'selected'}>Inactivo</option>
                            </select>
                        </div>
                        <div class="col-12">
                            <label class="form-label" for="descripcion">Descripción</label>
                            <textarea class="form-control" id="descripcion" name="descripcion" rows="3" maxlength="500"
                                      placeholder="Describe qué incluye el servicio" required>${fn:escapeXml(servicio.descripcion)}</textarea>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="precio">Precio (S/)</label>
                            <input type="text" class="form-control" id="precio" name="precio"
                                   value="${fn:escapeXml(servicio.precio)}" placeholder="10.00"
                                   inputmode="decimal" pattern="[0-9]{1,5}(\.[0-9]{1,2})?"
                                   title="El precio debe ser un número mayor que cero, con hasta 2 decimales (ej. 10.00)."
                                   required>
                            <div class="form-text">Hasta 2 decimales. Ej. 10.00</div>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="duracion_minutos">Duración (minutos)</label>
                            <input type="number" class="form-control" id="duracion_minutos" name="duracion_minutos"
                                   value="${servicio.duracion_minutos}" min="1" max="1440" placeholder="20" required>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="imagen">Imagen del servicio</label>
                            <select class="form-select" id="imagen" name="imagen" required>
                                <option value="/assets/images/wash/lavado-rapido.jpg" ${imagenSeleccionada eq '/assets/images/wash/lavado-rapido.jpg' ? 'selected' : ''}>Lavado rápido</option>
                                <option value="/assets/images/wash/aspirado.jpg" ${imagenSeleccionada eq '/assets/images/wash/aspirado.jpg' ? 'selected' : ''}>Aspirado</option>
                                <option value="/assets/images/wash/detallado.jpg" ${imagenSeleccionada eq '/assets/images/wash/detallado.jpg' ? 'selected' : ''}>Detallado</option>
                                <option value="/assets/images/wash/encerado.jpg" ${imagenSeleccionada eq '/assets/images/wash/encerado.jpg' ? 'selected' : ''}>Encerado</option>
                                <option value="/assets/images/wash/limpieza-motor.jpg" ${imagenSeleccionada eq '/assets/images/wash/limpieza-motor.jpg' ? 'selected' : ''}>Limpieza de motor</option>
                                <option value="/assets/images/wash/instalaciones.jpg" ${imagenSeleccionada eq '/assets/images/wash/instalaciones.jpg' ? 'selected' : ''}>Instalaciones</option>
                                <option value="/assets/images/wash/hero-lavado.jpg" ${imagenSeleccionada eq '/assets/images/wash/hero-lavado.jpg' ? 'selected' : ''}>Hero lavado</option>
                            </select>
                            <div class="form-text">Selecciona una de las imágenes incluidas en el proyecto.</div>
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
    <span class="d-none" data-modal-autoabrir="modalServicio"></span>
</c:if>

<script>
    (function () {
        var tituloEl = document.getElementById("modalServicioTitulo");
        var btnNuevo = document.getElementById("btnNuevoServicio");

        if (btnNuevo) {
            btnNuevo.addEventListener("click", function () {
                tituloEl.textContent = "Nuevo servicio";
            });
        }

        document.querySelectorAll(".btn-editar-servicio").forEach(function (boton) {
            boton.addEventListener("click", function () {
                tituloEl.textContent = "Editar servicio";
            });
        });
    })();
</script>

<c:if test="${not empty servicios}">
    <script>
        function inicializarTablaServicios() {
            $("#tablaServicios").DataTable({
                language: DATATABLES_ES,
                pageLength: 10,
                lengthMenu: [10, 25, 50, 100],
                responsive: true,
                autoWidth: false,
                columnDefs: [
                    { orderable: false, targets: [0, 2, 7] },
                    { responsivePriority: 1, targets: 1 },
                    { responsivePriority: 1, targets: 7 },
                    { responsivePriority: 2, targets: 5 },
                    { responsivePriority: 3, targets: 3 },
                    { responsivePriority: 4, targets: 4 },
                    { responsivePriority: 5, targets: 2 },
                    { responsivePriority: 6, targets: 0 },
                    { responsivePriority: 7, targets: 6 }
                ]
            });
        }

        if (document.readyState === "loading") {
            document.addEventListener("DOMContentLoaded", inicializarTablaServicios);
        } else {
            inicializarTablaServicios();
        }
    </script>
</c:if>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
