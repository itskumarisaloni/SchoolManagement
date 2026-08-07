// Creates a placeholder Student user.
// Deliberately assigned to the standard "Minimum Access - Salesforce" profile for now —
// this user has almost no permissions until we build the real SMS_Student profile by hand
// in Setup and manually switch this user onto it (see Student_User_Access_Plan.md).
//
// Run with: SFDX: Execute Anonymous Apex with Editor Contents

Profile placeholderProfile = [
    SELECT Id
    FROM Profile
    WHERE Name = 'Minimum Access - Salesforce'
    LIMIT 1
];

String uniqueSuffix = String.valueOf(Datetime.now().getTime());

User studentUser = new User(
    FirstName = 'Riya',
    LastName = 'Sharma',
    Alias = 'rsharma',
    Email = 'riya.sharma.student@schoolmanagement.demo',
    Username = 'riya.sharma.student.' + uniqueSuffix + '@schoolmanagement.demo',
    ProfileId = placeholderProfile.Id,
    TimeZoneSidKey = 'America/Los_Angeles',
    LocaleSidKey = 'en_US',
    EmailEncodingKey = 'UTF-8',
    LanguageLocaleKey = 'en_US',
    IsActive = true
);

insert studentUser;

System.debug('Created Student user Id: ' + studentUser.Id);
System.debug('Username: ' + studentUser.Username);
System.debug('Currently on profile: Minimum Access - Salesforce — switch to SMS_Student manually once it exists.');
