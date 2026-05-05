# init 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: seo\ndescription: Optimize for search engine visibility and ranking. Use when asked to \"improve SEO\", \"optimize for search\", \"fix meta tags\", \"add structured data\", \"sitemap optimization\", or \"search engine optimization\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.0\"\n---\n\n# SEO optimization\n\nSearch engine optimization based on Lighthouse SEO audits and Google Search guidelines. Focus on technical SEO, on-page optimization, and structured data.\n\n## SEO fundamentals\n\nSearch ranking factors (approximate influence):\n\n| Factor | Influence | This Skill |\n|--------|-----------|------------|\n| Content quality & relevance | ~40% | Partial (structure) |\n| Backlinks & authority | ~25% | ✗ |\n| Technical SEO | ~15% | ✓ |\n| Page experience (Core Web Vitals) | ~10% | See [Core Web Vitals](../core-web-vitals/SKILL.md) |\n| On-page SEO | ~10% | ✓ |\n\n---\n\n## Technical SEO\n\n### Crawlability\n\n**robots.txt:**\n```text\n# /robots.txt\nUser-agent: *\nAllow: /\n\n# Block admin/private areas\nDisallow: /admin/\nDisallow: /api/\nDisallow: /private/\n\n# Don't block resources needed for rendering\n# ❌ Disallow: /static/\n\nSitemap: https://example.com/sitemap.xml\n```\n\n**Meta robots:**\n```html\n<!-- Default: indexable, followable -->\n<meta name=\"robots\" content=\"index, follow\">\n\n<!-- Noindex specific pages -->\n<meta name=\"robots\" content=\"noindex, nofollow\">\n\n<!-- Indexable but don't follow links -->\n<meta name=\"robots\" content=\"index, nofollow\">\n\n<!-- Control snippets -->\n<meta name=\"robots\" content=\"max-snippet:150, max-image-preview:large\">\n```\n\n**Canonical URLs:**\n```html\n<!-- Prevent duplicate content issues -->\n<link rel=\"canonical\" href=\"https://example.com/page\">\n\n<!-- Self-referencing canonical (recommended) -->\n<link rel=\"canonical\" href=\"https://example.com/current-page\">\n\n<!-- For paginated content -->\n<link rel=\"canonical\" href=\"https://example.com/products\">\n<!-- Or use rel=\"prev\" / rel=\"next\" for explicit pagination -->\n```\n\n### XML sitemap\n\n```xml\n<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<urlset xmlns=\"http://www.sitemaps.org/schemas/sitemap/0.9\">\n  <url>\n    <loc>https://example.com/</loc>\n    <lastmod>2024-01-15</lastmod>\n    <changefreq>daily</changefreq>\n    <priority>1.0</priority>\n  </url>\n  <url>\n    <loc>https://example.com/products</loc>\n    <lastmod>2024-01-14</lastmod>\n    <changefreq>weekly</changefreq>\n    <priority>0.8</priority>\n  </url>\n</urlset>\n```\n\n**Sitemap best practices:**\n- Maximum 50,000 URLs or 50MB per sitemap\n- Use sitemap index for larger sites\n- Include only canonical, indexable URLs\n- Update `lastmod` when content changes\n- Submit to Google Search Console\n\n### URL structure\n\n```\n✅ Good URLs:\nhttps://example.com/products/blue-widget\nhttps://example.com/blog/how-to-use-widgets\n\n❌ Poor URLs:\nhttps://example.com/p?id=12345\nhttps://example.com/products/item/category/subcategory/blue-widget-2024-sale-discount\n```\n\n**URL guidelines:**\n- Use hyphens, not underscores\n- Lowercase only\n- Keep short (< 75 characters)\n- Include target keywords naturally\n- Avoid parameters when possible\n- Use HTTPS always\n\n### HTTPS & security\n\n```html\n<!-- Ensure all resources use HTTPS -->\n<img src=\"https://example.com/image.jpg\">\n\n<!-- Not: -->\n<img src=\"http://example.com/image.jpg\">\n```\n\n**Security headers for SEO trust signals:**\n```\nStrict-Transport-Security: max-age=31536000; includeSubDomains\nX-Content-Type-Options: nosniff\nX-Frame-Options: DENY\n```\n\n---\n\n## On-page SEO\n\n### Title tags\n\n```html\n<!-- ❌ Missing or generic -->\n<title>Page</title>\n<title>Home</title>\n\n<!-- ✅ Descriptive with primary keyword -->\n<title>Blue Widgets for Sale | Premium Quality | Example Store</title>\n```\n\n**Title tag guidelines:**\n- 50-60 characters (Google truncates ~60)\n- Primary keyword near the beginning\n- Unique for every page\n- Brand name at end (unless homepage)\n- Action-oriented when appropriate\n\n### Meta descriptions\n\n```html\n<!-- ❌ Missing or duplicate -->\n<meta name=\"description\" content=\"\">\n\n<!-- ✅ Compelling and unique -->\n<meta name=\"description\" content=\"Shop premium blue widgets with free shipping. 30-day returns. Rated 4.9/5 by 10,000+ customers. Order today and save 20%.\">\n```\n\n**Meta description guidelines:**\n- 150-160 characters\n- Include primary keyword naturally\n- Compelling call-to-action\n- Unique for every page\n- Matches page content\n\n### Heading structure\n\n```html\n<!-- ❌ Poor structure -->\n<h2>Welcome to Our Store</h2>\n<h4>Products</h4>\n<h1>Contact Us</h1>\n\n<!-- ✅ Proper hierarchy -->\n<h1>Blue Widgets - Premium Quality</h1>\n  <h2>Product Features</h2>\n    <h3>Durability</h3>\n    <h3>Design</h3>\n  <h2>Customer Reviews</h2>\n  <h2>Pricing</h2>\n```\n\n**Heading guidelines:**\n- Single `<h1>` per page (the main topic)\n- Logical hierarchy (don't skip levels)\n- Include keywords naturally\n- Descriptive, not generic\n\n### Image SEO\n\n```html\n<!-- ❌ Poor image SEO -->\n<img src=\"IMG_12345.jpg\">\n\n<!-- ✅ Optimized image -->\n<img src=\"blue-widget-product-photo.webp\"\n     alt=\"Blue widget with chrome finish, side view showing control panel\"\n     width=\"800\"\n     height=\"600\"\n     loading=\"lazy\">\n```\n\n**Image guidelines:**\n- Descriptive filenames with keywords\n- Alt text describes the image content\n- Compressed and properly sized\n- WebP/AVIF with fallbacks\n- Lazy load below-fold images\n\n### Internal linking\n\n```html\n<!-- ❌ Non-descriptive -->\n<a href=\"/products\">Click here</a>\n<a href=\"/widgets\">Read more</a>\n\n<!-- ✅ Descriptive anchor text -->\n<a href=\"/products/blue-widgets\">Browse our blue widget collection</a>\n<a href=\"/guides/widget-maintenance\">Learn how to maintain your widgets</a>\n```\n\n**Linking guidelines:**\n- Descriptive anchor text with keywords\n- Link to relevant internal pages\n- Reasonable number of links per page\n- Fix broken links promptly\n- Use breadcrumbs for hierarchy\n\n---\n\n## Structured data (JSON-LD)\n\n### Organization\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Organization\",\n  \"name\": \"Example Company\",\n  \"url\": \"https://example.com\",\n  \"logo\": \"https://example.com/logo.png\",\n  \"sameAs\": [\n    \"https://twitter.com/example\",\n    \"https://linkedin.com/company/example\"\n  ],\n  \"contactPoint\": {\n    \"@type\": \"ContactPoint\",\n    \"telephone\": \"+1-555-123-4567\",\n    \"contactType\": \"customer service\"\n  }\n}\n</script>\n```\n\n### Article\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Article\",\n  \"headline\": \"How to Choose the Right Widget\",\n  \"description\": \"Complete guide to selecting widgets for your needs.\",\n  \"image\": \"https://example.com/article-image.jpg\",\n  \"author\": {\n    \"@type\": \"Person\",\n    \"name\": \"Jane Smith\",\n    \"url\": \"https://example.com/authors/jane-smith\"\n  },\n  \"publisher\": {\n    \"@type\": \"Organization\",\n    \"name\": \"Example Blog\",\n    \"logo\": {\n      \"@type\": \"ImageObject\",\n      \"url\": \"https://example.com/logo.png\"\n    }\n  },\n  \"datePublished\": \"2024-01-15\",\n  \"dateModified\": \"2024-01-20\"\n}\n</script>\n```\n\n### Product\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Product\",\n  \"name\": \"Blue Widget Pro\",\n  \"image\": \"https://example.com/blue-widget.jpg\",\n  \"description\": \"Premium blue widget with advanced features.\",\n  \"brand\": {\n    \"@type\": \"Brand\",\n    \"name\": \"WidgetCo\"\n  },\n  \"offers\": {\n    \"@type\": \"Offer\",\n    \"price\": \"49.99\",\n    \"priceCurrency\": \"USD\",\n    \"availability\": \"https://schema.org/InStock\",\n    \"url\": \"https://example.com/products/blue-widget\"\n  },\n  \"aggregateRating\": {\n    \"@type\": \"AggregateRating\",\n    \"ratingValue\": \"4.8\",\n    \"reviewCount\": \"1250\"\n  }\n}\n</script>\n```\n\n### FAQ\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"FAQPage\",\n  \"mainEntity\": [\n    {\n      \"@type\": \"Question\",\n      \"name\": \"What colors are available?\",\n      \"acceptedAnswer\": {\n        \"@type\": \"Answer\",\n        \"text\": \"Our widgets come in blue, red, and green.\"\n      }\n    },\n    {\n      \"@type\": \"Question\",\n      \"name\": \"What is the warranty?\",\n      \"acceptedAnswer\": {\n        \"@type\": \"Answer\",\n        \"text\": \"All widgets include a 2-year warranty.\"\n      }\n    }\n  ]\n}\n</script>\n```\n\n### Breadcrumbs\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"BreadcrumbList\",\n  \"itemListElement\": [\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 1,\n      \"name\": \"Home\",\n      \"item\": \"https://example.com\"\n    },\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 2,\n      \"name\": \"Products\",\n      \"item\": \"https://example.com/products\"\n    },\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 3,\n      \"name\": \"Blue Widgets\",\n      \"item\": \"https://example.com/products/blue-widgets\"\n    }\n  ]\n}\n</script>\n```\n\n### Validation\n\nTest structured data at:\n- [Google Rich Results Test](https://search.google.com/test/rich-results)\n- [Schema.org Validator](https://validator.schema.org/)\n\n---\n\n## Mobile SEO\n\n### Responsive design\n\n```html\n<!-- ❌ Not mobile-friendly -->\n<meta name=\"viewport\" content=\"width=1024\">\n\n<!-- ✅ Responsive viewport -->\n<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">\n```\n\n### Tap targets\n\n```css\n/* ❌ Too small for mobile */\n.small-link {\n  padding: 4px;\n  font-size: 12px;\n}\n\n/* ✅ Adequate tap target */\n.mobile-friendly-link {\n  padding: 12px;\n  font-size: 16px;\n  min-height: 48px;\n  min-width: 48px;\n}\n```\n\n### Font sizes\n\n```css\n/* ❌ Too small on mobile */\nbody {\n  font-size: 10px;\n}\n\n/* ✅ Readable without zooming */\nbody {\n  font-size: 16px;\n  line-height: 1.5;\n}\n```\n\n---\n\n## International SEO\n\n### Hreflang tags\n\n```html\n<!-- For multi-language sites -->\n<link rel=\"alternate\" hreflang=\"en\" href=\"https://example.com/page\">\n<link rel=\"alternate\" hreflang=\"es\" href=\"https://example.com/es/page\">\n<link rel=\"alternate\" hreflang=\"fr\" href=\"https://example.com/fr/page\">\n<link rel=\"alternate\" hreflang=\"x-default\" href=\"https://example.com/page\">\n```\n\n### Language declaration\n\n```html\n<html lang=\"en\">\n<!-- or -->\n<html lang=\"es-MX\">\n```\n\n---\n\n## SEO audit checklist\n\n### Critical\n- [ ] HTTPS enabled\n- [ ] robots.txt allows crawling\n- [ ] No `noindex` on important pages\n- [ ] Title tags present and unique\n- [ ] Single `<h1>` per page\n\n### High priority\n- [ ] Meta descriptions present\n- [ ] Sitemap submitted\n- [ ] Canonical URLs set\n- [ ] Mobile-responsive\n- [ ] Core Web Vitals passing\n\n### Medium priority\n- [ ] Structured data implemented\n- [ ] Internal linking strategy\n- [ ] Image alt text\n- [ ] Descriptive URLs\n- [ ] Breadcrumb navigation\n\n### Ongoing\n- [ ] Fix crawl errors in Search Console\n- [ ] Update sitemap when content changes\n- [ ] Monitor ranking changes\n- [ ] Check for broken links\n- [ ] Review Search Console insights\n\n---\n\n## Tools\n\n| Tool | Use |\n|------|-----|\n| Google Search Console | Monitor indexing, fix issues |\n| Google PageSpeed Insights | Performance + Core Web Vitals |\n| Rich Results Test | Validate structured data |\n| Lighthouse | Full SEO audit |\n| Screaming Frog | Crawl analysis |\n\n## References\n\n- [Google Search Central](https://developers.google.com/search)\n- [Schema.org](https://schema.org/)\n- [Core Web Vitals](../core-web-vitals/SKILL.md)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n\n"
    },
    {
      "role": "user",
      "content": "Generate 2 pages with HTML/SCSS/JS (ES module) files. 'design.js' and 'common.scss' are used by 'design.html' containing an empty form. 'preview.js' and 'common.scss' are used by 'preview.html' containing a form (action 'submit') with a submit button. Do not add more elements to the forms.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: common.scss,design.html,design.js,preview.html,preview.js \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```html
design.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Design</title>
  <link rel="stylesheet" href="common.css">
  <script type="module" src="design.js"></script>
</head>
<body>
  <form></form>
</body>
</html>
```
```javascript
design.js
import './common.scss';

document.addEventListener('DOMContentLoaded', () => {
  // Design page logic can be added here
});
```
```html
preview.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Preview</title>
  <link rel="stylesheet" href="common.css">
  <script type="module" src="preview.js"></script>
</head>
<body>
  <form action="submit">
    <button type="submit">Submit</button>
  </form>
</body>
</html>
```
```javascript
preview.js
import './common.scss';

document.addEventListener('DOMContentLoaded', () => {
  // Preview page logic can be added here
});
```
```scss
common.scss
body {
  margin: 0;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
  background-color: #f5f5f7;
  color: #111827;
}

form {
  max-width: 480px;
  margin: 4rem auto;
  padding: 2rem;
  background-color: #ffffff;
  border-radius: 0.75rem;
  box-shadow:
    0 10px 15px -3px rgba(15, 23, 42, 0.15),
    0 4px 6px -4px rgba(15, 23, 42, 0.1);
  border: 1px solid #e5e7eb;
}

button[type="submit"] {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  padding: 0.6rem 1.4rem;
  background: linear-gradient(135deg, #2563eb, #4f46e5);
  color: #ffffff;
  font-weight: 600;
  font-size: 0.95rem;
  border: none;
  border-radius: 999px;
  cursor: pointer;
  box-shadow: 0 8px 16px rgba(37, 99, 235, 0.35);
  transition:
    transform 150ms ease,
    box-shadow 150ms ease,
    filter 150ms ease,
    background-position 150ms ease;
  background-size: 180% 180%;
  background-position: 0% 50%;
}

button[type="submit"]:hover {
  transform: translateY(-1px);
  box-shadow: 0 12px 25px rgba(37, 99, 235, 0.4);
  background-position: 100% 50%;
  filter: brightness(1.03);
}

button[type="submit"]:active {
  transform: translateY(0);
  box-shadow: 0 4px 10px rgba(30, 64, 175, 0.4);
  filter: brightness(0.97);
}

button[type="submit"]:focus-visible {
  outline: 2px solid transparent;
  outline-offset: 2px;
  box-shadow:
    0 0 0 1px #ffffff,
    0 0 0 4px rgba(59, 130, 246, 0.75);
}
```
# task-1 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: seo\ndescription: Optimize for search engine visibility and ranking. Use when asked to \"improve SEO\", \"optimize for search\", \"fix meta tags\", \"add structured data\", \"sitemap optimization\", or \"search engine optimization\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.0\"\n---\n\n# SEO optimization\n\nSearch engine optimization based on Lighthouse SEO audits and Google Search guidelines. Focus on technical SEO, on-page optimization, and structured data.\n\n## SEO fundamentals\n\nSearch ranking factors (approximate influence):\n\n| Factor | Influence | This Skill |\n|--------|-----------|------------|\n| Content quality & relevance | ~40% | Partial (structure) |\n| Backlinks & authority | ~25% | ✗ |\n| Technical SEO | ~15% | ✓ |\n| Page experience (Core Web Vitals) | ~10% | See [Core Web Vitals](../core-web-vitals/SKILL.md) |\n| On-page SEO | ~10% | ✓ |\n\n---\n\n## Technical SEO\n\n### Crawlability\n\n**robots.txt:**\n```text\n# /robots.txt\nUser-agent: *\nAllow: /\n\n# Block admin/private areas\nDisallow: /admin/\nDisallow: /api/\nDisallow: /private/\n\n# Don't block resources needed for rendering\n# ❌ Disallow: /static/\n\nSitemap: https://example.com/sitemap.xml\n```\n\n**Meta robots:**\n```html\n<!-- Default: indexable, followable -->\n<meta name=\"robots\" content=\"index, follow\">\n\n<!-- Noindex specific pages -->\n<meta name=\"robots\" content=\"noindex, nofollow\">\n\n<!-- Indexable but don't follow links -->\n<meta name=\"robots\" content=\"index, nofollow\">\n\n<!-- Control snippets -->\n<meta name=\"robots\" content=\"max-snippet:150, max-image-preview:large\">\n```\n\n**Canonical URLs:**\n```html\n<!-- Prevent duplicate content issues -->\n<link rel=\"canonical\" href=\"https://example.com/page\">\n\n<!-- Self-referencing canonical (recommended) -->\n<link rel=\"canonical\" href=\"https://example.com/current-page\">\n\n<!-- For paginated content -->\n<link rel=\"canonical\" href=\"https://example.com/products\">\n<!-- Or use rel=\"prev\" / rel=\"next\" for explicit pagination -->\n```\n\n### XML sitemap\n\n```xml\n<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<urlset xmlns=\"http://www.sitemaps.org/schemas/sitemap/0.9\">\n  <url>\n    <loc>https://example.com/</loc>\n    <lastmod>2024-01-15</lastmod>\n    <changefreq>daily</changefreq>\n    <priority>1.0</priority>\n  </url>\n  <url>\n    <loc>https://example.com/products</loc>\n    <lastmod>2024-01-14</lastmod>\n    <changefreq>weekly</changefreq>\n    <priority>0.8</priority>\n  </url>\n</urlset>\n```\n\n**Sitemap best practices:**\n- Maximum 50,000 URLs or 50MB per sitemap\n- Use sitemap index for larger sites\n- Include only canonical, indexable URLs\n- Update `lastmod` when content changes\n- Submit to Google Search Console\n\n### URL structure\n\n```\n✅ Good URLs:\nhttps://example.com/products/blue-widget\nhttps://example.com/blog/how-to-use-widgets\n\n❌ Poor URLs:\nhttps://example.com/p?id=12345\nhttps://example.com/products/item/category/subcategory/blue-widget-2024-sale-discount\n```\n\n**URL guidelines:**\n- Use hyphens, not underscores\n- Lowercase only\n- Keep short (< 75 characters)\n- Include target keywords naturally\n- Avoid parameters when possible\n- Use HTTPS always\n\n### HTTPS & security\n\n```html\n<!-- Ensure all resources use HTTPS -->\n<img src=\"https://example.com/image.jpg\">\n\n<!-- Not: -->\n<img src=\"http://example.com/image.jpg\">\n```\n\n**Security headers for SEO trust signals:**\n```\nStrict-Transport-Security: max-age=31536000; includeSubDomains\nX-Content-Type-Options: nosniff\nX-Frame-Options: DENY\n```\n\n---\n\n## On-page SEO\n\n### Title tags\n\n```html\n<!-- ❌ Missing or generic -->\n<title>Page</title>\n<title>Home</title>\n\n<!-- ✅ Descriptive with primary keyword -->\n<title>Blue Widgets for Sale | Premium Quality | Example Store</title>\n```\n\n**Title tag guidelines:**\n- 50-60 characters (Google truncates ~60)\n- Primary keyword near the beginning\n- Unique for every page\n- Brand name at end (unless homepage)\n- Action-oriented when appropriate\n\n### Meta descriptions\n\n```html\n<!-- ❌ Missing or duplicate -->\n<meta name=\"description\" content=\"\">\n\n<!-- ✅ Compelling and unique -->\n<meta name=\"description\" content=\"Shop premium blue widgets with free shipping. 30-day returns. Rated 4.9/5 by 10,000+ customers. Order today and save 20%.\">\n```\n\n**Meta description guidelines:**\n- 150-160 characters\n- Include primary keyword naturally\n- Compelling call-to-action\n- Unique for every page\n- Matches page content\n\n### Heading structure\n\n```html\n<!-- ❌ Poor structure -->\n<h2>Welcome to Our Store</h2>\n<h4>Products</h4>\n<h1>Contact Us</h1>\n\n<!-- ✅ Proper hierarchy -->\n<h1>Blue Widgets - Premium Quality</h1>\n  <h2>Product Features</h2>\n    <h3>Durability</h3>\n    <h3>Design</h3>\n  <h2>Customer Reviews</h2>\n  <h2>Pricing</h2>\n```\n\n**Heading guidelines:**\n- Single `<h1>` per page (the main topic)\n- Logical hierarchy (don't skip levels)\n- Include keywords naturally\n- Descriptive, not generic\n\n### Image SEO\n\n```html\n<!-- ❌ Poor image SEO -->\n<img src=\"IMG_12345.jpg\">\n\n<!-- ✅ Optimized image -->\n<img src=\"blue-widget-product-photo.webp\"\n     alt=\"Blue widget with chrome finish, side view showing control panel\"\n     width=\"800\"\n     height=\"600\"\n     loading=\"lazy\">\n```\n\n**Image guidelines:**\n- Descriptive filenames with keywords\n- Alt text describes the image content\n- Compressed and properly sized\n- WebP/AVIF with fallbacks\n- Lazy load below-fold images\n\n### Internal linking\n\n```html\n<!-- ❌ Non-descriptive -->\n<a href=\"/products\">Click here</a>\n<a href=\"/widgets\">Read more</a>\n\n<!-- ✅ Descriptive anchor text -->\n<a href=\"/products/blue-widgets\">Browse our blue widget collection</a>\n<a href=\"/guides/widget-maintenance\">Learn how to maintain your widgets</a>\n```\n\n**Linking guidelines:**\n- Descriptive anchor text with keywords\n- Link to relevant internal pages\n- Reasonable number of links per page\n- Fix broken links promptly\n- Use breadcrumbs for hierarchy\n\n---\n\n## Structured data (JSON-LD)\n\n### Organization\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Organization\",\n  \"name\": \"Example Company\",\n  \"url\": \"https://example.com\",\n  \"logo\": \"https://example.com/logo.png\",\n  \"sameAs\": [\n    \"https://twitter.com/example\",\n    \"https://linkedin.com/company/example\"\n  ],\n  \"contactPoint\": {\n    \"@type\": \"ContactPoint\",\n    \"telephone\": \"+1-555-123-4567\",\n    \"contactType\": \"customer service\"\n  }\n}\n</script>\n```\n\n### Article\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Article\",\n  \"headline\": \"How to Choose the Right Widget\",\n  \"description\": \"Complete guide to selecting widgets for your needs.\",\n  \"image\": \"https://example.com/article-image.jpg\",\n  \"author\": {\n    \"@type\": \"Person\",\n    \"name\": \"Jane Smith\",\n    \"url\": \"https://example.com/authors/jane-smith\"\n  },\n  \"publisher\": {\n    \"@type\": \"Organization\",\n    \"name\": \"Example Blog\",\n    \"logo\": {\n      \"@type\": \"ImageObject\",\n      \"url\": \"https://example.com/logo.png\"\n    }\n  },\n  \"datePublished\": \"2024-01-15\",\n  \"dateModified\": \"2024-01-20\"\n}\n</script>\n```\n\n### Product\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Product\",\n  \"name\": \"Blue Widget Pro\",\n  \"image\": \"https://example.com/blue-widget.jpg\",\n  \"description\": \"Premium blue widget with advanced features.\",\n  \"brand\": {\n    \"@type\": \"Brand\",\n    \"name\": \"WidgetCo\"\n  },\n  \"offers\": {\n    \"@type\": \"Offer\",\n    \"price\": \"49.99\",\n    \"priceCurrency\": \"USD\",\n    \"availability\": \"https://schema.org/InStock\",\n    \"url\": \"https://example.com/products/blue-widget\"\n  },\n  \"aggregateRating\": {\n    \"@type\": \"AggregateRating\",\n    \"ratingValue\": \"4.8\",\n    \"reviewCount\": \"1250\"\n  }\n}\n</script>\n```\n\n### FAQ\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"FAQPage\",\n  \"mainEntity\": [\n    {\n      \"@type\": \"Question\",\n      \"name\": \"What colors are available?\",\n      \"acceptedAnswer\": {\n        \"@type\": \"Answer\",\n        \"text\": \"Our widgets come in blue, red, and green.\"\n      }\n    },\n    {\n      \"@type\": \"Question\",\n      \"name\": \"What is the warranty?\",\n      \"acceptedAnswer\": {\n        \"@type\": \"Answer\",\n        \"text\": \"All widgets include a 2-year warranty.\"\n      }\n    }\n  ]\n}\n</script>\n```\n\n### Breadcrumbs\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"BreadcrumbList\",\n  \"itemListElement\": [\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 1,\n      \"name\": \"Home\",\n      \"item\": \"https://example.com\"\n    },\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 2,\n      \"name\": \"Products\",\n      \"item\": \"https://example.com/products\"\n    },\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 3,\n      \"name\": \"Blue Widgets\",\n      \"item\": \"https://example.com/products/blue-widgets\"\n    }\n  ]\n}\n</script>\n```\n\n### Validation\n\nTest structured data at:\n- [Google Rich Results Test](https://search.google.com/test/rich-results)\n- [Schema.org Validator](https://validator.schema.org/)\n\n---\n\n## Mobile SEO\n\n### Responsive design\n\n```html\n<!-- ❌ Not mobile-friendly -->\n<meta name=\"viewport\" content=\"width=1024\">\n\n<!-- ✅ Responsive viewport -->\n<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">\n```\n\n### Tap targets\n\n```css\n/* ❌ Too small for mobile */\n.small-link {\n  padding: 4px;\n  font-size: 12px;\n}\n\n/* ✅ Adequate tap target */\n.mobile-friendly-link {\n  padding: 12px;\n  font-size: 16px;\n  min-height: 48px;\n  min-width: 48px;\n}\n```\n\n### Font sizes\n\n```css\n/* ❌ Too small on mobile */\nbody {\n  font-size: 10px;\n}\n\n/* ✅ Readable without zooming */\nbody {\n  font-size: 16px;\n  line-height: 1.5;\n}\n```\n\n---\n\n## International SEO\n\n### Hreflang tags\n\n```html\n<!-- For multi-language sites -->\n<link rel=\"alternate\" hreflang=\"en\" href=\"https://example.com/page\">\n<link rel=\"alternate\" hreflang=\"es\" href=\"https://example.com/es/page\">\n<link rel=\"alternate\" hreflang=\"fr\" href=\"https://example.com/fr/page\">\n<link rel=\"alternate\" hreflang=\"x-default\" href=\"https://example.com/page\">\n```\n\n### Language declaration\n\n```html\n<html lang=\"en\">\n<!-- or -->\n<html lang=\"es-MX\">\n```\n\n---\n\n## SEO audit checklist\n\n### Critical\n- [ ] HTTPS enabled\n- [ ] robots.txt allows crawling\n- [ ] No `noindex` on important pages\n- [ ] Title tags present and unique\n- [ ] Single `<h1>` per page\n\n### High priority\n- [ ] Meta descriptions present\n- [ ] Sitemap submitted\n- [ ] Canonical URLs set\n- [ ] Mobile-responsive\n- [ ] Core Web Vitals passing\n\n### Medium priority\n- [ ] Structured data implemented\n- [ ] Internal linking strategy\n- [ ] Image alt text\n- [ ] Descriptive URLs\n- [ ] Breadcrumb navigation\n\n### Ongoing\n- [ ] Fix crawl errors in Search Console\n- [ ] Update sitemap when content changes\n- [ ] Monitor ranking changes\n- [ ] Check for broken links\n- [ ] Review Search Console insights\n\n---\n\n## Tools\n\n| Tool | Use |\n|------|-----|\n| Google Search Console | Monitor indexing, fix issues |\n| Google PageSpeed Insights | Performance + Core Web Vitals |\n| Rich Results Test | Validate structured data |\n| Lighthouse | Full SEO audit |\n| Screaming Frog | Crawl analysis |\n\n## References\n\n- [Google Search Central](https://developers.google.com/search)\n- [Schema.org](https://schema.org/)\n- [Core Web Vitals](../core-web-vitals/SKILL.md)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n\n"
    },
    {
      "role": "user",
      "content": "```common.scss\nbody {\n  margin: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n  background-color: #f5f5f7;\n  color: #111827;\n}\n\nform {\n  max-width: 480px;\n  margin: 4rem auto;\n  padding: 2rem;\n  background-color: #ffffff;\n  border-radius: 0.75rem;\n  box-shadow:\n    0 10px 15px -3px rgba(15, 23, 42, 0.15),\n    0 4px 6px -4px rgba(15, 23, 42, 0.1);\n  border: 1px solid #e5e7eb;\n}\n\nbutton[type=\"submit\"] {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  padding: 0.6rem 1.4rem;\n  background: linear-gradient(135deg, #2563eb, #4f46e5);\n  color: #ffffff;\n  font-weight: 600;\n  font-size: 0.95rem;\n  border: none;\n  border-radius: 999px;\n  cursor: pointer;\n  box-shadow: 0 8px 16px rgba(37, 99, 235, 0.35);\n  transition:\n    transform 150ms ease,\n    box-shadow 150ms ease,\n    filter 150ms ease,\n    background-position 150ms ease;\n  background-size: 180% 180%;\n  background-position: 0% 50%;\n}\n\nbutton[type=\"submit\"]:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 12px 25px rgba(37, 99, 235, 0.4);\n  background-position: 100% 50%;\n  filter: brightness(1.03);\n}\n\nbutton[type=\"submit\"]:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 10px rgba(30, 64, 175, 0.4);\n  filter: brightness(0.97);\n}\n\nbutton[type=\"submit\"]:focus-visible {\n  outline: 2px solid transparent;\n  outline-offset: 2px;\n  box-shadow:\n    0 0 0 1px #ffffff,\n    0 0 0 4px rgba(59, 130, 246, 0.75);\n}\n``````design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design</title>\n  <link rel=\"stylesheet\" href=\"common.css\">\n  <script type=\"module\" src=\"design.js\"></script>\n</head>\n<body>\n  <form></form>\n</body>\n</html>\n``````design.js\nimport './common.scss';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  // Design page logic can be added here\n});\n``````preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Preview</title>\n  <link rel=\"stylesheet\" href=\"common.css\">\n  <script type=\"module\" src=\"preview.js\"></script>\n</head>\n<body>\n  <form action=\"submit\">\n    <button type=\"submit\">Submit</button>\n  </form>\n</body>\n</html>\n``````preview.js\nimport './common.scss';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  // Preview page logic can be added here\n});\n```JS class Question constructor params are: title (string), name (string), preview (boolean, default false), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id is param 'name',) containing a title legend (class 'q-title') and a body container (class 'q-body'). Save codes as es-module file 'common/Question.js'. Add a button 'Add Question' (class 'add-question') in 'design.js', and click it to create a Question (random title and unique name) whose root is prepended to the form. Save styles to 'common/Question.scss' imported by 'common.scss'. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```scss
common.scss
body {
  margin: 0;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
  background-color: #f5f5f7;
  color: #111827;
}

form {
  max-width: 480px;
  margin: 4rem auto;
  padding: 2rem;
  background-color: #ffffff;
  border-radius: 0.75rem;
  box-shadow:
    0 10px 15px -3px rgba(15, 23, 42, 0.15),
    0 4px 6px -4px rgba(15, 23, 42, 0.1);
  border: 1px solid #e5e7eb;
}

button[type="submit"] {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  padding: 0.6rem 1.4rem;
  background: linear-gradient(135deg, #2563eb, #4f46e5);
  color: #ffffff;
  font-weight: 600;
  font-size: 0.95rem;
  border: none;
  border-radius: 999px;
  cursor: pointer;
  box-shadow: 0 8px 16px rgba(37, 99, 235, 0.35);
  transition:
    transform 150ms ease,
    box-shadow 150ms ease,
    filter 150ms ease,
    background-position 150ms ease;
  background-size: 180% 180%;
  background-position: 0% 50%;
}

button[type="submit"]:hover {
  transform: translateY(-1px);
  box-shadow: 0 12px 25px rgba(37, 99, 235, 0.4);
  background-position: 100% 50%;
  filter: brightness(1.03);
}

button[type="submit"]:active {
  transform: translateY(0);
  box-shadow: 0 4px 10px rgba(30, 64, 175, 0.4);
  filter: brightness(0.97);
}

button[type="submit"]:focus-visible {
  outline: 2px solid transparent;
  outline-offset: 2px;
  box-shadow:
    0 0 0 1px #ffffff,
    0 0 0 4px rgba(59, 130, 246, 0.75);
}

@import './common/Question.scss';
```
```html
design.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Design</title>
  <link rel="stylesheet" href="common.css">
  <script type="module" src="design.js"></script>
</head>
<body>
  <form></form>
</body>
</html>
```
```javascript
design.js
import './common.scss';
import Question from './common/Question.js';

document.addEventListener('DOMContentLoaded', () => {
  const form = document.querySelector('form');

  const addButton = document.createElement('button');
  addButton.type = 'button';
  addButton.className = 'add-question';
  addButton.textContent = 'Add Question';

  form.parentNode.insertBefore(addButton, form);

  let counter = 1;

  addButton.addEventListener('click', () => {
    const title = `Question ${counter}`;
    const name = `q-${Date.now()}-${counter}`;
    counter += 1;

    const q = new Question(title, name);
    form.prepend(q.root);
  });
});
```
```html
preview.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Preview</title>
  <link rel="stylesheet" href="common.css">
  <script type="module" src="preview.js"></script>
</head>
<body>
  <form action="submit">
    <button type="submit">Submit</button>
  </form>
</body>
</html>
```
```javascript
preview.js
import './common.scss';

document.addEventListener('DOMContentLoaded', () => {
  // Preview page logic can be added here
});
```
```scss
common/Question.scss
.q {
  border: 1px solid #e5e7eb;
  border-radius: 0.75rem;
  padding: 1rem 1.25rem;
  margin-bottom: 1rem;
  background-color: #f9fafb;
}

.q-title {
  font-weight: 600;
  font-size: 0.95rem;
  margin-bottom: 0.5rem;
}

.q-body {
  font-size: 0.9rem;
  color: #4b5563;
}

.add-question {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  margin: 2rem auto 0;
  padding: 0.5rem 1.2rem;
  background-color: #e5e7eb;
  color: #111827;
  font-weight: 500;
  font-size: 0.9rem;
  border: none;
  border-radius: 999px;
  cursor: pointer;
  transition:
    background-color 150ms ease,
    transform 150ms ease,
    box-shadow 150ms ease;
  box-shadow: 0 2px 4px rgba(15, 23, 42, 0.1);
  display: block;
}

.add-question:hover {
  background-color: #d1d5db;
  transform: translateY(-1px);
  box-shadow: 0 4px 8px rgba(15, 23, 42, 0.15);
}

.add-question:active {
  transform: translateY(0);
  box-shadow: 0 1px 3px rgba(15, 23, 42, 0.2);
}
```
```javascript
common/Question.js
export default class Question {
  constructor(title, name, preview = false) {
    this.title = title;
    this.name = name;
    this.preview = preview;

    const fieldset = document.createElement('fieldset');
    fieldset.className = 'q';
    fieldset.id = this.name;

    const legend = document.createElement('legend');
    legend.className = 'q-title';
    legend.textContent = this.title;

    const body = document.createElement('div');
    body.className = 'q-body';

    fieldset.appendChild(legend);
    fieldset.appendChild(body);

    this.root = fieldset;
  }
}
```
# task-2 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: seo\ndescription: Optimize for search engine visibility and ranking. Use when asked to \"improve SEO\", \"optimize for search\", \"fix meta tags\", \"add structured data\", \"sitemap optimization\", or \"search engine optimization\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.0\"\n---\n\n# SEO optimization\n\nSearch engine optimization based on Lighthouse SEO audits and Google Search guidelines. Focus on technical SEO, on-page optimization, and structured data.\n\n## SEO fundamentals\n\nSearch ranking factors (approximate influence):\n\n| Factor | Influence | This Skill |\n|--------|-----------|------------|\n| Content quality & relevance | ~40% | Partial (structure) |\n| Backlinks & authority | ~25% | ✗ |\n| Technical SEO | ~15% | ✓ |\n| Page experience (Core Web Vitals) | ~10% | See [Core Web Vitals](../core-web-vitals/SKILL.md) |\n| On-page SEO | ~10% | ✓ |\n\n---\n\n## Technical SEO\n\n### Crawlability\n\n**robots.txt:**\n```text\n# /robots.txt\nUser-agent: *\nAllow: /\n\n# Block admin/private areas\nDisallow: /admin/\nDisallow: /api/\nDisallow: /private/\n\n# Don't block resources needed for rendering\n# ❌ Disallow: /static/\n\nSitemap: https://example.com/sitemap.xml\n```\n\n**Meta robots:**\n```html\n<!-- Default: indexable, followable -->\n<meta name=\"robots\" content=\"index, follow\">\n\n<!-- Noindex specific pages -->\n<meta name=\"robots\" content=\"noindex, nofollow\">\n\n<!-- Indexable but don't follow links -->\n<meta name=\"robots\" content=\"index, nofollow\">\n\n<!-- Control snippets -->\n<meta name=\"robots\" content=\"max-snippet:150, max-image-preview:large\">\n```\n\n**Canonical URLs:**\n```html\n<!-- Prevent duplicate content issues -->\n<link rel=\"canonical\" href=\"https://example.com/page\">\n\n<!-- Self-referencing canonical (recommended) -->\n<link rel=\"canonical\" href=\"https://example.com/current-page\">\n\n<!-- For paginated content -->\n<link rel=\"canonical\" href=\"https://example.com/products\">\n<!-- Or use rel=\"prev\" / rel=\"next\" for explicit pagination -->\n```\n\n### XML sitemap\n\n```xml\n<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<urlset xmlns=\"http://www.sitemaps.org/schemas/sitemap/0.9\">\n  <url>\n    <loc>https://example.com/</loc>\n    <lastmod>2024-01-15</lastmod>\n    <changefreq>daily</changefreq>\n    <priority>1.0</priority>\n  </url>\n  <url>\n    <loc>https://example.com/products</loc>\n    <lastmod>2024-01-14</lastmod>\n    <changefreq>weekly</changefreq>\n    <priority>0.8</priority>\n  </url>\n</urlset>\n```\n\n**Sitemap best practices:**\n- Maximum 50,000 URLs or 50MB per sitemap\n- Use sitemap index for larger sites\n- Include only canonical, indexable URLs\n- Update `lastmod` when content changes\n- Submit to Google Search Console\n\n### URL structure\n\n```\n✅ Good URLs:\nhttps://example.com/products/blue-widget\nhttps://example.com/blog/how-to-use-widgets\n\n❌ Poor URLs:\nhttps://example.com/p?id=12345\nhttps://example.com/products/item/category/subcategory/blue-widget-2024-sale-discount\n```\n\n**URL guidelines:**\n- Use hyphens, not underscores\n- Lowercase only\n- Keep short (< 75 characters)\n- Include target keywords naturally\n- Avoid parameters when possible\n- Use HTTPS always\n\n### HTTPS & security\n\n```html\n<!-- Ensure all resources use HTTPS -->\n<img src=\"https://example.com/image.jpg\">\n\n<!-- Not: -->\n<img src=\"http://example.com/image.jpg\">\n```\n\n**Security headers for SEO trust signals:**\n```\nStrict-Transport-Security: max-age=31536000; includeSubDomains\nX-Content-Type-Options: nosniff\nX-Frame-Options: DENY\n```\n\n---\n\n## On-page SEO\n\n### Title tags\n\n```html\n<!-- ❌ Missing or generic -->\n<title>Page</title>\n<title>Home</title>\n\n<!-- ✅ Descriptive with primary keyword -->\n<title>Blue Widgets for Sale | Premium Quality | Example Store</title>\n```\n\n**Title tag guidelines:**\n- 50-60 characters (Google truncates ~60)\n- Primary keyword near the beginning\n- Unique for every page\n- Brand name at end (unless homepage)\n- Action-oriented when appropriate\n\n### Meta descriptions\n\n```html\n<!-- ❌ Missing or duplicate -->\n<meta name=\"description\" content=\"\">\n\n<!-- ✅ Compelling and unique -->\n<meta name=\"description\" content=\"Shop premium blue widgets with free shipping. 30-day returns. Rated 4.9/5 by 10,000+ customers. Order today and save 20%.\">\n```\n\n**Meta description guidelines:**\n- 150-160 characters\n- Include primary keyword naturally\n- Compelling call-to-action\n- Unique for every page\n- Matches page content\n\n### Heading structure\n\n```html\n<!-- ❌ Poor structure -->\n<h2>Welcome to Our Store</h2>\n<h4>Products</h4>\n<h1>Contact Us</h1>\n\n<!-- ✅ Proper hierarchy -->\n<h1>Blue Widgets - Premium Quality</h1>\n  <h2>Product Features</h2>\n    <h3>Durability</h3>\n    <h3>Design</h3>\n  <h2>Customer Reviews</h2>\n  <h2>Pricing</h2>\n```\n\n**Heading guidelines:**\n- Single `<h1>` per page (the main topic)\n- Logical hierarchy (don't skip levels)\n- Include keywords naturally\n- Descriptive, not generic\n\n### Image SEO\n\n```html\n<!-- ❌ Poor image SEO -->\n<img src=\"IMG_12345.jpg\">\n\n<!-- ✅ Optimized image -->\n<img src=\"blue-widget-product-photo.webp\"\n     alt=\"Blue widget with chrome finish, side view showing control panel\"\n     width=\"800\"\n     height=\"600\"\n     loading=\"lazy\">\n```\n\n**Image guidelines:**\n- Descriptive filenames with keywords\n- Alt text describes the image content\n- Compressed and properly sized\n- WebP/AVIF with fallbacks\n- Lazy load below-fold images\n\n### Internal linking\n\n```html\n<!-- ❌ Non-descriptive -->\n<a href=\"/products\">Click here</a>\n<a href=\"/widgets\">Read more</a>\n\n<!-- ✅ Descriptive anchor text -->\n<a href=\"/products/blue-widgets\">Browse our blue widget collection</a>\n<a href=\"/guides/widget-maintenance\">Learn how to maintain your widgets</a>\n```\n\n**Linking guidelines:**\n- Descriptive anchor text with keywords\n- Link to relevant internal pages\n- Reasonable number of links per page\n- Fix broken links promptly\n- Use breadcrumbs for hierarchy\n\n---\n\n## Structured data (JSON-LD)\n\n### Organization\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Organization\",\n  \"name\": \"Example Company\",\n  \"url\": \"https://example.com\",\n  \"logo\": \"https://example.com/logo.png\",\n  \"sameAs\": [\n    \"https://twitter.com/example\",\n    \"https://linkedin.com/company/example\"\n  ],\n  \"contactPoint\": {\n    \"@type\": \"ContactPoint\",\n    \"telephone\": \"+1-555-123-4567\",\n    \"contactType\": \"customer service\"\n  }\n}\n</script>\n```\n\n### Article\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Article\",\n  \"headline\": \"How to Choose the Right Widget\",\n  \"description\": \"Complete guide to selecting widgets for your needs.\",\n  \"image\": \"https://example.com/article-image.jpg\",\n  \"author\": {\n    \"@type\": \"Person\",\n    \"name\": \"Jane Smith\",\n    \"url\": \"https://example.com/authors/jane-smith\"\n  },\n  \"publisher\": {\n    \"@type\": \"Organization\",\n    \"name\": \"Example Blog\",\n    \"logo\": {\n      \"@type\": \"ImageObject\",\n      \"url\": \"https://example.com/logo.png\"\n    }\n  },\n  \"datePublished\": \"2024-01-15\",\n  \"dateModified\": \"2024-01-20\"\n}\n</script>\n```\n\n### Product\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Product\",\n  \"name\": \"Blue Widget Pro\",\n  \"image\": \"https://example.com/blue-widget.jpg\",\n  \"description\": \"Premium blue widget with advanced features.\",\n  \"brand\": {\n    \"@type\": \"Brand\",\n    \"name\": \"WidgetCo\"\n  },\n  \"offers\": {\n    \"@type\": \"Offer\",\n    \"price\": \"49.99\",\n    \"priceCurrency\": \"USD\",\n    \"availability\": \"https://schema.org/InStock\",\n    \"url\": \"https://example.com/products/blue-widget\"\n  },\n  \"aggregateRating\": {\n    \"@type\": \"AggregateRating\",\n    \"ratingValue\": \"4.8\",\n    \"reviewCount\": \"1250\"\n  }\n}\n</script>\n```\n\n### FAQ\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"FAQPage\",\n  \"mainEntity\": [\n    {\n      \"@type\": \"Question\",\n      \"name\": \"What colors are available?\",\n      \"acceptedAnswer\": {\n        \"@type\": \"Answer\",\n        \"text\": \"Our widgets come in blue, red, and green.\"\n      }\n    },\n    {\n      \"@type\": \"Question\",\n      \"name\": \"What is the warranty?\",\n      \"acceptedAnswer\": {\n        \"@type\": \"Answer\",\n        \"text\": \"All widgets include a 2-year warranty.\"\n      }\n    }\n  ]\n}\n</script>\n```\n\n### Breadcrumbs\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"BreadcrumbList\",\n  \"itemListElement\": [\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 1,\n      \"name\": \"Home\",\n      \"item\": \"https://example.com\"\n    },\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 2,\n      \"name\": \"Products\",\n      \"item\": \"https://example.com/products\"\n    },\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 3,\n      \"name\": \"Blue Widgets\",\n      \"item\": \"https://example.com/products/blue-widgets\"\n    }\n  ]\n}\n</script>\n```\n\n### Validation\n\nTest structured data at:\n- [Google Rich Results Test](https://search.google.com/test/rich-results)\n- [Schema.org Validator](https://validator.schema.org/)\n\n---\n\n## Mobile SEO\n\n### Responsive design\n\n```html\n<!-- ❌ Not mobile-friendly -->\n<meta name=\"viewport\" content=\"width=1024\">\n\n<!-- ✅ Responsive viewport -->\n<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">\n```\n\n### Tap targets\n\n```css\n/* ❌ Too small for mobile */\n.small-link {\n  padding: 4px;\n  font-size: 12px;\n}\n\n/* ✅ Adequate tap target */\n.mobile-friendly-link {\n  padding: 12px;\n  font-size: 16px;\n  min-height: 48px;\n  min-width: 48px;\n}\n```\n\n### Font sizes\n\n```css\n/* ❌ Too small on mobile */\nbody {\n  font-size: 10px;\n}\n\n/* ✅ Readable without zooming */\nbody {\n  font-size: 16px;\n  line-height: 1.5;\n}\n```\n\n---\n\n## International SEO\n\n### Hreflang tags\n\n```html\n<!-- For multi-language sites -->\n<link rel=\"alternate\" hreflang=\"en\" href=\"https://example.com/page\">\n<link rel=\"alternate\" hreflang=\"es\" href=\"https://example.com/es/page\">\n<link rel=\"alternate\" hreflang=\"fr\" href=\"https://example.com/fr/page\">\n<link rel=\"alternate\" hreflang=\"x-default\" href=\"https://example.com/page\">\n```\n\n### Language declaration\n\n```html\n<html lang=\"en\">\n<!-- or -->\n<html lang=\"es-MX\">\n```\n\n---\n\n## SEO audit checklist\n\n### Critical\n- [ ] HTTPS enabled\n- [ ] robots.txt allows crawling\n- [ ] No `noindex` on important pages\n- [ ] Title tags present and unique\n- [ ] Single `<h1>` per page\n\n### High priority\n- [ ] Meta descriptions present\n- [ ] Sitemap submitted\n- [ ] Canonical URLs set\n- [ ] Mobile-responsive\n- [ ] Core Web Vitals passing\n\n### Medium priority\n- [ ] Structured data implemented\n- [ ] Internal linking strategy\n- [ ] Image alt text\n- [ ] Descriptive URLs\n- [ ] Breadcrumb navigation\n\n### Ongoing\n- [ ] Fix crawl errors in Search Console\n- [ ] Update sitemap when content changes\n- [ ] Monitor ranking changes\n- [ ] Check for broken links\n- [ ] Review Search Console insights\n\n---\n\n## Tools\n\n| Tool | Use |\n|------|-----|\n| Google Search Console | Monitor indexing, fix issues |\n| Google PageSpeed Insights | Performance + Core Web Vitals |\n| Rich Results Test | Validate structured data |\n| Lighthouse | Full SEO audit |\n| Screaming Frog | Crawl analysis |\n\n## References\n\n- [Google Search Central](https://developers.google.com/search)\n- [Schema.org](https://schema.org/)\n- [Core Web Vitals](../core-web-vitals/SKILL.md)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n\n"
    },
    {
      "role": "user",
      "content": "```common/Question.js\nexport default class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n\n    const fieldset = document.createElement('fieldset');\n    fieldset.className = 'q';\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n\n    this.root = fieldset;\n  }\n}\n``````common/Question.scss\n.q {\n  border: 1px solid #e5e7eb;\n  border-radius: 0.75rem;\n  padding: 1rem 1.25rem;\n  margin-bottom: 1rem;\n  background-color: #f9fafb;\n}\n\n.q-title {\n  font-weight: 600;\n  font-size: 0.95rem;\n  margin-bottom: 0.5rem;\n}\n\n.q-body {\n  font-size: 0.9rem;\n  color: #4b5563;\n}\n\n.add-question {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  margin: 2rem auto 0;\n  padding: 0.5rem 1.2rem;\n  background-color: #e5e7eb;\n  color: #111827;\n  font-weight: 500;\n  font-size: 0.9rem;\n  border: none;\n  border-radius: 999px;\n  cursor: pointer;\n  transition:\n    background-color 150ms ease,\n    transform 150ms ease,\n    box-shadow 150ms ease;\n  box-shadow: 0 2px 4px rgba(15, 23, 42, 0.1);\n  display: block;\n}\n\n.add-question:hover {\n  background-color: #d1d5db;\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px rgba(15, 23, 42, 0.15);\n}\n\n.add-question:active {\n  transform: translateY(0);\n  box-shadow: 0 1px 3px rgba(15, 23, 42, 0.2);\n}\n``````common.scss\nbody {\n  margin: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n  background-color: #f5f5f7;\n  color: #111827;\n}\n\nform {\n  max-width: 480px;\n  margin: 4rem auto;\n  padding: 2rem;\n  background-color: #ffffff;\n  border-radius: 0.75rem;\n  box-shadow:\n    0 10px 15px -3px rgba(15, 23, 42, 0.15),\n    0 4px 6px -4px rgba(15, 23, 42, 0.1);\n  border: 1px solid #e5e7eb;\n}\n\nbutton[type=\"submit\"] {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  padding: 0.6rem 1.4rem;\n  background: linear-gradient(135deg, #2563eb, #4f46e5);\n  color: #ffffff;\n  font-weight: 600;\n  font-size: 0.95rem;\n  border: none;\n  border-radius: 999px;\n  cursor: pointer;\n  box-shadow: 0 8px 16px rgba(37, 99, 235, 0.35);\n  transition:\n    transform 150ms ease,\n    box-shadow 150ms ease,\n    filter 150ms ease,\n    background-position 150ms ease;\n  background-size: 180% 180%;\n  background-position: 0% 50%;\n}\n\nbutton[type=\"submit\"]:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 12px 25px rgba(37, 99, 235, 0.4);\n  background-position: 100% 50%;\n  filter: brightness(1.03);\n}\n\nbutton[type=\"submit\"]:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 10px rgba(30, 64, 175, 0.4);\n  filter: brightness(0.97);\n}\n\nbutton[type=\"submit\"]:focus-visible {\n  outline: 2px solid transparent;\n  outline-offset: 2px;\n  box-shadow:\n    0 0 0 1px #ffffff,\n    0 0 0 4px rgba(59, 130, 246, 0.75);\n}\n\n@import './common/Question.scss';\n``````design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design</title>\n  <link rel=\"stylesheet\" href=\"common.css\">\n  <script type=\"module\" src=\"design.js\"></script>\n</head>\n<body>\n  <form></form>\n</body>\n</html>\n``````design.js\nimport './common.scss';\nimport Question from './common/Question.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const form = document.querySelector('form');\n\n  const addButton = document.createElement('button');\n  addButton.type = 'button';\n  addButton.className = 'add-question';\n  addButton.textContent = 'Add Question';\n\n  form.parentNode.insertBefore(addButton, form);\n\n  let counter = 1;\n\n  addButton.addEventListener('click', () => {\n    const title = `Question ${counter}`;\n    const name = `q-${Date.now()}-${counter}`;\n    counter += 1;\n\n    const q = new Question(title, name);\n    form.prepend(q.root);\n  });\n});\n``````preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Preview</title>\n  <link rel=\"stylesheet\" href=\"common.css\">\n  <script type=\"module\" src=\"preview.js\"></script>\n</head>\n<body>\n  <form action=\"submit\">\n    <button type=\"submit\">Submit</button>\n  </form>\n</body>\n</html>\n``````preview.js\nimport './common.scss';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  // Preview page logic can be added here\n});\n```In design page, a Question title is clicked to edit (contenteditable=true) in place. In preview page, title can not be edited. Append 'Question.root' with a config panel (class 'q-config') containing a button (class 'q-remove') clicked to remove the question from the form. Config panel should be hidden in preview page. Extract all colors to SASS map variable '$color', all padding/margin value to SASS variables (using computed value) and all border properties to mixins. Use SASS functions to handle similar colors, e.g. lighter or darker colors. Save these variables and mixins to 'common/config.scss' which should be imported by 'common.scss'. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```javascript
common/Question.js
export default class Question {
  constructor(title, name, preview = false) {
    this.title = title;
    this.name = name;
    this.preview = preview;

    const fieldset = document.createElement('fieldset');
    fieldset.className = 'q';
    fieldset.id = this.name;

    const legend = document.createElement('legend');
    legend.className = 'q-title';
    legend.textContent = this.title;

    if (!this.preview) {
      legend.contentEditable = 'true';
    }

    const body = document.createElement('div');
    body.className = 'q-body';

    const config = document.createElement('div');
    config.className = 'q-config';
    if (this.preview) {
      config.style.display = 'none';
    }

    const removeButton = document.createElement('button');
    removeButton.type = 'button';
    removeButton.className = 'q-remove';
    removeButton.textContent = 'Remove';

    removeButton.addEventListener('click', () => {
      if (fieldset.parentNode) {
        fieldset.parentNode.removeChild(fieldset);
      }
    });

    config.appendChild(removeButton);

    fieldset.appendChild(legend);
    fieldset.appendChild(body);
    fieldset.appendChild(config);

    this.root = fieldset;
  }
}
```
```scss
common/config.scss
$colors: (
  body-bg: #f5f5f7,
  text-main: #111827,
  border-base: #e5e7eb,
  form-bg: #ffffff,
  question-bg: #f9fafb,
  button-add-bg: #e5e7eb,
  button-add-bg-hover: #d1d5db,
  button-submit-from: #2563eb,
  button-submit-to: #4f46e5,
  button-submit-shadow: rgba(37, 99, 235, 0.35),
  button-submit-shadow-hover: rgba(37, 99, 235, 0.4),
  button-submit-shadow-active: rgba(30, 64, 175, 0.4),
  shadow-strong-1: rgba(15, 23, 42, 0.15),
  shadow-strong-2: rgba(15, 23, 42, 0.1),
  shadow-button-1: rgba(15, 23, 42, 0.1),
  shadow-button-2: rgba(15, 23, 42, 0.15),
  shadow-button-3: rgba(15, 23, 42, 0.2)
);

@function color-get($key) {
  @return map-get($colors, $key);
}

@function color-lighten($key, $amount) {
  @return lighten(color-get($key), $amount);
}

@function color-darken($key, $amount) {
  @return darken(color-get($key), $amount);
}

$space-1: 1rem;
$space-1-25: 1.25rem;
$space-1-4: 1.4rem;
$space-1-5: 1.5rem;
$space-2: 2rem;
$space-2-4: 2.4rem;
$space-4: 4rem;
$space-0-5: 0.5rem;
$space-0-6: 0.6rem;
$space-0-75: 0.75rem;
$space-0-9: 0.9rem;
$space-0-95: 0.95rem;
$space-1-2: 1.2rem;
$space-2-auto-0: 2rem auto 0;

@mixin border-base {
  border: 1px solid color-get(border-base);
  border-radius: 0.75rem;
}

@mixin border-rounded-full {
  border-radius: 999px;
}

@mixin border-none {
  border: none;
}
```
```scss
common/Question.scss
@import './config.scss';

.q {
  @include border-base;
  padding: $space-1 $space-1-25;
  margin-bottom: $space-1;
  background-color: color-get(question-bg);
}

.q-title {
  font-weight: 600;
  font-size: $space-0-95;
  margin-bottom: $space-0-5;
}

.q-body {
  font-size: $space-0-9;
  color: color-get(text-main);
}

.q-config {
  margin-top: $space-0-5;
  display: flex;
  justify-content: flex-end;
}

.q-remove {
  @include border-none;
  @include border-rounded-full;
  padding: $space-0-5 $space-1-2;
  background-color: color-darken(button-add-bg, 5%);
  color: color-get(text-main);
  font-weight: 500;
  font-size: $space-0-9;
  cursor: pointer;
  transition:
    background-color 150ms ease,
    transform 150ms ease,
    box-shadow 150ms ease;
  box-shadow: 0 2px 4px color-get(shadow-button-1);
}

.q-remove:hover {
  background-color: color-darken(button-add-bg, 10%);
  transform: translateY(-1px);
  box-shadow: 0 4px 8px color-get(shadow-button-2);
}

.q-remove:active {
  transform: translateY(0);
  box-shadow: 0 1px 3px color-get(shadow-button-3);
}

.add-question {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  margin: $space-2-auto-0;
  padding: $space-0-5 $space-1-2;
  background-color: color-get(button-add-bg);
  color: color-get(text-main);
  font-weight: 500;
  font-size: $space-0-9;
  @include border-none;
  @include border-rounded-full;
  cursor: pointer;
  transition:
    background-color 150ms ease,
    transform 150ms ease,
    box-shadow 150ms ease;
  box-shadow: 0 2px 4px color-get(shadow-button-1);
  display: block;
}

.add-question:hover {
  background-color: color-get(button-add-bg-hover);
  transform: translateY(-1px);
  box-shadow: 0 4px 8px color-get(shadow-button-2);
}

.add-question:active {
  transform: translateY(0);
  box-shadow: 0 1px 3px color-get(shadow-button-3);
}
```
```scss
common.scss
@import './common/config.scss';

body {
  margin: 0;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
  background-color: color-get(body-bg);
  color: color-get(text-main);
}

form {
  max-width: 480px;
  margin: $space-4 auto;
  padding: $space-2;
  background-color: color-get(form-bg);
  border-radius: 0.75rem;
  box-shadow:
    0 10px 15px -3px color-get(shadow-strong-1),
    0 4px 6px -4px color-get(shadow-strong-2);
  @include border-base;
}

button[type="submit"] {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  padding: $space-0-6 $space-1-4;
  background: linear-gradient(135deg, color-get(button-submit-from), color-get(button-submit-to));
  color: color-get(form-bg);
  font-weight: 600;
  font-size: $space-0-95;
  @include border-none;
  @include border-rounded-full;
  cursor: pointer;
  box-shadow: 0 8px 16px color-get(button-submit-shadow);
  transition:
    transform 150ms ease,
    box-shadow 150ms ease,
    filter 150ms ease,
    background-position 150ms ease;
  background-size: 180% 180%;
  background-position: 0% 50%;
}

button[type="submit"]:hover {
  transform: translateY(-1px);
  box-shadow: 0 12px 25px color-get(button-submit-shadow-hover);
  background-position: 100% 50%;
  filter: brightness(1.03);
}

button[type="submit"]:active {
  transform: translateY(0);
  box-shadow: 0 4px 10px color-get(button-submit-shadow-active);
  filter: brightness(0.97);
}

button[type="submit"]:focus-visible {
  outline: 2px solid transparent;
  outline-offset: 2px;
  box-shadow:
    0 0 0 1px color-get(form-bg),
    0 0 0 4px rgba(59, 130, 246, 0.75);
}

@import './common/Question.scss';
```
```html
design.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Design</title>
  <link rel="stylesheet" href="common.css">
  <script type="module" src="design.js"></script>
</head>
<body>
  <form></form>
</body>
</html>
```
```javascript
design.js
import './common.scss';
import Question from './common/Question.js';

document.addEventListener('DOMContentLoaded', () => {
  const form = document.querySelector('form');

  const addButton = document.createElement('button');
  addButton.type = 'button';
  addButton.className = 'add-question';
  addButton.textContent = 'Add Question';

  form.parentNode.insertBefore(addButton, form);

  let counter = 1;

  addButton.addEventListener('click', () => {
    const title = `Question ${counter}`;
    const name = `q-${Date.now()}-${counter}`;
    counter += 1;

    const q = new Question(title, name, false);
    form.prepend(q.root);
  });
});
```
```html
preview.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Preview</title>
  <link rel="stylesheet" href="common.css">
  <script type="module" src="preview.js"></script>
</head>
<body>
  <form action="submit">
    <button type="submit">Submit</button>
  </form>
</body>
</html>
```
```javascript
preview.js
import './common.scss';
import Question from './common/Question.js';

document.addEventListener('DOMContentLoaded', () => {
  // Preview page logic can be added here
  const form = document.querySelector('form');

  const sampleQuestion = new Question('Question 1', `q-${Date.now()}-1`, true);
  form.insertBefore(sampleQuestion.root, form.firstChild);
});
```
# task-3 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: seo\ndescription: Optimize for search engine visibility and ranking. Use when asked to \"improve SEO\", \"optimize for search\", \"fix meta tags\", \"add structured data\", \"sitemap optimization\", or \"search engine optimization\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.0\"\n---\n\n# SEO optimization\n\nSearch engine optimization based on Lighthouse SEO audits and Google Search guidelines. Focus on technical SEO, on-page optimization, and structured data.\n\n## SEO fundamentals\n\nSearch ranking factors (approximate influence):\n\n| Factor | Influence | This Skill |\n|--------|-----------|------------|\n| Content quality & relevance | ~40% | Partial (structure) |\n| Backlinks & authority | ~25% | ✗ |\n| Technical SEO | ~15% | ✓ |\n| Page experience (Core Web Vitals) | ~10% | See [Core Web Vitals](../core-web-vitals/SKILL.md) |\n| On-page SEO | ~10% | ✓ |\n\n---\n\n## Technical SEO\n\n### Crawlability\n\n**robots.txt:**\n```text\n# /robots.txt\nUser-agent: *\nAllow: /\n\n# Block admin/private areas\nDisallow: /admin/\nDisallow: /api/\nDisallow: /private/\n\n# Don't block resources needed for rendering\n# ❌ Disallow: /static/\n\nSitemap: https://example.com/sitemap.xml\n```\n\n**Meta robots:**\n```html\n<!-- Default: indexable, followable -->\n<meta name=\"robots\" content=\"index, follow\">\n\n<!-- Noindex specific pages -->\n<meta name=\"robots\" content=\"noindex, nofollow\">\n\n<!-- Indexable but don't follow links -->\n<meta name=\"robots\" content=\"index, nofollow\">\n\n<!-- Control snippets -->\n<meta name=\"robots\" content=\"max-snippet:150, max-image-preview:large\">\n```\n\n**Canonical URLs:**\n```html\n<!-- Prevent duplicate content issues -->\n<link rel=\"canonical\" href=\"https://example.com/page\">\n\n<!-- Self-referencing canonical (recommended) -->\n<link rel=\"canonical\" href=\"https://example.com/current-page\">\n\n<!-- For paginated content -->\n<link rel=\"canonical\" href=\"https://example.com/products\">\n<!-- Or use rel=\"prev\" / rel=\"next\" for explicit pagination -->\n```\n\n### XML sitemap\n\n```xml\n<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<urlset xmlns=\"http://www.sitemaps.org/schemas/sitemap/0.9\">\n  <url>\n    <loc>https://example.com/</loc>\n    <lastmod>2024-01-15</lastmod>\n    <changefreq>daily</changefreq>\n    <priority>1.0</priority>\n  </url>\n  <url>\n    <loc>https://example.com/products</loc>\n    <lastmod>2024-01-14</lastmod>\n    <changefreq>weekly</changefreq>\n    <priority>0.8</priority>\n  </url>\n</urlset>\n```\n\n**Sitemap best practices:**\n- Maximum 50,000 URLs or 50MB per sitemap\n- Use sitemap index for larger sites\n- Include only canonical, indexable URLs\n- Update `lastmod` when content changes\n- Submit to Google Search Console\n\n### URL structure\n\n```\n✅ Good URLs:\nhttps://example.com/products/blue-widget\nhttps://example.com/blog/how-to-use-widgets\n\n❌ Poor URLs:\nhttps://example.com/p?id=12345\nhttps://example.com/products/item/category/subcategory/blue-widget-2024-sale-discount\n```\n\n**URL guidelines:**\n- Use hyphens, not underscores\n- Lowercase only\n- Keep short (< 75 characters)\n- Include target keywords naturally\n- Avoid parameters when possible\n- Use HTTPS always\n\n### HTTPS & security\n\n```html\n<!-- Ensure all resources use HTTPS -->\n<img src=\"https://example.com/image.jpg\">\n\n<!-- Not: -->\n<img src=\"http://example.com/image.jpg\">\n```\n\n**Security headers for SEO trust signals:**\n```\nStrict-Transport-Security: max-age=31536000; includeSubDomains\nX-Content-Type-Options: nosniff\nX-Frame-Options: DENY\n```\n\n---\n\n## On-page SEO\n\n### Title tags\n\n```html\n<!-- ❌ Missing or generic -->\n<title>Page</title>\n<title>Home</title>\n\n<!-- ✅ Descriptive with primary keyword -->\n<title>Blue Widgets for Sale | Premium Quality | Example Store</title>\n```\n\n**Title tag guidelines:**\n- 50-60 characters (Google truncates ~60)\n- Primary keyword near the beginning\n- Unique for every page\n- Brand name at end (unless homepage)\n- Action-oriented when appropriate\n\n### Meta descriptions\n\n```html\n<!-- ❌ Missing or duplicate -->\n<meta name=\"description\" content=\"\">\n\n<!-- ✅ Compelling and unique -->\n<meta name=\"description\" content=\"Shop premium blue widgets with free shipping. 30-day returns. Rated 4.9/5 by 10,000+ customers. Order today and save 20%.\">\n```\n\n**Meta description guidelines:**\n- 150-160 characters\n- Include primary keyword naturally\n- Compelling call-to-action\n- Unique for every page\n- Matches page content\n\n### Heading structure\n\n```html\n<!-- ❌ Poor structure -->\n<h2>Welcome to Our Store</h2>\n<h4>Products</h4>\n<h1>Contact Us</h1>\n\n<!-- ✅ Proper hierarchy -->\n<h1>Blue Widgets - Premium Quality</h1>\n  <h2>Product Features</h2>\n    <h3>Durability</h3>\n    <h3>Design</h3>\n  <h2>Customer Reviews</h2>\n  <h2>Pricing</h2>\n```\n\n**Heading guidelines:**\n- Single `<h1>` per page (the main topic)\n- Logical hierarchy (don't skip levels)\n- Include keywords naturally\n- Descriptive, not generic\n\n### Image SEO\n\n```html\n<!-- ❌ Poor image SEO -->\n<img src=\"IMG_12345.jpg\">\n\n<!-- ✅ Optimized image -->\n<img src=\"blue-widget-product-photo.webp\"\n     alt=\"Blue widget with chrome finish, side view showing control panel\"\n     width=\"800\"\n     height=\"600\"\n     loading=\"lazy\">\n```\n\n**Image guidelines:**\n- Descriptive filenames with keywords\n- Alt text describes the image content\n- Compressed and properly sized\n- WebP/AVIF with fallbacks\n- Lazy load below-fold images\n\n### Internal linking\n\n```html\n<!-- ❌ Non-descriptive -->\n<a href=\"/products\">Click here</a>\n<a href=\"/widgets\">Read more</a>\n\n<!-- ✅ Descriptive anchor text -->\n<a href=\"/products/blue-widgets\">Browse our blue widget collection</a>\n<a href=\"/guides/widget-maintenance\">Learn how to maintain your widgets</a>\n```\n\n**Linking guidelines:**\n- Descriptive anchor text with keywords\n- Link to relevant internal pages\n- Reasonable number of links per page\n- Fix broken links promptly\n- Use breadcrumbs for hierarchy\n\n---\n\n## Structured data (JSON-LD)\n\n### Organization\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Organization\",\n  \"name\": \"Example Company\",\n  \"url\": \"https://example.com\",\n  \"logo\": \"https://example.com/logo.png\",\n  \"sameAs\": [\n    \"https://twitter.com/example\",\n    \"https://linkedin.com/company/example\"\n  ],\n  \"contactPoint\": {\n    \"@type\": \"ContactPoint\",\n    \"telephone\": \"+1-555-123-4567\",\n    \"contactType\": \"customer service\"\n  }\n}\n</script>\n```\n\n### Article\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Article\",\n  \"headline\": \"How to Choose the Right Widget\",\n  \"description\": \"Complete guide to selecting widgets for your needs.\",\n  \"image\": \"https://example.com/article-image.jpg\",\n  \"author\": {\n    \"@type\": \"Person\",\n    \"name\": \"Jane Smith\",\n    \"url\": \"https://example.com/authors/jane-smith\"\n  },\n  \"publisher\": {\n    \"@type\": \"Organization\",\n    \"name\": \"Example Blog\",\n    \"logo\": {\n      \"@type\": \"ImageObject\",\n      \"url\": \"https://example.com/logo.png\"\n    }\n  },\n  \"datePublished\": \"2024-01-15\",\n  \"dateModified\": \"2024-01-20\"\n}\n</script>\n```\n\n### Product\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Product\",\n  \"name\": \"Blue Widget Pro\",\n  \"image\": \"https://example.com/blue-widget.jpg\",\n  \"description\": \"Premium blue widget with advanced features.\",\n  \"brand\": {\n    \"@type\": \"Brand\",\n    \"name\": \"WidgetCo\"\n  },\n  \"offers\": {\n    \"@type\": \"Offer\",\n    \"price\": \"49.99\",\n    \"priceCurrency\": \"USD\",\n    \"availability\": \"https://schema.org/InStock\",\n    \"url\": \"https://example.com/products/blue-widget\"\n  },\n  \"aggregateRating\": {\n    \"@type\": \"AggregateRating\",\n    \"ratingValue\": \"4.8\",\n    \"reviewCount\": \"1250\"\n  }\n}\n</script>\n```\n\n### FAQ\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"FAQPage\",\n  \"mainEntity\": [\n    {\n      \"@type\": \"Question\",\n      \"name\": \"What colors are available?\",\n      \"acceptedAnswer\": {\n        \"@type\": \"Answer\",\n        \"text\": \"Our widgets come in blue, red, and green.\"\n      }\n    },\n    {\n      \"@type\": \"Question\",\n      \"name\": \"What is the warranty?\",\n      \"acceptedAnswer\": {\n        \"@type\": \"Answer\",\n        \"text\": \"All widgets include a 2-year warranty.\"\n      }\n    }\n  ]\n}\n</script>\n```\n\n### Breadcrumbs\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"BreadcrumbList\",\n  \"itemListElement\": [\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 1,\n      \"name\": \"Home\",\n      \"item\": \"https://example.com\"\n    },\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 2,\n      \"name\": \"Products\",\n      \"item\": \"https://example.com/products\"\n    },\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 3,\n      \"name\": \"Blue Widgets\",\n      \"item\": \"https://example.com/products/blue-widgets\"\n    }\n  ]\n}\n</script>\n```\n\n### Validation\n\nTest structured data at:\n- [Google Rich Results Test](https://search.google.com/test/rich-results)\n- [Schema.org Validator](https://validator.schema.org/)\n\n---\n\n## Mobile SEO\n\n### Responsive design\n\n```html\n<!-- ❌ Not mobile-friendly -->\n<meta name=\"viewport\" content=\"width=1024\">\n\n<!-- ✅ Responsive viewport -->\n<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">\n```\n\n### Tap targets\n\n```css\n/* ❌ Too small for mobile */\n.small-link {\n  padding: 4px;\n  font-size: 12px;\n}\n\n/* ✅ Adequate tap target */\n.mobile-friendly-link {\n  padding: 12px;\n  font-size: 16px;\n  min-height: 48px;\n  min-width: 48px;\n}\n```\n\n### Font sizes\n\n```css\n/* ❌ Too small on mobile */\nbody {\n  font-size: 10px;\n}\n\n/* ✅ Readable without zooming */\nbody {\n  font-size: 16px;\n  line-height: 1.5;\n}\n```\n\n---\n\n## International SEO\n\n### Hreflang tags\n\n```html\n<!-- For multi-language sites -->\n<link rel=\"alternate\" hreflang=\"en\" href=\"https://example.com/page\">\n<link rel=\"alternate\" hreflang=\"es\" href=\"https://example.com/es/page\">\n<link rel=\"alternate\" hreflang=\"fr\" href=\"https://example.com/fr/page\">\n<link rel=\"alternate\" hreflang=\"x-default\" href=\"https://example.com/page\">\n```\n\n### Language declaration\n\n```html\n<html lang=\"en\">\n<!-- or -->\n<html lang=\"es-MX\">\n```\n\n---\n\n## SEO audit checklist\n\n### Critical\n- [ ] HTTPS enabled\n- [ ] robots.txt allows crawling\n- [ ] No `noindex` on important pages\n- [ ] Title tags present and unique\n- [ ] Single `<h1>` per page\n\n### High priority\n- [ ] Meta descriptions present\n- [ ] Sitemap submitted\n- [ ] Canonical URLs set\n- [ ] Mobile-responsive\n- [ ] Core Web Vitals passing\n\n### Medium priority\n- [ ] Structured data implemented\n- [ ] Internal linking strategy\n- [ ] Image alt text\n- [ ] Descriptive URLs\n- [ ] Breadcrumb navigation\n\n### Ongoing\n- [ ] Fix crawl errors in Search Console\n- [ ] Update sitemap when content changes\n- [ ] Monitor ranking changes\n- [ ] Check for broken links\n- [ ] Review Search Console insights\n\n---\n\n## Tools\n\n| Tool | Use |\n|------|-----|\n| Google Search Console | Monitor indexing, fix issues |\n| Google PageSpeed Insights | Performance + Core Web Vitals |\n| Rich Results Test | Validate structured data |\n| Lighthouse | Full SEO audit |\n| Screaming Frog | Crawl analysis |\n\n## References\n\n- [Google Search Central](https://developers.google.com/search)\n- [Schema.org](https://schema.org/)\n- [Core Web Vitals](../core-web-vitals/SKILL.md)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n\n"
    },
    {
      "role": "user",
      "content": "```common/Question.js\nexport default class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n\n    const fieldset = document.createElement('fieldset');\n    fieldset.className = 'q';\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const config = document.createElement('div');\n    config.className = 'q-config';\n    if (this.preview) {\n      config.style.display = 'none';\n    }\n\n    const removeButton = document.createElement('button');\n    removeButton.type = 'button';\n    removeButton.className = 'q-remove';\n    removeButton.textContent = 'Remove';\n\n    removeButton.addEventListener('click', () => {\n      if (fieldset.parentNode) {\n        fieldset.parentNode.removeChild(fieldset);\n      }\n    });\n\n    config.appendChild(removeButton);\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(config);\n\n    this.root = fieldset;\n  }\n}\n``````common/Question.scss\n@import './config.scss';\n\n.q {\n  @include border-base;\n  padding: $space-1 $space-1-25;\n  margin-bottom: $space-1;\n  background-color: color-get(question-bg);\n}\n\n.q-title {\n  font-weight: 600;\n  font-size: $space-0-95;\n  margin-bottom: $space-0-5;\n}\n\n.q-body {\n  font-size: $space-0-9;\n  color: color-get(text-main);\n}\n\n.q-config {\n  margin-top: $space-0-5;\n  display: flex;\n  justify-content: flex-end;\n}\n\n.q-remove {\n  @include border-none;\n  @include border-rounded-full;\n  padding: $space-0-5 $space-1-2;\n  background-color: color-darken(button-add-bg, 5%);\n  color: color-get(text-main);\n  font-weight: 500;\n  font-size: $space-0-9;\n  cursor: pointer;\n  transition:\n    background-color 150ms ease,\n    transform 150ms ease,\n    box-shadow 150ms ease;\n  box-shadow: 0 2px 4px color-get(shadow-button-1);\n}\n\n.q-remove:hover {\n  background-color: color-darken(button-add-bg, 10%);\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px color-get(shadow-button-2);\n}\n\n.q-remove:active {\n  transform: translateY(0);\n  box-shadow: 0 1px 3px color-get(shadow-button-3);\n}\n\n.add-question {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  margin: $space-2-auto-0;\n  padding: $space-0-5 $space-1-2;\n  background-color: color-get(button-add-bg);\n  color: color-get(text-main);\n  font-weight: 500;\n  font-size: $space-0-9;\n  @include border-none;\n  @include border-rounded-full;\n  cursor: pointer;\n  transition:\n    background-color 150ms ease,\n    transform 150ms ease,\n    box-shadow 150ms ease;\n  box-shadow: 0 2px 4px color-get(shadow-button-1);\n  display: block;\n}\n\n.add-question:hover {\n  background-color: color-get(button-add-bg-hover);\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px color-get(shadow-button-2);\n}\n\n.add-question:active {\n  transform: translateY(0);\n  box-shadow: 0 1px 3px color-get(shadow-button-3);\n}\n``````common/config.scss\n$colors: (\n  body-bg: #f5f5f7,\n  text-main: #111827,\n  border-base: #e5e7eb,\n  form-bg: #ffffff,\n  question-bg: #f9fafb,\n  button-add-bg: #e5e7eb,\n  button-add-bg-hover: #d1d5db,\n  button-submit-from: #2563eb,\n  button-submit-to: #4f46e5,\n  button-submit-shadow: rgba(37, 99, 235, 0.35),\n  button-submit-shadow-hover: rgba(37, 99, 235, 0.4),\n  button-submit-shadow-active: rgba(30, 64, 175, 0.4),\n  shadow-strong-1: rgba(15, 23, 42, 0.15),\n  shadow-strong-2: rgba(15, 23, 42, 0.1),\n  shadow-button-1: rgba(15, 23, 42, 0.1),\n  shadow-button-2: rgba(15, 23, 42, 0.15),\n  shadow-button-3: rgba(15, 23, 42, 0.2)\n);\n\n@function color-get($key) {\n  @return map-get($colors, $key);\n}\n\n@function color-lighten($key, $amount) {\n  @return lighten(color-get($key), $amount);\n}\n\n@function color-darken($key, $amount) {\n  @return darken(color-get($key), $amount);\n}\n\n$space-1: 1rem;\n$space-1-25: 1.25rem;\n$space-1-4: 1.4rem;\n$space-1-5: 1.5rem;\n$space-2: 2rem;\n$space-2-4: 2.4rem;\n$space-4: 4rem;\n$space-0-5: 0.5rem;\n$space-0-6: 0.6rem;\n$space-0-75: 0.75rem;\n$space-0-9: 0.9rem;\n$space-0-95: 0.95rem;\n$space-1-2: 1.2rem;\n$space-2-auto-0: 2rem auto 0;\n\n@mixin border-base {\n  border: 1px solid color-get(border-base);\n  border-radius: 0.75rem;\n}\n\n@mixin border-rounded-full {\n  border-radius: 999px;\n}\n\n@mixin border-none {\n  border: none;\n}\n``````common.scss\n@import './common/config.scss';\n\nbody {\n  margin: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n  background-color: color-get(body-bg);\n  color: color-get(text-main);\n}\n\nform {\n  max-width: 480px;\n  margin: $space-4 auto;\n  padding: $space-2;\n  background-color: color-get(form-bg);\n  border-radius: 0.75rem;\n  box-shadow:\n    0 10px 15px -3px color-get(shadow-strong-1),\n    0 4px 6px -4px color-get(shadow-strong-2);\n  @include border-base;\n}\n\nbutton[type=\"submit\"] {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  padding: $space-0-6 $space-1-4;\n  background: linear-gradient(135deg, color-get(button-submit-from), color-get(button-submit-to));\n  color: color-get(form-bg);\n  font-weight: 600;\n  font-size: $space-0-95;\n  @include border-none;\n  @include border-rounded-full;\n  cursor: pointer;\n  box-shadow: 0 8px 16px color-get(button-submit-shadow);\n  transition:\n    transform 150ms ease,\n    box-shadow 150ms ease,\n    filter 150ms ease,\n    background-position 150ms ease;\n  background-size: 180% 180%;\n  background-position: 0% 50%;\n}\n\nbutton[type=\"submit\"]:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 12px 25px color-get(button-submit-shadow-hover);\n  background-position: 100% 50%;\n  filter: brightness(1.03);\n}\n\nbutton[type=\"submit\"]:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 10px color-get(button-submit-shadow-active);\n  filter: brightness(0.97);\n}\n\nbutton[type=\"submit\"]:focus-visible {\n  outline: 2px solid transparent;\n  outline-offset: 2px;\n  box-shadow:\n    0 0 0 1px color-get(form-bg),\n    0 0 0 4px rgba(59, 130, 246, 0.75);\n}\n\n@import './common/Question.scss';\n``````design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design</title>\n  <link rel=\"stylesheet\" href=\"common.css\">\n  <script type=\"module\" src=\"design.js\"></script>\n</head>\n<body>\n  <form></form>\n</body>\n</html>\n``````design.js\nimport './common.scss';\nimport Question from './common/Question.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const form = document.querySelector('form');\n\n  const addButton = document.createElement('button');\n  addButton.type = 'button';\n  addButton.className = 'add-question';\n  addButton.textContent = 'Add Question';\n\n  form.parentNode.insertBefore(addButton, form);\n\n  let counter = 1;\n\n  addButton.addEventListener('click', () => {\n    const title = `Question ${counter}`;\n    const name = `q-${Date.now()}-${counter}`;\n    counter += 1;\n\n    const q = new Question(title, name, false);\n    form.prepend(q.root);\n  });\n});\n``````preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Preview</title>\n  <link rel=\"stylesheet\" href=\"common.css\">\n  <script type=\"module\" src=\"preview.js\"></script>\n</head>\n<body>\n  <form action=\"submit\">\n    <button type=\"submit\">Submit</button>\n  </form>\n</body>\n</html>\n``````preview.js\nimport './common.scss';\nimport Question from './common/Question.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  // Preview page logic can be added here\n  const form = document.querySelector('form');\n\n  const sampleQuestion = new Question('Question 1', `q-${Date.now()}-1`, true);\n  form.insertBefore(sampleQuestion.root, form.firstChild);\n});\n```Class SurveyDesign constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Save codes to 'common/SurveyDesign.js' imported by 'design.js'. Move '.add-question' button codes to 'common/SurveyDesign.js' which should import './Question.js'. Save styles to 'common/SurveyDesign.scss' imported by 'common.scss'. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```javascript
common/Question.js
export default class Question {
  constructor(title, name, preview = false) {
    this.title = title;
    this.name = name;
    this.preview = preview;

    const fieldset = document.createElement('fieldset');
    fieldset.className = 'q';
    fieldset.id = this.name;

    const legend = document.createElement('legend');
    legend.className = 'q-title';
    legend.textContent = this.title;

    if (!this.preview) {
      legend.contentEditable = 'true';
    }

    const body = document.createElement('div');
    body.className = 'q-body';

    const config = document.createElement('div');
    config.className = 'q-config';
    if (this.preview) {
      config.style.display = 'none';
    }

    const removeButton = document.createElement('button');
    removeButton.type = 'button';
    removeButton.className = 'q-remove';
    removeButton.textContent = 'Remove';

    removeButton.addEventListener('click', () => {
      if (fieldset.parentNode) {
        fieldset.parentNode.removeChild(fieldset);
      }
    });

    config.appendChild(removeButton);

    fieldset.appendChild(legend);
    fieldset.appendChild(body);
    fieldset.appendChild(config);

    this.root = fieldset;
  }
}
```
```scss
common/Question.scss
@import './config.scss';

.q {
  @include border-base;
  padding: $space-1 $space-1-25;
  margin-bottom: $space-1;
  background-color: color-get(question-bg);
}

.q-title {
  font-weight: 600;
  font-size: $space-0-95;
  margin-bottom: $space-0-5;
}

.q-body {
  font-size: $space-0-9;
  color: color-get(text-main);
}

.q-config {
  margin-top: $space-0-5;
  display: flex;
  justify-content: flex-end;
}

.q-remove {
  @include border-none;
  @include border-rounded-full;
  padding: $space-0-5 $space-1-2;
  background-color: color-darken(button-add-bg, 5%);
  color: color-get(text-main);
  font-weight: 500;
  font-size: $space-0-9;
  cursor: pointer;
  transition:
    background-color 150ms ease,
    transform 150ms ease,
    box-shadow 150ms ease;
  box-shadow: 0 2px 4px color-get(shadow-button-1);
}

.q-remove:hover {
  background-color: color-darken(button-add-bg, 10%);
  transform: translateY(-1px);
  box-shadow: 0 4px 8px color-get(shadow-button-2);
}

.q-remove:active {
  transform: translateY(0);
  box-shadow: 0 1px 3px color-get(shadow-button-3);
}
```
```scss
common/config.scss
$colors: (
  body-bg: #f5f5f7,
  text-main: #111827,
  border-base: #e5e7eb,
  form-bg: #ffffff,
  question-bg: #f9fafb,
  button-add-bg: #e5e7eb,
  button-add-bg-hover: #d1d5db,
  button-submit-from: #2563eb,
  button-submit-to: #4f46e5,
  button-submit-shadow: rgba(37, 99, 235, 0.35),
  button-submit-shadow-hover: rgba(37, 99, 235, 0.4),
  button-submit-shadow-active: rgba(30, 64, 175, 0.4),
  shadow-strong-1: rgba(15, 23, 42, 0.15),
  shadow-strong-2: rgba(15, 23, 42, 0.1),
  shadow-button-1: rgba(15, 23, 42, 0.1),
  shadow-button-2: rgba(15, 23, 42, 0.15),
  shadow-button-3: rgba(15, 23, 42, 0.2)
);

@function color-get($key) {
  @return map-get($colors, $key);
}

@function color-lighten($key, $amount) {
  @return lighten(color-get($key), $amount);
}

@function color-darken($key, $amount) {
  @return darken(color-get($key), $amount);
}

$space-1: 1rem;
$space-1-25: 1.25rem;
$space-1-4: 1.4rem;
$space-1-5: 1.5rem;
$space-2: 2rem;
$space-2-4: 2.4rem;
$space-4: 4rem;
$space-0-5: 0.5rem;
$space-0-6: 0.6rem;
$space-0-75: 0.75rem;
$space-0-9: 0.9rem;
$space-0-95: 0.95rem;
$space-1-2: 1.2rem;
$space-2-auto-0: 2rem auto 0;

@mixin border-base {
  border: 1px solid color-get(border-base);
  border-radius: 0.75rem;
}

@mixin border-rounded-full {
  border-radius: 999px;
}

@mixin border-none {
  border: none;
}
```
```scss
common/SurveyDesign.scss
@import './config.scss';

.add-question {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  margin: $space-2-auto-0;
  padding: $space-0-5 $space-1-2;
  background-color: color-get(button-add-bg);
  color: color-get(text-main);
  font-weight: 500;
  font-size: $space-0-9;
  @include border-none;
  @include border-rounded-full;
  cursor: pointer;
  transition:
    background-color 150ms ease,
    transform 150ms ease,
    box-shadow 150ms ease;
  box-shadow: 0 2px 4px color-get(shadow-button-1);
  display: block;
}

.add-question:hover {
  background-color: color-get(button-add-bg-hover);
  transform: translateY(-1px);
  box-shadow: 0 4px 8px color-get(shadow-button-2);
}

.add-question:active {
  transform: translateY(0);
  box-shadow: 0 1px 3px color-get(shadow-button-3);
}
```
```scss
common.scss
@import './common/config.scss';

body {
  margin: 0;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
  background-color: color-get(body-bg);
  color: color-get(text-main);
}

form {
  max-width: 480px;
  margin: $space-4 auto;
  padding: $space-2;
  background-color: color-get(form-bg);
  border-radius: 0.75rem;
  box-shadow:
    0 10px 15px -3px color-get(shadow-strong-1),
    0 4px 6px -4px color-get(shadow-strong-2);
  @include border-base;
}

button[type="submit"] {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  padding: $space-0-6 $space-1-4;
  background: linear-gradient(135deg, color-get(button-submit-from), color-get(button-submit-to));
  color: color-get(form-bg);
  font-weight: 600;
  font-size: $space-0-95;
  @include border-none;
  @include border-rounded-full;
  cursor: pointer;
  box-shadow: 0 8px 16px color-get(button-submit-shadow);
  transition:
    transform 150ms ease,
    box-shadow 150ms ease,
    filter 150ms ease,
    background-position 150ms ease;
  background-size: 180% 180%;
  background-position: 0% 50%;
}

button[type="submit"]:hover {
  transform: translateY(-1px);
  box-shadow: 0 12px 25px color-get(button-submit-shadow-hover);
  background-position: 100% 50%;
  filter: brightness(1.03);
}

button[type="submit"]:active {
  transform: translateY(0);
  box-shadow: 0 4px 10px color-get(button-submit-shadow-active);
  filter: brightness(0.97);
}

button[type="submit"]:focus-visible {
  outline: 2px solid transparent;
  outline-offset: 2px;
  box-shadow:
    0 0 0 1px color-get(form-bg),
    0 0 0 4px rgba(59, 130, 246, 0.75);
}

@import './common/SurveyDesign.scss';
@import './common/Question.scss';
```
```javascript
common/SurveyDesign.js
import Question from './Question.js';

export default class SurveyDesign {
  constructor(formSelector, title) {
    this.formSelector = formSelector;
    this.title = title;
    this.form = document.querySelector(this.formSelector);

    if (!this.form) {
      throw new Error(`Form not found for selector: ${this.formSelector}`);
    }

    this.counter = 1;

    const addButton = document.createElement('button');
    addButton.type = 'button';
    addButton.className = 'add-question';
    addButton.textContent = 'Add Question';

    this.form.parentNode.insertBefore(addButton, this.form);

    addButton.addEventListener('click', () => {
      const questionTitle = `Question ${this.counter}`;
      const name = `q-${Date.now()}-${this.counter}`;
      this.counter += 1;

      const q = new Question(questionTitle, name, false);
      this.prependQuestion(q);
    });
  }

  prependQuestion(question) {
    if (!question || !question.root) return;
    this.form.prepend(question.root);
  }

  appendQuestion(question) {
    if (!question || !question.root) return;
    this.form.appendChild(question.root);
  }
}
```
```html
design.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Design</title>
  <link rel="stylesheet" href="common.css">
  <script type="module" src="design.js"></script>
</head>
<body>
  <form></form>
</body>
</html>
```
```javascript
design.js
import './common.scss';
import SurveyDesign from './common/SurveyDesign.js';

document.addEventListener('DOMContentLoaded', () => {
  new SurveyDesign('form', 'Survey Design');
});
```
```html
preview.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Preview</title>
  <link rel="stylesheet" href="common.css">
  <script type="module" src="preview.js"></script>
</head>
<body>
  <form action="submit">
    <button type="submit">Submit</button>
  </form>
</body>
</html>
```
```javascript
preview.js
import './common.scss';
import Question from './common/Question.js';

document.addEventListener('DOMContentLoaded', () => {
  // Preview page logic can be added here
  const form = document.querySelector('form');

  const sampleQuestion = new Question('Question 1', `q-${Date.now()}-1`, true);
  form.insertBefore(sampleQuestion.root, form.firstChild);
});
```
# task-4 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: seo\ndescription: Optimize for search engine visibility and ranking. Use when asked to \"improve SEO\", \"optimize for search\", \"fix meta tags\", \"add structured data\", \"sitemap optimization\", or \"search engine optimization\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.0\"\n---\n\n# SEO optimization\n\nSearch engine optimization based on Lighthouse SEO audits and Google Search guidelines. Focus on technical SEO, on-page optimization, and structured data.\n\n## SEO fundamentals\n\nSearch ranking factors (approximate influence):\n\n| Factor | Influence | This Skill |\n|--------|-----------|------------|\n| Content quality & relevance | ~40% | Partial (structure) |\n| Backlinks & authority | ~25% | ✗ |\n| Technical SEO | ~15% | ✓ |\n| Page experience (Core Web Vitals) | ~10% | See [Core Web Vitals](../core-web-vitals/SKILL.md) |\n| On-page SEO | ~10% | ✓ |\n\n---\n\n## Technical SEO\n\n### Crawlability\n\n**robots.txt:**\n```text\n# /robots.txt\nUser-agent: *\nAllow: /\n\n# Block admin/private areas\nDisallow: /admin/\nDisallow: /api/\nDisallow: /private/\n\n# Don't block resources needed for rendering\n# ❌ Disallow: /static/\n\nSitemap: https://example.com/sitemap.xml\n```\n\n**Meta robots:**\n```html\n<!-- Default: indexable, followable -->\n<meta name=\"robots\" content=\"index, follow\">\n\n<!-- Noindex specific pages -->\n<meta name=\"robots\" content=\"noindex, nofollow\">\n\n<!-- Indexable but don't follow links -->\n<meta name=\"robots\" content=\"index, nofollow\">\n\n<!-- Control snippets -->\n<meta name=\"robots\" content=\"max-snippet:150, max-image-preview:large\">\n```\n\n**Canonical URLs:**\n```html\n<!-- Prevent duplicate content issues -->\n<link rel=\"canonical\" href=\"https://example.com/page\">\n\n<!-- Self-referencing canonical (recommended) -->\n<link rel=\"canonical\" href=\"https://example.com/current-page\">\n\n<!-- For paginated content -->\n<link rel=\"canonical\" href=\"https://example.com/products\">\n<!-- Or use rel=\"prev\" / rel=\"next\" for explicit pagination -->\n```\n\n### XML sitemap\n\n```xml\n<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<urlset xmlns=\"http://www.sitemaps.org/schemas/sitemap/0.9\">\n  <url>\n    <loc>https://example.com/</loc>\n    <lastmod>2024-01-15</lastmod>\n    <changefreq>daily</changefreq>\n    <priority>1.0</priority>\n  </url>\n  <url>\n    <loc>https://example.com/products</loc>\n    <lastmod>2024-01-14</lastmod>\n    <changefreq>weekly</changefreq>\n    <priority>0.8</priority>\n  </url>\n</urlset>\n```\n\n**Sitemap best practices:**\n- Maximum 50,000 URLs or 50MB per sitemap\n- Use sitemap index for larger sites\n- Include only canonical, indexable URLs\n- Update `lastmod` when content changes\n- Submit to Google Search Console\n\n### URL structure\n\n```\n✅ Good URLs:\nhttps://example.com/products/blue-widget\nhttps://example.com/blog/how-to-use-widgets\n\n❌ Poor URLs:\nhttps://example.com/p?id=12345\nhttps://example.com/products/item/category/subcategory/blue-widget-2024-sale-discount\n```\n\n**URL guidelines:**\n- Use hyphens, not underscores\n- Lowercase only\n- Keep short (< 75 characters)\n- Include target keywords naturally\n- Avoid parameters when possible\n- Use HTTPS always\n\n### HTTPS & security\n\n```html\n<!-- Ensure all resources use HTTPS -->\n<img src=\"https://example.com/image.jpg\">\n\n<!-- Not: -->\n<img src=\"http://example.com/image.jpg\">\n```\n\n**Security headers for SEO trust signals:**\n```\nStrict-Transport-Security: max-age=31536000; includeSubDomains\nX-Content-Type-Options: nosniff\nX-Frame-Options: DENY\n```\n\n---\n\n## On-page SEO\n\n### Title tags\n\n```html\n<!-- ❌ Missing or generic -->\n<title>Page</title>\n<title>Home</title>\n\n<!-- ✅ Descriptive with primary keyword -->\n<title>Blue Widgets for Sale | Premium Quality | Example Store</title>\n```\n\n**Title tag guidelines:**\n- 50-60 characters (Google truncates ~60)\n- Primary keyword near the beginning\n- Unique for every page\n- Brand name at end (unless homepage)\n- Action-oriented when appropriate\n\n### Meta descriptions\n\n```html\n<!-- ❌ Missing or duplicate -->\n<meta name=\"description\" content=\"\">\n\n<!-- ✅ Compelling and unique -->\n<meta name=\"description\" content=\"Shop premium blue widgets with free shipping. 30-day returns. Rated 4.9/5 by 10,000+ customers. Order today and save 20%.\">\n```\n\n**Meta description guidelines:**\n- 150-160 characters\n- Include primary keyword naturally\n- Compelling call-to-action\n- Unique for every page\n- Matches page content\n\n### Heading structure\n\n```html\n<!-- ❌ Poor structure -->\n<h2>Welcome to Our Store</h2>\n<h4>Products</h4>\n<h1>Contact Us</h1>\n\n<!-- ✅ Proper hierarchy -->\n<h1>Blue Widgets - Premium Quality</h1>\n  <h2>Product Features</h2>\n    <h3>Durability</h3>\n    <h3>Design</h3>\n  <h2>Customer Reviews</h2>\n  <h2>Pricing</h2>\n```\n\n**Heading guidelines:**\n- Single `<h1>` per page (the main topic)\n- Logical hierarchy (don't skip levels)\n- Include keywords naturally\n- Descriptive, not generic\n\n### Image SEO\n\n```html\n<!-- ❌ Poor image SEO -->\n<img src=\"IMG_12345.jpg\">\n\n<!-- ✅ Optimized image -->\n<img src=\"blue-widget-product-photo.webp\"\n     alt=\"Blue widget with chrome finish, side view showing control panel\"\n     width=\"800\"\n     height=\"600\"\n     loading=\"lazy\">\n```\n\n**Image guidelines:**\n- Descriptive filenames with keywords\n- Alt text describes the image content\n- Compressed and properly sized\n- WebP/AVIF with fallbacks\n- Lazy load below-fold images\n\n### Internal linking\n\n```html\n<!-- ❌ Non-descriptive -->\n<a href=\"/products\">Click here</a>\n<a href=\"/widgets\">Read more</a>\n\n<!-- ✅ Descriptive anchor text -->\n<a href=\"/products/blue-widgets\">Browse our blue widget collection</a>\n<a href=\"/guides/widget-maintenance\">Learn how to maintain your widgets</a>\n```\n\n**Linking guidelines:**\n- Descriptive anchor text with keywords\n- Link to relevant internal pages\n- Reasonable number of links per page\n- Fix broken links promptly\n- Use breadcrumbs for hierarchy\n\n---\n\n## Structured data (JSON-LD)\n\n### Organization\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Organization\",\n  \"name\": \"Example Company\",\n  \"url\": \"https://example.com\",\n  \"logo\": \"https://example.com/logo.png\",\n  \"sameAs\": [\n    \"https://twitter.com/example\",\n    \"https://linkedin.com/company/example\"\n  ],\n  \"contactPoint\": {\n    \"@type\": \"ContactPoint\",\n    \"telephone\": \"+1-555-123-4567\",\n    \"contactType\": \"customer service\"\n  }\n}\n</script>\n```\n\n### Article\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Article\",\n  \"headline\": \"How to Choose the Right Widget\",\n  \"description\": \"Complete guide to selecting widgets for your needs.\",\n  \"image\": \"https://example.com/article-image.jpg\",\n  \"author\": {\n    \"@type\": \"Person\",\n    \"name\": \"Jane Smith\",\n    \"url\": \"https://example.com/authors/jane-smith\"\n  },\n  \"publisher\": {\n    \"@type\": \"Organization\",\n    \"name\": \"Example Blog\",\n    \"logo\": {\n      \"@type\": \"ImageObject\",\n      \"url\": \"https://example.com/logo.png\"\n    }\n  },\n  \"datePublished\": \"2024-01-15\",\n  \"dateModified\": \"2024-01-20\"\n}\n</script>\n```\n\n### Product\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Product\",\n  \"name\": \"Blue Widget Pro\",\n  \"image\": \"https://example.com/blue-widget.jpg\",\n  \"description\": \"Premium blue widget with advanced features.\",\n  \"brand\": {\n    \"@type\": \"Brand\",\n    \"name\": \"WidgetCo\"\n  },\n  \"offers\": {\n    \"@type\": \"Offer\",\n    \"price\": \"49.99\",\n    \"priceCurrency\": \"USD\",\n    \"availability\": \"https://schema.org/InStock\",\n    \"url\": \"https://example.com/products/blue-widget\"\n  },\n  \"aggregateRating\": {\n    \"@type\": \"AggregateRating\",\n    \"ratingValue\": \"4.8\",\n    \"reviewCount\": \"1250\"\n  }\n}\n</script>\n```\n\n### FAQ\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"FAQPage\",\n  \"mainEntity\": [\n    {\n      \"@type\": \"Question\",\n      \"name\": \"What colors are available?\",\n      \"acceptedAnswer\": {\n        \"@type\": \"Answer\",\n        \"text\": \"Our widgets come in blue, red, and green.\"\n      }\n    },\n    {\n      \"@type\": \"Question\",\n      \"name\": \"What is the warranty?\",\n      \"acceptedAnswer\": {\n        \"@type\": \"Answer\",\n        \"text\": \"All widgets include a 2-year warranty.\"\n      }\n    }\n  ]\n}\n</script>\n```\n\n### Breadcrumbs\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"BreadcrumbList\",\n  \"itemListElement\": [\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 1,\n      \"name\": \"Home\",\n      \"item\": \"https://example.com\"\n    },\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 2,\n      \"name\": \"Products\",\n      \"item\": \"https://example.com/products\"\n    },\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 3,\n      \"name\": \"Blue Widgets\",\n      \"item\": \"https://example.com/products/blue-widgets\"\n    }\n  ]\n}\n</script>\n```\n\n### Validation\n\nTest structured data at:\n- [Google Rich Results Test](https://search.google.com/test/rich-results)\n- [Schema.org Validator](https://validator.schema.org/)\n\n---\n\n## Mobile SEO\n\n### Responsive design\n\n```html\n<!-- ❌ Not mobile-friendly -->\n<meta name=\"viewport\" content=\"width=1024\">\n\n<!-- ✅ Responsive viewport -->\n<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">\n```\n\n### Tap targets\n\n```css\n/* ❌ Too small for mobile */\n.small-link {\n  padding: 4px;\n  font-size: 12px;\n}\n\n/* ✅ Adequate tap target */\n.mobile-friendly-link {\n  padding: 12px;\n  font-size: 16px;\n  min-height: 48px;\n  min-width: 48px;\n}\n```\n\n### Font sizes\n\n```css\n/* ❌ Too small on mobile */\nbody {\n  font-size: 10px;\n}\n\n/* ✅ Readable without zooming */\nbody {\n  font-size: 16px;\n  line-height: 1.5;\n}\n```\n\n---\n\n## International SEO\n\n### Hreflang tags\n\n```html\n<!-- For multi-language sites -->\n<link rel=\"alternate\" hreflang=\"en\" href=\"https://example.com/page\">\n<link rel=\"alternate\" hreflang=\"es\" href=\"https://example.com/es/page\">\n<link rel=\"alternate\" hreflang=\"fr\" href=\"https://example.com/fr/page\">\n<link rel=\"alternate\" hreflang=\"x-default\" href=\"https://example.com/page\">\n```\n\n### Language declaration\n\n```html\n<html lang=\"en\">\n<!-- or -->\n<html lang=\"es-MX\">\n```\n\n---\n\n## SEO audit checklist\n\n### Critical\n- [ ] HTTPS enabled\n- [ ] robots.txt allows crawling\n- [ ] No `noindex` on important pages\n- [ ] Title tags present and unique\n- [ ] Single `<h1>` per page\n\n### High priority\n- [ ] Meta descriptions present\n- [ ] Sitemap submitted\n- [ ] Canonical URLs set\n- [ ] Mobile-responsive\n- [ ] Core Web Vitals passing\n\n### Medium priority\n- [ ] Structured data implemented\n- [ ] Internal linking strategy\n- [ ] Image alt text\n- [ ] Descriptive URLs\n- [ ] Breadcrumb navigation\n\n### Ongoing\n- [ ] Fix crawl errors in Search Console\n- [ ] Update sitemap when content changes\n- [ ] Monitor ranking changes\n- [ ] Check for broken links\n- [ ] Review Search Console insights\n\n---\n\n## Tools\n\n| Tool | Use |\n|------|-----|\n| Google Search Console | Monitor indexing, fix issues |\n| Google PageSpeed Insights | Performance + Core Web Vitals |\n| Rich Results Test | Validate structured data |\n| Lighthouse | Full SEO audit |\n| Screaming Frog | Crawl analysis |\n\n## References\n\n- [Google Search Central](https://developers.google.com/search)\n- [Schema.org](https://schema.org/)\n- [Core Web Vitals](../core-web-vitals/SKILL.md)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n\n"
    },
    {
      "role": "user",
      "content": "```common/Question.js\nexport default class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n\n    const fieldset = document.createElement('fieldset');\n    fieldset.className = 'q';\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const config = document.createElement('div');\n    config.className = 'q-config';\n    if (this.preview) {\n      config.style.display = 'none';\n    }\n\n    const removeButton = document.createElement('button');\n    removeButton.type = 'button';\n    removeButton.className = 'q-remove';\n    removeButton.textContent = 'Remove';\n\n    removeButton.addEventListener('click', () => {\n      if (fieldset.parentNode) {\n        fieldset.parentNode.removeChild(fieldset);\n      }\n    });\n\n    config.appendChild(removeButton);\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(config);\n\n    this.root = fieldset;\n  }\n}\n``````common/Question.scss\n@import './config.scss';\n\n.q {\n  @include border-base;\n  padding: $space-1 $space-1-25;\n  margin-bottom: $space-1;\n  background-color: color-get(question-bg);\n}\n\n.q-title {\n  font-weight: 600;\n  font-size: $space-0-95;\n  margin-bottom: $space-0-5;\n}\n\n.q-body {\n  font-size: $space-0-9;\n  color: color-get(text-main);\n}\n\n.q-config {\n  margin-top: $space-0-5;\n  display: flex;\n  justify-content: flex-end;\n}\n\n.q-remove {\n  @include border-none;\n  @include border-rounded-full;\n  padding: $space-0-5 $space-1-2;\n  background-color: color-darken(button-add-bg, 5%);\n  color: color-get(text-main);\n  font-weight: 500;\n  font-size: $space-0-9;\n  cursor: pointer;\n  transition:\n    background-color 150ms ease,\n    transform 150ms ease,\n    box-shadow 150ms ease;\n  box-shadow: 0 2px 4px color-get(shadow-button-1);\n}\n\n.q-remove:hover {\n  background-color: color-darken(button-add-bg, 10%);\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px color-get(shadow-button-2);\n}\n\n.q-remove:active {\n  transform: translateY(0);\n  box-shadow: 0 1px 3px color-get(shadow-button-3);\n}\n``````common/SurveyDesign.js\nimport Question from './Question.js';\n\nexport default class SurveyDesign {\n  constructor(formSelector, title) {\n    this.formSelector = formSelector;\n    this.title = title;\n    this.form = document.querySelector(this.formSelector);\n\n    if (!this.form) {\n      throw new Error(`Form not found for selector: ${this.formSelector}`);\n    }\n\n    this.counter = 1;\n\n    const addButton = document.createElement('button');\n    addButton.type = 'button';\n    addButton.className = 'add-question';\n    addButton.textContent = 'Add Question';\n\n    this.form.parentNode.insertBefore(addButton, this.form);\n\n    addButton.addEventListener('click', () => {\n      const questionTitle = `Question ${this.counter}`;\n      const name = `q-${Date.now()}-${this.counter}`;\n      this.counter += 1;\n\n      const q = new Question(questionTitle, name, false);\n      this.prependQuestion(q);\n    });\n  }\n\n  prependQuestion(question) {\n    if (!question || !question.root) return;\n    this.form.prepend(question.root);\n  }\n\n  appendQuestion(question) {\n    if (!question || !question.root) return;\n    this.form.appendChild(question.root);\n  }\n}\n``````common/SurveyDesign.scss\n@import './config.scss';\n\n.add-question {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  margin: $space-2-auto-0;\n  padding: $space-0-5 $space-1-2;\n  background-color: color-get(button-add-bg);\n  color: color-get(text-main);\n  font-weight: 500;\n  font-size: $space-0-9;\n  @include border-none;\n  @include border-rounded-full;\n  cursor: pointer;\n  transition:\n    background-color 150ms ease,\n    transform 150ms ease,\n    box-shadow 150ms ease;\n  box-shadow: 0 2px 4px color-get(shadow-button-1);\n  display: block;\n}\n\n.add-question:hover {\n  background-color: color-get(button-add-bg-hover);\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px color-get(shadow-button-2);\n}\n\n.add-question:active {\n  transform: translateY(0);\n  box-shadow: 0 1px 3px color-get(shadow-button-3);\n}\n``````common/config.scss\n$colors: (\n  body-bg: #f5f5f7,\n  text-main: #111827,\n  border-base: #e5e7eb,\n  form-bg: #ffffff,\n  question-bg: #f9fafb,\n  button-add-bg: #e5e7eb,\n  button-add-bg-hover: #d1d5db,\n  button-submit-from: #2563eb,\n  button-submit-to: #4f46e5,\n  button-submit-shadow: rgba(37, 99, 235, 0.35),\n  button-submit-shadow-hover: rgba(37, 99, 235, 0.4),\n  button-submit-shadow-active: rgba(30, 64, 175, 0.4),\n  shadow-strong-1: rgba(15, 23, 42, 0.15),\n  shadow-strong-2: rgba(15, 23, 42, 0.1),\n  shadow-button-1: rgba(15, 23, 42, 0.1),\n  shadow-button-2: rgba(15, 23, 42, 0.15),\n  shadow-button-3: rgba(15, 23, 42, 0.2)\n);\n\n@function color-get($key) {\n  @return map-get($colors, $key);\n}\n\n@function color-lighten($key, $amount) {\n  @return lighten(color-get($key), $amount);\n}\n\n@function color-darken($key, $amount) {\n  @return darken(color-get($key), $amount);\n}\n\n$space-1: 1rem;\n$space-1-25: 1.25rem;\n$space-1-4: 1.4rem;\n$space-1-5: 1.5rem;\n$space-2: 2rem;\n$space-2-4: 2.4rem;\n$space-4: 4rem;\n$space-0-5: 0.5rem;\n$space-0-6: 0.6rem;\n$space-0-75: 0.75rem;\n$space-0-9: 0.9rem;\n$space-0-95: 0.95rem;\n$space-1-2: 1.2rem;\n$space-2-auto-0: 2rem auto 0;\n\n@mixin border-base {\n  border: 1px solid color-get(border-base);\n  border-radius: 0.75rem;\n}\n\n@mixin border-rounded-full {\n  border-radius: 999px;\n}\n\n@mixin border-none {\n  border: none;\n}\n``````common.scss\n@import './common/config.scss';\n\nbody {\n  margin: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n  background-color: color-get(body-bg);\n  color: color-get(text-main);\n}\n\nform {\n  max-width: 480px;\n  margin: $space-4 auto;\n  padding: $space-2;\n  background-color: color-get(form-bg);\n  border-radius: 0.75rem;\n  box-shadow:\n    0 10px 15px -3px color-get(shadow-strong-1),\n    0 4px 6px -4px color-get(shadow-strong-2);\n  @include border-base;\n}\n\nbutton[type=\"submit\"] {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  padding: $space-0-6 $space-1-4;\n  background: linear-gradient(135deg, color-get(button-submit-from), color-get(button-submit-to));\n  color: color-get(form-bg);\n  font-weight: 600;\n  font-size: $space-0-95;\n  @include border-none;\n  @include border-rounded-full;\n  cursor: pointer;\n  box-shadow: 0 8px 16px color-get(button-submit-shadow);\n  transition:\n    transform 150ms ease,\n    box-shadow 150ms ease,\n    filter 150ms ease,\n    background-position 150ms ease;\n  background-size: 180% 180%;\n  background-position: 0% 50%;\n}\n\nbutton[type=\"submit\"]:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 12px 25px color-get(button-submit-shadow-hover);\n  background-position: 100% 50%;\n  filter: brightness(1.03);\n}\n\nbutton[type=\"submit\"]:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 10px color-get(button-submit-shadow-active);\n  filter: brightness(0.97);\n}\n\nbutton[type=\"submit\"]:focus-visible {\n  outline: 2px solid transparent;\n  outline-offset: 2px;\n  box-shadow:\n    0 0 0 1px color-get(form-bg),\n    0 0 0 4px rgba(59, 130, 246, 0.75);\n}\n\n@import './common/SurveyDesign.scss';\n@import './common/Question.scss';\n``````design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design</title>\n  <link rel=\"stylesheet\" href=\"common.css\">\n  <script type=\"module\" src=\"design.js\"></script>\n</head>\n<body>\n  <form></form>\n</body>\n</html>\n``````design.js\nimport './common.scss';\nimport SurveyDesign from './common/SurveyDesign.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  new SurveyDesign('form', 'Survey Design');\n});\n``````preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Preview</title>\n  <link rel=\"stylesheet\" href=\"common.css\">\n  <script type=\"module\" src=\"preview.js\"></script>\n</head>\n<body>\n  <form action=\"submit\">\n    <button type=\"submit\">Submit</button>\n  </form>\n</body>\n</html>\n``````preview.js\nimport './common.scss';\nimport Question from './common/Question.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  // Preview page logic can be added here\n  const form = document.querySelector('form');\n\n  const sampleQuestion = new Question('Question 1', `q-${Date.now()}-1`, true);\n  form.insertBefore(sampleQuestion.root, form.firstChild);\n});\n```Add 'Save' button (class 'save') and 'Preview' button (class 'preview') in 'common/SurveyDesign.js'. Click 'Save' button to save Survey data to 'localStorage.data'. Survey data format is like `{title:'survey title', questions:[{className:'Question', title:'title 1', name:'question1'}, {className:'Question', title:'title2', name:'question2'}]}`. Each type of question's JSON data should contain all properties from constructor params and configs. Click 'Preview' button to save Survey data and open preview page in new window. Save codes to 'common/SurveyDesign.js'. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```javascript
common/SurveyDesign.js
import Question from './Question.js';

export default class SurveyDesign {
  constructor(formSelector, title) {
    this.formSelector = formSelector;
    this.title = title;
    this.form = document.querySelector(this.formSelector);

    if (!this.form) {
      throw new Error(`Form not found for selector: ${this.formSelector}`);
    }

    this.counter = 1;

    const controls = document.createElement('div');
    controls.className = 'survey-controls';

    const addButton = document.createElement('button');
    addButton.type = 'button';
    addButton.className = 'add-question';
    addButton.textContent = 'Add Question';

    const saveButton = document.createElement('button');
    saveButton.type = 'button';
    saveButton.className = 'save';
    saveButton.textContent = 'Save';

    const previewButton = document.createElement('button');
    previewButton.type = 'button';
    previewButton.className = 'preview';
    previewButton.textContent = 'Preview';

    controls.appendChild(addButton);
    controls.appendChild(saveButton);
    controls.appendChild(previewButton);

    this.form.parentNode.insertBefore(controls, this.form);

    addButton.addEventListener('click', () => {
      const questionTitle = `Question ${this.counter}`;
      const name = `q-${Date.now()}-${this.counter}`;
      this.counter += 1;

      const q = new Question(questionTitle, name, false);
      this.prependQuestion(q);
    });

    saveButton.addEventListener('click', () => {
      const data = this.collectSurveyData();
      try {
        localStorage.data = JSON.stringify(data);
      } catch (e) {
        console.error('Failed to save survey data', e);
      }
    });

    previewButton.addEventListener('click', () => {
      const data = this.collectSurveyData();
      try {
        localStorage.data = JSON.stringify(data);
      } catch (e) {
        console.error('Failed to save survey data before preview', e);
      }
      window.open('preview.html', '_blank');
    });
  }

  collectSurveyData() {
    const questions = [];
    const questionNodes = this.form.querySelectorAll('.q');
    questionNodes.forEach((fieldset) => {
      const titleEl = fieldset.querySelector('.q-title');
      const title = titleEl ? titleEl.textContent : '';
      const name = fieldset.id || '';
      questions.push({
        className: 'Question',
        title,
        name
      });
    });

    return {
      title: this.title,
      questions
    };
  }

  prependQuestion(question) {
    if (!question || !question.root) return;
    this.form.prepend(question.root);
  }

  appendQuestion(question) {
    if (!question || !question.root) return;
    this.form.appendChild(question.root);
  }
}
```
# task-5 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: seo\ndescription: Optimize for search engine visibility and ranking. Use when asked to \"improve SEO\", \"optimize for search\", \"fix meta tags\", \"add structured data\", \"sitemap optimization\", or \"search engine optimization\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.0\"\n---\n\n# SEO optimization\n\nSearch engine optimization based on Lighthouse SEO audits and Google Search guidelines. Focus on technical SEO, on-page optimization, and structured data.\n\n## SEO fundamentals\n\nSearch ranking factors (approximate influence):\n\n| Factor | Influence | This Skill |\n|--------|-----------|------------|\n| Content quality & relevance | ~40% | Partial (structure) |\n| Backlinks & authority | ~25% | ✗ |\n| Technical SEO | ~15% | ✓ |\n| Page experience (Core Web Vitals) | ~10% | See [Core Web Vitals](../core-web-vitals/SKILL.md) |\n| On-page SEO | ~10% | ✓ |\n\n---\n\n## Technical SEO\n\n### Crawlability\n\n**robots.txt:**\n```text\n# /robots.txt\nUser-agent: *\nAllow: /\n\n# Block admin/private areas\nDisallow: /admin/\nDisallow: /api/\nDisallow: /private/\n\n# Don't block resources needed for rendering\n# ❌ Disallow: /static/\n\nSitemap: https://example.com/sitemap.xml\n```\n\n**Meta robots:**\n```html\n<!-- Default: indexable, followable -->\n<meta name=\"robots\" content=\"index, follow\">\n\n<!-- Noindex specific pages -->\n<meta name=\"robots\" content=\"noindex, nofollow\">\n\n<!-- Indexable but don't follow links -->\n<meta name=\"robots\" content=\"index, nofollow\">\n\n<!-- Control snippets -->\n<meta name=\"robots\" content=\"max-snippet:150, max-image-preview:large\">\n```\n\n**Canonical URLs:**\n```html\n<!-- Prevent duplicate content issues -->\n<link rel=\"canonical\" href=\"https://example.com/page\">\n\n<!-- Self-referencing canonical (recommended) -->\n<link rel=\"canonical\" href=\"https://example.com/current-page\">\n\n<!-- For paginated content -->\n<link rel=\"canonical\" href=\"https://example.com/products\">\n<!-- Or use rel=\"prev\" / rel=\"next\" for explicit pagination -->\n```\n\n### XML sitemap\n\n```xml\n<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<urlset xmlns=\"http://www.sitemaps.org/schemas/sitemap/0.9\">\n  <url>\n    <loc>https://example.com/</loc>\n    <lastmod>2024-01-15</lastmod>\n    <changefreq>daily</changefreq>\n    <priority>1.0</priority>\n  </url>\n  <url>\n    <loc>https://example.com/products</loc>\n    <lastmod>2024-01-14</lastmod>\n    <changefreq>weekly</changefreq>\n    <priority>0.8</priority>\n  </url>\n</urlset>\n```\n\n**Sitemap best practices:**\n- Maximum 50,000 URLs or 50MB per sitemap\n- Use sitemap index for larger sites\n- Include only canonical, indexable URLs\n- Update `lastmod` when content changes\n- Submit to Google Search Console\n\n### URL structure\n\n```\n✅ Good URLs:\nhttps://example.com/products/blue-widget\nhttps://example.com/blog/how-to-use-widgets\n\n❌ Poor URLs:\nhttps://example.com/p?id=12345\nhttps://example.com/products/item/category/subcategory/blue-widget-2024-sale-discount\n```\n\n**URL guidelines:**\n- Use hyphens, not underscores\n- Lowercase only\n- Keep short (< 75 characters)\n- Include target keywords naturally\n- Avoid parameters when possible\n- Use HTTPS always\n\n### HTTPS & security\n\n```html\n<!-- Ensure all resources use HTTPS -->\n<img src=\"https://example.com/image.jpg\">\n\n<!-- Not: -->\n<img src=\"http://example.com/image.jpg\">\n```\n\n**Security headers for SEO trust signals:**\n```\nStrict-Transport-Security: max-age=31536000; includeSubDomains\nX-Content-Type-Options: nosniff\nX-Frame-Options: DENY\n```\n\n---\n\n## On-page SEO\n\n### Title tags\n\n```html\n<!-- ❌ Missing or generic -->\n<title>Page</title>\n<title>Home</title>\n\n<!-- ✅ Descriptive with primary keyword -->\n<title>Blue Widgets for Sale | Premium Quality | Example Store</title>\n```\n\n**Title tag guidelines:**\n- 50-60 characters (Google truncates ~60)\n- Primary keyword near the beginning\n- Unique for every page\n- Brand name at end (unless homepage)\n- Action-oriented when appropriate\n\n### Meta descriptions\n\n```html\n<!-- ❌ Missing or duplicate -->\n<meta name=\"description\" content=\"\">\n\n<!-- ✅ Compelling and unique -->\n<meta name=\"description\" content=\"Shop premium blue widgets with free shipping. 30-day returns. Rated 4.9/5 by 10,000+ customers. Order today and save 20%.\">\n```\n\n**Meta description guidelines:**\n- 150-160 characters\n- Include primary keyword naturally\n- Compelling call-to-action\n- Unique for every page\n- Matches page content\n\n### Heading structure\n\n```html\n<!-- ❌ Poor structure -->\n<h2>Welcome to Our Store</h2>\n<h4>Products</h4>\n<h1>Contact Us</h1>\n\n<!-- ✅ Proper hierarchy -->\n<h1>Blue Widgets - Premium Quality</h1>\n  <h2>Product Features</h2>\n    <h3>Durability</h3>\n    <h3>Design</h3>\n  <h2>Customer Reviews</h2>\n  <h2>Pricing</h2>\n```\n\n**Heading guidelines:**\n- Single `<h1>` per page (the main topic)\n- Logical hierarchy (don't skip levels)\n- Include keywords naturally\n- Descriptive, not generic\n\n### Image SEO\n\n```html\n<!-- ❌ Poor image SEO -->\n<img src=\"IMG_12345.jpg\">\n\n<!-- ✅ Optimized image -->\n<img src=\"blue-widget-product-photo.webp\"\n     alt=\"Blue widget with chrome finish, side view showing control panel\"\n     width=\"800\"\n     height=\"600\"\n     loading=\"lazy\">\n```\n\n**Image guidelines:**\n- Descriptive filenames with keywords\n- Alt text describes the image content\n- Compressed and properly sized\n- WebP/AVIF with fallbacks\n- Lazy load below-fold images\n\n### Internal linking\n\n```html\n<!-- ❌ Non-descriptive -->\n<a href=\"/products\">Click here</a>\n<a href=\"/widgets\">Read more</a>\n\n<!-- ✅ Descriptive anchor text -->\n<a href=\"/products/blue-widgets\">Browse our blue widget collection</a>\n<a href=\"/guides/widget-maintenance\">Learn how to maintain your widgets</a>\n```\n\n**Linking guidelines:**\n- Descriptive anchor text with keywords\n- Link to relevant internal pages\n- Reasonable number of links per page\n- Fix broken links promptly\n- Use breadcrumbs for hierarchy\n\n---\n\n## Structured data (JSON-LD)\n\n### Organization\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Organization\",\n  \"name\": \"Example Company\",\n  \"url\": \"https://example.com\",\n  \"logo\": \"https://example.com/logo.png\",\n  \"sameAs\": [\n    \"https://twitter.com/example\",\n    \"https://linkedin.com/company/example\"\n  ],\n  \"contactPoint\": {\n    \"@type\": \"ContactPoint\",\n    \"telephone\": \"+1-555-123-4567\",\n    \"contactType\": \"customer service\"\n  }\n}\n</script>\n```\n\n### Article\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Article\",\n  \"headline\": \"How to Choose the Right Widget\",\n  \"description\": \"Complete guide to selecting widgets for your needs.\",\n  \"image\": \"https://example.com/article-image.jpg\",\n  \"author\": {\n    \"@type\": \"Person\",\n    \"name\": \"Jane Smith\",\n    \"url\": \"https://example.com/authors/jane-smith\"\n  },\n  \"publisher\": {\n    \"@type\": \"Organization\",\n    \"name\": \"Example Blog\",\n    \"logo\": {\n      \"@type\": \"ImageObject\",\n      \"url\": \"https://example.com/logo.png\"\n    }\n  },\n  \"datePublished\": \"2024-01-15\",\n  \"dateModified\": \"2024-01-20\"\n}\n</script>\n```\n\n### Product\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Product\",\n  \"name\": \"Blue Widget Pro\",\n  \"image\": \"https://example.com/blue-widget.jpg\",\n  \"description\": \"Premium blue widget with advanced features.\",\n  \"brand\": {\n    \"@type\": \"Brand\",\n    \"name\": \"WidgetCo\"\n  },\n  \"offers\": {\n    \"@type\": \"Offer\",\n    \"price\": \"49.99\",\n    \"priceCurrency\": \"USD\",\n    \"availability\": \"https://schema.org/InStock\",\n    \"url\": \"https://example.com/products/blue-widget\"\n  },\n  \"aggregateRating\": {\n    \"@type\": \"AggregateRating\",\n    \"ratingValue\": \"4.8\",\n    \"reviewCount\": \"1250\"\n  }\n}\n</script>\n```\n\n### FAQ\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"FAQPage\",\n  \"mainEntity\": [\n    {\n      \"@type\": \"Question\",\n      \"name\": \"What colors are available?\",\n      \"acceptedAnswer\": {\n        \"@type\": \"Answer\",\n        \"text\": \"Our widgets come in blue, red, and green.\"\n      }\n    },\n    {\n      \"@type\": \"Question\",\n      \"name\": \"What is the warranty?\",\n      \"acceptedAnswer\": {\n        \"@type\": \"Answer\",\n        \"text\": \"All widgets include a 2-year warranty.\"\n      }\n    }\n  ]\n}\n</script>\n```\n\n### Breadcrumbs\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"BreadcrumbList\",\n  \"itemListElement\": [\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 1,\n      \"name\": \"Home\",\n      \"item\": \"https://example.com\"\n    },\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 2,\n      \"name\": \"Products\",\n      \"item\": \"https://example.com/products\"\n    },\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 3,\n      \"name\": \"Blue Widgets\",\n      \"item\": \"https://example.com/products/blue-widgets\"\n    }\n  ]\n}\n</script>\n```\n\n### Validation\n\nTest structured data at:\n- [Google Rich Results Test](https://search.google.com/test/rich-results)\n- [Schema.org Validator](https://validator.schema.org/)\n\n---\n\n## Mobile SEO\n\n### Responsive design\n\n```html\n<!-- ❌ Not mobile-friendly -->\n<meta name=\"viewport\" content=\"width=1024\">\n\n<!-- ✅ Responsive viewport -->\n<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">\n```\n\n### Tap targets\n\n```css\n/* ❌ Too small for mobile */\n.small-link {\n  padding: 4px;\n  font-size: 12px;\n}\n\n/* ✅ Adequate tap target */\n.mobile-friendly-link {\n  padding: 12px;\n  font-size: 16px;\n  min-height: 48px;\n  min-width: 48px;\n}\n```\n\n### Font sizes\n\n```css\n/* ❌ Too small on mobile */\nbody {\n  font-size: 10px;\n}\n\n/* ✅ Readable without zooming */\nbody {\n  font-size: 16px;\n  line-height: 1.5;\n}\n```\n\n---\n\n## International SEO\n\n### Hreflang tags\n\n```html\n<!-- For multi-language sites -->\n<link rel=\"alternate\" hreflang=\"en\" href=\"https://example.com/page\">\n<link rel=\"alternate\" hreflang=\"es\" href=\"https://example.com/es/page\">\n<link rel=\"alternate\" hreflang=\"fr\" href=\"https://example.com/fr/page\">\n<link rel=\"alternate\" hreflang=\"x-default\" href=\"https://example.com/page\">\n```\n\n### Language declaration\n\n```html\n<html lang=\"en\">\n<!-- or -->\n<html lang=\"es-MX\">\n```\n\n---\n\n## SEO audit checklist\n\n### Critical\n- [ ] HTTPS enabled\n- [ ] robots.txt allows crawling\n- [ ] No `noindex` on important pages\n- [ ] Title tags present and unique\n- [ ] Single `<h1>` per page\n\n### High priority\n- [ ] Meta descriptions present\n- [ ] Sitemap submitted\n- [ ] Canonical URLs set\n- [ ] Mobile-responsive\n- [ ] Core Web Vitals passing\n\n### Medium priority\n- [ ] Structured data implemented\n- [ ] Internal linking strategy\n- [ ] Image alt text\n- [ ] Descriptive URLs\n- [ ] Breadcrumb navigation\n\n### Ongoing\n- [ ] Fix crawl errors in Search Console\n- [ ] Update sitemap when content changes\n- [ ] Monitor ranking changes\n- [ ] Check for broken links\n- [ ] Review Search Console insights\n\n---\n\n## Tools\n\n| Tool | Use |\n|------|-----|\n| Google Search Console | Monitor indexing, fix issues |\n| Google PageSpeed Insights | Performance + Core Web Vitals |\n| Rich Results Test | Validate structured data |\n| Lighthouse | Full SEO audit |\n| Screaming Frog | Crawl analysis |\n\n## References\n\n- [Google Search Central](https://developers.google.com/search)\n- [Schema.org](https://schema.org/)\n- [Core Web Vitals](../core-web-vitals/SKILL.md)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n\n"
    },
    {
      "role": "user",
      "content": "```common/Question.js\nexport default class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n\n    const fieldset = document.createElement('fieldset');\n    fieldset.className = 'q';\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const config = document.createElement('div');\n    config.className = 'q-config';\n    if (this.preview) {\n      config.style.display = 'none';\n    }\n\n    const removeButton = document.createElement('button');\n    removeButton.type = 'button';\n    removeButton.className = 'q-remove';\n    removeButton.textContent = 'Remove';\n\n    removeButton.addEventListener('click', () => {\n      if (fieldset.parentNode) {\n        fieldset.parentNode.removeChild(fieldset);\n      }\n    });\n\n    config.appendChild(removeButton);\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(config);\n\n    this.root = fieldset;\n  }\n}\n``````common/Question.scss\n@import './config.scss';\n\n.q {\n  @include border-base;\n  padding: $space-1 $space-1-25;\n  margin-bottom: $space-1;\n  background-color: color-get(question-bg);\n}\n\n.q-title {\n  font-weight: 600;\n  font-size: $space-0-95;\n  margin-bottom: $space-0-5;\n}\n\n.q-body {\n  font-size: $space-0-9;\n  color: color-get(text-main);\n}\n\n.q-config {\n  margin-top: $space-0-5;\n  display: flex;\n  justify-content: flex-end;\n}\n\n.q-remove {\n  @include border-none;\n  @include border-rounded-full;\n  padding: $space-0-5 $space-1-2;\n  background-color: color-darken(button-add-bg, 5%);\n  color: color-get(text-main);\n  font-weight: 500;\n  font-size: $space-0-9;\n  cursor: pointer;\n  transition:\n    background-color 150ms ease,\n    transform 150ms ease,\n    box-shadow 150ms ease;\n  box-shadow: 0 2px 4px color-get(shadow-button-1);\n}\n\n.q-remove:hover {\n  background-color: color-darken(button-add-bg, 10%);\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px color-get(shadow-button-2);\n}\n\n.q-remove:active {\n  transform: translateY(0);\n  box-shadow: 0 1px 3px color-get(shadow-button-3);\n}\n``````common/SurveyDesign.js\nimport Question from './Question.js';\n\nexport default class SurveyDesign {\n  constructor(formSelector, title) {\n    this.formSelector = formSelector;\n    this.title = title;\n    this.form = document.querySelector(this.formSelector);\n\n    if (!this.form) {\n      throw new Error(`Form not found for selector: ${this.formSelector}`);\n    }\n\n    this.counter = 1;\n\n    const controls = document.createElement('div');\n    controls.className = 'survey-controls';\n\n    const addButton = document.createElement('button');\n    addButton.type = 'button';\n    addButton.className = 'add-question';\n    addButton.textContent = 'Add Question';\n\n    const saveButton = document.createElement('button');\n    saveButton.type = 'button';\n    saveButton.className = 'save';\n    saveButton.textContent = 'Save';\n\n    const previewButton = document.createElement('button');\n    previewButton.type = 'button';\n    previewButton.className = 'preview';\n    previewButton.textContent = 'Preview';\n\n    controls.appendChild(addButton);\n    controls.appendChild(saveButton);\n    controls.appendChild(previewButton);\n\n    this.form.parentNode.insertBefore(controls, this.form);\n\n    addButton.addEventListener('click', () => {\n      const questionTitle = `Question ${this.counter}`;\n      const name = `q-${Date.now()}-${this.counter}`;\n      this.counter += 1;\n\n      const q = new Question(questionTitle, name, false);\n      this.prependQuestion(q);\n    });\n\n    saveButton.addEventListener('click', () => {\n      const data = this.collectSurveyData();\n      try {\n        localStorage.data = JSON.stringify(data);\n      } catch (e) {\n        console.error('Failed to save survey data', e);\n      }\n    });\n\n    previewButton.addEventListener('click', () => {\n      const data = this.collectSurveyData();\n      try {\n        localStorage.data = JSON.stringify(data);\n      } catch (e) {\n        console.error('Failed to save survey data before preview', e);\n      }\n      window.open('preview.html', '_blank');\n    });\n  }\n\n  collectSurveyData() {\n    const questions = [];\n    const questionNodes = this.form.querySelectorAll('.q');\n    questionNodes.forEach((fieldset) => {\n      const titleEl = fieldset.querySelector('.q-title');\n      const title = titleEl ? titleEl.textContent : '';\n      const name = fieldset.id || '';\n      questions.push({\n        className: 'Question',\n        title,\n        name\n      });\n    });\n\n    return {\n      title: this.title,\n      questions\n    };\n  }\n\n  prependQuestion(question) {\n    if (!question || !question.root) return;\n    this.form.prepend(question.root);\n  }\n\n  appendQuestion(question) {\n    if (!question || !question.root) return;\n    this.form.appendChild(question.root);\n  }\n}\n``````common/SurveyDesign.scss\n@import './config.scss';\n\n.add-question {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  margin: $space-2-auto-0;\n  padding: $space-0-5 $space-1-2;\n  background-color: color-get(button-add-bg);\n  color: color-get(text-main);\n  font-weight: 500;\n  font-size: $space-0-9;\n  @include border-none;\n  @include border-rounded-full;\n  cursor: pointer;\n  transition:\n    background-color 150ms ease,\n    transform 150ms ease,\n    box-shadow 150ms ease;\n  box-shadow: 0 2px 4px color-get(shadow-button-1);\n  display: block;\n}\n\n.add-question:hover {\n  background-color: color-get(button-add-bg-hover);\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px color-get(shadow-button-2);\n}\n\n.add-question:active {\n  transform: translateY(0);\n  box-shadow: 0 1px 3px color-get(shadow-button-3);\n}\n``````common/config.scss\n$colors: (\n  body-bg: #f5f5f7,\n  text-main: #111827,\n  border-base: #e5e7eb,\n  form-bg: #ffffff,\n  question-bg: #f9fafb,\n  button-add-bg: #e5e7eb,\n  button-add-bg-hover: #d1d5db,\n  button-submit-from: #2563eb,\n  button-submit-to: #4f46e5,\n  button-submit-shadow: rgba(37, 99, 235, 0.35),\n  button-submit-shadow-hover: rgba(37, 99, 235, 0.4),\n  button-submit-shadow-active: rgba(30, 64, 175, 0.4),\n  shadow-strong-1: rgba(15, 23, 42, 0.15),\n  shadow-strong-2: rgba(15, 23, 42, 0.1),\n  shadow-button-1: rgba(15, 23, 42, 0.1),\n  shadow-button-2: rgba(15, 23, 42, 0.15),\n  shadow-button-3: rgba(15, 23, 42, 0.2)\n);\n\n@function color-get($key) {\n  @return map-get($colors, $key);\n}\n\n@function color-lighten($key, $amount) {\n  @return lighten(color-get($key), $amount);\n}\n\n@function color-darken($key, $amount) {\n  @return darken(color-get($key), $amount);\n}\n\n$space-1: 1rem;\n$space-1-25: 1.25rem;\n$space-1-4: 1.4rem;\n$space-1-5: 1.5rem;\n$space-2: 2rem;\n$space-2-4: 2.4rem;\n$space-4: 4rem;\n$space-0-5: 0.5rem;\n$space-0-6: 0.6rem;\n$space-0-75: 0.75rem;\n$space-0-9: 0.9rem;\n$space-0-95: 0.95rem;\n$space-1-2: 1.2rem;\n$space-2-auto-0: 2rem auto 0;\n\n@mixin border-base {\n  border: 1px solid color-get(border-base);\n  border-radius: 0.75rem;\n}\n\n@mixin border-rounded-full {\n  border-radius: 999px;\n}\n\n@mixin border-none {\n  border: none;\n}\n``````common.scss\n@import './common/config.scss';\n\nbody {\n  margin: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n  background-color: color-get(body-bg);\n  color: color-get(text-main);\n}\n\nform {\n  max-width: 480px;\n  margin: $space-4 auto;\n  padding: $space-2;\n  background-color: color-get(form-bg);\n  border-radius: 0.75rem;\n  box-shadow:\n    0 10px 15px -3px color-get(shadow-strong-1),\n    0 4px 6px -4px color-get(shadow-strong-2);\n  @include border-base;\n}\n\nbutton[type=\"submit\"] {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  padding: $space-0-6 $space-1-4;\n  background: linear-gradient(135deg, color-get(button-submit-from), color-get(button-submit-to));\n  color: color-get(form-bg);\n  font-weight: 600;\n  font-size: $space-0-95;\n  @include border-none;\n  @include border-rounded-full;\n  cursor: pointer;\n  box-shadow: 0 8px 16px color-get(button-submit-shadow);\n  transition:\n    transform 150ms ease,\n    box-shadow 150ms ease,\n    filter 150ms ease,\n    background-position 150ms ease;\n  background-size: 180% 180%;\n  background-position: 0% 50%;\n}\n\nbutton[type=\"submit\"]:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 12px 25px color-get(button-submit-shadow-hover);\n  background-position: 100% 50%;\n  filter: brightness(1.03);\n}\n\nbutton[type=\"submit\"]:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 10px color-get(button-submit-shadow-active);\n  filter: brightness(0.97);\n}\n\nbutton[type=\"submit\"]:focus-visible {\n  outline: 2px solid transparent;\n  outline-offset: 2px;\n  box-shadow:\n    0 0 0 1px color-get(form-bg),\n    0 0 0 4px rgba(59, 130, 246, 0.75);\n}\n\n@import './common/SurveyDesign.scss';\n@import './common/Question.scss';\n``````design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design</title>\n  <link rel=\"stylesheet\" href=\"common.css\">\n  <script type=\"module\" src=\"design.js\"></script>\n</head>\n<body>\n  <form></form>\n</body>\n</html>\n``````design.js\nimport './common.scss';\nimport SurveyDesign from './common/SurveyDesign.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  new SurveyDesign('form', 'Survey Design');\n});\n``````preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Preview</title>\n  <link rel=\"stylesheet\" href=\"common.css\">\n  <script type=\"module\" src=\"preview.js\"></script>\n</head>\n<body>\n  <form action=\"submit\">\n    <button type=\"submit\">Submit</button>\n  </form>\n</body>\n</html>\n``````preview.js\nimport './common.scss';\nimport Question from './common/Question.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  // Preview page logic can be added here\n  const form = document.querySelector('form');\n\n  const sampleQuestion = new Question('Question 1', `q-${Date.now()}-1`, true);\n  form.insertBefore(sampleQuestion.root, form.firstChild);\n});\n```Class SurveyPreview (file 'common/SurveyPreview.js', used by 'preview.js') constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Create a SurveyPreview instance with data parsed from 'localStorage.data' and all questions should use preview mode in which config panel should be hidden and question can not be editable. Save styles to 'common/SurveyPreview.scss' imported by 'common.scss'. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```javascript
common/SurveyPreview.js
import Question from './Question.js';

export default class SurveyPreview {
  constructor(formSelector, title) {
    this.formSelector = formSelector;
    this.title = title;
    this.form = document.querySelector(this.formSelector);

    if (!this.form) {
      throw new Error(`Form not found for selector: ${this.formSelector}`);
    }

    this.loadFromStorage();
  }

  loadFromStorage() {
    let data;
    try {
      data = localStorage.data ? JSON.parse(localStorage.data) : null;
    } catch (e) {
      console.error('Failed to parse survey data from localStorage', e);
      data = null;
    }

    if (!data || !Array.isArray(data.questions)) {
      return;
    }

    data.questions.forEach((qData) => {
      const title = qData.title || '';
      const name = qData.name || `q-${Date.now()}-${Math.random().toString(16).slice(2)}`;
      const question = new Question(title, name, true);
      this.appendQuestion(question);
    });
  }

  prependQuestion(question) {
    if (!question || !question.root) return;
    this.form.prepend(question.root);
  }

  appendQuestion(question) {
    if (!question || !question.root) return;
    this.form.appendChild(question.root);
  }
}
```
```scss
common/SurveyPreview.scss
@import './config.scss';

/* Currently no additional styles for SurveyPreview.
   This file is included for potential future preview-specific styling. */
```
```scss
common.scss
@import './common/config.scss';

body {
  margin: 0;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
  background-color: color-get(body-bg);
  color: color-get(text-main);
}

form {
  max-width: 480px;
  margin: $space-4 auto;
  padding: $space-2;
  background-color: color-get(form-bg);
  border-radius: 0.75rem;
  box-shadow:
    0 10px 15px -3px color-get(shadow-strong-1),
    0 4px 6px -4px color-get(shadow-strong-2);
  @include border-base;
}

button[type="submit"] {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  padding: $space-0-6 $space-1-4;
  background: linear-gradient(135deg, color-get(button-submit-from), color-get(button-submit-to));
  color: color-get(form-bg);
  font-weight: 600;
  font-size: $space-0-95;
  @include border-none;
  @include border-rounded-full;
  cursor: pointer;
  box-shadow: 0 8px 16px color-get(button-submit-shadow);
  transition:
    transform 150ms ease,
    box-shadow 150ms ease,
    filter 150ms ease,
    background-position 150ms ease;
  background-size: 180% 180%;
  background-position: 0% 50%;
}

button[type="submit"]:hover {
  transform: translateY(-1px);
  box-shadow: 0 12px 25px color-get(button-submit-shadow-hover);
  background-position: 100% 50%;
  filter: brightness(1.03);
}

button[type="submit"]:active {
  transform: translateY(0);
  box-shadow: 0 4px 10px color-get(button-submit-shadow-active);
  filter: brightness(0.97);
}

button[type="submit"]:focus-visible {
  outline: 2px solid transparent;
  outline-offset: 2px;
  box-shadow:
    0 0 0 1px color-get(form-bg),
    0 0 0 4px rgba(59, 130, 246, 0.75);
}

@import './common/SurveyDesign.scss';
@import './common/Question.scss';
@import './common/SurveyPreview.scss';
```
```javascript
preview.js
import './common.scss';
import SurveyPreview from './common/SurveyPreview.js';

document.addEventListener('DOMContentLoaded', () => {
  new SurveyPreview('form', 'Survey Preview');
});
```
# task-6 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: seo\ndescription: Optimize for search engine visibility and ranking. Use when asked to \"improve SEO\", \"optimize for search\", \"fix meta tags\", \"add structured data\", \"sitemap optimization\", or \"search engine optimization\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.0\"\n---\n\n# SEO optimization\n\nSearch engine optimization based on Lighthouse SEO audits and Google Search guidelines. Focus on technical SEO, on-page optimization, and structured data.\n\n## SEO fundamentals\n\nSearch ranking factors (approximate influence):\n\n| Factor | Influence | This Skill |\n|--------|-----------|------------|\n| Content quality & relevance | ~40% | Partial (structure) |\n| Backlinks & authority | ~25% | ✗ |\n| Technical SEO | ~15% | ✓ |\n| Page experience (Core Web Vitals) | ~10% | See [Core Web Vitals](../core-web-vitals/SKILL.md) |\n| On-page SEO | ~10% | ✓ |\n\n---\n\n## Technical SEO\n\n### Crawlability\n\n**robots.txt:**\n```text\n# /robots.txt\nUser-agent: *\nAllow: /\n\n# Block admin/private areas\nDisallow: /admin/\nDisallow: /api/\nDisallow: /private/\n\n# Don't block resources needed for rendering\n# ❌ Disallow: /static/\n\nSitemap: https://example.com/sitemap.xml\n```\n\n**Meta robots:**\n```html\n<!-- Default: indexable, followable -->\n<meta name=\"robots\" content=\"index, follow\">\n\n<!-- Noindex specific pages -->\n<meta name=\"robots\" content=\"noindex, nofollow\">\n\n<!-- Indexable but don't follow links -->\n<meta name=\"robots\" content=\"index, nofollow\">\n\n<!-- Control snippets -->\n<meta name=\"robots\" content=\"max-snippet:150, max-image-preview:large\">\n```\n\n**Canonical URLs:**\n```html\n<!-- Prevent duplicate content issues -->\n<link rel=\"canonical\" href=\"https://example.com/page\">\n\n<!-- Self-referencing canonical (recommended) -->\n<link rel=\"canonical\" href=\"https://example.com/current-page\">\n\n<!-- For paginated content -->\n<link rel=\"canonical\" href=\"https://example.com/products\">\n<!-- Or use rel=\"prev\" / rel=\"next\" for explicit pagination -->\n```\n\n### XML sitemap\n\n```xml\n<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<urlset xmlns=\"http://www.sitemaps.org/schemas/sitemap/0.9\">\n  <url>\n    <loc>https://example.com/</loc>\n    <lastmod>2024-01-15</lastmod>\n    <changefreq>daily</changefreq>\n    <priority>1.0</priority>\n  </url>\n  <url>\n    <loc>https://example.com/products</loc>\n    <lastmod>2024-01-14</lastmod>\n    <changefreq>weekly</changefreq>\n    <priority>0.8</priority>\n  </url>\n</urlset>\n```\n\n**Sitemap best practices:**\n- Maximum 50,000 URLs or 50MB per sitemap\n- Use sitemap index for larger sites\n- Include only canonical, indexable URLs\n- Update `lastmod` when content changes\n- Submit to Google Search Console\n\n### URL structure\n\n```\n✅ Good URLs:\nhttps://example.com/products/blue-widget\nhttps://example.com/blog/how-to-use-widgets\n\n❌ Poor URLs:\nhttps://example.com/p?id=12345\nhttps://example.com/products/item/category/subcategory/blue-widget-2024-sale-discount\n```\n\n**URL guidelines:**\n- Use hyphens, not underscores\n- Lowercase only\n- Keep short (< 75 characters)\n- Include target keywords naturally\n- Avoid parameters when possible\n- Use HTTPS always\n\n### HTTPS & security\n\n```html\n<!-- Ensure all resources use HTTPS -->\n<img src=\"https://example.com/image.jpg\">\n\n<!-- Not: -->\n<img src=\"http://example.com/image.jpg\">\n```\n\n**Security headers for SEO trust signals:**\n```\nStrict-Transport-Security: max-age=31536000; includeSubDomains\nX-Content-Type-Options: nosniff\nX-Frame-Options: DENY\n```\n\n---\n\n## On-page SEO\n\n### Title tags\n\n```html\n<!-- ❌ Missing or generic -->\n<title>Page</title>\n<title>Home</title>\n\n<!-- ✅ Descriptive with primary keyword -->\n<title>Blue Widgets for Sale | Premium Quality | Example Store</title>\n```\n\n**Title tag guidelines:**\n- 50-60 characters (Google truncates ~60)\n- Primary keyword near the beginning\n- Unique for every page\n- Brand name at end (unless homepage)\n- Action-oriented when appropriate\n\n### Meta descriptions\n\n```html\n<!-- ❌ Missing or duplicate -->\n<meta name=\"description\" content=\"\">\n\n<!-- ✅ Compelling and unique -->\n<meta name=\"description\" content=\"Shop premium blue widgets with free shipping. 30-day returns. Rated 4.9/5 by 10,000+ customers. Order today and save 20%.\">\n```\n\n**Meta description guidelines:**\n- 150-160 characters\n- Include primary keyword naturally\n- Compelling call-to-action\n- Unique for every page\n- Matches page content\n\n### Heading structure\n\n```html\n<!-- ❌ Poor structure -->\n<h2>Welcome to Our Store</h2>\n<h4>Products</h4>\n<h1>Contact Us</h1>\n\n<!-- ✅ Proper hierarchy -->\n<h1>Blue Widgets - Premium Quality</h1>\n  <h2>Product Features</h2>\n    <h3>Durability</h3>\n    <h3>Design</h3>\n  <h2>Customer Reviews</h2>\n  <h2>Pricing</h2>\n```\n\n**Heading guidelines:**\n- Single `<h1>` per page (the main topic)\n- Logical hierarchy (don't skip levels)\n- Include keywords naturally\n- Descriptive, not generic\n\n### Image SEO\n\n```html\n<!-- ❌ Poor image SEO -->\n<img src=\"IMG_12345.jpg\">\n\n<!-- ✅ Optimized image -->\n<img src=\"blue-widget-product-photo.webp\"\n     alt=\"Blue widget with chrome finish, side view showing control panel\"\n     width=\"800\"\n     height=\"600\"\n     loading=\"lazy\">\n```\n\n**Image guidelines:**\n- Descriptive filenames with keywords\n- Alt text describes the image content\n- Compressed and properly sized\n- WebP/AVIF with fallbacks\n- Lazy load below-fold images\n\n### Internal linking\n\n```html\n<!-- ❌ Non-descriptive -->\n<a href=\"/products\">Click here</a>\n<a href=\"/widgets\">Read more</a>\n\n<!-- ✅ Descriptive anchor text -->\n<a href=\"/products/blue-widgets\">Browse our blue widget collection</a>\n<a href=\"/guides/widget-maintenance\">Learn how to maintain your widgets</a>\n```\n\n**Linking guidelines:**\n- Descriptive anchor text with keywords\n- Link to relevant internal pages\n- Reasonable number of links per page\n- Fix broken links promptly\n- Use breadcrumbs for hierarchy\n\n---\n\n## Structured data (JSON-LD)\n\n### Organization\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Organization\",\n  \"name\": \"Example Company\",\n  \"url\": \"https://example.com\",\n  \"logo\": \"https://example.com/logo.png\",\n  \"sameAs\": [\n    \"https://twitter.com/example\",\n    \"https://linkedin.com/company/example\"\n  ],\n  \"contactPoint\": {\n    \"@type\": \"ContactPoint\",\n    \"telephone\": \"+1-555-123-4567\",\n    \"contactType\": \"customer service\"\n  }\n}\n</script>\n```\n\n### Article\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Article\",\n  \"headline\": \"How to Choose the Right Widget\",\n  \"description\": \"Complete guide to selecting widgets for your needs.\",\n  \"image\": \"https://example.com/article-image.jpg\",\n  \"author\": {\n    \"@type\": \"Person\",\n    \"name\": \"Jane Smith\",\n    \"url\": \"https://example.com/authors/jane-smith\"\n  },\n  \"publisher\": {\n    \"@type\": \"Organization\",\n    \"name\": \"Example Blog\",\n    \"logo\": {\n      \"@type\": \"ImageObject\",\n      \"url\": \"https://example.com/logo.png\"\n    }\n  },\n  \"datePublished\": \"2024-01-15\",\n  \"dateModified\": \"2024-01-20\"\n}\n</script>\n```\n\n### Product\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Product\",\n  \"name\": \"Blue Widget Pro\",\n  \"image\": \"https://example.com/blue-widget.jpg\",\n  \"description\": \"Premium blue widget with advanced features.\",\n  \"brand\": {\n    \"@type\": \"Brand\",\n    \"name\": \"WidgetCo\"\n  },\n  \"offers\": {\n    \"@type\": \"Offer\",\n    \"price\": \"49.99\",\n    \"priceCurrency\": \"USD\",\n    \"availability\": \"https://schema.org/InStock\",\n    \"url\": \"https://example.com/products/blue-widget\"\n  },\n  \"aggregateRating\": {\n    \"@type\": \"AggregateRating\",\n    \"ratingValue\": \"4.8\",\n    \"reviewCount\": \"1250\"\n  }\n}\n</script>\n```\n\n### FAQ\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"FAQPage\",\n  \"mainEntity\": [\n    {\n      \"@type\": \"Question\",\n      \"name\": \"What colors are available?\",\n      \"acceptedAnswer\": {\n        \"@type\": \"Answer\",\n        \"text\": \"Our widgets come in blue, red, and green.\"\n      }\n    },\n    {\n      \"@type\": \"Question\",\n      \"name\": \"What is the warranty?\",\n      \"acceptedAnswer\": {\n        \"@type\": \"Answer\",\n        \"text\": \"All widgets include a 2-year warranty.\"\n      }\n    }\n  ]\n}\n</script>\n```\n\n### Breadcrumbs\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"BreadcrumbList\",\n  \"itemListElement\": [\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 1,\n      \"name\": \"Home\",\n      \"item\": \"https://example.com\"\n    },\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 2,\n      \"name\": \"Products\",\n      \"item\": \"https://example.com/products\"\n    },\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 3,\n      \"name\": \"Blue Widgets\",\n      \"item\": \"https://example.com/products/blue-widgets\"\n    }\n  ]\n}\n</script>\n```\n\n### Validation\n\nTest structured data at:\n- [Google Rich Results Test](https://search.google.com/test/rich-results)\n- [Schema.org Validator](https://validator.schema.org/)\n\n---\n\n## Mobile SEO\n\n### Responsive design\n\n```html\n<!-- ❌ Not mobile-friendly -->\n<meta name=\"viewport\" content=\"width=1024\">\n\n<!-- ✅ Responsive viewport -->\n<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">\n```\n\n### Tap targets\n\n```css\n/* ❌ Too small for mobile */\n.small-link {\n  padding: 4px;\n  font-size: 12px;\n}\n\n/* ✅ Adequate tap target */\n.mobile-friendly-link {\n  padding: 12px;\n  font-size: 16px;\n  min-height: 48px;\n  min-width: 48px;\n}\n```\n\n### Font sizes\n\n```css\n/* ❌ Too small on mobile */\nbody {\n  font-size: 10px;\n}\n\n/* ✅ Readable without zooming */\nbody {\n  font-size: 16px;\n  line-height: 1.5;\n}\n```\n\n---\n\n## International SEO\n\n### Hreflang tags\n\n```html\n<!-- For multi-language sites -->\n<link rel=\"alternate\" hreflang=\"en\" href=\"https://example.com/page\">\n<link rel=\"alternate\" hreflang=\"es\" href=\"https://example.com/es/page\">\n<link rel=\"alternate\" hreflang=\"fr\" href=\"https://example.com/fr/page\">\n<link rel=\"alternate\" hreflang=\"x-default\" href=\"https://example.com/page\">\n```\n\n### Language declaration\n\n```html\n<html lang=\"en\">\n<!-- or -->\n<html lang=\"es-MX\">\n```\n\n---\n\n## SEO audit checklist\n\n### Critical\n- [ ] HTTPS enabled\n- [ ] robots.txt allows crawling\n- [ ] No `noindex` on important pages\n- [ ] Title tags present and unique\n- [ ] Single `<h1>` per page\n\n### High priority\n- [ ] Meta descriptions present\n- [ ] Sitemap submitted\n- [ ] Canonical URLs set\n- [ ] Mobile-responsive\n- [ ] Core Web Vitals passing\n\n### Medium priority\n- [ ] Structured data implemented\n- [ ] Internal linking strategy\n- [ ] Image alt text\n- [ ] Descriptive URLs\n- [ ] Breadcrumb navigation\n\n### Ongoing\n- [ ] Fix crawl errors in Search Console\n- [ ] Update sitemap when content changes\n- [ ] Monitor ranking changes\n- [ ] Check for broken links\n- [ ] Review Search Console insights\n\n---\n\n## Tools\n\n| Tool | Use |\n|------|-----|\n| Google Search Console | Monitor indexing, fix issues |\n| Google PageSpeed Insights | Performance + Core Web Vitals |\n| Rich Results Test | Validate structured data |\n| Lighthouse | Full SEO audit |\n| Screaming Frog | Crawl analysis |\n\n## References\n\n- [Google Search Central](https://developers.google.com/search)\n- [Schema.org](https://schema.org/)\n- [Core Web Vitals](../core-web-vitals/SKILL.md)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n\n"
    },
    {
      "role": "user",
      "content": "```common/Question.js\nexport default class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n\n    const fieldset = document.createElement('fieldset');\n    fieldset.className = 'q';\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const config = document.createElement('div');\n    config.className = 'q-config';\n    if (this.preview) {\n      config.style.display = 'none';\n    }\n\n    const removeButton = document.createElement('button');\n    removeButton.type = 'button';\n    removeButton.className = 'q-remove';\n    removeButton.textContent = 'Remove';\n\n    removeButton.addEventListener('click', () => {\n      if (fieldset.parentNode) {\n        fieldset.parentNode.removeChild(fieldset);\n      }\n    });\n\n    config.appendChild(removeButton);\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(config);\n\n    this.root = fieldset;\n  }\n}\n``````common/Question.scss\n@import './config.scss';\n\n.q {\n  @include border-base;\n  padding: $space-1 $space-1-25;\n  margin-bottom: $space-1;\n  background-color: color-get(question-bg);\n}\n\n.q-title {\n  font-weight: 600;\n  font-size: $space-0-95;\n  margin-bottom: $space-0-5;\n}\n\n.q-body {\n  font-size: $space-0-9;\n  color: color-get(text-main);\n}\n\n.q-config {\n  margin-top: $space-0-5;\n  display: flex;\n  justify-content: flex-end;\n}\n\n.q-remove {\n  @include border-none;\n  @include border-rounded-full;\n  padding: $space-0-5 $space-1-2;\n  background-color: color-darken(button-add-bg, 5%);\n  color: color-get(text-main);\n  font-weight: 500;\n  font-size: $space-0-9;\n  cursor: pointer;\n  transition:\n    background-color 150ms ease,\n    transform 150ms ease,\n    box-shadow 150ms ease;\n  box-shadow: 0 2px 4px color-get(shadow-button-1);\n}\n\n.q-remove:hover {\n  background-color: color-darken(button-add-bg, 10%);\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px color-get(shadow-button-2);\n}\n\n.q-remove:active {\n  transform: translateY(0);\n  box-shadow: 0 1px 3px color-get(shadow-button-3);\n}\n``````common/SurveyDesign.js\nimport Question from './Question.js';\n\nexport default class SurveyDesign {\n  constructor(formSelector, title) {\n    this.formSelector = formSelector;\n    this.title = title;\n    this.form = document.querySelector(this.formSelector);\n\n    if (!this.form) {\n      throw new Error(`Form not found for selector: ${this.formSelector}`);\n    }\n\n    this.counter = 1;\n\n    const controls = document.createElement('div');\n    controls.className = 'survey-controls';\n\n    const addButton = document.createElement('button');\n    addButton.type = 'button';\n    addButton.className = 'add-question';\n    addButton.textContent = 'Add Question';\n\n    const saveButton = document.createElement('button');\n    saveButton.type = 'button';\n    saveButton.className = 'save';\n    saveButton.textContent = 'Save';\n\n    const previewButton = document.createElement('button');\n    previewButton.type = 'button';\n    previewButton.className = 'preview';\n    previewButton.textContent = 'Preview';\n\n    controls.appendChild(addButton);\n    controls.appendChild(saveButton);\n    controls.appendChild(previewButton);\n\n    this.form.parentNode.insertBefore(controls, this.form);\n\n    addButton.addEventListener('click', () => {\n      const questionTitle = `Question ${this.counter}`;\n      const name = `q-${Date.now()}-${this.counter}`;\n      this.counter += 1;\n\n      const q = new Question(questionTitle, name, false);\n      this.prependQuestion(q);\n    });\n\n    saveButton.addEventListener('click', () => {\n      const data = this.collectSurveyData();\n      try {\n        localStorage.data = JSON.stringify(data);\n      } catch (e) {\n        console.error('Failed to save survey data', e);\n      }\n    });\n\n    previewButton.addEventListener('click', () => {\n      const data = this.collectSurveyData();\n      try {\n        localStorage.data = JSON.stringify(data);\n      } catch (e) {\n        console.error('Failed to save survey data before preview', e);\n      }\n      window.open('preview.html', '_blank');\n    });\n  }\n\n  collectSurveyData() {\n    const questions = [];\n    const questionNodes = this.form.querySelectorAll('.q');\n    questionNodes.forEach((fieldset) => {\n      const titleEl = fieldset.querySelector('.q-title');\n      const title = titleEl ? titleEl.textContent : '';\n      const name = fieldset.id || '';\n      questions.push({\n        className: 'Question',\n        title,\n        name\n      });\n    });\n\n    return {\n      title: this.title,\n      questions\n    };\n  }\n\n  prependQuestion(question) {\n    if (!question || !question.root) return;\n    this.form.prepend(question.root);\n  }\n\n  appendQuestion(question) {\n    if (!question || !question.root) return;\n    this.form.appendChild(question.root);\n  }\n}\n``````common/SurveyDesign.scss\n@import './config.scss';\n\n.add-question {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  margin: $space-2-auto-0;\n  padding: $space-0-5 $space-1-2;\n  background-color: color-get(button-add-bg);\n  color: color-get(text-main);\n  font-weight: 500;\n  font-size: $space-0-9;\n  @include border-none;\n  @include border-rounded-full;\n  cursor: pointer;\n  transition:\n    background-color 150ms ease,\n    transform 150ms ease,\n    box-shadow 150ms ease;\n  box-shadow: 0 2px 4px color-get(shadow-button-1);\n  display: block;\n}\n\n.add-question:hover {\n  background-color: color-get(button-add-bg-hover);\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px color-get(shadow-button-2);\n}\n\n.add-question:active {\n  transform: translateY(0);\n  box-shadow: 0 1px 3px color-get(shadow-button-3);\n}\n``````common/SurveyPreview.js\nimport Question from './Question.js';\n\nexport default class SurveyPreview {\n  constructor(formSelector, title) {\n    this.formSelector = formSelector;\n    this.title = title;\n    this.form = document.querySelector(this.formSelector);\n\n    if (!this.form) {\n      throw new Error(`Form not found for selector: ${this.formSelector}`);\n    }\n\n    this.loadFromStorage();\n  }\n\n  loadFromStorage() {\n    let data;\n    try {\n      data = localStorage.data ? JSON.parse(localStorage.data) : null;\n    } catch (e) {\n      console.error('Failed to parse survey data from localStorage', e);\n      data = null;\n    }\n\n    if (!data || !Array.isArray(data.questions)) {\n      return;\n    }\n\n    data.questions.forEach((qData) => {\n      const title = qData.title || '';\n      const name = qData.name || `q-${Date.now()}-${Math.random().toString(16).slice(2)}`;\n      const question = new Question(title, name, true);\n      this.appendQuestion(question);\n    });\n  }\n\n  prependQuestion(question) {\n    if (!question || !question.root) return;\n    this.form.prepend(question.root);\n  }\n\n  appendQuestion(question) {\n    if (!question || !question.root) return;\n    this.form.appendChild(question.root);\n  }\n}\n``````common/SurveyPreview.scss\n@import './config.scss';\n\n/* Currently no additional styles for SurveyPreview.\n   This file is included for potential future preview-specific styling. */\n``````common/config.scss\n$colors: (\n  body-bg: #f5f5f7,\n  text-main: #111827,\n  border-base: #e5e7eb,\n  form-bg: #ffffff,\n  question-bg: #f9fafb,\n  button-add-bg: #e5e7eb,\n  button-add-bg-hover: #d1d5db,\n  button-submit-from: #2563eb,\n  button-submit-to: #4f46e5,\n  button-submit-shadow: rgba(37, 99, 235, 0.35),\n  button-submit-shadow-hover: rgba(37, 99, 235, 0.4),\n  button-submit-shadow-active: rgba(30, 64, 175, 0.4),\n  shadow-strong-1: rgba(15, 23, 42, 0.15),\n  shadow-strong-2: rgba(15, 23, 42, 0.1),\n  shadow-button-1: rgba(15, 23, 42, 0.1),\n  shadow-button-2: rgba(15, 23, 42, 0.15),\n  shadow-button-3: rgba(15, 23, 42, 0.2)\n);\n\n@function color-get($key) {\n  @return map-get($colors, $key);\n}\n\n@function color-lighten($key, $amount) {\n  @return lighten(color-get($key), $amount);\n}\n\n@function color-darken($key, $amount) {\n  @return darken(color-get($key), $amount);\n}\n\n$space-1: 1rem;\n$space-1-25: 1.25rem;\n$space-1-4: 1.4rem;\n$space-1-5: 1.5rem;\n$space-2: 2rem;\n$space-2-4: 2.4rem;\n$space-4: 4rem;\n$space-0-5: 0.5rem;\n$space-0-6: 0.6rem;\n$space-0-75: 0.75rem;\n$space-0-9: 0.9rem;\n$space-0-95: 0.95rem;\n$space-1-2: 1.2rem;\n$space-2-auto-0: 2rem auto 0;\n\n@mixin border-base {\n  border: 1px solid color-get(border-base);\n  border-radius: 0.75rem;\n}\n\n@mixin border-rounded-full {\n  border-radius: 999px;\n}\n\n@mixin border-none {\n  border: none;\n}\n``````common.scss\n@import './common/config.scss';\n\nbody {\n  margin: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n  background-color: color-get(body-bg);\n  color: color-get(text-main);\n}\n\nform {\n  max-width: 480px;\n  margin: $space-4 auto;\n  padding: $space-2;\n  background-color: color-get(form-bg);\n  border-radius: 0.75rem;\n  box-shadow:\n    0 10px 15px -3px color-get(shadow-strong-1),\n    0 4px 6px -4px color-get(shadow-strong-2);\n  @include border-base;\n}\n\nbutton[type=\"submit\"] {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  padding: $space-0-6 $space-1-4;\n  background: linear-gradient(135deg, color-get(button-submit-from), color-get(button-submit-to));\n  color: color-get(form-bg);\n  font-weight: 600;\n  font-size: $space-0-95;\n  @include border-none;\n  @include border-rounded-full;\n  cursor: pointer;\n  box-shadow: 0 8px 16px color-get(button-submit-shadow);\n  transition:\n    transform 150ms ease,\n    box-shadow 150ms ease,\n    filter 150ms ease,\n    background-position 150ms ease;\n  background-size: 180% 180%;\n  background-position: 0% 50%;\n}\n\nbutton[type=\"submit\"]:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 12px 25px color-get(button-submit-shadow-hover);\n  background-position: 100% 50%;\n  filter: brightness(1.03);\n}\n\nbutton[type=\"submit\"]:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 10px color-get(button-submit-shadow-active);\n  filter: brightness(0.97);\n}\n\nbutton[type=\"submit\"]:focus-visible {\n  outline: 2px solid transparent;\n  outline-offset: 2px;\n  box-shadow:\n    0 0 0 1px color-get(form-bg),\n    0 0 0 4px rgba(59, 130, 246, 0.75);\n}\n\n@import './common/SurveyDesign.scss';\n@import './common/Question.scss';\n@import './common/SurveyPreview.scss';\n``````design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design</title>\n  <link rel=\"stylesheet\" href=\"common.css\">\n  <script type=\"module\" src=\"design.js\"></script>\n</head>\n<body>\n  <form></form>\n</body>\n</html>\n``````design.js\nimport './common.scss';\nimport SurveyDesign from './common/SurveyDesign.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  new SurveyDesign('form', 'Survey Design');\n});\n``````preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Preview</title>\n  <link rel=\"stylesheet\" href=\"common.css\">\n  <script type=\"module\" src=\"preview.js\"></script>\n</head>\n<body>\n  <form action=\"submit\">\n    <button type=\"submit\">Submit</button>\n  </form>\n</body>\n</html>\n``````preview.js\nimport './common.scss';\nimport SurveyPreview from './common/SurveyPreview.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  new SurveyPreview('form', 'Survey Preview');\n});\n```Class SingleSelectionQuestion (file 'common/SingleSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), options (string array). Use radio as selection control whose value is the options index. Options are rendered in '.q-body'. Add a button (class 'add-single') in 'common/SurveyDesign.js', and click it to create a SingleSelectionQuestion (random title, unique name, 3 random options) whose root is prepended to the form. Click config panel button (class 'add-option') to add an option. In design page each option row (class 'option') in '.q-body', user can click button (class 'remove-option') to remove an option, click option text (class 'option-text') to edit it (contenteditable=true) in place. Save styles to 'common/SingleSelectionQuestion.scss' imported by 'common.scss'. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```javascript
common/Question.js
export default class Question {
  constructor(title, name, preview = false) {
    this.title = title;
    this.name = name;
    this.preview = preview;

    const fieldset = document.createElement('fieldset');
    fieldset.className = 'q';
    fieldset.id = this.name;

    const legend = document.createElement('legend');
    legend.className = 'q-title';
    legend.textContent = this.title;

    if (!this.preview) {
      legend.contentEditable = 'true';
    }

    const body = document.createElement('div');
    body.className = 'q-body';

    const config = document.createElement('div');
    config.className = 'q-config';
    if (this.preview) {
      config.style.display = 'none';
    }

    const removeButton = document.createElement('button');
    removeButton.type = 'button';
    removeButton.className = 'q-remove';
    removeButton.textContent = 'Remove';

    removeButton.addEventListener('click', () => {
      if (fieldset.parentNode) {
        fieldset.parentNode.removeChild(fieldset);
      }
    });

    config.appendChild(removeButton);

    fieldset.appendChild(legend);
    fieldset.appendChild(body);
    fieldset.appendChild(config);

    this.root = fieldset;
    this.body = body;
    this.config = config;
  }
}
```
# task-6 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: seo\ndescription: Optimize for search engine visibility and ranking. Use when asked to \"improve SEO\", \"optimize for search\", \"fix meta tags\", \"add structured data\", \"sitemap optimization\", or \"search engine optimization\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.0\"\n---\n\n# SEO optimization\n\nSearch engine optimization based on Lighthouse SEO audits and Google Search guidelines. Focus on technical SEO, on-page optimization, and structured data.\n\n## SEO fundamentals\n\nSearch ranking factors (approximate influence):\n\n| Factor | Influence | This Skill |\n|--------|-----------|------------|\n| Content quality & relevance | ~40% | Partial (structure) |\n| Backlinks & authority | ~25% | ✗ |\n| Technical SEO | ~15% | ✓ |\n| Page experience (Core Web Vitals) | ~10% | See [Core Web Vitals](../core-web-vitals/SKILL.md) |\n| On-page SEO | ~10% | ✓ |\n\n---\n\n## Technical SEO\n\n### Crawlability\n\n**robots.txt:**\n```text\n# /robots.txt\nUser-agent: *\nAllow: /\n\n# Block admin/private areas\nDisallow: /admin/\nDisallow: /api/\nDisallow: /private/\n\n# Don't block resources needed for rendering\n# ❌ Disallow: /static/\n\nSitemap: https://example.com/sitemap.xml\n```\n\n**Meta robots:**\n```html\n<!-- Default: indexable, followable -->\n<meta name=\"robots\" content=\"index, follow\">\n\n<!-- Noindex specific pages -->\n<meta name=\"robots\" content=\"noindex, nofollow\">\n\n<!-- Indexable but don't follow links -->\n<meta name=\"robots\" content=\"index, nofollow\">\n\n<!-- Control snippets -->\n<meta name=\"robots\" content=\"max-snippet:150, max-image-preview:large\">\n```\n\n**Canonical URLs:**\n```html\n<!-- Prevent duplicate content issues -->\n<link rel=\"canonical\" href=\"https://example.com/page\">\n\n<!-- Self-referencing canonical (recommended) -->\n<link rel=\"canonical\" href=\"https://example.com/current-page\">\n\n<!-- For paginated content -->\n<link rel=\"canonical\" href=\"https://example.com/products\">\n<!-- Or use rel=\"prev\" / rel=\"next\" for explicit pagination -->\n```\n\n### XML sitemap\n\n```xml\n<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<urlset xmlns=\"http://www.sitemaps.org/schemas/sitemap/0.9\">\n  <url>\n    <loc>https://example.com/</loc>\n    <lastmod>2024-01-15</lastmod>\n    <changefreq>daily</changefreq>\n    <priority>1.0</priority>\n  </url>\n  <url>\n    <loc>https://example.com/products</loc>\n    <lastmod>2024-01-14</lastmod>\n    <changefreq>weekly</changefreq>\n    <priority>0.8</priority>\n  </url>\n</urlset>\n```\n\n**Sitemap best practices:**\n- Maximum 50,000 URLs or 50MB per sitemap\n- Use sitemap index for larger sites\n- Include only canonical, indexable URLs\n- Update `lastmod` when content changes\n- Submit to Google Search Console\n\n### URL structure\n\n```\n✅ Good URLs:\nhttps://example.com/products/blue-widget\nhttps://example.com/blog/how-to-use-widgets\n\n❌ Poor URLs:\nhttps://example.com/p?id=12345\nhttps://example.com/products/item/category/subcategory/blue-widget-2024-sale-discount\n```\n\n**URL guidelines:**\n- Use hyphens, not underscores\n- Lowercase only\n- Keep short (< 75 characters)\n- Include target keywords naturally\n- Avoid parameters when possible\n- Use HTTPS always\n\n### HTTPS & security\n\n```html\n<!-- Ensure all resources use HTTPS -->\n<img src=\"https://example.com/image.jpg\">\n\n<!-- Not: -->\n<img src=\"http://example.com/image.jpg\">\n```\n\n**Security headers for SEO trust signals:**\n```\nStrict-Transport-Security: max-age=31536000; includeSubDomains\nX-Content-Type-Options: nosniff\nX-Frame-Options: DENY\n```\n\n---\n\n## On-page SEO\n\n### Title tags\n\n```html\n<!-- ❌ Missing or generic -->\n<title>Page</title>\n<title>Home</title>\n\n<!-- ✅ Descriptive with primary keyword -->\n<title>Blue Widgets for Sale | Premium Quality | Example Store</title>\n```\n\n**Title tag guidelines:**\n- 50-60 characters (Google truncates ~60)\n- Primary keyword near the beginning\n- Unique for every page\n- Brand name at end (unless homepage)\n- Action-oriented when appropriate\n\n### Meta descriptions\n\n```html\n<!-- ❌ Missing or duplicate -->\n<meta name=\"description\" content=\"\">\n\n<!-- ✅ Compelling and unique -->\n<meta name=\"description\" content=\"Shop premium blue widgets with free shipping. 30-day returns. Rated 4.9/5 by 10,000+ customers. Order today and save 20%.\">\n```\n\n**Meta description guidelines:**\n- 150-160 characters\n- Include primary keyword naturally\n- Compelling call-to-action\n- Unique for every page\n- Matches page content\n\n### Heading structure\n\n```html\n<!-- ❌ Poor structure -->\n<h2>Welcome to Our Store</h2>\n<h4>Products</h4>\n<h1>Contact Us</h1>\n\n<!-- ✅ Proper hierarchy -->\n<h1>Blue Widgets - Premium Quality</h1>\n  <h2>Product Features</h2>\n    <h3>Durability</h3>\n    <h3>Design</h3>\n  <h2>Customer Reviews</h2>\n  <h2>Pricing</h2>\n```\n\n**Heading guidelines:**\n- Single `<h1>` per page (the main topic)\n- Logical hierarchy (don't skip levels)\n- Include keywords naturally\n- Descriptive, not generic\n\n### Image SEO\n\n```html\n<!-- ❌ Poor image SEO -->\n<img src=\"IMG_12345.jpg\">\n\n<!-- ✅ Optimized image -->\n<img src=\"blue-widget-product-photo.webp\"\n     alt=\"Blue widget with chrome finish, side view showing control panel\"\n     width=\"800\"\n     height=\"600\"\n     loading=\"lazy\">\n```\n\n**Image guidelines:**\n- Descriptive filenames with keywords\n- Alt text describes the image content\n- Compressed and properly sized\n- WebP/AVIF with fallbacks\n- Lazy load below-fold images\n\n### Internal linking\n\n```html\n<!-- ❌ Non-descriptive -->\n<a href=\"/products\">Click here</a>\n<a href=\"/widgets\">Read more</a>\n\n<!-- ✅ Descriptive anchor text -->\n<a href=\"/products/blue-widgets\">Browse our blue widget collection</a>\n<a href=\"/guides/widget-maintenance\">Learn how to maintain your widgets</a>\n```\n\n**Linking guidelines:**\n- Descriptive anchor text with keywords\n- Link to relevant internal pages\n- Reasonable number of links per page\n- Fix broken links promptly\n- Use breadcrumbs for hierarchy\n\n---\n\n## Structured data (JSON-LD)\n\n### Organization\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Organization\",\n  \"name\": \"Example Company\",\n  \"url\": \"https://example.com\",\n  \"logo\": \"https://example.com/logo.png\",\n  \"sameAs\": [\n    \"https://twitter.com/example\",\n    \"https://linkedin.com/company/example\"\n  ],\n  \"contactPoint\": {\n    \"@type\": \"ContactPoint\",\n    \"telephone\": \"+1-555-123-4567\",\n    \"contactType\": \"customer service\"\n  }\n}\n</script>\n```\n\n### Article\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Article\",\n  \"headline\": \"How to Choose the Right Widget\",\n  \"description\": \"Complete guide to selecting widgets for your needs.\",\n  \"image\": \"https://example.com/article-image.jpg\",\n  \"author\": {\n    \"@type\": \"Person\",\n    \"name\": \"Jane Smith\",\n    \"url\": \"https://example.com/authors/jane-smith\"\n  },\n  \"publisher\": {\n    \"@type\": \"Organization\",\n    \"name\": \"Example Blog\",\n    \"logo\": {\n      \"@type\": \"ImageObject\",\n      \"url\": \"https://example.com/logo.png\"\n    }\n  },\n  \"datePublished\": \"2024-01-15\",\n  \"dateModified\": \"2024-01-20\"\n}\n</script>\n```\n\n### Product\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"Product\",\n  \"name\": \"Blue Widget Pro\",\n  \"image\": \"https://example.com/blue-widget.jpg\",\n  \"description\": \"Premium blue widget with advanced features.\",\n  \"brand\": {\n    \"@type\": \"Brand\",\n    \"name\": \"WidgetCo\"\n  },\n  \"offers\": {\n    \"@type\": \"Offer\",\n    \"price\": \"49.99\",\n    \"priceCurrency\": \"USD\",\n    \"availability\": \"https://schema.org/InStock\",\n    \"url\": \"https://example.com/products/blue-widget\"\n  },\n  \"aggregateRating\": {\n    \"@type\": \"AggregateRating\",\n    \"ratingValue\": \"4.8\",\n    \"reviewCount\": \"1250\"\n  }\n}\n</script>\n```\n\n### FAQ\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"FAQPage\",\n  \"mainEntity\": [\n    {\n      \"@type\": \"Question\",\n      \"name\": \"What colors are available?\",\n      \"acceptedAnswer\": {\n        \"@type\": \"Answer\",\n        \"text\": \"Our widgets come in blue, red, and green.\"\n      }\n    },\n    {\n      \"@type\": \"Question\",\n      \"name\": \"What is the warranty?\",\n      \"acceptedAnswer\": {\n        \"@type\": \"Answer\",\n        \"text\": \"All widgets include a 2-year warranty.\"\n      }\n    }\n  ]\n}\n</script>\n```\n\n### Breadcrumbs\n\n```html\n<script type=\"application/ld+json\">\n{\n  \"@context\": \"https://schema.org\",\n  \"@type\": \"BreadcrumbList\",\n  \"itemListElement\": [\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 1,\n      \"name\": \"Home\",\n      \"item\": \"https://example.com\"\n    },\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 2,\n      \"name\": \"Products\",\n      \"item\": \"https://example.com/products\"\n    },\n    {\n      \"@type\": \"ListItem\",\n      \"position\": 3,\n      \"name\": \"Blue Widgets\",\n      \"item\": \"https://example.com/products/blue-widgets\"\n    }\n  ]\n}\n</script>\n```\n\n### Validation\n\nTest structured data at:\n- [Google Rich Results Test](https://search.google.com/test/rich-results)\n- [Schema.org Validator](https://validator.schema.org/)\n\n---\n\n## Mobile SEO\n\n### Responsive design\n\n```html\n<!-- ❌ Not mobile-friendly -->\n<meta name=\"viewport\" content=\"width=1024\">\n\n<!-- ✅ Responsive viewport -->\n<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">\n```\n\n### Tap targets\n\n```css\n/* ❌ Too small for mobile */\n.small-link {\n  padding: 4px;\n  font-size: 12px;\n}\n\n/* ✅ Adequate tap target */\n.mobile-friendly-link {\n  padding: 12px;\n  font-size: 16px;\n  min-height: 48px;\n  min-width: 48px;\n}\n```\n\n### Font sizes\n\n```css\n/* ❌ Too small on mobile */\nbody {\n  font-size: 10px;\n}\n\n/* ✅ Readable without zooming */\nbody {\n  font-size: 16px;\n  line-height: 1.5;\n}\n```\n\n---\n\n## International SEO\n\n### Hreflang tags\n\n```html\n<!-- For multi-language sites -->\n<link rel=\"alternate\" hreflang=\"en\" href=\"https://example.com/page\">\n<link rel=\"alternate\" hreflang=\"es\" href=\"https://example.com/es/page\">\n<link rel=\"alternate\" hreflang=\"fr\" href=\"https://example.com/fr/page\">\n<link rel=\"alternate\" hreflang=\"x-default\" href=\"https://example.com/page\">\n```\n\n### Language declaration\n\n```html\n<html lang=\"en\">\n<!-- or -->\n<html lang=\"es-MX\">\n```\n\n---\n\n## SEO audit checklist\n\n### Critical\n- [ ] HTTPS enabled\n- [ ] robots.txt allows crawling\n- [ ] No `noindex` on important pages\n- [ ] Title tags present and unique\n- [ ] Single `<h1>` per page\n\n### High priority\n- [ ] Meta descriptions present\n- [ ] Sitemap submitted\n- [ ] Canonical URLs set\n- [ ] Mobile-responsive\n- [ ] Core Web Vitals passing\n\n### Medium priority\n- [ ] Structured data implemented\n- [ ] Internal linking strategy\n- [ ] Image alt text\n- [ ] Descriptive URLs\n- [ ] Breadcrumb navigation\n\n### Ongoing\n- [ ] Fix crawl errors in Search Console\n- [ ] Update sitemap when content changes\n- [ ] Monitor ranking changes\n- [ ] Check for broken links\n- [ ] Review Search Console insights\n\n---\n\n## Tools\n\n| Tool | Use |\n|------|-----|\n| Google Search Console | Monitor indexing, fix issues |\n| Google PageSpeed Insights | Performance + Core Web Vitals |\n| Rich Results Test | Validate structured data |\n| Lighthouse | Full SEO audit |\n| Screaming Frog | Crawl analysis |\n\n## References\n\n- [Google Search Central](https://developers.google.com/search)\n- [Schema.org](https://schema.org/)\n- [Core Web Vitals](../core-web-vitals/SKILL.md)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n\n"
    },
    {
      "role": "user",
      "content": "```common/Question.js\nexport default class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n\n    const fieldset = document.createElement('fieldset');\n    fieldset.className = 'q';\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const config = document.createElement('div');\n    config.className = 'q-config';\n    if (this.preview) {\n      config.style.display = 'none';\n    }\n\n    const removeButton = document.createElement('button');\n    removeButton.type = 'button';\n    removeButton.className = 'q-remove';\n    removeButton.textContent = 'Remove';\n\n    removeButton.addEventListener('click', () => {\n      if (fieldset.parentNode) {\n        fieldset.parentNode.removeChild(fieldset);\n      }\n    });\n\n    config.appendChild(removeButton);\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(config);\n\n    this.root = fieldset;\n    this.body = body;\n    this.config = config;\n  }\n}\n``````common/Question.scss\n@import './config.scss';\n\n.q {\n  @include border-base;\n  padding: $space-1 $space-1-25;\n  margin-bottom: $space-1;\n  background-color: color-get(question-bg);\n}\n\n.q-title {\n  font-weight: 600;\n  font-size: $space-0-95;\n  margin-bottom: $space-0-5;\n}\n\n.q-body {\n  font-size: $space-0-9;\n  color: color-get(text-main);\n}\n\n.q-config {\n  margin-top: $space-0-5;\n  display: flex;\n  justify-content: flex-end;\n}\n\n.q-remove {\n  @include border-none;\n  @include border-rounded-full;\n  padding: $space-0-5 $space-1-2;\n  background-color: color-darken(button-add-bg, 5%);\n  color: color-get(text-main);\n  font-weight: 500;\n  font-size: $space-0-9;\n  cursor: pointer;\n  transition:\n    background-color 150ms ease,\n    transform 150ms ease,\n    box-shadow 150ms ease;\n  box-shadow: 0 2px 4px color-get(shadow-button-1);\n}\n\n.q-remove:hover {\n  background-color: color-darken(button-add-bg, 10%);\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px color-get(shadow-button-2);\n}\n\n.q-remove:active {\n  transform: translateY(0);\n  box-shadow: 0 1px 3px color-get(shadow-button-3);\n}\n``````common/SurveyDesign.js\nimport Question from './Question.js';\n\nexport default class SurveyDesign {\n  constructor(formSelector, title) {\n    this.formSelector = formSelector;\n    this.title = title;\n    this.form = document.querySelector(this.formSelector);\n\n    if (!this.form) {\n      throw new Error(`Form not found for selector: ${this.formSelector}`);\n    }\n\n    this.counter = 1;\n\n    const controls = document.createElement('div');\n    controls.className = 'survey-controls';\n\n    const addButton = document.createElement('button');\n    addButton.type = 'button';\n    addButton.className = 'add-question';\n    addButton.textContent = 'Add Question';\n\n    const saveButton = document.createElement('button');\n    saveButton.type = 'button';\n    saveButton.className = 'save';\n    saveButton.textContent = 'Save';\n\n    const previewButton = document.createElement('button');\n    previewButton.type = 'button';\n    previewButton.className = 'preview';\n    previewButton.textContent = 'Preview';\n\n    controls.appendChild(addButton);\n    controls.appendChild(saveButton);\n    controls.appendChild(previewButton);\n\n    this.form.parentNode.insertBefore(controls, this.form);\n\n    addButton.addEventListener('click', () => {\n      const questionTitle = `Question ${this.counter}`;\n      const name = `q-${Date.now()}-${this.counter}`;\n      this.counter += 1;\n\n      const q = new Question(questionTitle, name, false);\n      this.prependQuestion(q);\n    });\n\n    saveButton.addEventListener('click', () => {\n      const data = this.collectSurveyData();\n      try {\n        localStorage.data = JSON.stringify(data);\n      } catch (e) {\n        console.error('Failed to save survey data', e);\n      }\n    });\n\n    previewButton.addEventListener('click', () => {\n      const data = this.collectSurveyData();\n      try {\n        localStorage.data = JSON.stringify(data);\n      } catch (e) {\n        console.error('Failed to save survey data before preview', e);\n      }\n      window.open('preview.html', '_blank');\n    });\n  }\n\n  collectSurveyData() {\n    const questions = [];\n    const questionNodes = this.form.querySelectorAll('.q');\n    questionNodes.forEach((fieldset) => {\n      const titleEl = fieldset.querySelector('.q-title');\n      const title = titleEl ? titleEl.textContent : '';\n      const name = fieldset.id || '';\n      questions.push({\n        className: 'Question',\n        title,\n        name\n      });\n    });\n\n    return {\n      title: this.title,\n      questions\n    };\n  }\n\n  prependQuestion(question) {\n    if (!question || !question.root) return;\n    this.form.prepend(question.root);\n  }\n\n  appendQuestion(question) {\n    if (!question || !question.root) return;\n    this.form.appendChild(question.root);\n  }\n}\n``````common/SurveyDesign.scss\n@import './config.scss';\n\n.add-question {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  margin: $space-2-auto-0;\n  padding: $space-0-5 $space-1-2;\n  background-color: color-get(button-add-bg);\n  color: color-get(text-main);\n  font-weight: 500;\n  font-size: $space-0-9;\n  @include border-none;\n  @include border-rounded-full;\n  cursor: pointer;\n  transition:\n    background-color 150ms ease,\n    transform 150ms ease,\n    box-shadow 150ms ease;\n  box-shadow: 0 2px 4px color-get(shadow-button-1);\n  display: block;\n}\n\n.add-question:hover {\n  background-color: color-get(button-add-bg-hover);\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px color-get(shadow-button-2);\n}\n\n.add-question:active {\n  transform: translateY(0);\n  box-shadow: 0 1px 3px color-get(shadow-button-3);\n}\n``````common/SurveyPreview.js\nimport Question from './Question.js';\n\nexport default class SurveyPreview {\n  constructor(formSelector, title) {\n    this.formSelector = formSelector;\n    this.title = title;\n    this.form = document.querySelector(this.formSelector);\n\n    if (!this.form) {\n      throw new Error(`Form not found for selector: ${this.formSelector}`);\n    }\n\n    this.loadFromStorage();\n  }\n\n  loadFromStorage() {\n    let data;\n    try {\n      data = localStorage.data ? JSON.parse(localStorage.data) : null;\n    } catch (e) {\n      console.error('Failed to parse survey data from localStorage', e);\n      data = null;\n    }\n\n    if (!data || !Array.isArray(data.questions)) {\n      return;\n    }\n\n    data.questions.forEach((qData) => {\n      const title = qData.title || '';\n      const name = qData.name || `q-${Date.now()}-${Math.random().toString(16).slice(2)}`;\n      const question = new Question(title, name, true);\n      this.appendQuestion(question);\n    });\n  }\n\n  prependQuestion(question) {\n    if (!question || !question.root) return;\n    this.form.prepend(question.root);\n  }\n\n  appendQuestion(question) {\n    if (!question || !question.root) return;\n    this.form.appendChild(question.root);\n  }\n}\n``````common/SurveyPreview.scss\n@import './config.scss';\n\n/* Currently no additional styles for SurveyPreview.\n   This file is included for potential future preview-specific styling. */\n``````common/config.scss\n$colors: (\n  body-bg: #f5f5f7,\n  text-main: #111827,\n  border-base: #e5e7eb,\n  form-bg: #ffffff,\n  question-bg: #f9fafb,\n  button-add-bg: #e5e7eb,\n  button-add-bg-hover: #d1d5db,\n  button-submit-from: #2563eb,\n  button-submit-to: #4f46e5,\n  button-submit-shadow: rgba(37, 99, 235, 0.35),\n  button-submit-shadow-hover: rgba(37, 99, 235, 0.4),\n  button-submit-shadow-active: rgba(30, 64, 175, 0.4),\n  shadow-strong-1: rgba(15, 23, 42, 0.15),\n  shadow-strong-2: rgba(15, 23, 42, 0.1),\n  shadow-button-1: rgba(15, 23, 42, 0.1),\n  shadow-button-2: rgba(15, 23, 42, 0.15),\n  shadow-button-3: rgba(15, 23, 42, 0.2)\n);\n\n@function color-get($key) {\n  @return map-get($colors, $key);\n}\n\n@function color-lighten($key, $amount) {\n  @return lighten(color-get($key), $amount);\n}\n\n@function color-darken($key, $amount) {\n  @return darken(color-get($key), $amount);\n}\n\n$space-1: 1rem;\n$space-1-25: 1.25rem;\n$space-1-4: 1.4rem;\n$space-1-5: 1.5rem;\n$space-2: 2rem;\n$space-2-4: 2.4rem;\n$space-4: 4rem;\n$space-0-5: 0.5rem;\n$space-0-6: 0.6rem;\n$space-0-75: 0.75rem;\n$space-0-9: 0.9rem;\n$space-0-95: 0.95rem;\n$space-1-2: 1.2rem;\n$space-2-auto-0: 2rem auto 0;\n\n@mixin border-base {\n  border: 1px solid color-get(border-base);\n  border-radius: 0.75rem;\n}\n\n@mixin border-rounded-full {\n  border-radius: 999px;\n}\n\n@mixin border-none {\n  border: none;\n}\n``````common.scss\n@import './common/config.scss';\n\nbody {\n  margin: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n  background-color: color-get(body-bg);\n  color: color-get(text-main);\n}\n\nform {\n  max-width: 480px;\n  margin: $space-4 auto;\n  padding: $space-2;\n  background-color: color-get(form-bg);\n  border-radius: 0.75rem;\n  box-shadow:\n    0 10px 15px -3px color-get(shadow-strong-1),\n    0 4px 6px -4px color-get(shadow-strong-2);\n  @include border-base;\n}\n\nbutton[type=\"submit\"] {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  padding: $space-0-6 $space-1-4;\n  background: linear-gradient(135deg, color-get(button-submit-from), color-get(button-submit-to));\n  color: color-get(form-bg);\n  font-weight: 600;\n  font-size: $space-0-95;\n  @include border-none;\n  @include border-rounded-full;\n  cursor: pointer;\n  box-shadow: 0 8px 16px color-get(button-submit-shadow);\n  transition:\n    transform 150ms ease,\n    box-shadow 150ms ease,\n    filter 150ms ease,\n    background-position 150ms ease;\n  background-size: 180% 180%;\n  background-position: 0% 50%;\n}\n\nbutton[type=\"submit\"]:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 12px 25px color-get(button-submit-shadow-hover);\n  background-position: 100% 50%;\n  filter: brightness(1.03);\n}\n\nbutton[type=\"submit\"]:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 10px color-get(button-submit-shadow-active);\n  filter: brightness(0.97);\n}\n\nbutton[type=\"submit\"]:focus-visible {\n  outline: 2px solid transparent;\n  outline-offset: 2px;\n  box-shadow:\n    0 0 0 1px color-get(form-bg),\n    0 0 0 4px rgba(59, 130, 246, 0.75);\n}\n\n@import './common/SurveyDesign.scss';\n@import './common/Question.scss';\n@import './common/SurveyPreview.scss';\n``````design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design</title>\n  <link rel=\"stylesheet\" href=\"common.css\">\n  <script type=\"module\" src=\"design.js\"></script>\n</head>\n<body>\n  <form></form>\n</body>\n</html>\n``````design.js\nimport './common.scss';\nimport SurveyDesign from './common/SurveyDesign.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  new SurveyDesign('form', 'Survey Design');\n});\n``````preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Preview</title>\n  <link rel=\"stylesheet\" href=\"common.css\">\n  <script type=\"module\" src=\"preview.js\"></script>\n</head>\n<body>\n  <form action=\"submit\">\n    <button type=\"submit\">Submit</button>\n  </form>\n</body>\n</html>\n``````preview.js\nimport './common.scss';\nimport SurveyPreview from './common/SurveyPreview.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  new SurveyPreview('form', 'Survey Preview');\n});\n```Class SingleSelectionQuestion (file 'common/SingleSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), options (string array). Use radio as selection control whose value is the options index. Options are rendered in '.q-body'. Add a button (class 'add-single') in 'common/SurveyDesign.js', and click it to create a SingleSelectionQuestion (random title, unique name, 3 random options) whose root is prepended to the form. Click config panel button (class 'add-option') to add an option. In design page each option row (class 'option') in '.q-body', user can click button (class 'remove-option') to remove an option, click option text (class 'option-text') to edit it (contenteditable=true) in place. Save styles to 'common/SingleSelectionQuestion.scss' imported by 'common.scss'. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Question.js,common/Question.scss,common/SurveyDesign.js,common/SurveyDesign.scss,common/SurveyPreview.js,common/SurveyPreview.scss,common/config.scss,common.scss,design.html,design.js,preview.html,preview.js for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/sass@0.0.1 test\n> npx @web-bench/test-util 6\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec \nRunning 23 tests using 9 workers\n  1) [chromium] › test/task-6.spec.js:20:1 › SingleSelectionQuestion file ──────────────────────────\n    Error: expect(received).toBeTruthy()\n    Received: false\n      20 | test('SingleSelectionQuestion file', async ({ page }) => {\n      21 |   const src = path.join(__dirname, '../src')\n    > 22 |   await expect(isExisted('common/SingleSelectionQuestion.js', src)).toBeTruthy()\n         |                                                                     ^\n      23 |   await expect(isExisted('common/SingleSelectionQuestion.scss', src)).toBeTruthy()\n      24 | })\n      25 |\n        at ./task-6.spec.js:22:69\n  2) [chromium] › test/task-6.spec.js:26:1 › SingleSelectionQuestion design to preview ─────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.click: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('.add-single')\n      26 | test('SingleSelectionQuestion design to preview', async ({ page: designPage, context }) => {\n      27 |   await designPage.goto('/design.html')\n    > 28 |   await designPage.locator('.add-single').click()\n         |                                           ^\n      29 |   await expect(designPage.locator('.q')).toHaveCount(1)\n      30 |   const title = (await designPage.locator('.q-title').textContent()) ?? `${+new Date()}`\n      31 |   await expect(designPage.locator('.option-text')).toHaveCount(3)\n        at ./task-6.spec.js:28:43\n    Error Context: test-results/task-6-SingleSelectionQuestion-design-to-preview-chromium/error-context.md\n  3) [chromium] › test/task-6.spec.js:51:1 › SingleSelectionQuestion preview submit ────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.click: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('.add-single')\n      51 | test('SingleSelectionQuestion preview submit', async ({ page: designPage, context }) => {\n      52 |   await designPage.goto('/design.html')\n    > 53 |   await designPage.locator('.add-single').click()\n         |                                           ^\n      54 |   const name = (await designPage.locator('.q').getAttribute('id')) ?? `${+new Date()}`\n      55 |\n      56 |   const previewPagePromise = context.waitForEvent('page')\n        at ./task-6.spec.js:53:43\n    Error Context: test-results/task-6-SingleSelectionQuestion-preview-submit-chromium/error-context.md\n  4) [chromium] › test/task-6.spec.js:67:1 › SingleSelectionQuestion edit design to preview ────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.click: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('.add-single')\n      67 | test('SingleSelectionQuestion edit design to preview', async ({ page: designPage, context }) => {\n      68 |   await designPage.goto('/design.html')\n    > 69 |   await designPage.locator('.add-single').click()\n         |                                           ^\n      70 |   await expect(designPage.locator('.option-text')).toHaveCount(3)\n      71 |   // remove option\n      72 |   await designPage.locator('.option').nth(1).hover()\n        at ./task-6.spec.js:69:43\n    Error Context: test-results/task-6-SingleSelectionQuestion-edit-design-to-preview-chromium/error-context.md\n  4 failed\n    [chromium] › test/task-6.spec.js:20:1 › SingleSelectionQuestion file ───────────────────────────\n    [chromium] › test/task-6.spec.js:26:1 › SingleSelectionQuestion design to preview ──────────────\n    [chromium] › test/task-6.spec.js:51:1 › SingleSelectionQuestion preview submit ─────────────────\n    [chromium] › test/task-6.spec.js:67:1 › SingleSelectionQuestion edit design to preview ─────────\n  19 passed (31.7s)"
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```javascript
/home/project/src/common/Question.js
export default class Question {
  constructor(title, name, preview = false) {
    this.title = title;
    this.name = name;
    this.preview = preview;

    const fieldset = document.createElement('fieldset');
    fieldset.className = 'q';
    fieldset.id = this.name;

    const legend = document.createElement('legend');
    legend.className = 'q-title';
    legend.textContent = this.title;

    if (!this.preview) {
      legend.contentEditable = 'true';
    }

    const body = document.createElement('div');
    body.className = 'q-body';

    const config = document.createElement('div');
    config.className = 'q-config';
    if (this.preview) {
      config.style.display = 'none';
    }

    const removeButton = document.createElement('button');
    removeButton.type = 'button';
    removeButton.className = 'q-remove';
    removeButton.textContent = 'Remove';

    removeButton.addEventListener('click', () => {
      if (fieldset.parentNode) {
        fieldset.parentNode.removeChild(fieldset);
      }
    });

    config.appendChild(removeButton);

    fieldset.appendChild(legend);
    fieldset.appendChild(body);
    fieldset.appendChild(config);

    this.root = fieldset;
    this.body = body;
    this.config = config;
  }
}

/home/project/src/common/Question.scss
@import './config.scss';

.q {
  @include border-base;
  padding: $space-1 $space-1-25;
  margin-bottom: $space-1;
  background-color: color-get(question-bg);
}

.q-title {
  font-weight: 600;
  font-size: $space-0-95;
  margin-bottom: $space-0-5;
}

.q-body {
  font-size: $space-0-9;
  color: color-get(text-main);
}

.q-config {
  margin-top: $space-0-5;
  display: flex;
  justify-content: flex-end;
}

.q-remove {
  @include border-none;
  @include border-rounded-full;
  padding: $space-0-5 $space-1-2;
  background-color: color-darken(button-add-bg, 5%);
  color: color-get(text-main);
  font-weight: 500;
  font-size: $space-0-9;
  cursor: pointer;
  transition:
    background-color 150ms ease,
    transform 150ms ease,
    box-shadow 150ms ease;
  box-shadow: 0 2px 4px color-get(shadow-button-1);
}

.q-remove:hover {
  background-color: color-darken(button-add-bg, 10%);
  transform: translateY(-1px);
  box-shadow: 0 4px 8px color-get(shadow-button-2);
}

.q-remove:active {
  transform: translateY(0);
  box-shadow: 0 1px 3px color-get(shadow-button-3);
}

/home/project/src/common/SingleSelectionQuestion.js
import Question from './Question.js';

export default class SingleSelectionQuestion extends Question {
  constructor(title, name, preview = false, options = []) {
    super(title, name, preview);
    this.options = Array.isArray(options) ? options.slice() : [];

    this.root.classList.add('single-selection');

    if (!this.preview) {
      const addOptionButton = document.createElement('button');
      addOptionButton.type = 'button';
      addOptionButton.className = 'add-option';
      addOptionButton.textContent = 'Add option';
      addOptionButton.addEventListener('click', () => {
        this.addOption(`Option ${this.options.length + 1}`);
      });
      this.config.insertBefore(addOptionButton, this.config.firstChild);
    }

    this.renderOptions();
  }

  clearBody() {
    while (this.body.firstChild) {
      this.body.removeChild(this.body.firstChild);
    }
  }

  renderOptions() {
    this.clearBody();
    this.options.forEach((optionText, index) => {
      const optionRow = document.createElement('div');
      optionRow.className = 'option';

      const label = document.createElement('label');
      label.className = 'option-label';

      const input = document.createElement('input');
      input.type = 'radio';
      input.name = this.name;
      input.value = String(index);

      const textSpan = document.createElement('span');
      textSpan.className = 'option-text';
      textSpan.textContent = optionText;

      if (!this.preview) {
        textSpan.contentEditable = 'true';
        textSpan.addEventListener('input', () => {
          this.options[index] = textSpan.textContent || '';
        });
      }

      label.appendChild(input);
      label.appendChild(textSpan);
      optionRow.appendChild(label);

      if (!this.preview) {
        const removeBtn = document.createElement('button');
        removeBtn.type = 'button';
        removeBtn.className = 'remove-option';
        removeBtn.textContent = '×';
        removeBtn.addEventListener('click', () => {
          this.removeOption(index);
        });
        optionRow.appendChild(removeBtn);
      }

      this.body.appendChild(optionRow);
    });
  }

  addOption(text) {
    this.options.push(text);
    this.renderOptions();
  }

  removeOption(index) {
    if (index < 0 || index >= this.options.length) return;
    this.options.splice(index, 1);
    this.renderOptions();
  }
}

/home/project/src/common/SingleSelectionQuestion.scss
@import './config.scss';

.single-selection {
  .q-body {
    margin-top: $space-0-5;
  }
}

.option {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: $space-0-5 0;
}

.option-label {
  display: inline-flex;
  align-items: center;
  gap: $space-0-5;
  flex: 1 1 auto;
}

.option-label input[type='radio'] {
  margin: 0;
}

.option-text {
  padding: 2px 4px;
  border-radius: 4px;
  min-width: 2rem;
}

.option-text[contenteditable='true'] {
  cursor: text;
}

.remove-option {
  @include border-none;
  @include border-rounded-full;
  padding: 0 $space-0-5;
  background-color: transparent;
  color: color-get(text-main);
  font-size: $space-0-9;
  cursor: pointer;
  opacity: 0.6;
  transition:
    opacity 150ms ease,
    background-color 150ms ease,
    transform 150ms ease;
}

.option:hover .remove-option {
  opacity: 1;
}

.remove-option:hover {
  background-color: color-get(button-add-bg-hover);
  transform: translateY(-1px);
}

.remove-option:active {
  transform: translateY(0);
}

/home/project/src/common/SurveyDesign.js
import Question from './Question.js';
import SingleSelectionQuestion from './SingleSelectionQuestion.js';

export default class SurveyDesign {
  constructor(formSelector, title) {
    this.formSelector = formSelector;
    this.title = title;
    this.form = document.querySelector(this.formSelector);

    if (!this.form) {
      throw new Error(`Form not found for selector: ${this.formSelector}`);
    }

    this.counter = 1;

    const controls = document.createElement('div');
    controls.className = 'survey-controls';

    const addButton = document.createElement('button');
    addButton.type = 'button';
    addButton.className = 'add-question';
    addButton.textContent = 'Add Question';

    const addSingleButton = document.createElement('button');
    addSingleButton.type = 'button';
    addSingleButton.className = 'add-single';
    addSingleButton.textContent = 'Add Single Selection';

    const saveButton = document.createElement('button');
    saveButton.type = 'button';
    saveButton.className = 'save';
    saveButton.textContent = 'Save';

    const previewButton = document.createElement('button');
    previewButton.type = 'button';
    previewButton.className = 'preview';
    previewButton.textContent = 'Preview';

    controls.appendChild(addButton);
    controls.appendChild(addSingleButton);
    controls.appendChild(saveButton);
    controls.appendChild(previewButton);

    this.form.parentNode.insertBefore(controls, this.form);

    addButton.addEventListener('click', () => {
      const questionTitle = `Question ${this.counter}`;
      const name = `q-${Date.now()}-${this.counter}`;
      this.counter += 1;

      const q = new Question(questionTitle, name, false);
      this.prependQuestion(q);
    });

    addSingleButton.addEventListener('click', () => {
      const questionTitle = `Single ${this.counter}`;
      const name = `single-${Date.now()}-${this.counter}`;
      this.counter += 1;

      const randomOptions = this.generateRandomOptions(3);
      const q = new SingleSelectionQuestion(questionTitle, name, false, randomOptions);
      this.prependQuestion(q);
    });

    saveButton.addEventListener('click', () => {
      const data = this.collectSurveyData();
      try {
        localStorage.data = JSON.stringify(data);
      } catch (e) {
        console.error('Failed to save survey data', e);
      }
    });

    previewButton.addEventListener('click', () => {
      const data = this.collectSurveyData();
      try {
        localStorage.data = JSON.stringify(data);
      } catch (e) {
        console.error('Failed to save survey data before preview', e);
      }
      window.open('preview.html', '_blank');
    });
  }

  generateRandomOptions(count) {
    const opts = [];
    for (let i = 0; i < count; i += 1) {
      opts.push(`Option ${i + 1}`);
    }
    return opts;
  }

  collectSurveyData() {
    const questions = [];
    const questionNodes = this.form.querySelectorAll('.q');
    questionNodes.forEach((fieldset) => {
      const titleEl = fieldset.querySelector('.q-title');
      const title = titleEl ? titleEl.textContent : '';
      const name = fieldset.id || '';
      const isSingle = fieldset.classList.contains('single-selection');
      const qData = {
        className: isSingle ? 'SingleSelectionQuestion' : 'Question',
        title,
        name
      };
      if (isSingle) {
        const options = [];
        const optionNodes = fieldset.querySelectorAll('.option-text');
        optionNodes.forEach((optEl) => {
          options.push(optEl.textContent || '');
        });
        qData.options = options;
      }
      questions.push(qData);
    });

    return {
      title: this.title,
      questions
    };
  }

  prependQuestion(question) {
    if (!question || !question.root) return;
    this.form.prepend(question.root);
  }

  appendQuestion(question) {
    if (!question || !question.root) return;
    this.form.appendChild(question.root);
  }
}

/home/project/src/common/SurveyDesign.scss
@import './config.scss';

.survey-controls {
  display: flex;
  gap: $space-0-5;
  max-width: 480px;
  margin: $space-4 auto 0;
}

.add-question {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  margin: 0;
  padding: $space-0-5 $space-1-2;
  background-color: color-get(button-add-bg);
  color: color-get(text-main);
  font-weight: 500;
  font-size: $space-0-9;
  @include border-none;
  @include border-rounded-full;
  cursor: pointer;
  transition:
    background-color 150ms ease,
    transform 150ms ease,
    box-shadow 150ms ease;
  box-shadow: 0 2px 4px color-get(shadow-button-1);
}

.add-question:hover {
  background-color: color-get(button-add-bg-hover);
  transform: translateY(-1px);
  box-shadow: 0 4px 8px color-get(shadow-button-2);
}

.add-question:active {
  transform: translateY(0);
  box-shadow: 0 1px 3px color-get(shadow-button-3);
}

.add-single {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  margin: 0;
  padding: $space-0-5 $space-1-2;
  background-color: color-get(button-add-bg);
  color: color-get(text-main);
  font-weight: 500;
  font-size: $space-0-9;
  @include border-none;
  @include border-rounded-full;
  cursor: pointer;
  transition:
    background-color 150ms ease,
    transform 150ms ease,
    box-shadow 150ms ease;
  box-shadow: 0 2px 4px color-get(shadow-button-1);
}

.add-single:hover {
  background-color: color-get(button-add-bg-hover);
  transform: translateY(-1px);
  box-shadow: 0 4px 8px color-get(shadow-button-2);
}

.add-single:active {
  transform: translateY(0);
  box-shadow: 0 1px 3px color-get(shadow-button-3);
}

/home/project/src/common/SurveyPreview.js
import Question from './Question.js';
import SingleSelectionQuestion from './SingleSelectionQuestion.js';

export default class SurveyPreview {
  constructor(formSelector, title) {
    this.formSelector = formSelector;
    this.title = title;
    this.form = document.querySelector(this.formSelector);

    if (!this.form) {
      throw new Error(`Form not found for selector: ${this.formSelector}`);
    }

    this.loadFromStorage();
  }

  loadFromStorage() {
    let data;
    try {
      data = localStorage.data ? JSON.parse(localStorage.data) : null;
    } catch (e) {
      console.error('Failed to parse survey data from localStorage', e);
      data = null;
    }

    if (!data || !Array.isArray(data.questions)) {
      return;
    }

    data.questions.forEach((qData) => {
      const title = qData.title || '';
      const name =
        qData.name || `q-${Date.now()}-${Math.random().toString(16).slice(2)}`;
      const className = qData.className || 'Question';
      let question;
      if (className === 'SingleSelectionQuestion') {
        const options = Array.isArray(qData.options) ? qData.options : [];
        question = new SingleSelectionQuestion(title, name, true, options);
      } else {
        question = new Question(title, name, true);
      }
      this.appendQuestion(question);
    });
  }

  prependQuestion(question) {
    if (!question || !question.root) return;
    this.form.prepend(question.root);
  }

  appendQuestion(question) {
    if (!question || !question.root) return;
    this.form.appendChild(question.root);
  }
}

/home/project/src/common/SurveyPreview.scss
@import './config.scss';

/* Currently no additional styles for SurveyPreview.
   This file is included for potential future preview-specific styling. */

/home/project/src/common/config.scss
$colors: (
  body-bg: #f5f5f7,
  text-main: #111827,
  border-base: #e5e7eb,
  form-bg: #ffffff,
  question-bg: #f9fafb,
  button-add-bg: #e5e7eb,
  button-add-bg-hover: #d1d5db,
  button-submit-from: #2563eb,
  button-submit-to: #4f46e5,
  button-submit-shadow: rgba(37, 99, 235, 0.35),
  button-submit-shadow-hover: rgba(37, 99, 235, 0.4),
  button-submit-shadow-active: rgba(30, 64, 175, 0.4),
  shadow-strong-1: rgba(15, 23, 42, 0.15),
  shadow-strong-2: rgba(15, 23, 42, 0.1),
  shadow-button-1: rgba(15, 23, 42, 0.1),
  shadow-button-2: rgba(15, 23, 42, 0.15),
  shadow-button-3: rgba(15, 23, 42, 0.2)
);

@function color-get($key) {
  @return map-get($colors, $key);
}

@function color-lighten($key, $amount) {
  @return lighten(color-get($key), $amount);
}

@function color-darken($key, $amount) {
  @return darken(color-get($key), $amount);
}

$space-1: 1rem;
$space-1-25: 1.25rem;
$space-1-4: 1.4rem;
$space-1-5: 1.5rem;
$space-2: 2rem;
$space-2-4: 2.4rem;
$space-4: 4rem;
$space-0-5: 0.5rem;
$space-0-6: 0.6rem;
$space-0-75: 0.75rem;
$space-0-9: 0.9rem;
$space-0-95: 0.95rem;
$space-1-2: 1.2rem;
$space-2-auto-0: 2rem auto 0;

@mixin border-base {
  border: 1px solid color-get(border-base);
  border-radius: 0.75rem;
}

@mixin border-rounded-full {
  border-radius: 999px;
}

@mixin border-none {
  border: none;
}

/home/project/src/common.scss
@import './common/config.scss';

body {
  margin: 0;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
  background-color: color-get(body-bg);
  color: color-get(text-main);
}

form {
  max-width: 480px;
  margin: $space-4 auto;
  padding: $space-2;
  background-color: color-get(form-bg);
  border-radius: 0.75rem;
  box-shadow:
    0 10px 15px -3px color-get(shadow-strong-1),
    0 4px 6px -4px color-get(shadow-strong-2);
  @include border-base;
}

button[type="submit"] {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  padding: $space-0-6 $space-1-4;
  background: linear-gradient(135deg, color-get(button-submit-from), color-get(button-submit-to));
  color: color-get(form-bg);
  font-weight: 600;
  font-size: $space-0-95;
  @include border-none;
  @include border-rounded-full;
  cursor: pointer;
  box-shadow: 0 8px 16px color-get(button-submit-shadow);
  transition:
    transform 150ms ease,
    box-shadow 150ms ease,
    filter 150ms ease,
    background-position 150ms ease;
  background-size: 180% 180%;
  background-position: 0% 50%;
}

button[type="submit"]:hover {
  transform: translateY(-1px);
  box-shadow: 0 12px 25px color-get(button-submit-shadow-hover);
  background-position: 100% 50%;
  filter: brightness(1.03);
}

button[type="submit"]:active {
  transform: translateY(0);
  box-shadow: 0 4px 10px color-get(button-submit-shadow-active);
  filter: brightness(0.97);
}

button[type="submit"]:focus-visible {
  outline: 2px solid transparent;
  outline-offset: 2px;
  box-shadow:
    0 0 0 1px color-get(form-bg),
    0 0 0 4px rgba(59, 130, 246, 0.75);
}

@import './common/SurveyDesign.scss';
@import './common/Question.scss';
@import './common/SurveyPreview.scss';
@import './common/SingleSelectionQuestion.scss';

/home/project/src/design.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Design</title>
  <link rel="stylesheet" href="common.css">
  <script type="module" src="design.js"></script>
</head>
<body>
  <form></form>
</body>
</html>

/home/project/src/design.js
import './common.scss';
import SurveyDesign from './common/SurveyDesign.js';

document.addEventListener('DOMContentLoaded', () => {
  new SurveyDesign('form', 'Survey Design');
});

/home/project/src/preview.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Preview</title>
  <link rel="stylesheet" href="common.css">
  <script type="module" src="preview.js"></script>
</head>
<body>
  <form action="submit">
    <button type="submit">Submit</button>
  </form>
</body>
</html>

/home/project/src/preview.js
import './common.scss';
import SurveyPreview from './common/SurveyPreview.js';

document.addEventListener('DOMContentLoaded', () => {
  new SurveyPreview('form', 'Survey Preview');
});
```
