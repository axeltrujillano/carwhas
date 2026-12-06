<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="vehiculos" />
<c:set var="esNuevo" value="${vehiculo.id == 0}" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<div class="page-header">
    <div>
        <h3 class="page-title">Vehículos</h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${ctx}/dashboard">Inicio</a></li>
                <li class="breadcrumb-item active" aria-current="page">Vehículos</li>
            </ol>
        </nav>
    </div>
    <div class="page-header-acciones">
        <button type="button" class="btn btn-primary" id="btnNuevoVehiculo"
                data-bs-toggle="modal" data-bs-target="#modalVehiculo"
                data-id="0" data-placa="" data-marca="" data-modelo="" data-color=""
                data-anio="" data-tipo="" data-id_cliente="" data-foto-url="">
            <i class="fa-solid fa-plus me-1"></i>Nuevo vehículo
        </button>
    </div>
</div>

<div class="row g-3 mb-3">
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--primary h-100">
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
        <div class="card card-stat card-stat--success h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-user-check fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${clientesConVehiculo}" /></div>
                    <div class="card-stat-etiqueta">Clientes con vehículo</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--info h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-tags fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${marcasDistintas}" /></div>
                    <div class="card-stat-etiqueta">Marcas distintas</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--warning h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-list fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${modelosDistintos}" /></div>
                    <div class="card-stat-etiqueta">Modelos distintos</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
</div>

<div class="table-card">
    <div class="table-header">
        <span class="card-header-tabla"><i class="fa-solid fa-car-side text-primary me-2"></i>Flota registrada</span>
        <span class="text-muted small">
            <i class="fa-solid fa-circle-info me-1"></i>Cada vehículo debe pertenecer a un cliente activo.
        </span>
    </div>
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0 tabla-plantilla" id="tablaVehiculos">
            <thead>
            <tr>
                <th>N°</th>
                <th>Foto</th>
                <th>Vehículo</th>
                <th>Tipo</th>
                <th>Placa</th>
                <th>Color</th>
                <th>Año</th>
                <th>Propietario</th>
                <th>Registro</th>
                <th class="text-end">Acción</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="v" items="${vehiculos}" varStatus="fila">
                <tr>
                    <td><c:out value="${fila.index + 1}" /></td>
                    <td>
                        <c:choose>
                            <c:when test="${not empty v.foto}">
                                <img src="${ctx}/archivos?nombre=${fn:escapeXml(v.foto)}" width="52" height="40"
                                     class="foto-tabla foto-tabla--vehiculo" alt="Foto de ${fn:escapeXml(v.placa)}" loading="lazy">
                            </c:when>
                            <c:otherwise>
                                <span class="d-inline-flex align-items-center justify-content-center rounded bg-light text-muted"
                                      style="width:48px;height:36px;" role="img" aria-label="Sin fotografía">
                                    <i class="fa-solid fa-car-side" aria-hidden="true"></i>
                                </span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <div class="fw-semibold"><c:out value="${v.marca}" /> <c:out value="${v.modelo}" /></div>
                        <div class="text-muted small">Vehículo #<c:out value="${v.id}" /></div>
                    </td>
                    <td><c:out value="${empty v.tipo ? '—' : v.tipo}" /></td>
                    <td><span class="badge badge-info"><c:out value="${v.placa}" /></span></td>
                    <td><c:out value="${v.color}" /></td>
                    <td><c:out value="${v.anio}" /></td>
                    <td>
                        <div class="fw-semibold"><c:out value="${empty v.nombreCliente ? 'Sin cliente' : v.nombreCliente}" /></div>
                        <div class="text-muted small">Cliente #<c:out value="${v.id_cliente}" /></div>
                    </td>
                    <td class="text-muted small"><c:out value="${v.fechaTexto}" /></td>
                    <td class="text-end">
                        <div class="acciones-tabla">
                        <button type="button" class="btn btn-accion btn-accion-primary btn-editar-vehiculo"
                                data-bs-toggle="modal" data-bs-target="#modalVehiculo"
                                data-id="${v.id}"
                                data-placa="${fn:escapeXml(v.placa)}"
                                data-marca="${fn:escapeXml(v.marca)}"
                                data-modelo="${fn:escapeXml(v.modelo)}"
                                data-color="${fn:escapeXml(v.color)}"
                                data-anio="${fn:escapeXml(v.anio)}"
                                data-tipo="${fn:escapeXml(v.tipo)}"
                                data-id_cliente="${v.id_cliente}"
                                data-foto-url="${not empty v.foto ? ctx.concat('/archivos?nombre=').concat(v.foto) : ''}"
                                title="Editar vehículo">
                            <i class="fa-solid fa-pen-to-square"></i>
                        </button>
                        <form method="post" action="${ctx}/vehiculos" class="d-inline"
                              data-confirmar="¿Desactivar el vehículo ${fn:escapeXml(v.placa)}?"
                              data-confirmar-tipo="advertencia">
                            <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                            <input type="hidden" name="accion" value="eliminar">
                            <input type="hidden" name="id" value="${v.id}">
                            <button type="submit" class="btn btn-accion btn-accion-danger" title="Desactivar vehículo">
                                <i class="fa-solid fa-trash"></i>
                            </button>
                        </form>
                        </div>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty vehiculos}">
                <tr>
                    <td colspan="10">
                        <div class="empty-state">
                            <i class="fa-solid fa-car-side"></i>
                            <span class="empty-state-titulo">No hay vehículos registrados</span>
                            <span class="empty-state-texto">Registra el primer vehículo con el botón “Nuevo vehículo”.</span>
                        </div>
                    </td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<div class="modal fade" id="modalVehiculo" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <form method="post" action="${ctx}/vehiculos?_csrf=${fn:escapeXml(sessionScope.csrf)}"
                  enctype="multipart/form-data" autocomplete="off" data-cargando novalidate>
                <div class="modal-header">
                    <h5 class="modal-title" id="modalVehiculoTitulo">${esNuevo ? 'Nuevo vehículo' : 'Editar vehículo'}</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                    <input type="hidden" name="accion" value="guardar">
                    <input type="hidden" name="id" value="${vehiculo.id}">

                    <div class="foto-campo mb-3">
                        <img id="fotoPreviewVehiculo" src="" class="foto-preview foto-preview--vehiculo d-none"
                             width="112" height="80" alt="Vista previa de la fotografía del vehículo">
                        <span id="fotoPlaceholderVehiculo" class="foto-preview-placeholder foto-preview-placeholder--vehiculo" aria-hidden="true">
                            <i class="fa-solid fa-car-side"></i>
                        </span>
                        <div class="flex-grow-1">
                            <label class="form-label" for="fotoVehiculo">Fotografía del vehículo</label>
                            <input type="file" class="form-control" id="fotoVehiculo" name="foto"
                                   accept="image/png, image/jpeg, image/webp">
                            <small class="text-muted d-block mt-1">Opcional. JPG, PNG o WEBP, hasta 5 MB. Si eliges otra, reemplaza la actual.</small>
                            <div class="form-check mt-2">
                                <input class="form-check-input" type="checkbox" value="1"
                                       id="eliminarFotoVehiculo" name="eliminarFoto">
                                <label class="form-check-label small" for="eliminarFotoVehiculo">
                                    Quitar la fotografía actual
                                </label>
                            </div>
                        </div>
                    </div>

                    <div class="row g-3">
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="placa">Placa</label>
                            <input type="text" class="form-control text-uppercase" id="placa" name="placa" maxlength="7"
                                   data-mayusculas
                                   value="${fn:escapeXml(vehiculo.placa)}" placeholder="ABC-123"
                                   pattern="[A-Za-z]{2,3}-?[0-9]{3}[A-Za-z]?"
                                   title="La placa debe tener el formato ABC-123 (2 o 3 letras y 3 números)." required>
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="marca">Marca</label>
                            <input type="text" class="form-control" id="marca" name="marca" maxlength="50"
                                   data-solo-letras
                                   pattern="[A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+([ '.-][A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+)*"
                                   title="La marca solo puede tener letras y espacios, sin números."
                                   value="${fn:escapeXml(vehiculo.marca)}" placeholder="Toyota" required>
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="modelo">Modelo</label>
                            <input type="text" class="form-control" id="modelo" name="modelo" maxlength="50"
                                   pattern="[A-Za-z0-9ÁÉÍÓÚÜÑáéíóúüñ][A-Za-z0-9ÁÉÍÓÚÜÑáéíóúüñ .-]*"
                                   title="El modelo solo puede tener letras, números, espacios y guiones."
                                   value="${fn:escapeXml(vehiculo.modelo)}" placeholder="Yaris" required>
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="color">Color</label>
                            <input type="text" class="form-control" id="color" name="color" maxlength="30"
                                   data-solo-letras
                                   pattern="[A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+([ '.-][A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+)*"
                                   title="El color solo puede tener letras y espacios, sin números."
                                   value="${fn:escapeXml(vehiculo.color)}" placeholder="Blanco" required>
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="anio">Año</label>
                            <input type="text" class="form-control" id="anio" name="anio" maxlength="4"
                                   data-solo-digitos
                                   value="${fn:escapeXml(vehiculo.anio)}" placeholder="2020"
                                   inputmode="numeric" pattern="\d{4}"
                                   title="El año debe tener exactamente 4 dígitos (ej. 2020)." required>
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="tipo">Categoría</label>
                            <select class="form-select" id="tipo" name="tipo" required>
                                <option value="">Selecciona una categoría</option>
                                <c:forEach var="cat" items="${categorias}">
                                    <option value="${cat}" ${cat == vehiculo.tipo ? 'selected' : ''}><c:out value="${cat}" /></option>
                                </c:forEach>
                                <c:if test="${not empty vehiculo.tipo and not categorias.contains(vehiculo.tipo)}">
                                    <option value="${fn:escapeXml(vehiculo.tipo)}" selected><c:out value="${vehiculo.tipo}" /></option>
                                </c:if>
                            </select>
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="id_cliente">Propietario</label>
                            <select class="form-select" id="id_cliente" name="id_cliente" required>
                                <option value="">Selecciona un cliente</option>
                                <c:forEach var="cl" items="${clientes}">
                                    <option value="${cl.id}">
                                        <c:out value="${cl.nombreCompleto}" /> — <c:out value="${cl.dni}" />
                                    </option>
                                </c:forEach>
                            </select>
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
    <span class="d-none" data-modal-autoabrir="modalVehiculo"></span>
</c:if>

<script>
    (function () {
        var tituloEl = document.getElementById("modalVehiculoTitulo");
        var btnNuevo = document.getElementById("btnNuevoVehiculo");
        var previewEl = document.getElementById("fotoPreviewVehiculo");
        var placeholderEl = document.getElementById("fotoPlaceholderVehiculo");
        var inputEl = document.getElementById("fotoVehiculo");
        var eliminarEl = document.getElementById("eliminarFotoVehiculo");

        function mostrarFoto(url) {
            if (url) {
                previewEl.src = url;
                previewEl.classList.remove("d-none");
                if (placeholderEl) placeholderEl.classList.add("d-none");
            } else {
                previewEl.src = "";
                previewEl.classList.add("d-none");
                if (placeholderEl) placeholderEl.classList.remove("d-none");
            }
        }

        function limpiarFoto() {
            if (inputEl) inputEl.value = "";
            if (eliminarEl) eliminarEl.checked = false;
            mostrarFoto("");
        }

        if (btnNuevo) {
            btnNuevo.addEventListener("click", function () {
                tituloEl.textContent = "Nuevo vehículo";
                limpiarFoto();
            });
        }

        document.querySelectorAll(".btn-editar-vehiculo").forEach(function (boton) {
            boton.addEventListener("click", function () {
                tituloEl.textContent = "Editar vehículo";
                if (eliminarEl) eliminarEl.checked = false;
                mostrarFoto(boton.dataset.fotoUrl || "");
            });
        });

        if (inputEl) {
            inputEl.addEventListener("change", function () {
                if (eliminarEl) eliminarEl.checked = false;
                var archivo = inputEl.files && inputEl.files[0];
                if (!archivo) {
                    return;
                }
                if (archivo.size > 5 * 1024 * 1024) {
                    inputEl.value = "";
                    mostrarFoto("");
                    window.alert("La fotografía no puede superar los 5 MB.");
                    return;
                }
                mostrarFoto(URL.createObjectURL(archivo));
            });
        }

        if (eliminarEl) {
            eliminarEl.addEventListener("change", function () {
                if (eliminarEl.checked) {
                    if (inputEl) inputEl.value = "";
                    mostrarFoto("");
                }
            });
        }
    })();
</script>

<c:if test="${not empty vehiculos}">
    <script>
        function inicializarTablaVehiculos() {
            $("#tablaVehiculos").DataTable({
                language: DATATABLES_ES,
                pageLength: 10,
                lengthMenu: [10, 25, 50, 100],
                responsive: true,
                autoWidth: false,
                columnDefs: [
                    { orderable: false, targets: [0, 1, 9] },
                    { responsivePriority: 1, targets: 1 },
                    { responsivePriority: 1, targets: 2 },
                    { responsivePriority: 1, targets: 9 },
                    { responsivePriority: 2, targets: 4 },
                    { responsivePriority: 3, targets: 7 },
                    { responsivePriority: 4, targets: 6 },
                    { responsivePriority: 5, targets: 5 },
                    { responsivePriority: 6, targets: 3 },
                    { responsivePriority: 7, targets: 8 },
                    { responsivePriority: 8, targets: 0 }
                ]
            });
        }

        if (document.readyState === "loading") {
            document.addEventListener("DOMContentLoaded", inicializarTablaVehiculos);
        } else {
            inicializarTablaVehiculos();
        }
    </script>
</c:if>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
