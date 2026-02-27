package web.tasks;

import net.serenitybdd.screenplay.Actor;
import net.serenitybdd.screenplay.Task;
import net.serenitybdd.screenplay.Tasks;

import net.serenitybdd.screenplay.actions.Enter;
import net.serenitybdd.screenplay.actions.Click;

import web.ui.CheckoutFormPage;

public class FillCheckoutForm implements Task {

    private final String firstName;
    private final String lastName;
    private final String zipCode;

    public FillCheckoutForm(String firstName, String lastName, String zipCode) {

        this.firstName = firstName;
        this.lastName = lastName;
        this.zipCode = zipCode;

    }

    public static FillCheckoutForm withData(
            String firstName,
            String lastName,
            String zipCode
    ) {

        return Tasks.instrumented(
                FillCheckoutForm.class,
                firstName,
                lastName,
                zipCode
        );

    }

    @Override
    public <T extends Actor> void performAs(T actor) {

        actor.attemptsTo(

                Enter.theValue(firstName)
                        .into(CheckoutFormPage.FIRST_NAME),

                Enter.theValue(lastName)
                        .into(CheckoutFormPage.LAST_NAME),

                Enter.theValue(zipCode)
                        .into(CheckoutFormPage.ZIP_CODE),

                Click.on(CheckoutFormPage.CONTINUE_BUTTON)

        );

    }

}