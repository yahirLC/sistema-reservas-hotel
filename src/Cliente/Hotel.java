package Cliente;

import com.formdev.flatlaf.FlatLightLaf;
import java.awt.AWTEvent;
import java.awt.Color;
import java.awt.Component;
import java.awt.Container;
import java.awt.Image;
import java.awt.Insets;
import java.awt.Toolkit;
import java.awt.Window;
import java.awt.event.WindowEvent;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;
import javax.swing.JButton;
import javax.swing.JFrame;
import javax.swing.UIManager;

public class Hotel extends javax.swing.JFrame {

    protected Date fechaentrada;
    protected Date fechasalida;

    // títulos de cada ventana (se asignan automáticamente al abrirlas)
    private static final Map<String, String> TITULOS = new HashMap<>();

    static {
        TITULOS.put("Bienvenida", "Hotel Bahía de Oro");
        TITULOS.put("Login", "Iniciar sesión");
        TITULOS.put("Menu", "Menú principal");
        TITULOS.put("Cuartos", "Cuartos");
        TITULOS.put("CuartosBuscar", "Seleccionar cuarto");
        TITULOS.put("Clientes", "Clientes");
        TITULOS.put("ClientesBuscar", "Seleccionar cliente");
        TITULOS.put("ClientesEliminados", "Clientes eliminados");
        TITULOS.put("Reservacion", "Reservaciones");
        TITULOS.put("Pago", "Pagos");
        TITULOS.put("Ticket", "Ticket de pago");
        TITULOS.put("Trabajador", "Trabajadores");
    }

    public static void main(String[] args) {

        aplicarTema();

        Bienvenida bn = new Bienvenida();
        bn.setVisible(true);

    }

    // Tema visual moderno (FlatLaf) con el color turquesa del hotel
    public static void aplicarTema() {
        Color turquesa = new Color(0x2E8B84);

        UIManager.put("@accentColor", "#2E8B84");
        FlatLightLaf.setup();

        UIManager.put("Component.arc", 8);
        UIManager.put("Button.arc", 10);
        UIManager.put("TextComponent.arc", 8);
        UIManager.put("Component.focusWidth", 1);
        UIManager.put("Button.margin", new Insets(2, 6, 2, 6));
        UIManager.put("Button.default.background", turquesa);
        UIManager.put("Button.default.foreground", Color.WHITE);

        UIManager.put("Table.rowHeight", 24);
        UIManager.put("Table.showHorizontalLines", true);
        UIManager.put("Table.showVerticalLines", false);
        UIManager.put("Table.intercellSpacing", new java.awt.Dimension(0, 1));
        UIManager.put("Table.alternateRowColor", new Color(0xF3F8F8));
        UIManager.put("Table.selectionBackground", new Color(0xCDE7E4));
        UIManager.put("Table.selectionForeground", new Color(0x1C2733));
        UIManager.put("TableHeader.background", new Color(0xE6F1F0));
        UIManager.put("TableHeader.height", 28);
        UIManager.put("TableHeader.separatorColor", new Color(0xD3E3E1));
        UIManager.put("ScrollBar.showButtons", false);
        UIManager.put("ScrollBar.width", 10);
        UIManager.put("ScrollBar.thumbArc", 999);
        UIManager.put("ScrollBar.thumbInsets", new Insets(2, 2, 2, 2));
        UIManager.put("TitlePane.unifiedBackground", true);

        // título, icono y ajustes de cada ventana al abrirse
        Toolkit.getDefaultToolkit().addAWTEventListener(evento -> {
            if (evento.getID() == WindowEvent.WINDOW_OPENED) {
                ajustarVentana(((WindowEvent) evento).getWindow());
            }
        }, AWTEvent.WINDOW_EVENT_MASK);
    }

    public static void ajustarVentana(Window w) {
        if (w instanceof JFrame) {
            JFrame f = (JFrame) w;
            String titulo = TITULOS.get(f.getClass().getSimpleName());
            if (titulo != null && (f.getTitle() == null || f.getTitle().isEmpty())) {
                f.setTitle(titulo);
            }
            Image icono = Toolkit.getDefaultToolkit().getImage(ClassLoader.getSystemResource("Imagenes/ICO_HOTEL.png"));
            if (icono != null) {
                f.setIconImage(icono);
            }
        }
        ajustarBotones(w);
    }

    // los botones pequeños (✕, 🔎, …) no caben con los márgenes del tema: se les quitan
    private static void ajustarBotones(Container c) {
        for (Component hijo : c.getComponents()) {
            if (hijo instanceof JButton) {
                JButton b = (JButton) hijo;
                String texto = b.getText();
                // la lupa se dibuja con el ícono del tema (el emoji no existe en todas las fuentes)
                if ("🔎".equals(texto)) {
                    b.setText("");
                    b.setIcon(new com.formdev.flatlaf.icons.FlatSearchIcon());
                    if (b.getToolTipText() == null) {
                        b.setToolTipText("Buscar");
                    }
                } else if ("✕".equals(texto) && b.getFont().canDisplay('✕') == false) {
                    b.setText("X");
                } else if ("…".equals(texto) && b.getFont().canDisplay('…') == false) {
                    b.setText("...");
                }
            }
            if (hijo instanceof JButton && hijo.getWidth() > 0 && hijo.getWidth() <= 44) {
                JButton b = (JButton) hijo;
                b.setMargin(new Insets(0, 0, 0, 0));
                b.putClientProperty("JButton.buttonType", "toolBarButton");
                b.setBorderPainted(true);
            }
            if (hijo instanceof Container) {
                ajustarBotones((Container) hijo);
            }
        }
    }

}
