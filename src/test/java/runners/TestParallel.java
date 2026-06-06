package runners;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import net.masterthought.cucumber.Configuration;
import net.masterthought.cucumber.ReportBuilder;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.util.ArrayList;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;

class TestParallel {

    @Test
    void testAll() {
        // Ejecuta todas las carpetas en paralelo
        Results results = Runner.path("classpath:features")
                .outputCucumberJson(true)
                .parallel(4);
        
        // Genera el reporte de Cucumber
        generateReport(results.getReportDir());
        
        // Falla si algun test falló
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }

    public static void generateReport(String karateOutputPath) {
        File reportDir = new File(karateOutputPath);
        File[] jsonFiles = reportDir.listFiles((dir, name) -> name.endsWith(".json"));
        
        if (jsonFiles == null || jsonFiles.length == 0) {
            System.out.println("No se encontraron archivos JSON para el reporte.");
            return;
        }

        List<String> jsonPaths = new ArrayList<>();
        for (File file : jsonFiles) {
            jsonPaths.add(file.getAbsolutePath());
        }

        Configuration config = new Configuration(new File("build"), "Prueba Backend QA Platzi");
        ReportBuilder reportBuilder = new ReportBuilder(jsonPaths, config);
        reportBuilder.generateReports();
    }
}
