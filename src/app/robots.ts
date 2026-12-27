import type { MetadataRoute } from "next";
import { BRAND } from "@/lib/brand";

export default function robots(): MetadataRoute.Robots {
  const baseUrl = BRAND.url;
  return {
    rules: [
      {
        userAgent: "*",
        allow: ["/", "/privacy", "/terms", "/refund", "/contact", "/about", "/setup-guide"],
        disallow: ["/dashboard", "/api/", "/setup-payment/"],
      },
    ],
    sitemap: `${baseUrl}/sitemap.xml`,
  };
}
