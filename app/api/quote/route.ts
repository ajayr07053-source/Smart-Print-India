import { NextRequest, NextResponse } from 'next/server';
import { calculateQuote } from '@/lib/pricing';

export async function POST(request: NextRequest) {
  try {
    const body: unknown = await request.json();
    if (!body || typeof body !== 'object' || !('pageCount' in body)) return NextResponse.json({ error: 'pageCount is required' }, { status: 400 });
    const quote = calculateQuote(Number((body as { pageCount: unknown }).pageCount));
    return NextResponse.json({ ...quote, mode: 'quote-only', paymentEnabled: false, printingEnabled: false });
  } catch (error) {
    const message = error instanceof Error ? error.message : 'Invalid quote';
    return NextResponse.json({ error: message }, { status: 400 });
  }
}
