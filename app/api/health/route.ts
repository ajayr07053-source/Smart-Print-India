import { NextResponse } from "next/server";
export async function GET() { return NextResponse.json({ ok: true, app: "Smart Print India", mode: "prototype", paymentsEnabled: false, printingEnabled: false }); }
