<%-- Reserva pública: se puede reservar sin cuenta. La cuenta se crea al confirmar. --%>
<% request.setAttribute("tituloPagina", "Reservar | WashControl"); request.setAttribute("paginaActiva", "reservar"); %>
<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<%@ include file="/WEB-INF/views/layout/publica-css.jspf" %>

<style>
    .rv {
        --rv-primary: #0e7490; --rv-primary-2: #0891b2; --rv-ink: #0f172a;
        --rv-muted: #64748b; --rv-line: #e5e9f0; --rv-soft: #f5f7fa;
        background: var(--rv-soft); color: var(--rv-ink); min-height: 100vh;
    }
    .rv a { text-decoration: none; }
    .rv-nav { background: #fff; border-bottom: 1px solid var(--rv-line); padding: .7rem 0; }
    .rv-nav .marca-logo { width: 40px; height: 40px; }
    .rv-nav .marca-texto { color: var(--rv-ink); font-size: 1.15rem; font-weight: 800; }
    .rv-nav .marca-subtitulo { color: var(--rv-muted); font-size: .6rem; letter-spacing: .12em; text-transform: uppercase; }
    .rv-cabecera {
        background: linear-gradient(120deg, #083d4d, #0e7490); color: #fff; padding: 42px 0 74px;
        position: relative; overflow: hidden;
    }
    .rv-cabecera::after {
        content: ""; position: absolute; right: -80px; top: -120px; width: 340px; height: 340px;
        border-radius: 50%; background: rgba(255,255,255,.07);
    }
    .rv-cabecera h1 { color: #fff; font-weight: 800; font-size: clamp(1.9rem, 4vw, 2.6rem); margin: 10px 0 10px; letter-spacing: -.02em; }
    .rv-cabecera p { color: rgba(255,255,255,.85); margin: 0; line-height: 1.65; }
    .rv-pasos { display: flex; flex-wrap: wrap; gap: 8px 22px; margin-top: 22px; }
    .rv-pasos span { color: rgba(255,255,255,.9); font-size: .84rem; font-weight: 600; display: inline-flex; align-items: center; gap: 8px; }
    .rv-pasos i { width: 25px; height: 25px; border-radius: 50%; background: rgba(255,255,255,.17); display: inline-flex; align-items: center; justify-content: center; font-style: normal; font-size: .75rem; }
    .rv-contenido { margin-top: -50px; position: relative; z-index: 1; padding-bottom: 70px; }

    .rv-tarjeta {
        background: #fff; border: 1px solid var(--rv-line); border-radius: 18px;
        padding: 28px; margin-bottom: 20px; box-shadow: 0 8px 26px rgba(15,23,42,.05);
    }
    .rv-tarjeta-titulo { display: flex; align-items: center; gap: 12px; margin-bottom: 22px; }
    .rv-tarjeta-titulo i {
        width: 40px; height: 40px; flex: 0 0 40px; border-radius: 12px; display: inline-flex; align-items: center; justify-content: center;
        background: #e0f2f6; color: var(--rv-primary); font-size: 1.05rem;
    }
    .rv-tarjeta-titulo h2 { font-size: 1.1rem; font-weight: 800; margin: 0; }
    .rv-tarjeta-titulo small { display: block; color: var(--rv-muted); font-size: .8rem; font-weight: 500; margin-top: 2px; }
    .rv .form-label { color: #334155; font-weight: 650; font-size: .86rem; margin-bottom: 6px; }
    .rv .form-control, .rv .form-select {
        border-color: #dde3ec; border-radius: 11px; padding: 11px 13px; color: var(--rv-ink); background: #fff;
    }
    .rv .form-control:focus, .rv .form-select:focus {
        border-color: var(--rv-primary); box-shadow: 0 0 0 3px rgba(14,116,144,.12);
    }
    .rv .form-control::placeholder { color: #94a3b8; }
    .rv .form-text { color: var(--rv-muted); font-size: .78rem; }
    .rv .btn-verificar {
        border: 1px solid #8fc9d8; background: #eaf6f9; color: var(--rv-primary); font-weight: 700;
        border-radius: 11px; padding: 11px 14px; white-space: nowrap;
    }
    .rv .btn-verificar:hover { background: #d8eef4; }
    .rv-estado-dni { font-size: .82rem; margin-top: 8px; min-height: 18px; }
    .rv-estado-dni.ok { color: #16794b; font-weight: 650; }
    .rv-estado-dni.error { color: #b42318; }

    .rv-horarios { display: grid; grid-template-columns: repeat(auto-fill, minmax(105px, 1fr)); gap: 9px; }
    .rv-horario { position: relative; }
    .rv-horario input { position: absolute; opacity: 0; pointer-events: none; }
    .rv-horario label {
        display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 3px;
        border: 1px solid var(--rv-line); border-radius: 11px; padding: 11px 8px; cursor: pointer;
        font-weight: 700; font-size: .92rem; background: #fff; transition: all .15s ease;
    }
    .rv-horario label small { font-weight: 500; font-size: .7rem; color: var(--rv-muted); }
    .rv-horario input:checked + label { border-color: var(--rv-primary); background: #eaf6f9; color: var(--rv-primary); }
    .rv-horario input:disabled + label { opacity: .45; cursor: not-allowed; background: #f4f5f8; }
    .rv-horario input:focus-visible + label { outline: 3px solid rgba(14,116,144,.2); }

    .rv-resumen {
        position: sticky; top: 92px; background: #fff; border: 1px solid var(--rv-line);
        border-radius: 18px; padding: 26px; box-shadow: 0 12px 34px rgba(15,23,42,.08);
    }
    .rv-resumen h2 { font-size: 1.05rem; font-weight: 800; margin-bottom: 18px; }
    .rv-resumen-fila { display: flex; justify-content: space-between; gap: 12px; padding: 11px 0; border-bottom: 1px dashed var(--rv-line); font-size: .88rem; }
    .rv-resumen-fila span:first-child { color: var(--rv-muted); }
    .rv-resumen-fila span:last-child { font-weight: 700; text-align: right; }
    .rv-resumen-precio { display: flex; align-items: baseline; justify-content: space-between; margin: 18px 0; }
    .rv-resumen-precio strong { font-size: 1.8rem; color: var(--rv-primary); }
    .rv-btn-confirmar {
        width: 100%; border: 0; border-radius: 12px; padding: 14px 18px; color: #fff; font-weight: 800;
        background: linear-gradient(135deg, var(--rv-primary), var(--rv-primary-2));
        box-shadow: 0 12px 24px rgba(14,116,144,.22);
    }
    .rv-btn-confirmar:hover { filter: brightness(1.08); color: #fff; }
    .rv-aviso { color: var(--rv-muted); font-size: .78rem; line-height: 1.6; margin-top: 16px; }
    .rv-aviso i { color: var(--rv-primary); margin-right: 5px; }

    @media (max-width: 991.98px) {
        .rv-resumen { position: static; }
        .rv-tarjeta { padding: 22px; }
        .rv-cabecera { padding-bottom: 64px; }
    }
</style>

<div class="sitio-publico rv">
    <%@ include file="/WEB-INF/views/layout/publica-nav.jspf" %>

    <header class="rv-cabecera">
        <div class="container">
            <span class="badge" style="background:rgba(255,255,255,.16);border:1px solid rgba(255,255,255,.3)">
                RESERVA EN LÍNEA</span>
            <h1>Reserva tu servicio</h1>
            <p>Elige horario, completa tus datos y confirma. Tu cuenta WashControl se crea automáticamente.</p>
            <div class="rv-pasos">
                <span><i>1</i> Servicio y horario</span>
                <span><i>2</i> Tus datos</span>
                <span><i>3</i> Tu vehículo</span>
                <span><i>4</i> Confirmación</span>
            </div>
        </div>
    </header>

    <form method="post" action="${ctx}/reservar" id="formReserva">
        <input type="hidden" name="_csrf" value="${fn:escapeXml(csrf)}">
        <input type="hidden" name="modo" id="modoReserva" value="confirmar">
        <input type="hidden" name="dniToken" id="dniToken" value="">

        <div class="container rv-contenido">
            <div class="row g-4">
                <div class="col-lg-8">
                    <c:choose>
                        <c:when test="${not empty servicios}">
                            <section class="rv-tarjeta">
                                <div class="rv-tarjeta-titulo">
                                    <i class="fa-solid fa-broom" aria-hidden="true"></i>
                                    <div>
                                        <h2>1. Servicio y horario</h2>
                                        <small>Los horarios se calculan con las reservas reales.</small>
                                    </div>
                                </div>
                                <div class="row g-3">
                                    <div class="col-md-6">
                                        <label for="id_servicio" class="form-label">Servicio</label>
                                        <select class="form-select" id="id_servicio" name="id_servicio" required>
                                            <c:forEach var="s" items="${servicios}">
                                                <option value="${s.id}" ${s.id == idServicioSeleccionado ? 'selected' : ''}>
                                                    <c:out value="${s.nombre}" /> — <c:out value="${s.precioFormateado}" />
                                                </option>
                                            </c:forEach>
                                        </select>
                                        <div class="form-text">
                                            <c:if test="${not empty servicioSeleccionado}">
                                                Duración: <c:out value="${servicioSeleccionado.duracionTexto}" />
                                            </c:if>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="fecha_reserva" class="form-label">Fecha</label>
                                        <input type="date" class="form-control" id="fecha_reserva" name="fecha_reserva"
                                               min="${hoy}" value="${fn:escapeXml(fechaSeleccionada)}" required>
                                        <div class="form-text">Atención de ${fn:escapeXml(horaApertura)} a ${fn:escapeXml(horaCierre)}.</div>
                                    </div>
                                </div>

                                <div class="mt-4">
                                    <label class="form-label d-block">Horario disponible</label>
                                    <c:choose>
                                        <c:when test="${not empty franjas}">
                                            <div class="rv-horarios">
                                                <c:forEach var="f" items="${franjas}">
                                                    <div class="rv-horario">
                                                        <input type="radio" id="hora-${f.hora}" name="hora" value="${f.hora}"
                                                               ${f.libre ? '' : 'disabled'}
                                                               ${f.hora == param.hora && f.libre ? 'checked' : ''}>
                                                        <label for="hora-${f.hora}">
                                                            <span>${f.hora}</span>
                                                            <small>${f.libre ? 'Libre' : fn:escapeXml(f.motivo)}</small>
                                                        </label>
                                                    </div>
                                                </c:forEach>
                                            </div>
                                        </c:when>
                                        <c:otherwise>
                                            <div class="alert alert-warning mb-0">No hay franjas para esta fecha y servicio. Prueba con otra fecha.</div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </section>

                            <section class="rv-tarjeta">
                                <div class="rv-tarjeta-titulo">
                                    <i class="fa-solid fa-user" aria-hidden="true"></i>
                                    <div>
                                        <h2>2. Datos del titular</h2>
                                        <small>Verifica tu DNI para completar automáticamente tus nombres.</small>
                                    </div>
                                </div>
                                <div class="row g-3">
                                    <div class="col-md-7">
                                        <label for="dni" class="form-label">DNI</label>
                                        <div class="input-group">
                                            <input type="text" class="form-control" id="dni" name="dni"
                                                   placeholder="8 dígitos" maxlength="8" inputmode="numeric"
                                                   value="${fn:escapeXml(param.dni)}" required>
                                            <button class="btn btn-verificar" type="button" id="btnVerificarDni">
                                                <i class="fa-solid fa-id-card" aria-hidden="true"></i> Verificar
                                            </button>
                                        </div>
                                        <div class="rv-estado-dni" id="estadoDni"></div>
                                    </div>
                                    <div class="col-md-5">
                                        <label for="celular" class="form-label">Celular</label>
                                        <input type="tel" class="form-control" id="celular" name="celular"
                                               placeholder="987654321" inputmode="tel"
                                               value="${fn:escapeXml(param.celular)}" required>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="nombres" class="form-label">Nombres</label>
                                        <input type="text" class="form-control" id="nombres" name="nombres"
                                               placeholder="Tus nombres" value="${fn:escapeXml(param.nombres)}" required>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="apellidos" class="form-label">Apellidos</label>
                                        <input type="text" class="form-control" id="apellidos" name="apellidos"
                                               placeholder="Tus apellidos" value="${fn:escapeXml(param.apellidos)}" required>
                                    </div>
                                    <div class="col-12">
                                        <label for="email" class="form-label">Correo electrónico</label>
                                        <input type="email" class="form-control" id="email" name="email"
                                               placeholder="nombre@ejemplo.com" value="${fn:escapeXml(param.email)}" required>
                                        <div class="form-text">Usaremos tu correo para identificarte en WashControl.</div>
                                    </div>
                                </div>
                            </section>

                            <section class="rv-tarjeta">
                                <div class="rv-tarjeta-titulo">
                                    <i class="fa-solid fa-car" aria-hidden="true"></i>
                                    <div>
                                        <h2>3. Datos del vehículo</h2>
                                        <small>Quedará registrado a tu nombre para próximas reservas.</small>
                                    </div>
                                </div>
                                <div class="row g-3">
                                    <div class="col-md-6">
                                        <label for="placa" class="form-label">Placa</label>
                                        <input type="text" class="form-control" id="placa" name="placa"
                                               placeholder="ABC-123" maxlength="10"
                                               value="${fn:escapeXml(param.placa)}" required>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="tipo" class="form-label">Tipo de vehículo</label>
                                        <select class="form-select" id="tipo" name="tipo" required>
                                            <option value="">Selecciona una categoría</option>
                                            <c:forEach var="cat" items="${categorias}">
                                                <option value="${fn:escapeXml(cat)}" ${cat == param.tipo ? 'selected' : ''}>
                                                    <c:out value="${cat}" /></option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="marca" class="form-label">Marca</label>
                                        <input type="text" class="form-control" id="marca" name="marca"
                                               placeholder="Toyota" value="${fn:escapeXml(param.marca)}" required>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="modelo" class="form-label">Modelo</label>
                                        <input type="text" class="form-control" id="modelo" name="modelo"
                                               placeholder="Corolla 2020" value="${fn:escapeXml(param.modelo)}" required>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="color" class="form-label">Color</label>
                                        <input type="text" class="form-control" id="color" name="color"
                                               placeholder="Blanco" value="${fn:escapeXml(param.color)}" required>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="anio" class="form-label">Año</label>
                                        <input type="text" class="form-control" id="anio" name="anio"
                                               placeholder="2022" maxlength="4" inputmode="numeric"
                                               value="${fn:escapeXml(param.anio)}" required>
                                    </div>
                                </div>
                            </section>

                            <section class="rv-tarjeta">
                                <div class="rv-tarjeta-titulo">
                                    <i class="fa-solid fa-note-sticky" aria-hidden="true"></i>
                                    <div>
                                        <h2>4. Indicaciones <span class="fw-normal text-muted">(opcional)</span></h2>
                                        <small>Cuéntanos algún detalle importante del vehículo.</small>
                                    </div>
                                </div>
                                <textarea class="form-control" id="indicaciones" name="indicaciones" rows="3"
                                          maxlength="500" placeholder="Ej.: tiene un rayón en la puerta trasera">${fn:escapeXml(param.indicaciones)}</textarea>
                            </section>
                        </c:when>
                        <c:otherwise>
                            <section class="rv-tarjeta text-center py-5">
                                <i class="fa-solid fa-spray-can fa-3x mb-3" style="color:var(--rv-primary)" aria-hidden="true"></i>
                                <h2 class="h4">Todavía no hay servicios publicados</h2>
                                <p class="text-muted mb-3">Vuelve a consultar en unos minutos.</p>
                                <a class="btn btn-outline-secondary" href="${ctx}/inicio">Volver al inicio</a>
                            </section>
                        </c:otherwise>
                    </c:choose>
                </div>

                <div class="col-lg-4">
                    <aside class="rv-resumen">
                        <h2><i class="fa-solid fa-receipt" aria-hidden="true"></i> Resumen de tu reserva</h2>
                        <div class="rv-resumen-fila">
                            <span>Servicio</span>
                            <span id="resumenServicio">
                                <c:out value="${servicioSeleccionado == null ? '—' : servicioSeleccionado.nombre}" />
                            </span>
                        </div>
                        <div class="rv-resumen-fila">
                            <span>Fecha</span><span id="resumenFecha">${fn:escapeXml(fechaSeleccionada)}</span>
                        </div>
                        <div class="rv-resumen-fila">
                            <span>Horario</span><span id="resumenHora">${fn:escapeXml(param.hora)}</span>
                        </div>
                        <div class="rv-resumen-fila">
                            <span>Duración</span>
                            <span><c:out value="${servicioSeleccionado == null ? '—' : servicioSeleccionado.duracionTexto}" /></span>
                        </div>
                        <div class="rv-resumen-precio">
                            <span class="text-muted">Total estimado</span>
                            <strong id="resumenPrecio">
                                <c:out value="${servicioSeleccionado == null ? '—' : servicioSeleccionado.precioFormateado}" />
                            </strong>
                        </div>
                        <button type="submit" class="rv-btn-confirmar" id="btnConfirmar"
                                ${empty servicios ? 'disabled' : ''}>
                            <i class="fa-solid fa-circle-check" aria-hidden="true"></i> Confirmar reserva
                        </button>
                        <p class="rv-aviso">
                            <i class="fa-solid fa-shield-halved" aria-hidden="true"></i>
                            Al confirmar creamos tu cuenta con una contraseña temporal. La verás en la siguiente pantalla.
                        </p>
                        <p class="rv-aviso mb-0">
                            <i class="fa-solid fa-lock" aria-hidden="true"></i>
                            Tu reserva queda pendiente de confirmación y podrás seguirla desde Mi panel.
                        </p>
                    </aside>
                </div>
            </div>
        </div>
    </form>
</div>

<%-- El flash, los scripts comunes, el chat y el footer los inyecta publica-footer.jspf al final. --%>
<script>
    (function () {
        var form = document.getElementById('formReserva');
        var modo = document.getElementById('modoReserva');
        var dni = document.getElementById('dni');
        var nombres = document.getElementById('nombres');
        var apellidos = document.getElementById('apellidos');
        var token = document.getElementById('dniToken');
        var estado = document.getElementById('estadoDni');
        var botonDni = document.getElementById('btnVerificarDni');

        function recargar() {
            modo.value = 'actualizar';
            form.submit();
        }
        document.getElementById('id_servicio').addEventListener('change', recargar);
        document.getElementById('fecha_reserva').addEventListener('change', recargar);

        document.querySelectorAll('input[name="hora"]').forEach(function (radio) {
            radio.addEventListener('change', function () {
                document.getElementById('resumenHora').textContent = radio.value;
            });
        });

        function limpiarVerificacion() {
            token.value = '';
            nombres.readOnly = false;
            apellidos.readOnly = false;
            estado.className = 'rv-estado-dni';
            estado.textContent = '';
        }
        [dni, nombres, apellidos].forEach(function (campo) {
            campo.addEventListener('input', limpiarVerificacion);
        });

        botonDni.addEventListener('click', function () {
            var numero = dni.value.trim();
            if (!/^\d{8}$/.test(numero)) {
                estado.className = 'rv-estado-dni error';
                estado.textContent = 'Ingresa un DNI de 8 dígitos.';
                return;
            }
            limpiarVerificacion();
            botonDni.disabled = true;
            estado.className = 'rv-estado-dni';
            estado.textContent = 'Consultando DNI…';

            fetch('${ctx}/api/dni-publico', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                    'X-CSRF-Token': '${fn:escapeXml(csrf)}'
                },
                body: JSON.stringify({ dni: numero })
            })
            .then(function (respuesta) { return respuesta.json().then(function (datos) { return { status: respuesta.status, datos: datos }; }); })
            .then(function (resultado) {
                if (resultado.status >= 200 && resultado.status < 300 && resultado.datos.ok) {
                    nombres.value = resultado.datos.nombres;
                    apellidos.value = resultado.datos.apellidos;
                    nombres.readOnly = true;
                    apellidos.readOnly = true;
                    token.value = resultado.datos.token;
                    estado.className = 'rv-estado-dni ok';
                    estado.textContent = '✓ DNI verificado: ' + resultado.datos.nombres + ' ' + resultado.datos.apellidos;
                } else {
                    estado.className = 'rv-estado-dni error';
                    estado.textContent = resultado.datos.error || 'No se pudo verificar. Puedes digitar tus datos manualmente.';
                }
            })
            .catch(function () {
                estado.className = 'rv-estado-dni error';
                estado.textContent = 'No se pudo conectar. Puedes digitar tus datos manualmente.';
            })
            .finally(function () { botonDni.disabled = false; });
        });

        form.addEventListener('submit', function () {
            var boton = document.getElementById('btnConfirmar');
            if (modo.value === 'confirmar') { boton.disabled = true; }
            var hora = form.querySelector('input[name="hora"]:checked');
            if (!hora) {
                window.Alerta.error('Selecciona un horario disponible.');
                boton.disabled = false;
                return false;
            }
            return true;
        });
    })();
</script>

<%@ include file="/WEB-INF/views/layout/publica-footer.jspf" %>
