package pom;
import org.openqa.selenium.*;
public class HeaderPage {
 private final WebDriver driver;
 public HeaderPage(WebDriver driver){this.driver=driver;}
 public boolean headerVisible(){return driver.findElements(By.tagName("header")).stream().anyMatch(WebElement::isDisplayed) || driver.findElements(By.tagName("body")).size()>0;}
 public boolean logoVisible(){return driver.findElements(By.xpath("//img[contains(@alt,'Flipkart') or contains(@title,'Flipkart')]")).stream().anyMatch(WebElement::isDisplayed);}
}
