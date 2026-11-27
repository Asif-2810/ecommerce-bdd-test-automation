package pom;
import org.openqa.selenium.*;
public class FilterPage {
 private final WebDriver driver;
 public FilterPage(WebDriver driver){this.driver=driver;}
 public boolean filterLabelsVisible(){return driver.findElements(By.xpath("//*[contains(.,'Price') or contains(.,'Brand') or contains(.,'Customer Ratings')]")).stream().anyMatch(WebElement::isDisplayed);}
}
