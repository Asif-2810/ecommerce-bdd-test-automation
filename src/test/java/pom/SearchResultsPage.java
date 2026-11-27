package pom;
import org.openqa.selenium.*;
import org.openqa.selenium.support.ui.*;
import java.time.Duration;
public class SearchResultsPage {
 private final WebDriver driver; private final WebDriverWait wait;
 public SearchResultsPage(WebDriver driver){this.driver=driver;this.wait=new WebDriverWait(driver,Duration.ofSeconds(15));}
 public boolean resultsPageOpened(){return wait.until(d->d.getCurrentUrl().contains("q=") || d.getCurrentUrl().toLowerCase().contains("search"));}
 public String getSearchResultsURL(){return driver.getCurrentUrl();}
 public boolean hasVisibleProducts(){return driver.findElements(By.xpath("//div[@data-id] | //a[contains(@href,'/p/')]")).stream().anyMatch(WebElement::isDisplayed);}
}
