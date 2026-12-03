use laravel::inertia::{self, Page, props};

pub async fn show() -> Page {
    inertia::render(
        "Home",
        props! {
            headline => "Eleazar builds software systems for modern businesses.",
            description => "Exploring AI-native products, automation, and digital businesses through continuous experimentation.",
        },
    )
}
