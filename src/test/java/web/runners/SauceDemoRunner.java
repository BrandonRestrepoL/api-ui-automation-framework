package web.runners;

import net.serenitybdd.junit5.SerenityJUnit5Extension;
import net.serenitybdd.screenplay.Actor;
import net.serenitybdd.screenplay.abilities.BrowseTheWeb;
import net.serenitybdd.screenplay.actions.Open;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;

import org.openqa.selenium.WebDriver;
import net.serenitybdd.annotations.Managed;
import web.questions.OrderConfirmationMessage;
import web.tasks.AddProductToCart;
import web.tasks.FillCheckoutForm;
import web.tasks.FinishCheckout;
import web.tasks.Login;
import web.tasks.OpenCart;
import web.tasks.ProceedToCheckout;

import static net.serenitybdd.screenplay.GivenWhenThen.seeThat;
import static org.hamcrest.Matchers.equalTo;

@ExtendWith(SerenityJUnit5Extension.class)
public class SauceDemoRunner {
    
    @Managed
    WebDriver driver;

    Actor user;

    @BeforeEach
    public void setUp() {
        user = Actor.named("User");
        user.can(BrowseTheWeb.with(driver));
        user.wasAbleTo(Open.url("https://www.saucedemo.com/"));
    }

    @Test
    public void verifySuccessfulCheckout() {
        user.attemptsTo(
            Login.withCredentials(
                "standard_user",
                "secret_sauce"
            ),
            AddProductToCart.called("Sauce Labs Backpack"),
            AddProductToCart.called("Sauce Labs Bike Light"),
            OpenCart.view(),

            ProceedToCheckout.now(),

            FillCheckoutForm.withData(
                    "Brandon",
                    "Restrepo",
                    "630001"
            ),

            FinishCheckout.now()
        );

        user.should(

            seeThat(
                OrderConfirmationMessage.text(),
                equalTo("THANK YOU FOR YOUR ORDER")
            )

        );
    }
}
