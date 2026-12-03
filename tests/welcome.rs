use laravel::testing::prelude::*;

#[laravel::test]
async fn the_home_page_shows_the_landing_copy(app: Application) {
    app.get("/")
        .await
        .assert_inertia()
        .component("Home")
        .equals("headline", "Eleazar builds software systems for modern businesses.")
        .equals(
            "description",
            "Exploring AI-native products, automation, and digital businesses through continuous experimentation.",
        );
}
