package web.tasks;

import net.serenitybdd.screenplay.Actor;
import net.serenitybdd.screenplay.Task;
import net.serenitybdd.screenplay.Tasks;

import net.serenitybdd.screenplay.actions.Click;

import web.ui.CheckoutOverviewPage;

public class FinishCheckout implements Task {

    public static FinishCheckout now() {
        return Tasks.instrumented(FinishCheckout.class);
    }

    @Override
    public <T extends Actor> void performAs(T actor) {

        actor.attemptsTo(
                Click.on(CheckoutOverviewPage.FINISH_BUTTON)
        );

    }

}