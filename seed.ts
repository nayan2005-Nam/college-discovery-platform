// Seed script example from the guide
import knex from 'knex';

const db = knex({ client: 'pg', connection: process.env.DATABASE_URL });

const colleges = [
  { name: 'IIT Bombay', location: 'Mumbai, Maharashtra', city: 'Mumbai', state: 'Maharashtra', fees_min: 100000, fees_max: 200000, rating: 4.8, ranking: 1, type: 'IIT', description: 'Premier engineering institution...' },
  { name: 'IIT Delhi', location: 'New Delhi, Delhi', city: 'New Delhi', state: 'Delhi', fees_min: 100000, fees_max: 200000, rating: 4.8, ranking: 2, type: 'IIT', description: 'Top technical university...' },
];

async function seed() {
  await db('colleges').del().catch(() => {});
  const inserted = await db('colleges').insert(colleges).returning('*');

  for (const college of inserted) {
    await db('placements').insert({ college_id: college.id, year: 2024, avg_package: Math.random() * 20 + 8, highest_package: Math.random() * 80 + 40, placement_pct: Math.random() * 30 + 70, top_recruiters: ['Google', 'Microsoft', 'Amazon'] });
  }

  console.log('Seed complete');
  process.exit(0);
}

seed().catch(err => { console.error(err); process.exit(1); });
