package web.ui;

import net.serenitybdd.screenplay.targets.Target;
import org.openqa.selenium.By;

public class CheckoutFormPage {

    public static final Target FIRST_NAME =
            Target.the("first name field")
                    .located(By.id("first-name"));

    public static final Target LAST_NAME =
            Target.the("last name field")
                    .located(By.id("last-name"));

    public static final Target ZIP_CODE =
            Target.the("zip code field")
                    .located(By.id("postal-code"));

    public static final Target CONTINUE_BUTTON =
            Target.the("continue button")
                    .located(By.id("continue"));

}