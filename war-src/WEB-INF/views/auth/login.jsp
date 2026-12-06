<%-- Acceso público. El formulario envía usuario (o correo) y contraseña a POST /login. --%>
<%@ include file="/WEB-INF/views/layout/head.jspf" %>

<div class="auth-brand">
    <c:set var="brandCls" value="brand-publica" />
    <c:set var="brandHref" value="${ctx}/inicio" />
    <c:set var="brandSubtitulo" value="Lavado y detailing" />
    <%@ include file="/WEB-INF/views/layout/logo.jspf" %>
</div>

<style>
    .auth {
        --au-bg: #f5f7fa; --au-panel: #fff; --au-borde: #e5e9f0; --au-texto: #0f172a; --au-muted: #64748b;
        --au-primary: #0e7490; --au-primary-2: #0891b2;
        min-height: calc(100vh - 86px); background: var(--au-bg); color: var(--au-texto);
        display: flex; flex-direction: column;
    }
    .auth a { text-decoration: none; }
    .auth-nav { border-bottom: 1px solid var(--au-borde); background: #fff; padding: .65rem 0; }
    .auth-nav .btn { border-color: var(--au-borde); color: #475569; font-weight: 600; }
    .auth-nav .btn:hover { border-color: var(--au-primary); color: var(--au-primary); }
    .auth-cuerpo { flex: 1 1 auto; display: flex; align-items: stretch; }
    .auth-foto { position: relative; min-height: 420px; overflow: hidden; background: #0b1120; }
    .auth-foto img { position: absolute; inset: 0; width: 100%; height: 100%; object-fit: cover; }
    .auth-foto::after {
        content: ''; position: absolute; inset: 0;
        background: linear-gradient(180deg, rgba(8,15,32,.1) 0%, rgba(8,15,32,.86) 100%);
    }
    .auth-foto-texto { position: relative; z-index: 1; margin-top: auto; padding: 36px; color: #fff; }
    .auth-foto-texto h2 { font-weight: 800; font-size: 2rem; }
    .auth-foto-texto p { color: rgba(255,255,255,.85); margin-bottom: 0; line-height: 1.6; }
    .auth-panel { display: flex; align-items: center; justify-content: center; padding: 56px 24px; }
    .auth-tarjeta {
        width: 100%; max-width: 440px; background: #fff; border: 1px solid var(--au-borde);
        border-radius: 22px; padding: 38px; box-shadow: 0 18px 44px rgba(15,23,42,.07);
    }
    .auth-tarjeta h1 { color: var(--au-texto); font-weight: 800; font-size: 2rem; margin-bottom: 8px; letter-spacing: -.02em; }
    .auth-tarjeta > p { color: var(--au-muted); margin-bottom: 28px; line-height: 1.6; }
    .auth .form-label { color: #334155; font-weight: 650; font-size: .88rem; }
    .auth .form-control {
        background: #fff; border-color: #dde3ec; color: var(--au-texto); padding: 12px 14px; border-radius: 11px;
    }
    .auth .form-control:focus {
        background: #fff; border-color: var(--au-primary); box-shadow: 0 0 0 3px rgba(14,116,144,.13); color: var(--au-texto);
    }
    .auth .form-control::placeholder { color: #94a3b8; }
    .auth .input-group .btn { border-color: #dde3ec; border-radius: 0 11px 11px 0; color: #64748b; background: #fff; }
    .auth .btn-auth {
        background: linear-gradient(135deg, var(--au-primary), var(--au-primary-2)); border: 0; color: #fff; font-weight: 700;
        padding: 13px 18px; border-radius: 12px;
    }
    .auth .btn-auth:hover { filter: brightness(1.08); color: #fff; }
    .auth-enlaces { display: flex; flex-wrap: wrap; justify-content: space-between; gap: 8px; font-size: .88rem; margin-bottom: 24px; }
    .auth-enlaces a, .auth-pie a, .auth-ia a, .auth-ia button { color: var(--au-primary); font-weight: 650; }
    .auth-enlaces a:hover, .auth-pie a:hover { color: var(--au-primary-2); text-decoration: underline; }
    .auth-pie { margin-top: 24px; color: var(--au-muted); font-size: .9rem; text-align: center; }
    .auth-ia { margin-top: 12px; text-align: center; color: var(--au-muted); font-size: .86rem; }
    .auth-ia button { border: 0; background: none; padding: 0; font: inherit; }
    .auth-ia button:hover { text-decoration: underline; }
    @media (min-width: 992px) { .auth-foto-texto { padding: 56px; } }
    @media (max-width: 991.98px) {
        .auth-foto { min-height: 260px; }
        .auth-panel { padding: 40px 20px; }
        .auth-tarjeta { padding: 28px 22px; }
    }
</style>

<div class="auth">
    <nav class="navbar auth-nav" aria-label="Navegación de acceso">
        <div class="container d-flex justify-content-end">
            <a class="btn btn-outline-secondary btn-sm" href="${ctx}/inicio">
                <i class="fa-solid fa-arrow-left" aria-hidden="true"></i> Volver al inicio
            </a>
        </div>
    </nav>

    <div class="container-fluid auth-cuerpo">
        <div class="row g-0 w-100">
            <div class="col-lg-6 auth-foto">
                <img src="${ctx}/assets/img/generated/login-detailing.jpg" alt="Detallado profesional de un vehículo">
                <div class="auth-foto-texto">
                    <h2>Bienvenido de nuevo</h2>
                    <p>Ingresa para continuar con tus reservas y el seguimiento de tus servicios.</p>
                </div>
            </div>

            <div class="col-lg-6 auth-panel">
                <div class="auth-tarjeta">
                    <h1>Iniciar sesión</h1>
                    <p>Usa tu usuario o correo registrado y tu contraseña.</p>

                    <form method="post" action="${ctx}/login" id="formLogin">
                        <input type="hidden" name="_csrf" value="${sessionScope.csrf}">

                        <div class="mb-3">
                            <label for="usuario" class="form-label">Usuario o correo</label>
                            <input type="text" class="form-control" id="usuario" name="usuario"
                                   placeholder="Tu usuario o correo" required autofocus autocomplete="username">
                        </div>

                        <div class="mb-3">
                            <label for="password" class="form-label">Contraseña</label>
                            <div class="input-group">
                                <input type="password" class="form-control" id="password" name="password"
                                       placeholder="Tu contraseña" required autocomplete="current-password">
                                <button class="btn btn-outline-secondary" type="button" id="verPassword"
                                        aria-label="Mostrar contraseña" aria-pressed="false">
                                    <i class="fa-solid fa-eye" aria-hidden="true"></i>
                                </button>
                            </div>
                        </div>

                        <div class="auth-enlaces">
                            <a href="${ctx}/registro">Crear cuenta</a>
                            <a href="${ctx}/recuperar">¿Olvidaste tu contraseña?</a>
                        </div>

                        <button type="submit" class="btn btn-auth w-100" id="btnIngresar">
                            <i class="fa-solid fa-right-to-bracket" aria-hidden="true"></i> Ingresar
                        </button>
                    </form>

                    <p class="auth-pie">¿Aún no tienes cuenta? <a href="${ctx}/registro">Regístrate aquí</a>
                        o <a href="${ctx}/reservar">reserva primero</a>.</p>
                    <p class="auth-ia">¿Necesitas ayuda?
                        <button type="button" data-ia-open>Pregúntale a WashControl AI</button>
                    </p>
                </div>
            </div>
        </div>
    </div>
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
        var ver = document.getElementById('verPassword');
        var pass = document.getElementById('password');
        ver.addEventListener('click', function () {
            var mostrar = pass.type === 'password';
            pass.type = mostrar ? 'text' : 'password';
            ver.setAttribute('aria-pressed', mostrar ? 'true' : 'false');
            ver.setAttribute('aria-label', mostrar ? 'Ocultar contraseña' : 'Mostrar contraseña');
            ver.querySelector('i').className = mostrar ? 'fa-solid fa-eye-slash' : 'fa-solid fa-eye';
        });

        document.getElementById('formLogin').addEventListener('submit', function () {
            var boton = document.getElementById('btnIngresar');
            boton.disabled = true;
        });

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
