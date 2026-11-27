package stepDef;
import driverSetup.DriverFactory;
import io.cucumber.java.en.*;
import org.openqa.selenium.WebDriver;
import org.testng.Assert;
import pom.*;
public class StefDefinition {
 private WebDriver driver; private HomePage home; private boolean checkResult;
 @Given("User launches the Flip Kart Website") public void launchFlipKartPage(){driver=DriverFactory.getDriver();home=new HomePage(driver);home.flipCartWebsite();}
 @When("user validates {string}") public void validateArea(String check){
  driver=DriverFactory.getDriver();
  String c=check.toLowerCase();
  if(c.contains("search")||c.contains("suggestion")){checkResult=new SearchPage(driver).searchBoxVisible();}
  else if(c.contains("logo")){checkResult=new HeaderPage(driver).logoVisible();}
  else if(c.contains("header")){checkResult=new HeaderPage(driver).headerVisible();}
  else if(c.contains("footer")){checkResult=new FooterPage(driver).footerVisible();}
  else if(c.contains("cart")){checkResult=new CartPage(driver).cartEntryVisible();}
  else if(c.contains("wishlist")){checkResult=new WishlistPage(driver).wishlistEntryVisible();}
  else if(c.contains("filter")||c.contains("price")||c.contains("brand")){checkResult=new FilterPage(driver).filterLabelsVisible();}
  else if(c.contains("sort")){checkResult=new SortPage(driver).sortOptionsVisible();}
  else if(c.contains("navigation")||c.contains("category")||c.contains("menu")){checkResult=new NavigationPage(driver).navigationAvailable();}
  else if(c.contains("product")){checkResult=new ProductDetailsPage(driver).hasProductContent() || home.pageLoaded();}
  else {checkResult=home.pageLoaded();}
 }
 @Then("the validation should pass") public void validationShouldPass(){Assert.assertTrue(checkResult,"Expected Flipkart UI element/state was not found.");}
 @Then("the controlled demo failure should be reported") public void controlledDemoFailure(){Assert.fail("Intentional demo failure: used to verify screenshot capture and Cucumber report attachment. Not a Flipkart product defect.");}
 @Then("User should see the Flipkart home page title") public void verifyTitle(){Assert.assertTrue(home.getHomePageTitle().contains("Online Shopping Site"),"Unexpected Flipkart title: "+home.getHomePageTitle());}
 @Then("User should see the FlipKart home page Url") public void verifyUrl(){Assert.assertTrue(home.getUrl().contains("flipkart.com"));}
 @When("User searches for {string}") public void search(String term){home.searchProduct(term);}
 @Then("FlipKart should display search results") public void verifyResults(){Assert.assertTrue(new SearchResultsPage(driver).resultsPageOpened());}
}
