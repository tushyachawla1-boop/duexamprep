/*
# Replace resources with one drive link per semester

1. Data changes
- Removes all previous individual resource rows (Reddit thread, subject folders,
  PYQs entries) because the user is replacing the whole structure with a single
  complete-semester drive link per semester.
- Inserts 6 rows per course (eco-hons, bcom-hons): "Semester 1" through
  "Semester 6", each linking to that semester's Google Drive folder.
2. Security
- No change: read-only public access as before.
*/

DELETE FROM resources;

INSERT INTO resources (course, title, description, category, url, semester, sort_order) VALUES
('eco-hons', 'Semester 1', 'Complete drive folder for Economics (Hons) Semester 1.', 'drive', 'https://drive.google.com/drive/folders/1UgqXXlB_g9aDb3orT6RUGyM4ztouTuwG?usp=drive_link', 1, 1),
('eco-hons', 'Semester 2', 'Complete drive folder for Economics (Hons) Semester 2.', 'drive', 'https://drive.google.com/drive/folders/1UhXCiJGxzm3yHN_QI-MCK3RQam4vutIS?usp=drive_link', 2, 2),
('eco-hons', 'Semester 3', 'Complete drive folder for Economics (Hons) Semester 3.', 'drive', 'https://drive.google.com/drive/folders/1UkMu9I1HH5M0Wwegjn_DfaMWmgHGpMGz?usp=drive_link', 3, 3),
('eco-hons', 'Semester 4', 'Complete drive folder for Economics (Hons) Semester 4.', 'drive', 'https://drive.google.com/drive/folders/1ecjmbQWmSYmD-vz9NbxFEA4Q0tcmasZC?usp=drive_link', 4, 4),
('eco-hons', 'Semester 5', 'Complete drive folder for Economics (Hons) Semester 5.', 'drive', 'https://drive.google.com/drive/folders/1QgkWG1xaDo5gjzayOnshfF9MUI0y4Vxn?usp=drive_link', 5, 5),
('eco-hons', 'Semester 6', 'Complete drive folder for Economics (Hons) Semester 6.', 'drive', 'https://drive.google.com/drive/folders/1MZqkOnk5Pem6MNagHq-vHGttPYXc6aIE?usp=drive_link', 6, 6),
('bcom-hons', 'Semester 1', 'Complete drive folder for BCom (Hons) Semester 1.', 'drive', 'https://drive.google.com/drive/folders/15MgXqqdWOYhtecl296BqEOlix_qb4Ytu?usp=drive_link', 1, 1),
('bcom-hons', 'Semester 2', 'Complete drive folder for BCom (Hons) Semester 2.', 'drive', 'https://drive.google.com/drive/folders/15R6wY4XysqyzUBokBZFaX09uU2PaCXTL?usp=drive_link', 2, 2),
('bcom-hons', 'Semester 3', 'Complete drive folder for BCom (Hons) Semester 3.', 'drive', 'https://drive.google.com/drive/folders/15T4KGr9apk9kWhSsTSfV11HGifNQ7WQn?usp=drive_link', 3, 3),
('bcom-hons', 'Semester 4', 'Complete drive folder for BCom (Hons) Semester 4.', 'drive', 'https://drive.google.com/drive/folders/15Z7XtU_5nNpbWcaP4Sw2lSnMlbwRJ6B7?usp=drive_link', 4, 4),
('bcom-hons', 'Semester 5', 'Complete drive folder for BCom (Hons) Semester 5.', 'drive', 'https://drive.google.com/drive/folders/15hvbGvYRb4IOBzGJKXgLHTy72MybKvIh?usp=drive_link', 5, 5),
('bcom-hons', 'Semester 6', 'Complete drive folder for BCom (Hons) Semester 6.', 'drive', 'https://drive.google.com/drive/folders/15jBpLF6UvhSsjiVe85rfRncXdcuPFkKu?usp=drive_link', 6, 6);
