-- Sample data for testing (all accounts use demo passwords)

INSERT INTO ADMIN (EMAIL, PASSWORD) VALUES ('admin@counsel.test', 'admin123');

INSERT INTO COUNSELOR (NAME, EMAIL, PASSWORD, SPECIALIZATION, EXPERIENCE) VALUES
 ('Dr. Aina Rahman',   'aina@counsel.test',   'counsel123', 'Academic',      8),
 ('En. Hafiz Zulkifli','hafiz@counsel.test',  'counsel123', 'Career',        5),
 ('Pn. Siti Noor',     'siti@counsel.test',   'counsel123', 'Mental Health', 10),
 ('Mr. Daniel Lee',    'daniel@counsel.test', 'counsel123', 'Personal',      3);

INSERT INTO STUDENT (FULLNAME, EMAIL, STUDENT_NO, PHONE, PASSWORD) VALUES
 ('Nur Alya',   'alya@student.test', '2025000001', '0123456789', 'student123'),
 ('Amir Hakim', 'amir@student.test', '2025000002', '0139876543', 'student123');

INSERT INTO APPOINTMENT VALUES ('APP001', 'Academic',      '2026-01-12', '10:00:00', 1, 1, 'Completed');
INSERT INTO APPOINTMENT VALUES ('APP002', 'Career',        '2026-01-15', '14:00:00', 2, 2, 'Cancelled');
INSERT INTO APPOINTMENT VALUES ('APP003', 'Mental Health', '2027-03-20', '08:00:00', 1, 3, 'Pending');
