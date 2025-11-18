use crate::{course::Course, person::Person, room::Room, student_group::StudentGroup};
use gel_protocol::model::Datetime;
pub struct Class {
    pub course: Course,
    pub starts_at: Datetime,
    pub ends_at: Datetime,
    pub room: Room,
    pub student_group: StudentGroup,
    pub teacher: Person,
}
