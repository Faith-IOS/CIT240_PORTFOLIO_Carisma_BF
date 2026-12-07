/**
 * REST JSON API router backed by node:sqlite databases for all 5 projects.
 */
const fs = require('fs');
const path = require('path');
const { getDb, resetDb } = require('./database');

const CEBU_PICS_DIR = path.resolve(__dirname, '..', '..', '..', 'pics from cebu');
const IMAGE_EXTS = new Set(['.jpg', '.jpeg', '.png', '.webp', '.gif']);
const VIDEO_EXTS = new Set(['.mp4', '.webm', '.mov']);

const STOP_ORDER = {
  'Day 0': ['From School', 'Departing from Iloilo to Cebu'],
  'Day 1': ['Bus', "Seminar at Sarosa's Hotel", 'TOPS Cebu'],
  'Day 2': ['NG KHAI', 'Smart', 'Teleperformance', 'Monument', "Cabalen's"],
  'Day 3': ['UP cebu', 'Fizzbuzz', 'Emotoons', 'Ding Qua Qua', 'Vikings'],
  'Day 4': ['At Our Hotel', 'On The Way', 'Ocean Park', 'Museum', 'Departing From Cebu to Iloilo'],
};

function scanCebuTour(db) {
  const rows = db.prepare('SELECT story_key, title, story, updated_at FROM tour_stories').all();
  const storyMap = Object.fromEntries(rows.map((r) => [r.story_key, r]));

  if (!fs.existsSync(CEBU_PICS_DIR)) {
    return { days: [], stories: storyMap, stats: { days: 0, stops: 0, photos: 0, videos: 0 } };
  }

  const dayDirs = fs
    .readdirSync(CEBU_PICS_DIR, { withFileTypes: true })
    .filter((d) => d.isDirectory())
    .map((d) => d.name)
    .sort((a, b) => a.localeCompare(b, undefined, { numeric: true }));

  let totalStops = 0;
  let totalPhotos = 0;
  let totalVideos = 0;

  const days = dayDirs.map((dayName) => {
    const dayPath = path.join(CEBU_PICS_DIR, dayName);
    const entries = fs.readdirSync(dayPath, { withFileTypes: true });
    const subDirs = entries.filter((e) => e.isDirectory()).map((e) => e.name);
    const directFiles = entries.filter((e) => e.isFile()).map((e) => e.name).sort();

    const preferredOrder = STOP_ORDER[dayName] || [];
    subDirs.sort((a, b) => {
      const ia = preferredOrder.indexOf(a);
      const ib = preferredOrder.indexOf(b);
      if (ia !== -1 && ib !== -1) return ia - ib;
      if (ia !== -1) return -1;
      if (ib !== -1) return 1;
      return a.localeCompare(b);
    });

    const stops = [];

    for (const stopName of subDirs) {
      const stopPath = path.join(dayPath, stopName);
      const files = fs
        .readdirSync(stopPath, { withFileTypes: true })
        .filter((f) => f.isFile())
        .map((f) => f.name)
        .sort();

      const media = [];
      for (const fileName of files) {
        const ext = path.extname(fileName).toLowerCase();
        const isImg = IMAGE_EXTS.has(ext);
        const isVid = VIDEO_EXTS.has(ext);
        if (!isImg && !isVid) continue;
        if (isImg) totalPhotos++;
        if (isVid) totalVideos++;

        const relKey = `${dayName}/${stopName}/${fileName}`;
        const encodedUrl = `/projects/cebu-pics/${encodeURIComponent(dayName)}/${encodeURIComponent(stopName)}/${encodeURIComponent(fileName)}`;
        media.push({
          key: `media:${relKey}`,
          fileName,
          type: isVid ? 'video' : 'image',
          url: encodedUrl,
        });
      }

      if (media.length > 0) {
        totalStops++;
        stops.push({
          key: `stop:${dayName}/${stopName}`,
          name: stopName,
          media,
        });
      }
    }

    if (directFiles.length > 0) {
      const media = [];
      for (const fileName of directFiles) {
        const ext = path.extname(fileName).toLowerCase();
        const isImg = IMAGE_EXTS.has(ext);
        const isVid = VIDEO_EXTS.has(ext);
        if (!isImg && !isVid) continue;
        if (isImg) totalPhotos++;
        if (isVid) totalVideos++;

        const relKey = `${dayName}/${fileName}`;
        const encodedUrl = `/projects/cebu-pics/${encodeURIComponent(dayName)}/${encodeURIComponent(fileName)}`;
        media.push({
          key: `media:${relKey}`,
          fileName,
          type: isVid ? 'video' : 'image',
          url: encodedUrl,
        });
      }

      if (media.length > 0) {
        totalStops++;
        stops.push({
          key: `stop:${dayName}/Highlights`,
          name: 'Highlights',
          media,
        });
      }
    }

    return {
      key: `day:${dayName}`,
      dayName,
      stops,
    };
  });

  return {
    days,
    stories: storyMap,
    stats: {
      days: days.length,
      stops: totalStops,
      photos: totalPhotos,
      videos: totalVideos,
    },
  };
}

function readJsonBody(req) {
  return new Promise((resolve, reject) => {
    let raw = '';
    req.on('data', (chunk) => {
      raw += chunk;
      if (raw.length > 1e6) {
        reject(new Error('Payload too large'));
      }
    });
    req.on('end', () => {
      try {
        resolve(raw ? JSON.parse(raw) : {});
      } catch {
        reject(new Error('Invalid JSON'));
      }
    });
    req.on('error', reject);
  });
}

function sendJson(res, status, payload) {
  res.writeHead(status, { 'Content-Type': 'application/json; charset=utf-8' });
  res.end(JSON.stringify(payload));
}

function getState(appId) {
  const db = getDb(appId);
  if (!db) return null;

  if (appId === 'boardinghouse') {
    return {
      rooms: db.prepare('SELECT * FROM rooms ORDER BY id').all(),
      tenants: db.prepare('SELECT * FROM tenants ORDER BY id').all(),
      rentals: db.prepare('SELECT * FROM rentals ORDER BY id DESC').all(),
      payments: db.prepare('SELECT * FROM payments ORDER BY id DESC').all(),
      maintenance: db.prepare('SELECT * FROM maintenance_requests ORDER BY id DESC').all(),
    };
  }
  if (appId === 'bbs') {
    return {
      boardinghouses: db.prepare('SELECT * FROM boardinghouses ORDER BY bh_id').all(),
      rooms: db.prepare('SELECT * FROM rooms ORDER BY room_id').all(),
      bookings: db.prepare('SELECT * FROM bookings ORDER BY booking_id DESC').all(),
      notifications: db.prepare('SELECT * FROM notifications ORDER BY notification_id DESC').all(),
    };
  }
  if (appId === 'event_management') {
    return {
      venues: db.prepare('SELECT * FROM venues ORDER BY venue_id').all(),
      themes: db.prepare('SELECT * FROM themes ORDER BY theme_id').all(),
      services: db.prepare('SELECT * FROM services ORDER BY service_id').all(),
      menus: db.prepare('SELECT * FROM catering_menus ORDER BY id').all(),
      bookings: db.prepare('SELECT * FROM events ORDER BY event_id DESC').all(),
      orders: db.prepare('SELECT * FROM orders ORDER BY order_id DESC').all(),
      users: db.prepare('SELECT * FROM users ORDER BY user_id').all(),
    };
  }
  if (appId === 'furever_pawmily') {
    return {
      pets: db.prepare('SELECT * FROM pets ORDER BY id').all(),
      requests: db.prepare('SELECT * FROM adoption_requests ORDER BY id DESC').all(),
      messages: db.prepare('SELECT * FROM messages ORDER BY id').all(),
      payments: db.prepare('SELECT * FROM payments ORDER BY payment_id DESC').all(),
    };
  }
  if (appId === 'online_enrollment') {
    return {
      students: db.prepare('SELECT * FROM students ORDER BY id').all(),
      enrollments: db.prepare('SELECT * FROM enrollments ORDER BY id DESC').all(),
      payments: db.prepare('SELECT * FROM payments ORDER BY id DESC').all(),
      events: db.prepare('SELECT * FROM events ORDER BY id DESC').all(),
    };
  }
  if (appId === 'vehicle_db') {
    return {
      slots: db.prepare('SELECT * FROM parking_slots ORDER BY id').all(),
      registrations: db.prepare('SELECT * FROM registration_tb ORDER BY id DESC').all(),
      renewals: db.prepare('SELECT * FROM renewal_tb ORDER BY renewal_id DESC').all(),
    };
  }
  if (appId === 'cebu_tour') {
    return scanCebuTour(db);
  }
  return null;
}

function handleAction(appId, body) {
  const db = getDb(appId);
  if (!db) return { status: 404, data: { error: 'Unknown app' } };

  if (appId === 'boardinghouse') {
    if (body.type === 'add_tenant') {
      const info = db.prepare('INSERT INTO tenants (name, contact, email, status) VALUES (?, ?, ?, ?)').run(
        String(body.name || '').trim(),
        String(body.contact || '').trim(),
        String(body.email || '').trim(),
        'Active'
      );
      return { status: 200, data: { message: `Tenant #${info.lastInsertRowid} added!`, state: getState(appId) } };
    }
    if (body.type === 'assign_room') {
      const room = db.prepare('SELECT * FROM rooms WHERE id = ?').get(Number(body.roomId));
      if (!room || room.status === 'Occupied') return { status: 400, data: { error: 'Room unavailable' } };
      const info = db.prepare('INSERT INTO rentals (tenant_id, room_id, start_date, monthly_rent, status) VALUES (?, ?, date("now"), ?, "Active")').run(Number(body.tenantId), room.id, room.price);
      db.prepare('UPDATE rooms SET status = "Occupied" WHERE id = ?').run(room.id);
      return { status: 200, data: { message: `Rental #${info.lastInsertRowid} started for Room ${room.room_number}!`, state: getState(appId) } };
    }
    if (body.type === 'add_payment') {
      const rental = db.prepare('SELECT * FROM rentals WHERE id = ?').get(Number(body.rentalId));
      if (!rental) return { status: 404, data: { error: 'Rental not found' } };
      const info = db.prepare('INSERT INTO payments (rental_id, amount, payment_date, status, notes) VALUES (?, ?, date("now"), "Paid", ?)').run(rental.id, rental.monthly_rent, String(body.notes || 'Monthly rent payment'));
      return { status: 200, data: { message: `Payment #${info.lastInsertRowid} recorded!`, state: getState(appId) } };
    }
    if (body.type === 'resolve_maintenance') {
      db.prepare('UPDATE maintenance_requests SET status = "Resolved" WHERE id = ?').run(Number(body.requestId));
      return { status: 200, data: { message: 'Maintenance request resolved!', state: getState(appId) } };
    }
    if (body.type === 'add_maintenance') {
      const info = db.prepare('INSERT INTO maintenance_requests (room_id, tenant_id, issue, priority, status) VALUES (?, ?, ?, ?, "Open")').run(
        Number(body.roomId), Number(body.tenantId), String(body.issue || '').trim(), String(body.priority || 'Normal')
      );
      return { status: 200, data: { message: `Maintenance request #${info.lastInsertRowid} filed!`, state: getState(appId) } };
    }
  }

  if (appId === 'bbs') {
    if (body.type === 'book_room') {
      const room = db.prepare('SELECT * FROM rooms WHERE room_id = ?').get(Number(body.roomId));
      if (!room || room.occupied_beds >= room.capacity) {
        return { status: 400, data: { error: 'Room unavailable' } };
      }
      const info = db.prepare('INSERT INTO bookings (tenant_name, room_id, status) VALUES (?, ?, ?)').run('Sample Tenant', room.room_id, 'Pending');
      db.prepare('INSERT INTO notifications (user_type, type, title, message) VALUES (?, ?, ?, ?)').run('Landlord', 'booking', 'New Room Booking', `Sample Tenant requested ${room.room_number}.`);
      return { status: 200, data: { message: `Booking #${info.lastInsertRowid} submitted for ${room.room_number}!`, state: getState(appId) } };
    }
    if (body.type === 'booking_status') {
      const b = db.prepare('SELECT * FROM bookings WHERE booking_id = ?').get(Number(body.bookingId));
      if (!b) return { status: 404, data: { error: 'Booking not found' } };
      db.prepare('UPDATE bookings SET status = ? WHERE booking_id = ?').run(body.status, b.booking_id);
      if (body.status === 'Approved') {
        const room = db.prepare('SELECT * FROM rooms WHERE room_id = ?').get(b.room_id);
        if (room && room.occupied_beds < room.capacity) {
          const nextBeds = room.occupied_beds + 1;
          const nextStatus = nextBeds >= room.capacity ? 'Occupied' : 'Available';
          db.prepare('UPDATE rooms SET occupied_beds = ?, status = ? WHERE room_id = ?').run(nextBeds, nextStatus, room.room_id);
        }
      }
      db.prepare('INSERT INTO notifications (user_type, type, title, message) VALUES (?, ?, ?, ?)').run('Tenant', 'booking', `Booking ${body.status}`, `Booking #${b.booking_id} was ${String(body.status).toLowerCase()}.`);
      return { status: 200, data: { message: `Booking #${b.booking_id} marked ${body.status}.`, state: getState(appId) } };
    }
    if (body.type === 'approve_bh') {
      db.prepare('UPDATE boardinghouses SET status = ? WHERE bh_id = ?').run('Approved', Number(body.bhId));
      return { status: 200, data: { message: 'Boardinghouse approved!', state: getState(appId) } };
    }
  }

  if (appId === 'event_management') {
    if (body.type === 'create_event') {
      const venue = db.prepare('SELECT price FROM venues WHERE venue_id = ?').get(Number(body.venue_id));
      const theme = db.prepare('SELECT price FROM themes WHERE theme_id = ?').get(Number(body.theme_id));
      const service = db.prepare('SELECT rate FROM services WHERE service_id = ?').get(Number(body.service_id));
      const total = (venue?.price || 0) + (theme?.price || 0) + (service?.rate || 0);
      db.prepare('INSERT INTO events (event_name, event_date, event_time, guest_count, venue_id, theme_id, service_id, total_price, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)').run(
        String(body.event_name || '').trim(),
        String(body.event_date || ''),
        String(body.event_time || ''),
        Number(body.guest_count || 50),
        Number(body.venue_id),
        Number(body.theme_id),
        Number(body.service_id),
        total,
        'pending'
      );
      return { status: 200, data: { message: 'Event booking saved to SQLite!', state: getState(appId) } };
    }
    if (body.type === 'confirm_event') {
      db.prepare('UPDATE events SET status = ? WHERE event_id = ?').run('confirmed', Number(body.eventId));
      return { status: 200, data: { message: 'Event confirmed!', state: getState(appId) } };
    }
    if (body.type === 'order_menu') {
      const menu = db.prepare('SELECT * FROM catering_menus WHERE id = ?').get(Number(body.menuId));
      if (!menu) return { status: 404, data: { error: 'Menu item not found' } };
      const info = db.prepare('INSERT INTO orders (customer_name, order_type, total_amount, status) VALUES (?, ?, ?, ?)').run('Walk-in Guest', 'Dine-in', menu.price * 2, 'Pending');
      return { status: 200, data: { message: `Order #${info.lastInsertRowid} saved for ${menu.menu_name}!`, state: getState(appId) } };
    }
    if (body.type === 'next_order') {
      const order = db.prepare('SELECT * FROM orders WHERE order_id = ?').get(Number(body.orderId));
      const stages = ['Pending', 'Preparing', 'Ready', 'Completed'];
      const idx = order ? stages.indexOf(order.status) : -1;
      if (idx >= 0 && idx < stages.length - 1) {
        const nextStatus = stages[idx + 1];
        db.prepare('UPDATE orders SET status = ? WHERE order_id = ?').run(nextStatus, order.order_id);
        return { status: 200, data: { message: `Order #${order.order_id} -> ${nextStatus}`, state: getState(appId) } };
      }
      return { status: 400, data: { error: 'Order already completed' } };
    }
    if (body.type === 'delete_user') {
      try {
        db.prepare('DELETE FROM users WHERE user_id = ?').run(Number(body.userId));
        return { status: 200, data: { message: 'User deleted.', state: getState(appId) } };
      } catch (err) {
        return { status: 409, data: { error: err.message, state: getState(appId) } };
      }
    }
  }

  if (appId === 'furever_pawmily') {
    if (body.type === 'adopt') {
      const pet = db.prepare('SELECT * FROM pets WHERE id = ?').get(Number(body.petId));
      if (!pet) return { status: 404, data: { error: 'Pet not found' } };
      db.prepare('INSERT INTO adoption_requests (pet_id, adopter, agreed, status) VALUES (?, ?, 1, ?)').run(pet.id, 'Visiting Adopter', 'pending');
      if (pet.is_for_sale) {
        db.prepare('INSERT INTO payments (pet_id, amount, paymongo_id, status) VALUES (?, ?, ?, ?)').run(pet.id, pet.price, `pm_demo_${Date.now().toString().slice(-5)}`, 'paid');
      }
      return { status: 200, data: { message: `Adoption request saved for ${pet.name}!`, state: getState(appId) } };
    }
    if (body.type === 'request_status') {
      const reqRow = db.prepare('SELECT * FROM adoption_requests WHERE id = ?').get(Number(body.requestId));
      if (!reqRow) return { status: 404, data: { error: 'Request not found' } };
      db.prepare('UPDATE adoption_requests SET status = ? WHERE id = ?').run(body.status, reqRow.id);
      if (body.status === 'approved') {
        db.prepare('UPDATE pets SET status = ? WHERE id = ?').run('adopted', reqRow.pet_id);
      }
      return { status: 200, data: { message: `Request ${body.status}.`, state: getState(appId) } };
    }
    if (body.type === 'send_message') {
      const msg = String(body.message || '').trim();
      if (!msg) return { status: 400, data: { error: 'Empty message' } };
      const now = new Date().toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
      db.prepare('INSERT INTO messages (sender, message, time) VALUES (?, ?, ?)').run('Adopter', msg, now);
      return { status: 200, data: { message: 'Message sent.', state: getState(appId) } };
    }
  }

  if (appId === 'online_enrollment') {
    if (body.type === 'enroll') {
      const info = db.prepare('INSERT INTO enrollments (student_id, subject, status) VALUES (?, ?, ?)').run(Number(body.student_id), String(body.subject || '').trim(), 'pending');
      const enId = Number(info.lastInsertRowid);
      db.prepare('INSERT INTO payments (enrollment_id, amount, status) VALUES (?, ?, ?)').run(enId, Number(body.amount || 4500), 'pending');
      db.prepare('INSERT INTO events (event_type, reference_id, status) VALUES (?, ?, ?)').run('enrollment_created', enId, 'logged');
      return { status: 200, data: { message: `Enrollment #${enId} saved!`, state: getState(appId) } };
    }
    if (body.type === 'mark_paid') {
      const p = db.prepare('SELECT * FROM payments WHERE id = ?').get(Number(body.paymentId));
      if (!p) return { status: 404, data: { error: 'Payment not found' } };
      db.prepare('UPDATE payments SET status = ? WHERE id = ?').run('paid', p.id);
      db.prepare('UPDATE enrollments SET status = ? WHERE id = ?').run('paid', p.enrollment_id);
      db.prepare('INSERT INTO events (event_type, reference_id, status) VALUES (?, ?, ?)').run('payment_confirmed', p.enrollment_id, 'completed');
      return { status: 200, data: { message: `Payment #${p.id} marked paid!`, state: getState(appId) } };
    }
  }

  if (appId === 'vehicle_db') {
    if (body.type === 'reserve_slot') {
      db.prepare('UPDATE parking_slots SET reserved_by = ?, expires_at = ? WHERE id = ?').run('DEMO-2026', '2 hours from now', Number(body.slotId));
      return { status: 200, data: { message: 'Parking slot reserved in SQLite!', state: getState(appId) } };
    }
    if (body.type === 'release_slot') {
      db.prepare('UPDATE parking_slots SET reserved_by = NULL, expires_at = NULL WHERE id = ?').run(Number(body.slotId));
      return { status: 200, data: { message: 'Parking slot released.', state: getState(appId) } };
    }
    if (body.type === 'register_vehicle') {
      const plate = String(body.plate_no || '').trim().toUpperCase();
      db.prepare('INSERT INTO registration_tb (id_number, full_name, vehicle_model, plate_no, purpose, status) VALUES (?, ?, ?, ?, ?, ?)').run(
        String(body.id_number || '').trim(),
        String(body.full_name || '').trim(),
        String(body.vehicle_model || '').trim(),
        plate,
        'Campus Access',
        'Pending'
      );
      return { status: 200, data: { message: `Registered ${plate} (Pending review).`, state: getState(appId) } };
    }
    if (body.type === 'reg_status') {
      db.prepare('UPDATE registration_tb SET status = ? WHERE id = ?').run(body.status, Number(body.regId));
      return { status: 200, data: { message: `Registration marked ${body.status}.`, state: getState(appId) } };
    }
    if (body.type === 'approve_renewal') {
      db.prepare('UPDATE renewal_tb SET status = ? WHERE renewal_id = ?').run('Approved', Number(body.renewalId));
      return { status: 200, data: { message: 'Renewal approved!', state: getState(appId) } };
    }
  }

  if (appId === 'cebu_tour') {
    if (body.type === 'save_story') {
      const key = String(body.storyKey || '').trim();
      if (!key) return { status: 400, data: { error: 'Missing storyKey' } };
      const title = String(body.title || '').trim();
      const story = String(body.story || '').trim();
      db.prepare(`
        INSERT INTO tour_stories (story_key, title, story, updated_at)
        VALUES (?, ?, ?, datetime('now'))
        ON CONFLICT(story_key) DO UPDATE SET
          title = excluded.title,
          story = excluded.story,
          updated_at = datetime('now')
      `).run(key, title, story);
      return { status: 200, data: { message: 'Story saved!', state: getState(appId) } };
    }
  }

  return { status: 400, data: { error: 'Unsupported action' } };
}

async function handleApiRequest(req, res, urlPath) {
  const parts = urlPath.split('/').filter(Boolean); // ['api', 'apps', appId, ...]
  if (parts[0] !== 'api' || parts[1] !== 'apps' || !parts[2]) {
    sendJson(res, 404, { error: 'Not Found' });
    return;
  }

  const appId = parts[2];
  const action = parts[3] || '';

  if (req.method === 'GET' && !action) {
    const state = getState(appId);
    if (!state) return sendJson(res, 404, { error: 'App not found' });
    return sendJson(res, 200, state);
  }

  if (req.method === 'POST' && action === 'reset') {
    resetDb(appId);
    return sendJson(res, 200, { message: 'Database reset to initial state.', state: getState(appId) });
  }

  if (req.method === 'POST' && action === 'action') {
    try {
      const body = await readJsonBody(req);
      const result = handleAction(appId, body);
      return sendJson(res, result.status, result.data);
    } catch (err) {
      return sendJson(res, 400, { error: err.message });
    }
  }

  sendJson(res, 405, { error: 'Method Not Allowed' });
}

module.exports = { handleApiRequest };
