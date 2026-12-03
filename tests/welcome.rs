use laravel::testing::prelude::*;

#[laravel::test]
async fn the_home_page_shows_the_greeting(app: Application) {
    app.get("/")
        .await
        .assert_inertia()
        .component("Home")
        .equals("greeting", "Hello World");
}
