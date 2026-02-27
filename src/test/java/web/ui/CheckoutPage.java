package web.ui;

import net.serenitybdd.screenplay.targets.Target;
import org.openqa.selenium.By;

public class CheckoutPage {

    public static final Target CHECKOUT_BUTTON =
            Target.the("checkout button")
                    .located(By.id("checkout"));

}