use async_trait::async_trait;
use rusqlite::{params, Connection, OptionalExtension};
use tokio_rusqlite::Connection as AsyncConnection;
use uuid::Uuid;
use thiserror::Error; 


#[derive(Debug, Error)]
pub enum DatabaseError {
    #[error("SQLite error: {0}")]
    Sqlite(#[from] rusqlite::Error),
    #[error("User not found")]
    NotFound,
}