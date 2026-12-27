import type { Metadata } from "next";
import "./globals.css";
import { BRAND } from "@/lib/brand";

const appUrl = BRAND.url;

export const metadata: Metadata = {
  metadataBase: new URL(appUrl),
  title: {
    default: `${BRAND.name} — Smart QR Self-Service Printing & Shop Automation`,
    template: `%s | ${BRAND.name}`,
  },
  description:
    "Zero-commission QR self-service printing platform for Indian cyber cafes & copy shops. Customers scan QR, upload PDFs or photos, pay via UPI/Razorpay, and auto-print with automatic file deletion.",
  keywords: [
    "QR print shop software",
    "self service printing India",
    "cyber cafe print automation",
    "QR se print",
    BRAND.name,
    "auto print software",
  ],
  authors: [{ name: BRAND.name }],
  creator: BRAND.name,
  publisher: BRAND.name,
  alternates: {
    canonical: "/",
  },
  icons: {
    icon: [{ url: "/icon.svg", type: "image/svg+xml" }],
    shortcut: "/icon.svg",
    apple: "/icon.svg",
  },
  openGraph: {
    type: "website",
    locale: "en_IN",
    url: appUrl,
    siteName: BRAND.name,
    title: `${BRAND.name} — Smart QR Self-Service Printing for Shops`,
    description:
      "Scan QR, upload PDFs or photos, pay directly via UPI or Razorpay with 0% commission, and auto-print on any Windows USB printer.",
  },
  twitter: {
    card: "summary_large_image",
    title: `${BRAND.name} — Smart QR Self-Service Printing for Shops`,
    description:
      "Zero-commission QR self-service printing for cyber cafes & photocopy shops.",
  },
  robots: {
    index: true,
    follow: true,
  },
};

export default function RootLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <html lang="en" className="h-full antialiased">
      <body className="min-h-full flex flex-col">{children}</body>
    </html>
  );
}
