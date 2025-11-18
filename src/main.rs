use gel_tokio::{Builder, TlsSecurity};
use std::error::Error;
mod class;
mod course;
mod person;
mod room;
mod student_group;

#[tokio::main]
async fn main() -> Result<(), Box<dyn Error>> {
    let client = gel_tokio::create_client().await?;

    println!("Successfully connected to Gel!");

    //Inserting the data:
    let _: Vec<gel_protocol::value::Value> = client
        .query(
            "insert Person {
            name := 'Ava Reed',
            };",
            &(),
        )
        .await?;

    Ok(())
}
