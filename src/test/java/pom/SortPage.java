package pom;
import org.openqa.selenium.*;
public class SortPage {
 private final WebDriver driver;
 public SortPage(WebDriver driver){this.driver=driver;}
 public boolean sortOptionsVisible(){return driver.findElements(By.xpath("//*[contains(.,'Sort') or contains(.,'Popularity') or contains(.,'Price -- Low to High')]")).stream().anyMatch(WebElement::isDisplayed);}
}
