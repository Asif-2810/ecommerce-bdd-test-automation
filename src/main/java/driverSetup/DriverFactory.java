package driverSetup;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeDriver;
public class DriverFactory {
 private static final ThreadLocal<WebDriver> DRIVER=new ThreadLocal<>();
 public static WebDriver getDriver(){if(DRIVER.get()==null){WebDriver d=new ChromeDriver();d.manage().window().maximize();DRIVER.set(d);}return DRIVER.get();}
 public static void quitDriver(){WebDriver d=DRIVER.get();if(d!=null){d.quit();DRIVER.remove();}}
}
