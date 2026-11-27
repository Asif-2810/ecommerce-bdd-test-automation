package pom;
import org.openqa.selenium.*;
public class CartPage {
 private final WebDriver driver;
 public CartPage(WebDriver driver){this.driver=driver;}
 public boolean cartEntryVisible(){return driver.findElements(By.xpath("//*[contains(translate(.,'CART','cart'),'cart')]")).stream().anyMatch(WebElement::isDisplayed);}
 public void openCart(){driver.findElements(By.xpath("//*[contains(translate(.,'CART','cart'),'cart')]")).stream().filter(WebElement::isDisplayed).findFirst().ifPresent(WebElement::click);}
}
