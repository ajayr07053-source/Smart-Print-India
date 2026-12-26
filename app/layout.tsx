import type { Metadata } from "next";
import "./globals.css";
export const metadata: Metadata = { title: "Smart Print India", description: "Simple, transparent online printing for every shop." };
export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) { return <html lang="hi"><body>{children}</body></html>; }
