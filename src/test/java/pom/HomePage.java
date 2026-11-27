package pom;
import org.openqa.selenium.*;
import org.openqa.selenium.support.ui.*;
import java.time.Duration;
public class HomePage {
 private final WebDriver driver; private final WebDriverWait wait;
 private final By searchBox=By.xpath("//input[contains(@placeholder,'Search') or contains(@title,'Search') or @type='text']");
 public HomePage(WebDriver driver){this.driver=driver;this.wait=new WebDriverWait(driver,Duration.ofSeconds(15));}
 public void flipCartWebsite(){driver.get("https://www.flipkart.com/");wait.until(d->!d.getTitle().trim().isEmpty());}
 public String getHomePageTitle(){return driver.getTitle();}
 public String getUrl(){return driver.getCurrentUrl();}
 public boolean searchBoxVisible(){return driver.findElements(searchBox).stream().anyMatch(WebElement::isDisplayed);}
 public void searchProduct(String term){WebElement box=wait.until(ExpectedConditions.elementToBeClickable(searchBox));box.clear();box.sendKeys(term,Keys.ENTER);}
 public boolean pageLoaded(){return driver.getCurrentUrl().contains("flipkart.com") && !driver.getTitle().isBlank();}
}
