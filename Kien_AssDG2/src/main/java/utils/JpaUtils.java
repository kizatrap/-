package utils;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public class JpaUtils {
    private static EntityManagerFactory factory;

    public static EntityManager getEntityManager() {
        if (factory == null || !factory.isOpen()) {
            // Đảm bảo chữ trong ngoặc kép khớp 100% với name bên persistence.xml
            factory = Persistence.createEntityManagerFactory("Duy_AssGD2_PU");
        }
        return factory.createEntityManager();
    }

    public static void shutDown() {
        if (factory != null && factory.isOpen()) {
            factory.close();
        }
    }
}