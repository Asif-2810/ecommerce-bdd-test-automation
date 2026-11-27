package pom;
import org.openqa.selenium.*;
import org.openqa.selenium.support.ui.*;
import java.time.Duration;
public class SearchPage {
 private final WebDriver driver; private final WebDriverWait wait;
 private final By search=By.xpath("//input[contains(@placeholder,'Search') or contains(@title,'Search') or @type='text']");
 public SearchPage(WebDriver driver){this.driver=driver;this.wait=new WebDriverWait(driver,Duration.ofSeconds(12));}
 public boolean searchBoxVisible(){return driver.findElements(search).stream().anyMatch(WebElement::isDisplayed);}
 public void searchFor(String term){WebElement e=wait.until(ExpectedConditions.elementToBeClickable(search));e.clear();e.sendKeys(term,Keys.ENTER);}
}
