<%-- Recuperación pública. Sin token: pedir enlace. Con token: nueva contraseña.
     Aviso honesto: no hay SMTP, el enlace se muestra en pantalla (request attribute "enlace"). --%>
<%@ include file="/WEB-INF/views/layout/head.jspf" %>

<div class="auth-brand">
    <c:set var="brandCls" value="brand-publica" />
    <c:set var="brandHref" value="${ctx}/inicio" />
    <c:set var="brandSubtitulo" value="Gestión de carwash" />
    <%@ include file="/WEB-INF/views/layout/logo.jspf" %>
</div>

<c:set var="tokenActual" value="${not empty token ? token : param.token}" />

<style>
    .auth { --au-bg: #09090b; --au-panel: #111115; --au-borde: #27272a; --au-texto: #e4e4e7; --au-muted: #a1a1aa;
            min-height: calc(100vh - 86px); background: var(--au-bg); color: var(--au-texto); display: flex; flex-direction: column; }
    .auth a { text-decoration: none; }
    .auth-nav { border-bottom: 1px solid var(--au-borde); background: rgba(9,9,11,.94); }
    .auth-cuerpo { flex: 1 1 auto; display: flex; align-items: center; justify-content: center; padding: 48px 20px; }
    .auth-tarjeta { width: 100%; max-width: 500px; background: var(--au-panel); border: 1px solid var(--au-borde);
                    border-radius: 16px; padding: 36px; }
    .auth-tarjeta h1 { color: #fff; font-weight: 800; font-size: 1.8rem; margin-bottom: 8px; }
    .auth-tarjeta > p.subtitulo { color: var(--au-muted); margin-bottom: 24px; }
    .auth .form-label { color: #d4d4d8; font-weight: 600; font-size: .88rem; margin-bottom: 5px; }
    .auth .form-control { background: #0c0c0f; border-color: var(--au-borde); color: var(--au-texto); padding: 12px 14px; }
    .auth .form-control:focus { background: #0c0c0f; border-color: #0891b2; box-shadow: 0 0 0 3px rgba(8,145,178,.18); color: #fff; }
    .auth .form-control::placeholder { color: #71717a; }
    .auth .btn-auth { background: linear-gradient(135deg, #0e7490, #0891b2); border: 0; color: #fff; font-weight: 700;
                      padding: 12px 18px; border-radius: 10px; }
    .auth .btn-auth:hover { filter: brightness(1.1); color: #fff; }
    .auth-aviso { border: 1px solid rgba(245,158,11,.35); background: rgba(245,158,11,.08); color: #fcd34d;
                  border-radius: 10px; padding: 12px 14px; font-size: .88rem; margin-bottom: 20px; }
    .auth-enlace { display: block; color: #67e8f9; overflow-wrap: anywhere; font-size: .88rem; }
    .auth-enlace:hover { color: #fff; text-decoration: underline; }
    .auth-pie { margin-top: 22px; color: var(--au-muted); font-size: .9rem; text-align: center; }
    .auth-pie a { color: #67e8f9; }
    .auth-pie a:hover { color: #fff; text-decoration: underline; }
    .auth-nota { color: var(--au-muted); font-size: .82rem; margin-top: 4px; }
    .auth-ia { margin-top: 10px; text-align: center; color: var(--au-muted); font-size: .85rem; }
    .auth-ia button { border: 0; background: none; color: #67e8f9; padding: 0; font: inherit; }
    .auth-ia button:hover { text-decoration: underline; }
</style>

<div class="auth">
    <nav class="navbar auth-nav" aria-label="Navegación de recuperación">
        <div class="container d-flex justify-content-end">
            <a class="btn btn-outline-secondary btn-sm" href="${ctx}/login">
                <i class="fa-solid fa-arrow-left" aria-hidden="true"></i> Volver al ingreso
            </a>
        </div>
    </nav>

    <main class="auth-cuerpo">
        <div class="auth-tarjeta">
            <c:choose>
                <%-- ===== Con token: establecer nueva contraseña ===== --%>
                <c:when test="${not empty tokenActual}">
                    <h1>Nueva contraseña</h1>
                    <p class="subtitulo">Ingresá tu nueva contraseña para completar el cambio.</p>

                    <form method="post" action="${ctx}/recuperar" id="formCambiar">
                        <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                        <input type="hidden" name="accion" value="cambiar">
                        <input type="hidden" name="token" value="${fn:escapeXml(tokenActual)}">

                        <div class="mb-3">
                            <label for="password" class="form-label">Nueva contraseña</label>
                            <input type="password" class="form-control" id="password" name="password"
                                   placeholder="Mínimo 8 caracteres" required minlength="8"
                                   autofocus autocomplete="new-password">
                            <div class="auth-nota">Debe tener al menos 8 caracteres.</div>
                        </div>
                        <div class="mb-4">
                            <label for="confirmar" class="form-label">Confirmar contraseña</label>
                            <input type="password" class="form-control" id="confirmar" name="confirmar"
                                   placeholder="Repite tu contraseña" required minlength="8" autocomplete="new-password">
                        </div>

                        <button type="submit" class="btn btn-auth w-100" id="btnCambiar">
                            <i class="fa-solid fa-key" aria-hidden="true"></i> Cambiar contraseña
                        </button>
                    </form>

                    <p class="auth-pie">¿Necesitás otro enlace? <a href="${ctx}/recuperar">Solicitar uno nuevo</a>.</p>
                </c:when>

                <%-- ===== Sin token: solicitar enlace ===== --%>
                <c:otherwise>
                    <h1>Recuperar contraseña</h1>
                    <p class="subtitulo">Ingresá el correo asociado a tu cuenta para generar un enlace de recuperación.</p>

                    <div class="auth-aviso" role="note">
                        Esta instalación no tiene correo saliente configurado: no se envía ningún mensaje.
                        El enlace se genera y se muestra en esta misma pantalla.
                    </div>

                    <form method="post" action="${ctx}/recuperar" id="formSolicitar">
                        <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                        <input type="hidden" name="accion" value="solicitar">

                        <div class="mb-4">
                            <label for="email" class="form-label">Correo electrónico</label>
                            <input type="email" class="form-control" id="email" name="email"
                                   placeholder="nombre@ejemplo.com" required autofocus autocomplete="email">
                        </div>

                        <button type="submit" class="btn btn-auth w-100" id="btnSolicitar">
                            <i class="fa-solid fa-link" aria-hidden="true"></i> Generar enlace
                        </button>
                    </form>

                    <p class="auth-pie">¿Recordaste tu contraseña? <a href="${ctx}/login">Ingresá aquí</a>.</p>
                </c:otherwise>
            </c:choose>

            <c:if test="${not empty mensaje}">
                <div class="alert alert-info mt-4 mb-0" role="status"><c:out value="${mensaje}" /></div>
            </c:if>

            <c:if test="${not empty enlace}">
                <div class="alert alert-warning mt-4 mb-0" role="status">
                    <strong>Enlace generado.</strong> No se envió ningún correo: copiá y abrí este enlace para continuar.
                    <a class="auth-enlace mt-2" href="${fn:escapeXml(enlace)}"><c:out value="${enlace}" /></a>
                </div>
            </c:if>

            <p class="auth-ia">¿Necesitas ayuda?
                <button type="button" data-ia-open>Pregúntale a WashControl AI</button>
            </p>
        </div>
    </main>
</div>

<c:if test="${not empty sessionScope.flashMsg}">
    <div id="flash" data-tipo="${sessionScope.flashTipo}" data-msg="${fn:escapeXml(sessionScope.flashMsg)}"></div>
    <c:remove var="flashMsg" scope="session" />
    <c:remove var="flashTipo" scope="session" />
</c:if>

<script src="${ctx}/assets/libs/bootstrap/js/bootstrap.bundle.min.js"></script>
<script src="${ctx}/assets/libs/sweetalert2/sweetalert2.all.min.js"></script>
<script src="${ctx}/assets/js/app.js"></script>

<%@ include file="/WEB-INF/views/layout/chat-ia.jspf" %>
<script>
    (function () {
        var form = document.getElementById('formCambiar');
        if (form) {
            var pass = document.getElementById('password');
            var conf = document.getElementById('confirmar');
            form.addEventListener('submit', function (evento) {
                if (pass.value.length < 8) {
                    evento.preventDefault();
                    window.Alerta.error('La contraseña debe tener al menos 8 caracteres.');
                    pass.focus();
                    return;
                }
                if (pass.value !== conf.value) {
                    evento.preventDefault();
                    window.Alerta.error('La contraseña y la confirmación no coinciden.');
                    conf.focus();
                    return;
                }
                document.getElementById('btnCambiar').disabled = true;
            });
        }

        var solicitar = document.getElementById('formSolicitar');
        if (solicitar) {
            solicitar.addEventListener('submit', function () {
                document.getElementById('btnSolicitar').disabled = true;
            });
        }

        document.querySelectorAll('[data-ia-open]').forEach(function (boton) {
            boton.addEventListener('click', function () {
                var fab = document.getElementById('chat-ia-btn');
                if (fab) { fab.click(); }
            });
        });
    })();
</script>
</body>
</html>
