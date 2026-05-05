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
      "content": "Generate 2 pages with HTML/Stylus/JS (ES module) files. 'design.js' and 'common.styl' are used by 'design.html' containing an empty form. 'preview.js' and 'common.styl' are used by 'preview.html' containing a form (action 'submit') with a submit button. Do not add more elements to the forms.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: common.styl,design.html,design.js,preview.html,preview.js \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
</head>
<body>
  <form></form>

  <script type="module" src="design.js"></script>
</body>
</html>
```
```javascript
design.js
import './common.styl';

document.addEventListener('DOMContentLoaded', () => {
  const form = document.querySelector('form');
  if (form) {
    // Design page form initialization logic can be added here
  }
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
</head>
<body>
  <form action="submit">
    <button type="submit">Submit</button>
  </form>

  <script type="module" src="preview.js"></script>
</body>
</html>
```
```javascript
preview.js
import './common.styl';

document.addEventListener('DOMContentLoaded', () => {
  const form = document.querySelector('form');
  if (form) {
    form.addEventListener('submit', (event) => {
      event.preventDefault();
      // Preview page form submit handling logic can be added here
      console.log('Form submitted for preview');
    });
  }
});
```
```stylus
common.styl
body
  margin 0
  font-family Arial, sans-serif
  background #f5f5f5
  color #333

form
  margin 2rem
  padding 1rem
  background #fff
  border 1px solid #ddd
  border-radius 4px

button
  padding 0.5rem 1rem
  border none
  border-radius 4px
  background #007bff
  color #fff
  cursor pointer

button:hover
  background #0056b3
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
      "content": "```common.styl\nbody\n  margin 0\n  font-family Arial, sans-serif\n  background #f5f5f5\n  color #333\n\nform\n  margin 2rem\n  padding 1rem\n  background #fff\n  border 1px solid #ddd\n  border-radius 4px\n\nbutton\n  padding 0.5rem 1rem\n  border none\n  border-radius 4px\n  background #007bff\n  color #fff\n  cursor pointer\n\nbutton:hover\n  background #0056b3\n``````design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design</title>\n  <link rel=\"stylesheet\" href=\"common.css\">\n</head>\n<body>\n  <form></form>\n\n  <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>\n``````design.js\nimport './common.styl';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const form = document.querySelector('form');\n  if (form) {\n    // Design page form initialization logic can be added here\n  }\n});\n``````preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Preview</title>\n  <link rel=\"stylesheet\" href=\"common.css\">\n</head>\n<body>\n  <form action=\"submit\">\n    <button type=\"submit\">Submit</button>\n  </form>\n\n  <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>\n``````preview.js\nimport './common.styl';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const form = document.querySelector('form');\n  if (form) {\n    form.addEventListener('submit', (event) => {\n      event.preventDefault();\n      // Preview page form submit handling logic can be added here\n      console.log('Form submitted for preview');\n    });\n  }\n});\n```JS class Question constructor params are: title (string), name (string), preview (boolean, default false), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id is param 'name',) containing a title legend (class 'q-title') and a body container (class 'q-body'). Save codes as es-module file 'common/Question.js'. Add a button 'Add Question' (class 'add-question') in 'design.js', and click it to create a Question (random title and unique name) whose root is prepended to the form. Save styles to 'common/Question.styl' imported by 'common.styl'. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
export class Question {
  constructor(title, name, preview = false) {
    this.title = title;
    this.name = name;
    this.preview = preview;
    this.root = document.createElement('fieldset');
    this.root.className = 'q';
    this.root.id = this.name;

    const legend = document.createElement('legend');
    legend.className = 'q-title';
    legend.textContent = this.title;

    const body = document.createElement('div');
    body.className = 'q-body';

    this.root.appendChild(legend);
    this.root.appendChild(body);
  }
}
```
```stylus
common/Question.styl
.q
  margin 1rem 0
  padding 1rem
  border 1px solid #ccc
  border-radius 4px
  background #fafafa

.q-title
  font-weight bold
  margin-bottom 0.5rem

.q-body
  margin-top 0.5rem
```
```stylus
common.styl
@import './common/Question.styl'

body
  margin 0
  font-family Arial, sans-serif
  background #f5f5f5
  color #333

form
  margin 2rem
  padding 1rem
  background #fff
  border 1px solid #ddd
  border-radius 4px

button
  padding 0.5rem 1rem
  border none
  border-radius 4px
  background #007bff
  color #fff
  cursor pointer

button:hover
  background #0056b3
```
```html
design.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Design</title>
  <link rel="stylesheet" href="common.css">
</head>
<body>
  <form></form>

  <script type="module" src="design.js"></script>
</body>
</html>
```
```javascript
design.js
import './common.styl';
import { Question } from './common/Question.js';

document.addEventListener('DOMContentLoaded', () => {
  const form = document.querySelector('form');
  if (form) {
    const addButton = document.createElement('button');
    addButton.type = 'button';
    addButton.className = 'add-question';
    addButton.textContent = 'Add Question';
    form.parentNode.insertBefore(addButton, form);

    let counter = 0;

    addButton.addEventListener('click', () => {
      counter += 1;
      const title = `Question ${counter}`;
      const name = `q-${Date.now()}-${counter}`;
      const q = new Question(title, name);
      form.prepend(q.root);
    });
  }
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
</head>
<body>
  <form action="submit">
    <button type="submit">Submit</button>
  </form>

  <script type="module" src="preview.js"></script>
</body>
</html>
```
```javascript
preview.js
import './common.styl';

document.addEventListener('DOMContentLoaded', () => {
  const form = document.querySelector('form');
  if (form) {
    form.addEventListener('submit', (event) => {
      event.preventDefault();
      // Preview page form submit handling logic can be added here
      console.log('Form submitted for preview');
    });
  }
});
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
      "content": "```common/Question.js\nexport class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n    this.root = document.createElement('fieldset');\n    this.root.className = 'q';\n    this.root.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    this.root.appendChild(legend);\n    this.root.appendChild(body);\n  }\n}\n``````common/Question.styl\n.q\n  margin 1rem 0\n  padding 1rem\n  border 1px solid #ccc\n  border-radius 4px\n  background #fafafa\n\n.q-title\n  font-weight bold\n  margin-bottom 0.5rem\n\n.q-body\n  margin-top 0.5rem\n``````common.styl\n@import './common/Question.styl'\n\nbody\n  margin 0\n  font-family Arial, sans-serif\n  background #f5f5f5\n  color #333\n\nform\n  margin 2rem\n  padding 1rem\n  background #fff\n  border 1px solid #ddd\n  border-radius 4px\n\nbutton\n  padding 0.5rem 1rem\n  border none\n  border-radius 4px\n  background #007bff\n  color #fff\n  cursor pointer\n\nbutton:hover\n  background #0056b3\n``````design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design</title>\n  <link rel=\"stylesheet\" href=\"common.css\">\n</head>\n<body>\n  <form></form>\n\n  <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>\n``````design.js\nimport './common.styl';\nimport { Question } from './common/Question.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const form = document.querySelector('form');\n  if (form) {\n    const addButton = document.createElement('button');\n    addButton.type = 'button';\n    addButton.className = 'add-question';\n    addButton.textContent = 'Add Question';\n    form.parentNode.insertBefore(addButton, form);\n\n    let counter = 0;\n\n    addButton.addEventListener('click', () => {\n      counter += 1;\n      const title = `Question ${counter}`;\n      const name = `q-${Date.now()}-${counter}`;\n      const q = new Question(title, name);\n      form.prepend(q.root);\n    });\n  }\n});\n``````preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Preview</title>\n  <link rel=\"stylesheet\" href=\"common.css\">\n</head>\n<body>\n  <form action=\"submit\">\n    <button type=\"submit\">Submit</button>\n  </form>\n\n  <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>\n``````preview.js\nimport './common.styl';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const form = document.querySelector('form');\n  if (form) {\n    form.addEventListener('submit', (event) => {\n      event.preventDefault();\n      // Preview page form submit handling logic can be added here\n      console.log('Form submitted for preview');\n    });\n  }\n});\n```In design page, a Question title is clicked to edit (contenteditable=true) in place. In preview page, title can not be edited. Append 'Question.root' with a config panel (class 'q-config') containing a button (class 'q-remove') clicked to remove the question from the form. Config panel should be hidden in preview page. Extract all colors to stylus nested variable '$color', all padding/margin value to stylus variables (using computed value) and all border properties to mixins. Use stylus functions to handle similar colors, e.g. lighter or darker colors. Save these variables and mixins to 'common/config.styl' which should be imported by 'common.styl'. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
export class Question {
  constructor(title, name, preview = false) {
    this.title = title;
    this.name = name;
    this.preview = preview;
    this.root = document.createElement('fieldset');
    this.root.className = 'q';
    this.root.id = this.name;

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

    const removeButton = document.createElement('button');
    removeButton.type = 'button';
    removeButton.className = 'q-remove';
    removeButton.textContent = 'Remove';

    removeButton.addEventListener('click', () => {
      if (this.root && this.root.parentNode) {
        this.root.parentNode.removeChild(this.root);
      }
    });

    config.appendChild(removeButton);

    this.root.appendChild(legend);
    this.root.appendChild(body);
    this.root.appendChild(config);
  }
}
```
```stylus
common/config.styl
$color =
  base-background #f5f5f5
  text #333333
  border #cccccc
  border-alt darken(#cccccc, 10%)
  question-background lighten(#f5f5f5, 5%)
  button-primary #007bff
  button-primary-hover darken(#007bff, 10%)
  button-text #ffffff
  form-background #ffffff
  form-border #dddddd

$spacing =
  margin-body 0
  margin-form 2rem
  padding-form 1rem
  padding-question 1rem
  margin-question 1rem 0
  margin-q-title-bottom 0.5rem
  margin-q-body-top 0.5rem
  padding-button 0.5rem 1rem
  margin-q-config-top 0.5rem
  padding-q-config 0.5rem
  margin-preview-button-top 1rem

border-default()
  border 1px solid $color.border

border-form()
  border 1px solid $color.form-border

border-radius-default()
  border-radius 4px
```
```stylus
common/Question.styl
@import './config.styl'

.q
  margin $spacing.margin-question
  padding $spacing.padding-question
  border-default()
  border-radius-default()
  background $color.question-background

  .q-config
    margin-top $spacing.margin-q-config-top
    padding $spacing.padding-q-config
    display flex
    justify-content flex-end

    .q-remove
      padding $spacing.padding-button
      border none
      border-radius-default()
      background $color.button-primary
      color $color.button-text
      cursor pointer

      &:hover
        background $color.button-primary-hover

.q-title
  font-weight bold
  margin-bottom $spacing.margin-q-title-bottom

.q-body
  margin-top $spacing.margin-q-body-top
```
```stylus
common.styl
@import './common/config.styl'
@import './common/Question.styl'

body
  margin $spacing.margin-body
  font-family Arial, sans-serif
  background $color.base-background
  color $color.text

form
  margin $spacing.margin-form
  padding $spacing.padding-form
  background $color.form-background
  border-form()
  border-radius-default()

button
  padding $spacing.padding-button
  border none
  border-radius-default()
  background $color.button-primary
  color $color.button-text
  cursor pointer

button:hover
  background $color.button-primary-hover

.preview
  .q
    .q-config
      display none
```
```html
design.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Design</title>
  <link rel="stylesheet" href="common.css">
</head>
<body>
  <form></form>

  <script type="module" src="design.js"></script>
</body>
</html>
```
```javascript
design.js
import './common.styl';
import { Question } from './common/Question.js';

document.addEventListener('DOMContentLoaded', () => {
  const form = document.querySelector('form');
  if (form) {
    const addButton = document.createElement('button');
    addButton.type = 'button';
    addButton.className = 'add-question';
    addButton.textContent = 'Add Question';
    form.parentNode.insertBefore(addButton, form);

    let counter = 0;

    addButton.addEventListener('click', () => {
      counter += 1;
      const title = `Question ${counter}`;
      const name = `q-${Date.now()}-${counter}`;
      const q = new Question(title, name, false);
      form.prepend(q.root);
    });
  }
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
</head>
<body class="preview">
  <form action="submit">
    <button type="submit">Submit</button>
  </form>

  <script type="module" src="preview.js"></script>
</body>
</html>
```
```javascript
preview.js
import './common.styl';
import { Question } from './common/Question.js';

document.addEventListener('DOMContentLoaded', () => {
  const form = document.querySelector('form');
  if (form) {
    const q = new Question('Preview Question 1', 'preview-q-1', true);
    form.insertBefore(q.root, form.firstChild);

    form.addEventListener('submit', (event) => {
      event.preventDefault();
      console.log('Form submitted for preview');
    });
  }
});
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
      "content": "```common/Question.js\nexport class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n    this.root = document.createElement('fieldset');\n    this.root.className = 'q';\n    this.root.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const config = document.createElement('div');\n    config.className = 'q-config';\n\n    const removeButton = document.createElement('button');\n    removeButton.type = 'button';\n    removeButton.className = 'q-remove';\n    removeButton.textContent = 'Remove';\n\n    removeButton.addEventListener('click', () => {\n      if (this.root && this.root.parentNode) {\n        this.root.parentNode.removeChild(this.root);\n      }\n    });\n\n    config.appendChild(removeButton);\n\n    this.root.appendChild(legend);\n    this.root.appendChild(body);\n    this.root.appendChild(config);\n  }\n}\n``````common/Question.styl\n@import './config.styl'\n\n.q\n  margin $spacing.margin-question\n  padding $spacing.padding-question\n  border-default()\n  border-radius-default()\n  background $color.question-background\n\n  .q-config\n    margin-top $spacing.margin-q-config-top\n    padding $spacing.padding-q-config\n    display flex\n    justify-content flex-end\n\n    .q-remove\n      padding $spacing.padding-button\n      border none\n      border-radius-default()\n      background $color.button-primary\n      color $color.button-text\n      cursor pointer\n\n      &:hover\n        background $color.button-primary-hover\n\n.q-title\n  font-weight bold\n  margin-bottom $spacing.margin-q-title-bottom\n\n.q-body\n  margin-top $spacing.margin-q-body-top\n``````common/config.styl\n$color =\n  base-background #f5f5f5\n  text #333333\n  border #cccccc\n  border-alt darken(#cccccc, 10%)\n  question-background lighten(#f5f5f5, 5%)\n  button-primary #007bff\n  button-primary-hover darken(#007bff, 10%)\n  button-text #ffffff\n  form-background #ffffff\n  form-border #dddddd\n\n$spacing =\n  margin-body 0\n  margin-form 2rem\n  padding-form 1rem\n  padding-question 1rem\n  margin-question 1rem 0\n  margin-q-title-bottom 0.5rem\n  margin-q-body-top 0.5rem\n  padding-button 0.5rem 1rem\n  margin-q-config-top 0.5rem\n  padding-q-config 0.5rem\n  margin-preview-button-top 1rem\n\nborder-default()\n  border 1px solid $color.border\n\nborder-form()\n  border 1px solid $color.form-border\n\nborder-radius-default()\n  border-radius 4px\n``````common.styl\n@import './common/config.styl'\n@import './common/Question.styl'\n\nbody\n  margin $spacing.margin-body\n  font-family Arial, sans-serif\n  background $color.base-background\n  color $color.text\n\nform\n  margin $spacing.margin-form\n  padding $spacing.padding-form\n  background $color.form-background\n  border-form()\n  border-radius-default()\n\nbutton\n  padding $spacing.padding-button\n  border none\n  border-radius-default()\n  background $color.button-primary\n  color $color.button-text\n  cursor pointer\n\nbutton:hover\n  background $color.button-primary-hover\n\n.preview\n  .q\n    .q-config\n      display none\n``````design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design</title>\n  <link rel=\"stylesheet\" href=\"common.css\">\n</head>\n<body>\n  <form></form>\n\n  <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>\n``````design.js\nimport './common.styl';\nimport { Question } from './common/Question.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const form = document.querySelector('form');\n  if (form) {\n    const addButton = document.createElement('button');\n    addButton.type = 'button';\n    addButton.className = 'add-question';\n    addButton.textContent = 'Add Question';\n    form.parentNode.insertBefore(addButton, form);\n\n    let counter = 0;\n\n    addButton.addEventListener('click', () => {\n      counter += 1;\n      const title = `Question ${counter}`;\n      const name = `q-${Date.now()}-${counter}`;\n      const q = new Question(title, name, false);\n      form.prepend(q.root);\n    });\n  }\n});\n``````preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Preview</title>\n  <link rel=\"stylesheet\" href=\"common.css\">\n</head>\n<body class=\"preview\">\n  <form action=\"submit\">\n    <button type=\"submit\">Submit</button>\n  </form>\n\n  <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>\n``````preview.js\nimport './common.styl';\nimport { Question } from './common/Question.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const form = document.querySelector('form');\n  if (form) {\n    const q = new Question('Preview Question 1', 'preview-q-1', true);\n    form.insertBefore(q.root, form.firstChild);\n\n    form.addEventListener('submit', (event) => {\n      event.preventDefault();\n      console.log('Form submitted for preview');\n    });\n  }\n});\n```In design page, a Question title is clicked to edit (contenteditable=true) in place. In preview page, title can not be edited. Append 'Question.root' with a config panel (class 'q-config') containing a button (class 'q-remove') clicked to remove the question from the form. Config panel should be hidden in preview page. Extract all colors to stylus nested variable '$color', all padding/margin value to stylus variables (using computed value) and all border properties to mixins. Use stylus functions to handle similar colors, e.g. lighter or darker colors. Save these variables and mixins to 'common/config.styl' which should be imported by 'common.styl'. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Question.js,common/Question.styl,common/config.styl,common.styl,design.html,design.js,preview.html,preview.js for me. And always include filename with the absolute path in any code block you generate based on that file. \n\ncommon.css doesn't exist at build time, it will remain unchanged to be resolved at runtime\n✗ Build failed in 58ms\nerror during build:\n[vite:css] [stylus] ./common/Question.styl:4:19\n   1| @import './config.styl'\n   2| \n   3| .q\n   4|   margin $spacing.margin-question\n------------------------^\n   5|   padding $spacing.padding-question\n   6|   border-default()\n   7|   border-radius-default()\n\n$spacing has no property .margin-question\n    at \".q\" (./common/Question.styl:4:1)\n\nfile: ./common.styl\nError: ./common/Question.styl:4:19\n   1| @import './config.styl'\n   2| \n   3| .q\n   4|   margin $spacing.margin-question\n------------------------^\n   5|   padding $spacing.padding-question\n   6|   border-default()\n   7|   border-radius-default()\n\n$spacing has no property .margin-question\n    at \".q\" (./common/Question.styl:4:1)\n\n    at Evaluator.visitMember (./common/temp/node_modules/.pnpm/stylus@0.64.0/node_modules/stylus/lib/visitor/evaluator.js:345:13)\n    at Evaluator.visit (./common/temp/node_modules/.pnpm/stylus@0.64.0/node_modules/stylus/lib/visitor/index.js:29:42)\n    at Evaluator.visit (./common/temp/node_modules/.pnpm/stylus@0.64.0/node_modules/stylus/lib/visitor/evaluator.js:154:20)\n    at Evaluator.visitExpression (./common/temp/node_modules/.pnpm/stylus@0.64.0/node_modules/stylus/lib/visitor/evaluator.js:638:28)\n    at Evaluator.visit (./common/temp/node_modules/.pnpm/stylus@0.64.0/node_modules/stylus/lib/visitor/index.js:29:42)\n    at Evaluator.visit (./common/temp/node_modules/.pnpm/stylus@0.64.0/node_modules/stylus/lib/visitor/evaluator.js:154:20)\n    at Evaluator.visitExpression (./common/temp/node_modules/.pnpm/stylus@0.64.0/node_modules/stylus/lib/visitor/evaluator.js:638:28)\n    at Evaluator.visit (./common/temp/node_modules/.pnpm/stylus@0.64.0/node_modules/stylus/lib/visitor/index.js:29:42)\n    at Evaluator.visit (./common/temp/node_modules/.pnpm/stylus@0.64.0/node_modules/stylus/lib/visitor/evaluator.js:154:20)\n    at Evaluator.visitProperty (./common/temp/node_modules/.pnpm/stylus@0.64.0/node_modules/stylus/lib/visitor/evaluator.js:683:24)\n"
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
/common/Question.js
export class Question {
  constructor(title, name, preview = false) {
    this.title = title;
    this.name = name;
    this.preview = preview;
    this.root = document.createElement('fieldset');
    this.root.className = 'q';
    this.root.id = this.name;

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

    const removeButton = document.createElement('button');
    removeButton.type = 'button';
    removeButton.className = 'q-remove';
    removeButton.textContent = 'Remove';

    removeButton.addEventListener('click', () => {
      if (this.root && this.root.parentNode) {
        this.root.parentNode.removeChild(this.root);
      }
    });

    config.appendChild(removeButton);

    this.root.appendChild(legend);
    this.root.appendChild(body);
    this.root.appendChild(config);
  }
}
```
```stylus
/common/Question.styl
@import './config.styl'

.q
  margin $spacing.margin-question
  padding $spacing.padding-question
  border-default()
  border-radius-default()
  background $color.question-background

  .q-config
    margin-top $spacing.margin-q-config-top
    padding $spacing.padding-q-config
    display flex
    justify-content flex-end

    .q-remove
      padding $spacing.padding-button
      border none
      border-radius-default()
      background $color.button-primary
      color $color.button-text
      cursor pointer

      &:hover
        background $color.button-primary-hover

.q-title
  font-weight bold
  margin-bottom $spacing.margin-q-title-bottom

.q-body
  margin-top $spacing.margin-q-body-top
```
```stylus
/common/config.styl
$color-base-background = #f5f5f5
$color-text = #333333
$color-border = #cccccc

$color =
  base-background $color-base-background
  text $color-text
  border $color-border
  border-alt darken($color-border, 10%)
  question-background lighten($color-base-background, 5%)
  button-primary #007bff
  button-primary-hover darken(#007bff, 10%)
  button-text #ffffff
  form-background #ffffff
  form-border #dddddd

$spacing-margin-base = 1rem
$spacing-padding-base = 1rem
$spacing-margin-small = 0.5rem
$spacing-padding-small = 0.5rem

$spacing =
  margin-body 0
  margin-form $spacing-margin-base * 2
  padding-form $spacing-padding-base
  padding-question $spacing-padding-base
  margin-question $spacing-margin-base 0
  margin-q-title-bottom $spacing-margin-small
  margin-q-body-top $spacing-margin-small
  padding-button $spacing-padding-small $spacing-padding-base
  margin-q-config-top $spacing-margin-small
  padding-q-config $spacing-padding-small
  margin-preview-button-top $spacing-margin-base

border-default()
  border 1px solid $color.border

border-form()
  border 1px solid $color.form-border

border-radius-default()
  border-radius 4px
```
```stylus
/common.styl
@import './common/config.styl'
@import './common/Question.styl'

body
  margin $spacing.margin-body
  font-family Arial, sans-serif
  background $color.base-background
  color $color.text

form
  margin $spacing.margin-form
  padding $spacing.padding-form
  background $color.form-background
  border-form()
  border-radius-default()

button
  padding $spacing.padding-button
  border none
  border-radius-default()
  background $color.button-primary
  color $color.button-text
  cursor pointer

button:hover
  background $color.button-primary-hover

.preview
  .q
    .q-config
      display none
```
```html
/design.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Design</title>
  <link rel="stylesheet" href="common.css">
</head>
<body>
  <form></form>

  <script type="module" src="design.js"></script>
</body>
</html>
```
```javascript
/design.js
import './common.styl';
import { Question } from './common/Question.js';

document.addEventListener('DOMContentLoaded', () => {
  const form = document.querySelector('form');
  if (form) {
    const addButton = document.createElement('button');
    addButton.type = 'button';
    addButton.className = 'add-question';
    addButton.textContent = 'Add Question';
    form.parentNode.insertBefore(addButton, form);

    let counter = 0;

    addButton.addEventListener('click', () => {
      counter += 1;
      const title = `Question ${counter}`;
      const name = `q-${Date.now()}-${counter}`;
      const q = new Question(title, name, false);
      form.prepend(q.root);
    });
  }
});
```
```html
/preview.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Preview</title>
  <link rel="stylesheet" href="common.css">
</head>
<body class="preview">
  <form action="submit">
    <button type="submit">Submit</button>
  </form>

  <script type="module" src="preview.js"></script>
</body>
</html>
```
```javascript
/preview.js
import './common.styl';
import { Question } from './common/Question.js';

document.addEventListener('DOMContentLoaded', () => {
  const form = document.querySelector('form');
  if (form) {
    const q = new Question('Preview Question 1', 'preview-q-1', true);
    form.insertBefore(q.root, form.firstChild);

    form.addEventListener('submit', (event) => {
      event.preventDefault();
      console.log('Form submitted for preview');
    });
  }
});
```
