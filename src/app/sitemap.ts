import type { MetadataRoute } from "next";
import { BRAND } from "@/lib/brand";

export default function sitemap(): MetadataRoute.Sitemap {
  const baseUrl = BRAND.url;
  const isWaitlistMode = process.env.WAITLIST_MODE?.trim().toLowerCase() === "true";

  const routes = isWaitlistMode
    ? ["/", "/privacy"]
    : ["/", "/signup", "/login", "/setup-guide", "/about", "/privacy", "/terms", "/refund", "/contact"];

  return routes.map((route) => ({
    url: `${baseUrl}${route}`,
    lastModified: new Date(),
    changeFrequency: route === "/" ? "daily" : "monthly",
    priority: route === "/" ? 1 : 0.7,
  }));
}
