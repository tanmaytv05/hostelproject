require('dotenv').config();
const bcrypt = require('bcryptjs');
const { db } = require('./src/config/db');

const seedUsers = async () => {
  try {
    const users = [
      { name: 'Admin',          email: 'admin@hostelhub.com',    password: 'admin123',    role: 'admin'    },
      { name: 'Warden Singh',   email: 'warden@hostelhub.com',   password: 'warden123',   role: 'warden'   },
      { name: 'Security Guard', email: 'security@hostelhub.com', password: 'security123', role: 'security' },
    ];

    for (const user of users) {
      const hash = await bcrypt.hash(user.password, 10);
      const [existing] = await db.query('SELECT id FROM users WHERE email = ?', [user.email]);
      if (existing.length === 0) {
        await db.query(
          'INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, ?)',
          [user.name, user.email, hash, user.role]
        );
        console.log(`✅ Created: ${user.email} / ${user.password}`);
      } else {
        await db.query('UPDATE users SET password = ?, name = ?, role = ? WHERE email = ?', [hash, user.name, user.role, user.email]);
        console.log(`🔄 Updated: ${user.email} / ${user.password}`);
      }
    }

    console.log('\n🎉 Seed complete! Login credentials:');
    console.log('   Admin:    admin@hostelhub.com    / admin123');
    console.log('   Warden:   warden@hostelhub.com   / warden123');
    console.log('   Security: security@hostelhub.com / security123');
    process.exit(0);
  } catch (err) {
    console.error('❌ Error:', err.message);
    process.exit(1);
  }
};

seedUsers();
