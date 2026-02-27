package web.ui;

import net.serenitybdd.screenplay.targets.Target;
import org.openqa.selenium.By;

public class HeaderPage {

    public static final Target SHOPPING_CART_BUTTON =
        Target.the("shopping cart button")
            .located(By.id("shopping_cart_container"));

}