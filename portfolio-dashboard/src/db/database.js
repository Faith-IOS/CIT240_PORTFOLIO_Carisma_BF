/**
 * Real SQLite database layer (via Node.js built-in node:sqlite) modeling the
 * 5 workspace .sql schemas with clean, non-PII seed data and full persistence.
 */
const fs = require('fs');
const path = require('path');
const { DatabaseSync } = require('node:sqlite');

const DATA_DIR = path.join(__dirname, '..', '..', 'data');
fs.mkdirSync(DATA_DIR, { recursive: true });

const dbCache = new Map();

const SCHEMAS = {
  boardinghouse: {
    ddl: `
      CREATE TABLE IF NOT EXISTS tenants (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        contact TEXT NOT NULL,
        email TEXT NOT NULL,
        status TEXT NOT NULL DEFAULT 'Active'
      );
      CREATE TABLE IF NOT EXISTS rooms (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        room_number TEXT NOT NULL,
        floor TEXT NOT NULL,
        capacity INTEGER NOT NULL,
        price REAL NOT NULL,
        status TEXT NOT NULL DEFAULT 'Available',
        amenities TEXT NOT NULL
      );
      CREATE TABLE IF NOT EXISTS rentals (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        tenant_id INTEGER NOT NULL,
        room_id INTEGER NOT NULL,
        start_date TEXT NOT NULL,
        end_date TEXT,
        monthly_rent REAL NOT NULL,
        status TEXT NOT NULL DEFAULT 'Active'
      );
      CREATE TABLE IF NOT EXISTS payments (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        rental_id INTEGER NOT NULL,
        amount REAL NOT NULL,
        payment_date TEXT NOT NULL DEFAULT (date('now')),
        status TEXT NOT NULL DEFAULT 'Paid',
        notes TEXT NOT NULL DEFAULT ''
      );
      CREATE TABLE IF NOT EXISTS maintenance_requests (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        room_id INTEGER NOT NULL,
        tenant_id INTEGER NOT NULL,
        issue TEXT NOT NULL,
        priority TEXT NOT NULL DEFAULT 'Normal',
        status TEXT NOT NULL DEFAULT 'Open',
        reported_at TEXT NOT NULL DEFAULT (datetime('now'))
      );
    `,
    seed(db) {
      db.exec(`
        INSERT INTO rooms (room_number, floor, capacity, price, status, amenities) VALUES
          ('101', 'Ground', 2, 2800, 'Available', 'Wi-Fi, Study Desk, Fan'),
          ('102', 'Ground', 1, 3500, 'Occupied', 'Wi-Fi, Aircon, CR'),
          ('201', '2nd Floor', 2, 2600, 'Available', 'Wi-Fi, Fan, Locker'),
          ('202', '2nd Floor', 3, 2200, 'Available', 'Fan, Shared CR, Wi-Fi');
        INSERT INTO tenants (name, contact, email, status) VALUES
          ('Demo Tenant A', '09171234567', 'tenant.a@boarding.local', 'Active'),
          ('Demo Tenant B', '09189876543', 'tenant.b@boarding.local', 'Active');
        INSERT INTO rentals (tenant_id, room_id, start_date, monthly_rent, status) VALUES
          (1, 2, '2026-11-01', 3500, 'Active'),
          (2, 1, '2026-10-15', 2800, 'Active');
        INSERT INTO payments (rental_id, amount, payment_date, status, notes) VALUES
          (1, 3500, '2026-11-01', 'Paid', 'November rent - Room 102'),
          (1, 3500, '2026-10-01', 'Paid', 'October rent - Room 102'),
          (2, 2800, '2026-11-01', 'Paid', 'November rent - Room 101');
        INSERT INTO maintenance_requests (room_id, tenant_id, issue, priority, status) VALUES
          (2, 1, 'Aircon not cooling properly', 'High', 'Open'),
          (1, 2, 'Light bulb replacement needed', 'Normal', 'Resolved');
      `);
    },
  },

  bbs: {
    ddl: `
      CREATE TABLE IF NOT EXISTS boardinghouses (
        bh_id INTEGER PRIMARY KEY AUTOINCREMENT,
        landlord_id INTEGER NOT NULL,
        bh_name TEXT NOT NULL,
        bh_address TEXT NOT NULL,
        status TEXT NOT NULL DEFAULT 'Pending'
      );
      CREATE TABLE IF NOT EXISTS rooms (
        room_id INTEGER PRIMARY KEY AUTOINCREMENT,
        bh_id INTEGER NOT NULL,
        room_number TEXT NOT NULL,
        capacity INTEGER NOT NULL,
        occupied_beds INTEGER NOT NULL DEFAULT 0,
        price REAL NOT NULL,
        amenities TEXT NOT NULL,
        status TEXT NOT NULL DEFAULT 'Available'
      );
      CREATE TABLE IF NOT EXISTS bookings (
        booking_id INTEGER PRIMARY KEY AUTOINCREMENT,
        tenant_name TEXT NOT NULL,
        room_id INTEGER NOT NULL,
        status TEXT NOT NULL DEFAULT 'Pending',
        created_at TEXT NOT NULL DEFAULT (datetime('now'))
      );
      CREATE TABLE IF NOT EXISTS notifications (
        notification_id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_type TEXT NOT NULL,
        type TEXT NOT NULL,
        title TEXT NOT NULL,
        message TEXT NOT NULL,
        is_read INTEGER NOT NULL DEFAULT 0,
        created_at TEXT NOT NULL DEFAULT (datetime('now'))
      );
    `,
    seed(db) {
      db.exec(`
        INSERT INTO boardinghouses (landlord_id, bh_name, bh_address, status) VALUES
          (1, 'Lavender Residence', '124 Mabini St., Campus Zone', 'Approved'),
          (2, 'Sage Haven Dormitory', '88 Rizal Ave., Near Gate 2', 'Approved'),
          (3, 'Blush Corner Dorm', '19 Bonifacio Rd.', 'Pending');
        INSERT INTO rooms (bh_id, room_number, capacity, occupied_beds, price, amenities, status) VALUES
          (1, 'Room 101', 4, 2, 2500, 'Wi-Fi, Electric Fan, Study Desk', 'Available'),
          (1, 'Room 102', 2, 2, 3200, 'Aircon, Private CR, Wi-Fi', 'Occupied'),
          (2, 'Room 201', 3, 1, 2800, 'Wi-Fi, Locker, Shared Kitchen', 'Available');
        INSERT INTO bookings (tenant_name, room_id, status) VALUES
          ('Demo Student', 1, 'Pending');
        INSERT INTO notifications (user_type, type, title, message) VALUES
          ('Tenant', 'booking', 'Welcome to BBS', 'Browse approved boardinghouses and book an available bed.'),
          ('Admin', 'approval', 'Pending Listing', 'Blush Corner Dorm submitted a BIR certificate for review.');
      `);
    },
  },

  event_management: {
    ddl: `
      CREATE TABLE IF NOT EXISTS venues (
        venue_id INTEGER PRIMARY KEY AUTOINCREMENT,
        venue_name TEXT NOT NULL,
        location TEXT NOT NULL,
        capacity INTEGER NOT NULL,
        tables_count INTEGER NOT NULL,
        chairs_count INTEGER NOT NULL,
        price REAL NOT NULL
      );
      CREATE TABLE IF NOT EXISTS themes (
        theme_id INTEGER PRIMARY KEY AUTOINCREMENT,
        theme_name TEXT NOT NULL,
        category TEXT NOT NULL,
        description TEXT NOT NULL,
        price REAL NOT NULL
      );
      CREATE TABLE IF NOT EXISTS services (
        service_id INTEGER PRIMARY KEY AUTOINCREMENT,
        service_name TEXT NOT NULL,
        description TEXT NOT NULL,
        rate REAL NOT NULL,
        status TEXT NOT NULL DEFAULT 'active'
      );
      CREATE TABLE IF NOT EXISTS catering_menus (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        menu_name TEXT NOT NULL,
        meal_type TEXT NOT NULL,
        price REAL NOT NULL
      );
      CREATE TABLE IF NOT EXISTS events (
        event_id INTEGER PRIMARY KEY AUTOINCREMENT,
        event_name TEXT NOT NULL,
        event_date TEXT NOT NULL,
        event_time TEXT NOT NULL,
        guest_count INTEGER NOT NULL,
        venue_id INTEGER NOT NULL,
        theme_id INTEGER NOT NULL,
        service_id INTEGER NOT NULL,
        total_price REAL NOT NULL,
        status TEXT NOT NULL DEFAULT 'pending'
      );
      CREATE TABLE IF NOT EXISTS orders (
        order_id INTEGER PRIMARY KEY AUTOINCREMENT,
        customer_name TEXT NOT NULL,
        order_type TEXT NOT NULL,
        total_amount REAL NOT NULL,
        status TEXT NOT NULL DEFAULT 'Pending'
      );
      CREATE TABLE IF NOT EXISTS users (
        user_id INTEGER PRIMARY KEY AUTOINCREMENT,
        full_name TEXT NOT NULL,
        email TEXT NOT NULL,
        role TEXT NOT NULL,
        status TEXT NOT NULL DEFAULT 'active'
      );
      CREATE TRIGGER IF NOT EXISTS prevent_admin_delete
      BEFORE DELETE ON users
      FOR EACH ROW
      WHEN OLD.role = 'admin'
      BEGIN
        SELECT RAISE(ABORT, 'Deletion blocked: admin accounts cannot be deleted.');
      END;
    `,
    seed(db) {
      db.exec(`
        INSERT INTO venues (venue_name, location, capacity, tables_count, chairs_count, price) VALUES
          ('Garden Pavilion', 'East Wing', 150, 20, 150, 22000),
          ('Lavender Ballroom', 'Main Hall', 250, 30, 250, 35000);
        INSERT INTO themes (theme_name, category, description, price) VALUES
          ('Soft Botanical Pastel', 'Wedding', 'Pastel floral & sage table accents', 8500),
          ('Modern Minimalist Cream', 'Corporate & Gala', 'Warm minimalist draping and lighting', 7000);
        INSERT INTO services (service_name, description, rate, status) VALUES
          ('Photographer', 'Professional photography services', 2500, 'active'),
          ('Videographer', 'Event videography services', 3000, 'active'),
          ('Host', 'Event hosting and emceeing services', 4000, 'active'),
          ('DJ', 'DJ and music services for events', 1800, 'active'),
          ('Event Designer', 'Plans and executes the visual aspects of an event', 3500, 'active');
        INSERT INTO catering_menus (menu_name, meal_type, price) VALUES
          ('Herb Roast Chicken', 'Main Course', 320),
          ('Creamy Pasta', 'Side Dish', 240),
          ('Chocolate Cake', 'Dessert', 300),
          ('Signature Iced Drinks', 'Beverages', 120);
        INSERT INTO events (event_name, event_date, event_time, guest_count, venue_id, theme_id, service_id, total_price, status) VALUES
          ('BSIT Recognition Night', '2026-12-12', '18:00', 100, 1, 2, 1, 31500, 'confirmed');
        INSERT INTO orders (customer_name, order_type, total_amount, status) VALUES
          ('Sample Coordinator', 'Dine-in', 1440, 'Preparing');
        INSERT INTO users (full_name, email, role, status) VALUES
          ('Admin Account', 'admin@events.local', 'admin', 'active'),
          ('Coordinator Staff', 'staff@events.local', 'staff', 'active'),
          ('Sample Customer', 'customer@events.local', 'customer', 'active');
      `);
    },
  },

  furever_pawmily: {
    ddl: `
      CREATE TABLE IF NOT EXISTS pets (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        species TEXT NOT NULL,
        breed TEXT NOT NULL,
        sex TEXT NOT NULL,
        age INTEGER NOT NULL,
        age_unit TEXT NOT NULL,
        is_for_sale INTEGER NOT NULL DEFAULT 0,
        price REAL NOT NULL DEFAULT 0,
        status TEXT NOT NULL DEFAULT 'available',
        vaccinated TEXT NOT NULL DEFAULT 'Yes',
        dewormed TEXT NOT NULL DEFAULT 'Yes',
        neutered TEXT NOT NULL DEFAULT 'No',
        medical_notes TEXT NOT NULL
      );
      CREATE TABLE IF NOT EXISTS adoption_requests (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        pet_id INTEGER NOT NULL,
        adopter TEXT NOT NULL,
        agreed INTEGER NOT NULL DEFAULT 1,
        status TEXT NOT NULL DEFAULT 'pending',
        created_at TEXT NOT NULL DEFAULT (datetime('now'))
      );
      CREATE TABLE IF NOT EXISTS messages (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        sender TEXT NOT NULL,
        message TEXT NOT NULL,
        time TEXT NOT NULL
      );
      CREATE TABLE IF NOT EXISTS payments (
        payment_id INTEGER PRIMARY KEY AUTOINCREMENT,
        pet_id INTEGER NOT NULL,
        amount REAL NOT NULL,
        paymongo_id TEXT NOT NULL,
        status TEXT NOT NULL DEFAULT 'paid'
      );
    `,
    seed(db) {
      db.exec(`
        INSERT INTO pets (name, species, breed, sex, age, age_unit, is_for_sale, price, status, vaccinated, dewormed, neutered, medical_notes) VALUES
          ('Mochi', 'Cat', 'Puspin', 'Female', 1, 'years', 0, 0, 'available', 'Yes', 'Yes', 'Yes', 'Healthy, playful, vaccinated.'),
          ('Biscuit', 'Dog', 'Aspin', 'Male', 2, 'years', 0, 0, 'available', 'Yes', 'Yes', 'Yes', 'Complete 5-in-1 vaccine.'),
          ('Clover', 'Dog', 'Shih Tzu', 'Female', 1, 'years', 1, 3500, 'available', 'Yes', 'Yes', 'No', 'Up-to-date vet record.');
        INSERT INTO adoption_requests (pet_id, adopter, agreed, status) VALUES
          (2, 'Demo Adopter', 1, 'pending');
        INSERT INTO messages (sender, message, time) VALUES
          ('Pet Owner', 'Hi! Feel free to ask about Mochi''s vaccination card.', '10:02 AM'),
          ('Adopter', 'Is Mochi comfortable indoors?', '10:04 AM');
      `);
    },
  },

  online_enrollment: {
    ddl: `
      CREATE TABLE IF NOT EXISTS students (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        student_number TEXT NOT NULL,
        name TEXT NOT NULL,
        email TEXT NOT NULL,
        course TEXT NOT NULL,
        year_level TEXT NOT NULL,
        section TEXT NOT NULL
      );
      CREATE TABLE IF NOT EXISTS enrollments (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        student_id INTEGER NOT NULL,
        subject TEXT NOT NULL,
        status TEXT NOT NULL DEFAULT 'pending'
      );
      CREATE TABLE IF NOT EXISTS payments (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        enrollment_id INTEGER NOT NULL,
        amount REAL NOT NULL,
        status TEXT NOT NULL DEFAULT 'pending'
      );
      CREATE TABLE IF NOT EXISTS events (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        event_type TEXT NOT NULL,
        reference_id INTEGER NOT NULL,
        status TEXT NOT NULL
      );
    `,
    seed(db) {
      db.exec(`
        INSERT INTO students (student_number, name, email, course, year_level, section) VALUES
          ('2026-00142', 'Student Demo A', 'student.a@campus.local', 'BSIT', '3rd Year', 'BSIT-3A'),
          ('2026-00189', 'Student Demo B', 'student.b@campus.local', 'BSIT', '2nd Year', 'BSIT-2B');
        INSERT INTO enrollments (student_id, subject, status) VALUES
          (1, 'CIT 236', 'pending'),
          (2, 'CIT 214', 'paid'),
          (2, 'CIT 215', 'paid'),
          (1, 'CIT 237', 'pending');
        INSERT INTO payments (enrollment_id, amount, status) VALUES
          (1, 4500, 'pending'),
          (2, 4500, 'paid'),
          (3, 4500, 'paid'),
          (4, 4500, 'pending');
        INSERT INTO events (event_type, reference_id, status) VALUES
          ('enrollment_created', 1, 'logged'),
          ('payment_confirmed', 2, 'completed');
      `);
    },
  },

  cebu_tour: {
    ddl: `
      CREATE TABLE IF NOT EXISTS tour_stories (
        story_key TEXT PRIMARY KEY,
        title TEXT NOT NULL DEFAULT '',
        story TEXT NOT NULL DEFAULT '',
        updated_at TEXT NOT NULL DEFAULT (datetime('now'))
      );
    `,
    seed(db) {
      const insert = db.prepare('INSERT OR IGNORE INTO tour_stories (story_key, title, story) VALUES (?, ?, ?)');
      const entries = [
        [
          'intro',
          'Our BSIT Cebu Educational Tour',
          'A multi-day academic and industry journey from Iloilo to Cebu—combining tech company visits, university tours, heritage landmarks, shared meals, and unforgettable moments together. Click "Edit Story" on any day or stop to write your own personal stories and reflections.',
        ],
        [
          'day:Day 0',
          'Day 0 · Departure from Iloilo',
          'The journey begins: gathering at school and heading out from Iloilo toward Cebu.',
        ],
        [
          'day:Day 1',
          'Day 1 · Arrival, Seminar & Skyline Views',
          'First full day in Cebu—traveling by bus, attending a seminar at Sarosa Hotel, and taking in the evening city views from TOPS Cebu.',
        ],
        [
          'day:Day 2',
          'Day 2 · Industry Visits & Heritage',
          'Stepping inside Cebu IT and telecom companies (NG KHAI, Smart, Teleperformance), visiting a historic monument, and sharing lunch at Cabalen.',
        ],
        [
          'day:Day 3',
          'Day 3 · Tech Studios, UP Cebu & Feasts',
          'Exploring UP Cebu, Fizzbuzz, and Emotoons, paired with memorable group meals at Ding Qua Qua and Vikings.',
        ],
        [
          'day:Day 4',
          'Day 4 · Ocean Park, Museum & Going Home',
          'Final morning at the hotel before exploring Cebu Ocean Park and the museum, then heading back from Cebu to Iloilo.',
        ],
        [
          'day:Day 5',
          'Day 5 · Homecoming & Reflections',
          'Wrapping up the educational tour with lasting memories and new perspectives from Cebu.',
        ],
      ];
      for (const [k, t, s] of entries) {
        insert.run(k, t, s);
      }
    },
  },

  vehicle_db: {
    ddl: `
      CREATE TABLE IF NOT EXISTS parking_slots (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        slot_name TEXT NOT NULL,
        reserved_by TEXT,
        expires_at TEXT
      );
      CREATE TABLE IF NOT EXISTS registration_tb (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        id_number TEXT NOT NULL,
        full_name TEXT NOT NULL,
        vehicle_model TEXT NOT NULL,
        plate_no TEXT NOT NULL,
        purpose TEXT NOT NULL,
        status TEXT NOT NULL DEFAULT 'Pending'
      );
      CREATE TABLE IF NOT EXISTS renewal_tb (
        renewal_id INTEGER PRIMARY KEY AUTOINCREMENT,
        plate_no TEXT NOT NULL,
        renewal_date TEXT NOT NULL,
        expiry_date TEXT NOT NULL,
        status TEXT NOT NULL DEFAULT 'Pending',
        remarks TEXT NOT NULL
      );
    `,
    seed(db) {
      db.exec(`
        INSERT INTO parking_slots (slot_name, reserved_by, expires_at) VALUES
          ('soict-slots-1', 'ABC-1234', '17:00 Today'),
          ('soict-slots-2', NULL, NULL),
          ('soict-slots-3', NULL, NULL),
          ('soit-slots-1', 'XYZ-9081', '18:30 Today'),
          ('soit-slots-2', NULL, NULL),
          ('soit-slots-3', NULL, NULL);
        INSERT INTO registration_tb (id_number, full_name, vehicle_model, plate_no, purpose, status) VALUES
          ('2026-1001', 'Demo Driver A', 'Honda Click 125i', 'ABC-1234', 'Student Commute', 'Approved'),
          ('2026-1044', 'Demo Driver B', 'Toyota Vios', 'KLM-5521', 'Campus Lab Access', 'Pending');
        INSERT INTO renewal_tb (plate_no, renewal_date, expiry_date, status, remarks) VALUES
          ('ABC-1234', '2026-11-20', '2027-11-20', 'Pending', 'OR/CR updated');
      `);
    },
  },
};

function getDb(appId) {
  const spec = SCHEMAS[appId];
  if (!spec) return null;

  if (dbCache.has(appId)) {
    return dbCache.get(appId);
  }

  const dbPath = path.join(DATA_DIR, `${appId}.sqlite`);
  const isNew = !fs.existsSync(dbPath);
  const db = new DatabaseSync(dbPath);
  db.exec(spec.ddl);
  if (isNew) {
    spec.seed(db);
  }
  dbCache.set(appId, db);
  return db;
}

function resetDb(appId) {
  const spec = SCHEMAS[appId];
  if (!spec) return null;

  if (dbCache.has(appId)) {
    dbCache.get(appId).close();
    dbCache.delete(appId);
  }
  const dbPath = path.join(DATA_DIR, `${appId}.sqlite`);
  if (fs.existsSync(dbPath)) {
    fs.unlinkSync(dbPath);
  }
  return getDb(appId);
}

module.exports = { getDb, resetDb };
