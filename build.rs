//! Embeds the HX IOS TOOL application icon into the Windows executable.
fn main() {
    println!("cargo:rerun-if-changed=assets/hx-ios-tool.ico");
    if std::env::var("CARGO_CFG_TARGET_OS").as_deref() == Ok("windows") {
        let mut res = winresource::WindowsResource::new();
        res.set_icon("assets/hx-ios-tool.ico");
        res.set("ProductName", "HX IOS TOOL");
        res.set("CompanyName", "Hamouda XTools");
        res.set("LegalCopyright", "Hamouda XTools branded fork; original Obsidia copyright remains with its authors");
        res.set("FileDescription", "HX IOS TOOL - Apple iPhone/iPad firmware tool");
        if let Err(e) = res.compile() {
            println!("cargo:warning=failed to embed Windows icon: {e}");
        }
    }
}
