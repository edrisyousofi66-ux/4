import { initializeApp } from 'firebase-admin/app';
import { getFirestore, FieldValue } from 'firebase-admin/firestore';
import { onRequest } from 'firebase-functions/v2/https';
import { defineSecret } from 'firebase-functions/params';
import { logger } from 'firebase-functions';

initializeApp();
const db = getFirestore();
const telegramToken = defineSecret('TELEGRAM_WEBHOOK_SECRET');

// Telegram only delivers updates for a bot/channel where the channel admin
// explicitly added the bot with suitable permissions. This webhook stores raw
// text for review; it does not auto-publish unverified prices.
export const telegramWebhook = onRequest({ secrets: [telegramToken], region: 'europe-west1' }, async (req, res) => {
  if (req.method !== 'POST') { res.status(405).send('Method not allowed'); return; }
  const supplied = req.get('x-telegram-bot-api-secret-token');
  if (!supplied || supplied !== telegramToken.value()) { res.status(401).send('Unauthorized'); return; }
  const update = req.body ?? {};
  const message = update.channel_post ?? update.edited_channel_post ?? update.message;
  const text = typeof message?.text === 'string' ? message.text : typeof message?.caption === 'string' ? message.caption : '';
  const chatId = String(message?.chat?.id ?? 'unknown');
  const messageId = String(message?.message_id ?? 'unknown');
  if (!text) { res.status(200).send('Ignored: no text candidate'); return; }
  const id = `${chatId}_${messageId}`.replace(/[^a-zA-Z0-9_-]/g, '_');
  await db.collection('raw_messages').doc(id).set({ chatId, messageId, text, edited: Boolean(update.edited_channel_post), receivedAt: FieldValue.serverTimestamp(), status: 'needs_review' }, { merge: true });
  await db.collection('review_queue').doc(id).set({ rawMessageId: id, status: 'pending', createdAt: FieldValue.serverTimestamp() }, { merge: true });
  res.status(200).send('OK');
});

// Admin-only callable endpoint: publishing is explicit and checks that a
// candidate was reviewed. Add App Check and stronger domain validation before
// production use; Firestore client rules deny direct writes to published rates.
export const publishReviewedRate = onRequest({ region: 'europe-west1' }, async (req, res) => {
  if (req.method !== 'POST') { res.status(405).send('Method not allowed'); return; }
  const auth = req.get('authorization') ?? '';
  const token = auth.startsWith('Bearer ') ? auth.slice(7) : '';
  if (!token) { res.status(401).send('Missing token'); return; }
  try {
    const { getAuth } = await import('firebase-admin/auth');
    const decoded = await getAuth().verifyIdToken(token);
    if (decoded.admin !== true) { res.status(403).send('Admin only'); return; }
    const { candidateId } = req.body ?? {};
    if (typeof candidateId !== 'string' || !candidateId) { res.status(400).send('candidateId required'); return; }
    const ref = db.collection('rate_candidates').doc(candidateId);
    const snap = await ref.get();
    if (!snap.exists || snap.data()?.status !== 'reviewed') { res.status(409).send('Candidate not reviewed'); return; }
    const candidate = snap.data()!;
    const rate = Number(candidate.rate);
    if (!Number.isFinite(rate) || rate <= 0 || typeof candidate.pair !== 'string' || typeof candidate.city !== 'string') { res.status(422).send('Invalid rate payload'); return; }
    const doc = { ...candidate, rate, publishedAt: FieldValue.serverTimestamp(), status: 'published' };
    await db.collection('rates_latest').doc(`${candidate.city}_${candidate.pair}`.replace(/[^a-zA-Z0-9_-]/g, '_')).set(doc);
    await db.collection('rate_history').add(doc);
    await ref.update({ status: 'published', publishedAt: FieldValue.serverTimestamp() });
    res.status(200).json({ ok: true });
  } catch (e) { logger.error(e); res.status(401).send('Invalid authentication or server error'); }
});
