package karate;

import com.intuit.karate.junit5.Karate;

/**
 * Test Runner para ejecutar todos los tests de Karate
 * Este runner ejecuta todos los features y genera un reporte consolidado
 * con todos los endpoints (posts, albums, users)
 */
public class TestRunner {
    
    /**
     * Ejecuta todos los tests de forma consolidada
     * Genera un único reporte HTML con todos los endpoints
     */
    @Karate.Test
    Karate testAll() {
        return Karate.run("classpath:features").relativeTo(getClass());
    }
}
