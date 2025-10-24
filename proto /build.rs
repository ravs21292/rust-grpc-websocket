fn main() -> Result<(),Box<dyn std::error::Error>> {
    tonic::build::configure()
    .build_server(true)
    .compile(
        &["proot/user_service.proto"],
        &["proto"],
    )?;
    Ok(())
}