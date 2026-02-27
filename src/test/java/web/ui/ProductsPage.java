package web.ui;

import net.serenitybdd.screenplay.targets.Target;
import org.openqa.selenium.By;

public class ProductsPage {

    private static final String ADD_TO_CART_PATTERN =
            "//button[contains(@id,'add-to-cart-%s')]";

    public static Target addToCartButton(String productName) {

        String normalizedProduct =
                productName.toLowerCase()
                        .replace(" ", "-");

        return Target.the("Add to cart button for " + productName)
                .located(By.xpath(
                        String.format(ADD_TO_CART_PATTERN, normalizedProduct)
                ));

    }

}