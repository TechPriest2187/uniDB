CREATE MIGRATION m1fl3gtbkzfwpxue3fgmr3j2pzbsa6hkbmiv2qbppryzgylq4sqqxa
    ONTO initial
{
  CREATE FUTURE no_linkful_computed_splats;
  CREATE TYPE default::Person {
      CREATE REQUIRED PROPERTY name: std::str;
  };
  CREATE TYPE default::Course {
      CREATE REQUIRED LINK main_lecturer: default::Person;
      CREATE REQUIRED PROPERTY name: std::str;
  };
  CREATE TYPE default::Room {
      CREATE REQUIRED PROPERTY capacity: std::int32;
      CREATE REQUIRED PROPERTY name: std::str;
  };
  CREATE TYPE default::StudentGroup {
      CREATE REQUIRED MULTI LINK students: default::Person;
  };
  CREATE TYPE default::Class {
      CREATE REQUIRED LINK room: default::Room;
      CREATE REQUIRED PROPERTY ends_at: std::datetime;
      CREATE REQUIRED PROPERTY starts_at: std::datetime;
      CREATE ACCESS POLICY no_overlaps
          ALLOW UPDATE, INSERT USING (NOT (EXISTS ((SELECT
              DETACHED default::Class
          FILTER
              (((.id != __subject__.id) AND (.room = __subject__.room)) AND ((__subject__.starts_at < .ends_at) AND (__subject__.ends_at > .starts_at)))
          )))) {
              SET errmessage := 'A class is already scheduled in this room at this time.';
          };
      CREATE REQUIRED LINK student_group: default::StudentGroup;
      CREATE ACCESS POLICY room_can_accommodate_group
          DENY ALL USING ((std::count(.student_group.students) > .room.capacity));
      CREATE CONSTRAINT std::expression ON ((.ends_at > .starts_at)) {
          SET errmessage := 'Class end time must be after the start time.';
      };
      CREATE REQUIRED LINK course: default::Course;
      CREATE REQUIRED LINK teacher: default::Person;
  };
  CREATE TYPE default::CalendarWeek {
      CREATE MULTI LINK classes: default::Class;
      CREATE REQUIRED PROPERTY ends_at: std::datetime;
      CREATE REQUIRED PROPERTY starts_at: std::datetime;
  };
  CREATE TYPE default::GroupSemesterPlan {
      CREATE REQUIRED MULTI LINK weeks: default::CalendarWeek;
      CREATE REQUIRED LINK student_group: default::StudentGroup;
  };
  CREATE TYPE default::Semester {
      CREATE REQUIRED MULTI LINK semester_plans: default::GroupSemesterPlan;
  };
  CREATE TYPE default::AcademicYear {
      CREATE REQUIRED LINK summer_semester: default::Semester;
      CREATE REQUIRED LINK winter_semester: default::Semester;
  };
};
