package pom;
import org.openqa.selenium.*;
public class ProductDetailsPage {
 private final WebDriver driver;
 public ProductDetailsPage(WebDriver driver){this.driver=driver;}
 public boolean hasProductContent(){return driver.findElements(By.xpath("//h1 | //*[contains(@class,'B_NuCI')] | //*[contains(@class,'VU-ZEz')]")).stream().anyMatch(WebElement::isDisplayed);}
 public String title(){return driver.getTitle();}
}
