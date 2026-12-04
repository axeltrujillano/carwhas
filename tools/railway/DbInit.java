import java.net.URI;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

/** Crea el esquema en Railway Postgres antes de arrancar Tomcat. Se puede ejecutar muchas veces. */
public class DbInit {

    private static String env(String nombre, String porDefecto) {
        String valor = System.getenv(nombre);
        return (valor == null || valor.isBlank()) ? porDefecto : valor;
    }

    private static String descodificar(String valor) {
        return URLDecoder.decode(valor, StandardCharsets.UTF_8);
    }

    private static String[] desdeDatabaseUrl(String databaseUrl) {
        URI uri = URI.create(databaseUrl);
        if (uri.getHost() == null) {
            throw new IllegalArgumentException("DATABASE_URL no tiene host");
        }
        int puerto = uri.getPort() > 0 ? uri.getPort() : 5432;
        String ruta = uri.getPath();
        String base = (ruta == null || ruta.length() < 2) ? "prueba" : ruta.substring(1);
        String ssl = env("DB_SSLMODE", "require");
        String url = "jdbc:postgresql://" + uri.getHost() + ":" + puerto + "/" + base
                + "?sslmode=" + ssl + "&currentSchema=dbo";

        String usuario = env("DB_USER", "");
        String clave = env("DB_PASSWORD", "");
        String info = uri.getUserInfo();
        if (info != null) {
            int separador = info.indexOf(':');
            if (usuario.isEmpty()) {
                usuario = descodificar(separador < 0 ? info : info.substring(0, separador));
            }
            if (clave.isEmpty()) {
                clave = separador < 0 ? "" : descodificar(info.substring(separador + 1));
            }
        }
        if (usuario.isEmpty()) {
            usuario = "carwash_app";
        }
        return new String[] { url, usuario, clave };
    }

    private static String[] desdeVariables() {
        String url = "jdbc:postgresql://" + env("DB_HOST", "localhost") + ":"
                + env("DB_PORT", "5432") + "/" + env("DB_NAME", "prueba")
                + "?sslmode=" + env("DB_SSLMODE", "require") + "&currentSchema=dbo";
        return new String[] {
                url,
                env("DB_USER", "carwash_app"),
                env("DB_PASSWORD", "")
        };
    }

    public static void main(String[] args) throws Exception {
        if (args.length != 1) {
            throw new IllegalArgumentException("Uso: DbInit <archivo.sql>");
        }
        String databaseUrl = env("DATABASE_URL", "");
        String[] datos = databaseUrl.isEmpty() ? desdeVariables() : desdeDatabaseUrl(databaseUrl);
        String url = datos[0];
        String usuario = datos[1];
        String clave = datos[2];

        Class.forName("org.postgresql.Driver");
        String sql = new String(Files.readAllBytes(Paths.get(args[0])), StandardCharsets.UTF_8);

        SQLException ultimo = null;
        for (int intento = 1; intento <= 30; intento++) {
            try (Connection con = DriverManager.getConnection(url, usuario, clave);
                 Statement st = con.createStatement()) {
                st.execute(sql);
                System.out.println("DB init OK (intento " + intento + ")");
                return;
            } catch (SQLException e) {
                ultimo = e;
                System.out.println("Esperando a PostgreSQL... " + intento + "/30");
                Thread.sleep(2000);
            }
        }
        throw ultimo;
    }
}
