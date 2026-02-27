package web.questions;

import net.serenitybdd.screenplay.Question;
import net.serenitybdd.screenplay.questions.Text;

import web.ui.CheckoutCompletePage;

public class OrderConfirmationMessage {

    public static Question<String> text() {

        return actor ->
                Text.of(CheckoutCompletePage.CONFIRMATION_MESSAGE)
                        .answeredBy(actor);

    }

}