<%-- Confirmación de la reserva pública. La contraseña temporal se muestra SOLAMENTE aquí. --%>
<% request.setAttribute("tituloPagina", "Reserva confirmada | WashControl"); request.setAttribute("paginaActiva", "reservar"); %>
<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<%@ include file="/WEB-INF/views/layout/publica-css.jspf" %>

<style>
    .cf {
        --cf-primary: #0e7490; --cf-primary-2: #0891b2; --cf-ink: #0f172a; --cf-muted: #64748b;
        --cf-line: #e5e9f0; --cf-soft: #f5f7fa;
        min-height: 100vh; background: var(--cf-soft); color: var(--cf-ink);
    }
    .cf-nav { background: #fff; border-bottom: 1px solid var(--cf-line); padding: .7rem 0; }
    .cf-nav .marca-logo { width: 40px; height: 40px; }
    .cf-nav .marca-texto { color: var(--cf-ink); font-size: 1.15rem; font-weight: 800; }
    .cf-nav .marca-subtitulo { color: var(--cf-muted); font-size: .6rem; letter-spacing: .12em; text-transform: uppercase; }
    .cf-contenido { padding: 58px 0 80px; }
    .cf-tarjeta {
        background: #fff; border: 1px solid var(--cf-line); border-radius: 22px;
        padding: 38px; box-shadow: 0 18px 44px rgba(15,23,42,.08);
    }
    .cf-check {
        width: 74px; height: 74px; border-radius: 22px; display: inline-flex; align-items: center; justify-content: center;
        background: linear-gradient(135deg, var(--cf-primary), var(--cf-primary-2)); color: #fff;
        font-size: 2rem; box-shadow: 0 14px 28px rgba(14,116,144,.25); margin-bottom: 22px;
    }
    .cf-tarjeta h1 { font-size: clamp(1.7rem, 3.5vw, 2.3rem); font-weight: 800; letter-spacing: -.02em; margin-bottom: 10px; }
    .cf-tarjeta > p { color: var(--cf-muted); line-height: 1.7; }
    .cf-datos { display: grid; grid-template-columns: repeat(auto-fit, minmax(210px, 1fr)); gap: 14px; margin: 28px 0; }
    .cf-dato { border: 1px solid var(--cf-line); border-radius: 14px; padding: 16px 18px; background: #fcfcff; }
    .cf-dato small { display: block; color: var(--cf-muted); font-size: .76rem; text-transform: uppercase; letter-spacing: .07em; margin-bottom: 6px; }
    .cf-dato strong { font-size: 1rem; }
    .cf-clave {
        border: 1px solid #8fc9d8; border-radius: 16px; background: #edf7f9; padding: 22px; margin-bottom: 24px;
    }
    .cf-clave h2 { font-size: 1rem; font-weight: 800; margin-bottom: 6px; }
    .cf-clave p { color: #155e75; font-size: .86rem; margin-bottom: 14px; }
    .cf-clave-valor {
        display: flex; align-items: center; justify-content: space-between; gap: 12px;
        background: #fff; border: 1px dashed #8fc9d8; border-radius: 12px; padding: 13px 16px;
    }
    .cf-clave-valor code { font-size: 1.35rem; font-weight: 800; letter-spacing: .1em; color: var(--cf-primary); }
    .cf-credencial { margin-bottom: 10px; }
    .cf-credencial > small {
        display: block; color: #155e75; font-size: .74rem; font-weight: 800;
        text-transform: uppercase; letter-spacing: .07em; margin-bottom: 6px;
    }
    .cf-acciones { display: flex; flex-wrap: wrap; gap: 12px; }
    .cf-btn {
        display: inline-flex; align-items: center; justify-content: center; gap: 9px;
        border-radius: 12px; padding: 13px 22px; font-weight: 700; border: 1px solid transparent;
    }
    .cf-btn-primary { background: linear-gradient(135deg, var(--cf-primary), var(--cf-primary-2)); color: #fff; }
    .cf-btn-primary:hover { color: #fff; filter: brightness(1.08); }
    .cf-btn-outline { background: #fff; border-color: var(--cf-line); color: var(--cf-ink); }
    .cf-btn-outline:hover { border-color: var(--cf-primary); color: var(--cf-primary); }
    .cf-nota { margin-top: 26px; padding-top: 20px; border-top: 1px solid var(--cf-line); color: var(--cf-muted); font-size: .84rem; line-height: 1.7; }
    .cf-nota i { color: var(--cf-primary); }
</style>

<div class="sitio-publico cf">
    <%@ include file="/WEB-INF/views/layout/publica-nav.jspf" %>

    <main class="container cf-contenido">
        <div class="row justify-content-center">
            <div class="col-lg-9">
                <article class="cf-tarjeta">
                    <span class="cf-check"><i class="fa-solid fa-check" aria-hidden="true"></i></span>
                    <h1>¡Reserva registrada, <c:out value="${cliente.nombres}" />!</h1>
                    <p>Tu reserva quedó <strong>pendiente de confirmación</strong>. También creamos tu cuenta WashControl para que sigas el proceso desde Mi panel.</p>

                    <div class="cf-datos">
                        <div class="cf-dato">
                            <small>Número de reserva</small>
                            <strong>#<c:out value="${reserva.id}" /></strong>
                        </div>
                        <div class="cf-dato">
                            <small>Servicio</small>
                            <strong><c:out value="${servicio.nombre}" /></strong>
                        </div>
                        <div class="cf-dato">
                            <small>Fecha y hora</small>
                            <strong><c:out value="${reserva.fecha_reserva}" /> · <c:out value="${reserva.hora}" /></strong>
                        </div>
                        <div class="cf-dato">
                            <small>Vehículo</small>
                            <strong><c:out value="${vehiculo.placa}" /> · <c:out value="${vehiculo.marca}" /></strong>
                        </div>
                        <div class="cf-dato">
                            <small>Total estimado</small>
                            <strong><c:out value="${servicio.precioFormateado}" /></strong>
                        </div>
                        <div class="cf-dato">
                            <small>Estado</small>
                            <strong><c:out value="${reserva.estado_reserva}" /></strong>
                        </div>
                    </div>

                    <div class="cf-clave">
                        <h2><i class="fa-solid fa-key" aria-hidden="true"></i> Tus credenciales de acceso</h2>
                        <p>Guárdalas: la contraseña aparece una sola vez. Ingresa con estos dos datos desde la opción <strong>Ingresar</strong>.</p>
                        <div class="cf-credencial">
                            <small>Usuario (tu DNI)</small>
                            <div class="cf-clave-valor">
                                <code id="usuarioCuenta"><c:out value="${usuarioCuenta}" /></code>
                                <button type="button" class="btn btn-sm btn-outline-secondary" id="copiarUsuario">
                                    <i class="fa-regular fa-copy" aria-hidden="true"></i> Copiar
                                </button>
                            </div>
                        </div>
                        <div class="cf-credencial">
                            <small>Contraseña temporal</small>
                            <div class="cf-clave-valor">
                                <code id="claveTemporal"><c:out value="${passwordTemporal}" /></code>
                                <button type="button" class="btn btn-sm btn-outline-secondary" id="copiarClave">
                                    <i class="fa-regular fa-copy" aria-hidden="true"></i> Copiar
                                </button>
                            </div>
                        </div>
                    </div>

                    <div class="cf-acciones">
                        <a class="cf-btn cf-btn-primary" href="${ctx}/login">
                            <i class="fa-solid fa-right-to-bracket" aria-hidden="true"></i> Ingresar a mi cuenta</a>
                        <a class="cf-btn cf-btn-outline" href="${ctx}/inicio">
                            <i class="fa-solid fa-house" aria-hidden="true"></i> Volver al inicio</a>
                        <button type="button" class="cf-btn cf-btn-outline" data-ia-open>
                            <i class="fa-solid fa-wand-magic-sparkles" aria-hidden="true"></i> Pregúntale a WashControl AI</button>
                    </div>

                    <p class="cf-nota mb-0">
                        <i class="fa-solid fa-circle-info" aria-hidden="true"></i>
                        Te recomendamos cambiar la contraseña desde tu perfil. Si necesitas modificar o cancelar la reserva,
                        ingresa a Mi panel → Reservas mientras esté pendiente o confirmada.
                    </p>
                </article>
            </div>
        </div>
    </main>
</div>

<%-- Los scripts comunes, el flash y el chat los inyecta publica-footer.jspf al final. --%>
<script>
    function copiarWc(id, mensaje) {
        var valor = document.getElementById(id).textContent.trim();
        if (navigator.clipboard && navigator.clipboard.writeText) {
            navigator.clipboard.writeText(valor).then(function () { window.Alerta.exito(mensaje); });
        } else {
            window.Alerta.exito(valor);
        }
    }
    document.getElementById('copiarUsuario').addEventListener('click', function () {
        copiarWc('usuarioCuenta', 'Usuario copiado.');
    });
    document.getElementById('copiarClave').addEventListener('click', function () {
        copiarWc('claveTemporal', 'Contraseña copiada.');
    });
</script>

<%@ include file="/WEB-INF/views/layout/publica-footer.jspf" %>
