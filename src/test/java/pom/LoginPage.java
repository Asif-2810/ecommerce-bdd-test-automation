package pom;
import org.openqa.selenium.*;
import org.openqa.selenium.support.ui.*;
import java.time.Duration;
public class LoginPage {
 private final WebDriver driver; private final WebDriverWait wait;
 public LoginPage(WebDriver driver){this.driver=driver;this.wait=new WebDriverWait(driver,Duration.ofSeconds(12));}
 public boolean loginEntryVisible(){return driver.findElements(By.xpath("//*[contains(translate(.,'LOGIN','login'),'login')]")).stream().anyMatch(WebElement::isDisplayed);}
 public void openLoginEntry(){driver.findElements(By.xpath("//*[contains(translate(.,'LOGIN','login'),'login')]")).stream().filter(WebElement::isDisplayed).findFirst().ifPresent(WebElement::click);}
}
