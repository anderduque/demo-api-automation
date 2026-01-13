package weather;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import static org.junit.jupiter.api.Assertions.*;
import org.junit.jupiter.api.Test;
import java.io.File;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import org.apache.commons.io.FileUtils;

class TestParallel {

    @Test
    void testParallel() {
        Results results = Runner.path("classpath:tests")
                .outputCucumberJson(true)
                .parallel(5);
        generateReport(results.getReportDir());
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }

    public static void generateReport(String karateOutputPath) {
        Collection<File> jsonFiles = FileUtils.listFiles(new File(karateOutputPath), new String[] {"json"}, true);
        List<File> jsonFilesList = new ArrayList<>(jsonFiles);
        GenerateCucumberReportParallel.generateReport(jsonFilesList, "target/cucumber-html-reports", "Weather API Automation");
    }

}
