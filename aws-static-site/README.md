# Static Website Hosting on Amazon S3

Hosts a static site (HTML/CSS/JS) directly from an S3 bucket — no server
required. Good fit for portfolios, docs sites, and landing pages that
don't need server-side logic.

## What's happening

1. Create a bucket (name must be globally unique).
2. Upload site files (`index.html`, `error.html`, plus assets).
3. Turn on static website hosting on the bucket, pointing at the index
   and error documents.
4. Allow public read access to the objects (via a bucket policy) — S3
   static hosting is inherently public unless it's fronted by
   CloudFront with Origin Access Control.

For a custom domain and HTTPS, put CloudFront in front of the bucket and
manage DNS with Route 53 — not required for a quick lab, but worth doing
before pointing a real domain at it.

## Option A — CLI script

```bash
export BUCKET_NAME="your-unique-bucket-name"
./deploy.sh
```

`deploy.sh`:
- creates the bucket
- disables "block public access" for the bucket (required for public
  static hosting)
- uploads `site/index.html` and `site/error.html`
- applies `bucket-policy.json` (public `GetObject`)
- enables static website hosting with `index.html` / `error.html`
- prints the website endpoint URL

## Option B — CloudFormation

```bash
aws cloudformation deploy \
  --template-file cloudformation.yaml \
  --stack-name static-site-lab \
  --parameter-overrides BucketName=your-unique-bucket-name
```

Then upload your site files with:

```bash
aws s3 sync ./site s3://your-unique-bucket-name
```

## Gotcha

The document root file **must** be named `index.html` exactly — that's
what the hosting config looks for by default. `error.html` is served for
missing pages / non-200 responses.

## Cleanup

```bash
aws s3 rm s3://your-unique-bucket-name --recursive
aws s3 rb s3://your-unique-bucket-name
# or, if deployed via CloudFormation:
aws cloudformation delete-stack --stack-name static-site-lab
```
