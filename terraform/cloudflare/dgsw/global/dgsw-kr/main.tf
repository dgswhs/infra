resource "cloudflare_zone" "dgsw_kr" {
  account = {
    id = local.account_id
  }
  name = "dgsw.kr"
  type = "full"
}

resource "cloudflare_dns_record" "spot" {
  zone_id = cloudflare_zone.dgsw_kr.id
  name    = "spot.dgsw.kr"
  type    = "CNAME"
  content = "8c5a8e7a208d415d.vercel-dns-017.com"
  proxied = false
  ttl     = 1
}

resource "cloudflare_dns_record" "sunrise" {
  zone_id = cloudflare_zone.dgsw_kr.id
  name    = "sunrise.dgsw.kr"
  type    = "CNAME"
  content = "apah.site"
  proxied = false
  ttl     = 1
}

resource "cloudflare_dns_record" "new_year_2027" {
  zone_id = cloudflare_zone.dgsw_kr.id
  name    = "2027.dgsw.kr"
  type    = "CNAME"
  content = "apah.site"
  proxied = false
  ttl     = 1
}
