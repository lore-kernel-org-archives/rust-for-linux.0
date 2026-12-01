Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120385;
	b=FjG+G/U6FyfiQtBZjiJyR92hgjwn+8HorsPPe+jA3Xf7MMqhsLpZ5WzvFmA5gJuGM1F1
	 Q8DRBcp0Gheqx+//SXum1UtcZSSF7paAek6fmT2ZtwAVFyo/x4vHz5iMffavMu18ifW1Y
	 N0nZrvx7DVwk6Ppg/zh4Rlh0iSewuIQ2iZqT6R81WmACvo1VjR2blAsgt4/REFQBdEZyZ
	 aI9/0SRkpIovvxFuHqa4XBMccQIGexCjpwK0wxKbZsj4mXQ5jeuqgmNijC61LXOdGqNOU
	 QFHVPcjNIqccjgaKnMgTOl53CbnhcnmG9Nn66W0likRxz9JcIJTAL8XPzqh927xHvnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=2LoEHZi4+2tq/aemTmGSrEYkDR+4FznBr4ZjBC6mgcA=;
	b=jXY2Pu8g+BJmgPuFS7XsEUy8av+toWd6YiiVeckAvnxn/l0jvsrqU3mloFsFLuwKcu4e
	 GW+N2ljELHAk7JQetpYOTKTFvHs9Iedl8v6qQOkCeGGLaME0Jt8e/Myvh14OvabWDdevY
	 /8rbWxg/19hvMgQCuSWvFZMvidVQUayVjvJCPv5H+7WBb2NF5esa6QWNtellTmvZAwT1Z
	 M38AEOgQicE+O4FQfjG+befSOHJiuAWGGdsadWi2J2XXc8q2yhYoQHRkigWmcYgCx1hyA
	 mPWKg4G50TwPVJKacFJOueYrwsQb+BdWFBpsRaf13eqdoD5rmKTNCQQQ4qlfVBRHIpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WziI2KpD;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50D7606A320
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 10:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D50D7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WziI2KpD
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-49090fde23aso6755106f8f.2
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 02:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796120383; x=1796725183; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2LoEHZi4+2tq/aemTmGSrEYkDR+4FznBr4ZjBC6mgcA=;
        b=WziI2KpDixrrfhB+E0p2Ux00/7Vl06GYq1hNLn3+q9U+z0+laTSBgppVd7CExFv2Bv
         3IIQKyo3g/BpUg9dn9siFSQI09Ad6+BbrvRHFZv6njmOPA9yLmnxJxfssC0XZOwstIUC
         Ua8fJOC1ExXX/AHhFhCBW3mylsQ/A6rWarnDsYLMR3paroH6pOXUoUbZbJfsPEG+nNUg
         0htRE5Kzux2pabG1rkcvUUy/b0yrXjAFzS5XR4Wh0AUvDqo5WnFj4KG8pZYDkv6ZsRr9
         mweWdBymBCseUjYJb5LnKeFcupBX3Wygy9+5VZ0/+MHxz6yR7vpBQpW4tEe/bG7jHti1
         bAFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796120383; x=1796725183;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2LoEHZi4+2tq/aemTmGSrEYkDR+4FznBr4ZjBC6mgcA=;
        b=X/GgzZc/kL5gQzeqt939KthLCdGTpK79N9LiS11WvA63e8peB6ew9uHVYtWdJyWQ00
         LywIcWfmjsKr9IsvgJ374z2ydGTavB43JXqb9KKX1KgctWhqLLkQECc1bkHSp0tIbdzv
         vl6w7XMbRvigTdqDt0iK6nZmLTNTjfwQTyR2SlWtQHzw5oOFIC48HlWbg0SJNa0BiSqD
         q3wJnck2dafj/PqjAQk4x1ta+rqlaoPDt4H4lqx1tMz7X/pEm62qtiITt1j19KRaUJv2
         4lzVjidAwsXFFTVTDwLOQ8rldce5JjDl3gqdb9nFbDdZos+yPK3khJMGfHYoNsCibOnZ
         Pd7A==
X-Forwarded-Encrypted: i=1; AL+hErECql43ikBEd9jLnDyj3QiCWfRo4AAQCnMrTqXI+NM0z18fU6CFi/Hcjk859ly9dh7enOEVf8L8u1lX3tqo3w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/H67hoxXnhqHwlXAGl1QjHTl/gPm2b34RHwaBPZ3Qee9VN6hmo
	NNz9giJmnsoeesbjQDKZk4KQGSPACr7y0A6kQpUAW5YG+OEZzkC2sy66RYCpBUEikvErVjDoOr5
	tnI8mCeq0xcOCfnalMA==
X-Received: from wmgp9.prod.google.com ([2002:a05:600c:2049:b0:4bb:5ea0:79c])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:e40b:b0:4bb:9a6c:8712 with SMTP id 5b1f17b1804b1-4bb9a6c8724mr448774785e9.12.1796120382585;
 Tue, 01 Dec 2026 02:19:42 -0800 (PST)
Date: Tue, 01 Dec 2026 10:19:27 +0000
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAC+fDmsC/x3MMQqAMAxA0atIZgNtBEGvIg5qoga1lRZFKN7d4
 viG/xNECSoR2iJBkFujepdhywKmdXCLoHI2kKHakrE4qmMJeB8D7t5v14mTNEwkY8VcQ+7OILM +/7Pr3/cDwg1tDWMAAAA=
X-Change-Id: 20261201-binder-vma-lookup-ce9d22eb3dd6
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=2072; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=mSgaEjrpP65jdqONUb+e32O78Um+hLQbAQUexq5wkXo=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrDp83mGd65tU3DgO/u5HQC+xWo5e8C8WhFO29U
 SyKK3JvmIqJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCaw6fNwAKCRAEWL7uWMY5
 RgZyD/9keyLL5y+l8qfZtV6NPlNt5rJdktXDkC+lcROwnIZyxikyw7IW2nGz1obnWMsuwe2ZpE2
 3M+R0bAmAkukbLxY+xekgA5vQIaP0mU4UTqirLG/O2Z5c3VVIQxb0No/mpItdU0o1S6XYJcUWg4
 J/ic6yArUYtpAKaZ9H3xSMMvD8mt61FKh8/XSxNv/P9c3Wk2U3ySGn3mqGPNFLlcd11+mkCedhi
 DqDm3ZjsM1PtwXnJxVPfaJNWRYUtKaP7QRfT1bamxgo0DJ3zldJDumTkzyCWLamG+0wqDZ46T9w
 j4iGIorDa6FE/enDi1t9tTVSn4n++ezU4wE0T+dQYTjLo25QP7JKSEbHnwrzGWKQRk15ffIFOu2
 jeCF+3ETT8S9UM77htpSurjLa1kHMRz5deTZGZYMrxw3mzQs18VAtNqFseviwff7NawVMjp6r4Q
 GV+n+2vSGvPkh50TZEj3AoVDSfqH1ZwB2GrUx9Jq31SeFZPmqRgeOIuVxJptdwUgj1XHrMh7WuA
 WL0pMyEoyAx/ZJW6gMYO3t9OcFt67lJgBumpjNfzYYXb1H7yQH6C570al/oRndo6Ozkeb/z07b4
 scMLEPqz7mSsGOzMQl4shBB7au5e366cnD9HAdyNl0mZtMKgxmjNbS1Qsm79CYpZl0+9tTV+sT6 +ggUp1Aw1Il7X8A==
X-Mailer: b4 0.14.3
Message-ID: <20261201-binder-vma-lookup-v1-1-5e8b1150975b@google.com>
Subject: [PATCH] rust_binder: check VMA bounds before calling zap_vma_range()
From: Alice Ryhl <aliceryhl@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Carlos Llamas <cmllamas@google.com>, 
	FUJITA Tomonori <tomo@flapping.org>, Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

If userspace partially unmaps the tail of a binder VMA, the shrinker
still finds the shortened VMA at `vma_addr` and passes an out-of-bounds
`user_page_addr` to zap_vma_range().

Currently this out-of-bounds operation leads to zap_vma_range() printing
a warning and doing nothing. However, this warning has a TODO to replace
it with a WARN_ONCE(), which must not be reachable from userspace.
Another patch series has been posted [1] to fix this TODO, thus, check
that the page falls within the vma before calling zap_vma_range().

Note that Binder doesn't really support remapping or punching holes in
its VMA, so we accept that pages in the VMA aren't reachable for removal
by the shrinker when this occurs. But we must still ensure that it
cannot be used to trigger a WARN_ON() or other bad behavior.

Reported-by: FUJITA Tomonori <tomo@flapping.org>
Closes: https://lore.kernel.org/r/20261201.110643.1613182710699989646.tomo@flapping.org
Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/rust-for-linux/20261130230914.739923-1-tomo@flapping.org/ [1]
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 drivers/android/binder/page_range.rs | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/page_range.rs b/drivers/android/binder/page_range.rs
index b0c797523bc2..422ceff7e887 100644
--- a/drivers/android/binder/page_range.rs
+++ b/drivers/android/binder/page_range.rs
@@ -750,7 +750,9 @@ fn drop(self: Pin<&mut Self>) {
 
     if let Some(vma) = check_vma(&vma_read, range_ptr) {
         let user_page_addr = vma_addr + (page_index << PAGE_SHIFT);
-        vma.zap_vma_range(user_page_addr, PAGE_SIZE);
+        if user_page_addr < vma.end() {
+            vma.zap_vma_range(user_page_addr, PAGE_SIZE);
+        }
     }
 
     drop(vma_read);

---
base-commit: 89f33682b2c34b12b3a7a549ba94a808f0c7c98d
change-id: 20261201-binder-vma-lookup-ce9d22eb3dd6

Best regards,
-- 
Alice Ryhl <aliceryhl@google.com>

