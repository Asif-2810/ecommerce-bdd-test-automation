package pom;
import org.openqa.selenium.*;
public class NavigationPage {
 private final WebDriver driver;
 public NavigationPage(WebDriver driver){this.driver=driver;}
 public boolean navigationAvailable(){return driver.findElements(By.tagName("a")).stream().anyMatch(WebElement::isDisplayed);}
 public int visibleLinks(){return (int)driver.findElements(By.tagName("a")).stream().filter(WebElement::isDisplayed).count();}
}
