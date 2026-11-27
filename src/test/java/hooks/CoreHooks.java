package hooks;
import driverSetup.DriverFactory;
import io.cucumber.java.*;
import org.openqa.selenium.*;
import java.nio.file.*;
import java.io.IOException;
public class CoreHooks {
 @Before public void setUp(){DriverFactory.getDriver();}
 @After public void tearDown(Scenario scenario){
  WebDriver driver=DriverFactory.getDriver();
  if(scenario.isFailed()){
   try{
    byte[] shot=((TakesScreenshot)driver).getScreenshotAs(OutputType.BYTES);
    scenario.attach(shot,"image/png","Failure screenshot - "+scenario.getName());
    Path dir=Paths.get("target","screenshots");Files.createDirectories(dir);
    String safe=scenario.getName().replaceAll("[^a-zA-Z0-9._-]","_");
    Files.write(dir.resolve(safe+".png"),shot);
   }catch(IOException|WebDriverException e){System.err.println("Could not save failure screenshot: "+e.getMessage());}
  }
  DriverFactory.quitDriver();
 }
}
