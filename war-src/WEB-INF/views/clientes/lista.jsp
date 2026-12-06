<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="clientes" />
<c:set var="esNuevo" value="${cliente.id == 0}" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<div class="page-header">
    <div>
        <h3 class="page-title">Clientes</h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${ctx}/dashboard">Inicio</a></li>
                <li class="breadcrumb-item active" aria-current="page">Clientes</li>
            </ol>
        </nav>
    </div>
    <div class="page-header-acciones">
        <button type="button" class="btn btn-primary" id="btnNuevoCliente"
                data-bs-toggle="modal" data-bs-target="#modalCliente"
                data-id="0" data-nombres="" data-apellidos="" data-dni="" data-telefono=""
                data-email="" data-placa="">
            <i class="fa-solid fa-plus me-1"></i>Nuevo cliente
        </button>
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
        <div class="card card-stat card-stat--info h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-envelope fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${clientesConEmail}" /></div>
                    <div class="card-stat-etiqueta">Con correo</div>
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
                    <div class="card-stat-valor"><c:out value="${clientesConPlaca}" /></div>
                    <div class="card-stat-etiqueta">Con placa registrada</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card card-stat card-stat--warning h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="card-stat-icono"><i class="fa-solid fa-users fs-5"></i></span>
                <div>
                    <div class="card-stat-valor"><c:out value="${clientesNuevosMes}" /></div>
                    <div class="card-stat-etiqueta">Nuevos este mes</div>
                </div>
            </div>
            <div class="card-stat-acento"><span></span></div>
        </div>
    </div>
</div>

<div class="table-card">
    <div class="table-header">
        <span class="card-header-tabla"><i class="fa-solid fa-users text-primary me-2"></i>Directorio de clientes</span>
        <span class="text-muted small">
            <i class="fa-solid fa-circle-info me-1"></i>Los clientes desactivados no se ofrecen al registrar vehículos.
        </span>
    </div>
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0 tabla-plantilla" id="tablaClientes">
            <thead>
            <tr>
                <th>N°</th>
                <th>Cliente</th>
                <th>DNI</th>
                <th>Teléfono</th>
                <th>Correo</th>
                <th>Placa</th>
                <th>Registro</th>
                <th class="text-end">Acción</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="c" items="${clientes}" varStatus="fila">
                <tr>
                    <td><c:out value="${fila.index + 1}" /></td>
                    <td>
                        <div class="fw-semibold"><c:out value="${c.nombreCompleto}" /></div>
                        <div class="text-muted small">Cliente #<c:out value="${c.id}" /></div>
                    </td>
                    <td><span class="badge badge-info"><c:out value="${c.dni}" /></span></td>
                    <td><c:out value="${c.telefono}" /></td>
                    <td class="text-muted small"><c:out value="${empty c.email ? '—' : c.email}" /></td>
                    <td>
                        <c:choose>
                            <c:when test="${not empty c.placa}">
                                <span class="badge badge-success"><c:out value="${c.placa}" /></span>
                            </c:when>
                            <c:otherwise><span class="text-muted">—</span></c:otherwise>
                        </c:choose>
                    </td>
                    <td class="text-muted small"><c:out value="${c.fechaTexto}" /></td>
                    <td class="text-end">
                        <button type="button" class="btn btn-accion btn-accion-primary btn-editar-cliente"
                                data-bs-toggle="modal" data-bs-target="#modalCliente"
                                data-id="${c.id}"
                                data-nombres="${fn:escapeXml(c.nombres)}"
                                data-apellidos="${fn:escapeXml(c.apellidos)}"
                                data-dni="${fn:escapeXml(c.dni)}"
                                data-telefono="${fn:escapeXml(c.telefono)}"
                                data-email="${fn:escapeXml(c.email)}"
                                data-placa="${fn:escapeXml(c.placa)}"
                                title="Editar cliente">
                            <i class="fa-solid fa-pen-to-square"></i>
                        </button>
                        <form method="post" action="${ctx}/clientes" class="d-inline"
                              data-confirmar="¿Desactivar al cliente ${fn:escapeXml(c.nombreCompleto)}?"
                              data-confirmar-tipo="advertencia">
                            <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                            <input type="hidden" name="accion" value="eliminar">
                            <input type="hidden" name="id" value="${c.id}">
                            <button type="submit" class="btn btn-accion btn-accion-danger" title="Desactivar cliente">
                                <i class="fa-solid fa-trash"></i>
                            </button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty clientes}">
                <tr>
                    <td colspan="8">
                        <div class="empty-state">
                            <i class="fa-solid fa-users"></i>
                            <span class="empty-state-titulo">No hay clientes registrados</span>
                            <span class="empty-state-texto">Registra el primer cliente con el botón “Nuevo cliente”.</span>
                        </div>
                    </td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<style>
    /* Campos protegidos tras una consulta válida de ApiInti. */
    .campo-verificado { background-color: rgba(8,145,178, .10) !important;
                        border-color: #0891b2 !important; cursor: not-allowed; }
    .campo-candado { color: #0891b2; background: rgba(8,145,178, .08);
                     border-color: rgba(8,145,178, .35); }
    #dniEstado.ok { color: #22c55e; }
    #dniEstado.error { color: #dc2626; }
    #dniEstado.consultando { color: #0891b2; }
</style>

<div class="modal fade" id="modalCliente" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <form method="post" action="${ctx}/clientes" autocomplete="off" data-cargando novalidate>
                <div class="modal-header">
                    <h5 class="modal-title" id="modalClienteTitulo">${esNuevo ? 'Nuevo cliente' : 'Editar cliente'}</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                    <input type="hidden" name="accion" value="guardar">
                    <input type="hidden" name="id" value="${cliente.id}">
                    <input type="hidden" name="dniToken" id="dniToken" value="${fn:escapeXml(dniToken)}">

                    <div class="alert alert-light border small mb-3">
                        <i class="fa-solid fa-circle-info text-primary me-2"></i>
                        Los campos con <span class="text-danger">*</span> son obligatorios. La información se guarda
                        directamente en la base de datos y queda disponible para el panel del cliente.
                    </div>

                    <div class="row g-3">
                        <div class="col-12">
                            <h6 class="text-uppercase text-muted small mb-0">
                                <i class="fa-solid fa-user me-1"></i>Datos personales
                            </h6>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="nombres">Nombres <span class="text-danger">*</span></label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fa-solid fa-user-tag"></i></span>
                                <input type="text" class="form-control" id="nombres" name="nombres" maxlength="100"
                                       minlength="2" data-solo-letras
                                       pattern="[A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+([ '.-][A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+)*"
                                       title="Solo letras y espacios, sin números ni símbolos."
                                       value="${fn:escapeXml(cliente.nombres)}" placeholder="Ej. Juan" required>
                                <span class="input-group-text campo-candado d-none" id="nombresCandado" title="Dato verificado con ApiInti">
                                    <i class="fa-solid fa-lock"></i>
                                </span>
                            </div>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="apellidos">Apellidos <span class="text-danger">*</span></label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fa-solid fa-user-tag"></i></span>
                                <input type="text" class="form-control" id="apellidos" name="apellidos" maxlength="100"
                                       minlength="2" data-solo-letras
                                       pattern="[A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+([ '.-][A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+)*"
                                       title="Solo letras y espacios, sin números ni símbolos."
                                       value="${fn:escapeXml(cliente.apellidos)}" placeholder="Ej. Pérez Gómez" required>
                                <span class="input-group-text campo-candado d-none" id="apellidosCandado" title="Dato verificado con ApiInti">
                                    <i class="fa-solid fa-lock"></i>
                                </span>
                            </div>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="dni">DNI <span class="text-danger">*</span></label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fa-solid fa-id-card"></i></span>
                                <input type="text" class="form-control" id="dni" name="dni" maxlength="8"
                                       data-solo-digitos inputmode="numeric" pattern="\d{8}"
                                       title="Exactamente 8 dígitos, sin letras ni caracteres especiales."
                                       value="${fn:escapeXml(cliente.dni)}" placeholder="12345678" required>
                            </div>
                            <div class="form-text">Exactamente 8 dígitos. No se permiten letras ni símbolos.</div>
                            <div class="form-text mt-1" id="dniEstado" role="status" aria-live="polite">
                                <span id="dniSpinner" class="spinner-border spinner-border-sm me-1 d-none" aria-hidden="true"></span>
                                <span id="dniMensaje">Ingresa los 8 dígitos</span>
                            </div>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="telefono">Teléfono <span class="text-danger">*</span></label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fa-solid fa-phone"></i></span>
                                <input type="text" class="form-control" id="telefono" name="telefono" maxlength="13"
                                       data-solo-telefono inputmode="tel" pattern="(\+51)?9[0-9]{8}"
                                       title="Celular peruano de 9 dígitos, por ejemplo 987654321 o +51987654321."
                                       value="${fn:escapeXml(cliente.telefono)}" placeholder="987654321" required>
                            </div>
                            <div class="form-text">9 dígitos empezando en 9. Puedes incluir +51.</div>
                        </div>
                        <div class="col-12">
                            <h6 class="text-uppercase text-muted small mb-0 mt-2">
                                <i class="fa-solid fa-address-card me-1"></i>Contacto y vehículo
                            </h6>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="email">Correo electrónico (opcional)</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fa-solid fa-envelope"></i></span>
                                <input type="email" class="form-control" id="email" name="email" maxlength="150"
                                       value="${fn:escapeXml(cliente.email)}" placeholder="cliente@correo.com"
                                       title="Ingresa un correo válido, por ejemplo cliente@correo.com.">
                            </div>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="placa">Placa del vehículo (opcional)</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fa-solid fa-car-side"></i></span>
                                <input type="text" class="form-control text-uppercase" id="placa" name="placa"
                                       maxlength="8" data-mayusculas
                                       pattern="[A-Za-z]{1,3}-?[0-9]{3}[A-Za-z]{0,3}"
                                       title="Formatos válidos: AAA-123, A123AAA o AB-123."
                                       value="${fn:escapeXml(cliente.placa)}" placeholder="ABC-123">
                            </div>
                            <div class="form-text">Se normalizará a mayúsculas con guion, por ejemplo ABC-123.</div>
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
    <span class="d-none" data-modal-autoabrir="modalCliente"></span>
</c:if>

<script>
    (function () {
        var tituloEl = document.getElementById("modalClienteTitulo");
        var btnNuevo = document.getElementById("btnNuevoCliente");

        if (btnNuevo) {
            btnNuevo.addEventListener("click", function () {
                tituloEl.textContent = "Nuevo cliente";
            });
        }

        document.querySelectorAll(".btn-editar-cliente").forEach(function (boton) {
            boton.addEventListener("click", function () {
                tituloEl.textContent = "Editar cliente";
            });
        });
    })();

    // Autocompletado de DNI con ApiInti: consulta, bloqueo de nombres/apellidos y
    // estados visuales. El token de la API nunca llega aquí; el backend lo usa por dentro.
    (function () {
        var ctx = "${ctx}";
        var csrf = "${sessionScope.csrf}";
        var modal = document.getElementById("modalCliente");
        if (!modal) { return; }
        var form = modal.querySelector("form");
        var dni = document.getElementById("dni");
        var nombres = document.getElementById("nombres");
        var apellidos = document.getElementById("apellidos");
        var tokenInput = document.getElementById("dniToken");
        var idInput = form.querySelector('input[name="id"]');
        var estadoEl = document.getElementById("dniEstado");
        var mensajeEl = document.getElementById("dniMensaje");
        var spinner = document.getElementById("dniSpinner");
        var candados = [document.getElementById("nombresCandado"), document.getElementById("apellidosCandado")];

        var temporizador = null;
        var consultaEnCurso = null;
        var dniVerificado = "";
        var dniOriginal = "";
        var nombresVerificados = "";
        var apellidosVerificados = "";

        function estado(tipo, texto) {
            estadoEl.classList.remove("ok", "error", "consultando");
            if (tipo) { estadoEl.classList.add(tipo); }
            spinner.classList.toggle("d-none", tipo !== "consultando");
            mensajeEl.textContent = texto;
        }

        function bloquear(bloqueado) {
            [nombres, apellidos].forEach(function (campo) {
                campo.readOnly = bloqueado;
                campo.classList.toggle("campo-verificado", bloqueado);
            });
            candados.forEach(function (c) { c.classList.toggle("d-none", !bloqueado); });
        }

        function limpiarVerificacion() {
            tokenInput.value = "";
            dniVerificado = "";
            nombresVerificados = "";
            apellidosVerificados = "";
            bloquear(false);
        }

        function limpiarDatos() {
            nombres.value = "";
            apellidos.value = "";
            limpiarVerificacion();
        }

        function cancelarPendiente() {
            if (temporizador) { clearTimeout(temporizador); temporizador = null; }
            if (consultaEnCurso) { consultaEnCurso.abort(); consultaEnCurso = null; }
        }

        function consultar() {
            var valor = dni.value.trim();
            if (!/^\d{8}$/.test(valor) || valor === dniVerificado || consultaEnCurso) { return; }

            cancelarPendiente();
            consultaEnCurso = new AbortController();
            estado("consultando", "Consultando DNI...");

            fetch(ctx + "/api/dni", {
                method: "POST",
                headers: { "Content-Type": "application/json", "X-CSRF-Token": csrf },
                body: JSON.stringify({ dni: valor }),
                signal: consultaEnCurso.signal
            }).then(function (res) {
                return res.json().catch(function () { return { ok: false }; });
            }).then(function (data) {
                consultaEnCurso = null;
                if (dni.value.trim() !== valor) { return; } // el usuario cambió el DNI mientras consultaba
                if (data && data.ok) {
                    nombres.value = data.nombres || "";
                    apellidos.value = data.apellidos || "";
                    tokenInput.value = data.token || "";
                    dniVerificado = valor;
                    nombresVerificados = nombres.value;
                    apellidosVerificados = apellidos.value;
                    bloquear(true);
                    estado("ok", "DNI verificado correctamente");
                    if (window.Alerta) { window.Alerta.exito("DNI consultado correctamente."); }
                } else {
                    limpiarDatos();
                    estado("error", (data && data.error) || "No se pudo consultar el DNI. Intenta nuevamente");
                }
            }).catch(function (err) {
                consultaEnCurso = null;
                if (err && err.name === "AbortError") { return; }
                limpiarDatos();
                estado("error", "No se pudo consultar el DNI. Intenta nuevamente");
            });
        }

        dni.addEventListener("input", function () {
            cancelarPendiente();
            // Mismo filtro que app.js (data-solo-digitos), aplicado aquí antes de validar
            // para que pegar "12a34..." también dispare la consulta.
            var limpio = dni.value.replace(/\D/g, "");
            if (limpio !== dni.value) { dni.value = limpio; }
            var valor = limpio.trim();
            if (valor !== dniVerificado) {
                limpiarDatos();
            }
            if (/^\d{8}$/.test(valor)) {
                estado("", "Ingresa los 8 dígitos");
                temporizador = setTimeout(consultar, 500);
            } else {
                estado("", "Ingresa los 8 dígitos");
            }
        });

        // Bloqueo real de escritura: teclado, pegar, arrastrar y cualquier intento de cambio.
        [nombres, apellidos].forEach(function (campo) {
            ["keydown", "paste", "drop", "beforeinput"].forEach(function (evento) {
                campo.addEventListener(evento, function (e) {
                    if (campo.readOnly) { e.preventDefault(); e.stopPropagation(); }
                }, true);
            });
            campo.addEventListener("input", function () {
                if (!campo.readOnly) { return; }
                campo.value = campo === nombres ? nombresVerificados : apellidosVerificados;
            });
        });

        // No dejar enviar un cliente nuevo (o con DNI cambiado) sin consulta válida.
        form.addEventListener("submit", function (e) {
            var esNuevo = !idInput.value || idInput.value === "0";
            var dniCambio = dni.value.trim() !== dniOriginal;
            if ((esNuevo || dniCambio) && !tokenInput.value) {
                e.preventDefault();
                e.stopPropagation();
                estado("error", "Consulta el DNI con ApiInti antes de guardar.");
                if (window.Alerta) { window.Alerta.error("Consulta el DNI con ApiInti antes de guardar el cliente."); }
                dni.focus();
            }
        });

        modal.addEventListener("shown.bs.modal", function () {
            cancelarPendiente();
            dniOriginal = dni.value.trim();
            var esNuevo = !idInput.value || idInput.value === "0";
            if (tokenInput.value) {
                // El servidor reabrió el modal tras una validación: la consulta sigue vigente.
                dniVerificado = dniOriginal;
                nombresVerificados = nombres.value;
                apellidosVerificados = apellidos.value;
                bloquear(true);
                estado("ok", "DNI verificado correctamente");
            } else {
                // Al editar sin cambiar el DNI se conservan los datos cargados de la tabla;
                // solo se resetea el estado de verificación.
                if (esNuevo) { limpiarDatos(); } else { limpiarVerificacion(); }
                if (esNuevo && /^\d{8}$/.test(dniOriginal)) {
                    temporizador = setTimeout(consultar, 500);
                } else {
                    estado("", esNuevo ? "Ingresa los 8 dígitos"
                            : "Si cambias el DNI se consultará automáticamente");
                }
            }
        });

        modal.addEventListener("hidden.bs.modal", function () {
            cancelarPendiente();
            limpiarDatos();
            estado("", "Ingresa los 8 dígitos");
        });
    })();
</script>

<c:if test="${not empty clientes}">
    <script>
        function inicializarTablaClientes() {
            $("#tablaClientes").DataTable({
                language: DATATABLES_ES,
                pageLength: 10,
                lengthMenu: [10, 25, 50, 100],
                responsive: true,
                autoWidth: false,
                columnDefs: [
                    { orderable: false, targets: [0, 7] },
                    { responsivePriority: 1, targets: 1 },
                    { responsivePriority: 1, targets: 7 },
                    { responsivePriority: 2, targets: 2 },
                    { responsivePriority: 3, targets: 3 },
                    { responsivePriority: 4, targets: 4 },
                    { responsivePriority: 5, targets: 5 },
                    { responsivePriority: 6, targets: 6 },
                    { responsivePriority: 7, targets: 0 }
                ]
            });
        }

        if (document.readyState === "loading") {
            document.addEventListener("DOMContentLoaded", inicializarTablaClientes);
        } else {
            inicializarTablaClientes();
        }
    </script>
</c:if>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
