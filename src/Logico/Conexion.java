package Logico;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import javax.swing.JOptionPane;

// Conexión a la base de datos.
// Usa H2 embebida en memoria (modo compatible con MySQL), así la aplicación
// funciona sin instalar ningún servidor, tanto en escritorio como en el navegador.
// Los datos de demostración se cargan desde /db/hotel.sql la primera vez.
public class Conexion {

    public String url = "jdbc:h2:mem:hotel;MODE=MySQL;DATABASE_TO_LOWER=TRUE;DB_CLOSE_DELAY=-1";
    public String user = "sa";
    public String contra = "";

    private static boolean inicializada = false;

    public Conexion() {
    }

    // aqui se genera la conexion a la base de datos
    public Connection conectar() {

        Connection link = null;

        try {
            Class.forName("org.h2.Driver");
            link = DriverManager.getConnection(this.url, this.user, this.contra);
            inicializar(link);
            try (Statement st = link.createStatement()) {
                st.execute("SET SCHEMA hotel");
            }
        } catch (ClassNotFoundException | SQLException e) {
            JOptionPane.showMessageDialog(null, "No se ha podido conectar a la base de datos\n" + e.getMessage());
        }

        return link;
    }

    // crea las tablas y los datos de demostración si aún no existen
    private static synchronized void inicializar(Connection link) throws SQLException {
        if (inicializada) {
            return;
        }
        try (Statement st = link.createStatement();
                ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM information_schema.schemata WHERE schema_name = 'hotel'")) {
            rs.next();
            if (rs.getInt(1) == 0) {
                try (Statement init = link.createStatement()) {
                    init.execute("RUNSCRIPT FROM 'classpath:/db/hotel.sql' CHARSET 'UTF-8'");
                }
            }
        }
        inicializada = true;
    }

}
