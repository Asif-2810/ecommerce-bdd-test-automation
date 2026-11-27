package pom;
import org.openqa.selenium.*;
public class WishlistPage {
 private final WebDriver driver;
 public WishlistPage(WebDriver driver){this.driver=driver;}
 public boolean wishlistEntryVisible(){return driver.findElements(By.xpath("//*[contains(translate(.,'WISHLIST','wishlist'),'wishlist')]")).stream().anyMatch(WebElement::isDisplayed);}
}
