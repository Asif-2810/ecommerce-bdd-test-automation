package pom;
import org.openqa.selenium.*;
public class FooterPage {
 private final WebDriver driver;
 public FooterPage(WebDriver driver){this.driver=driver;}
 public boolean footerVisible(){return driver.findElements(By.tagName("footer")).stream().anyMatch(WebElement::isDisplayed);}
}
