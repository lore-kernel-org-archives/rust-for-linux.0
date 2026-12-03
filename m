Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292875;
	b=DrEaSns4USOdBn9XU6/nTYxWl/Cx0NQhINxvpEZdXQFJNdDJsDI8HboWaKCy/lUcO02g
	 wfhZlAWZ4QwoJhOr1eQntY41/NH95FnQCuGzoVjl+mZO8g98U6/7RqARH3rWSfcB+AyxB
	 JYAqyKGwWbJStzKlCbQQDbRPTcheGrVIfv4ArsCucDcubHnc4GNEfrKXR1X19b8K4bqsL
	 +0FnpIW0btf3/3jBzbzP+5BAQpm3VHBdKqNRYhO7XB3WmN3f8dwGD9b/m8iGkaPzk669M
	 CtqCGP5olN4TIoqHuvfUEKcsAATUpDW5OqbYyuVdplIYU9wGG7Ruu1o7N8kKNPtBtUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292875;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=136I1Pxf8v5QMrY1h7C8tfACfRbOqxnFtLlQbLVjgSc=;
	b=anWpSFp3ELHSyDD11pnV9LSiup1y5CvRdWVJR7WMvaqQOWOyHdFC8sOr8JJEOE9nM2na
	 zICIJ6m6DCWvduTyKcdb3vVZZChrT9d7r10N8WwD0iO2Br5qYnRz1Sqvq60uvnoBBwPoh
	 9Q4GlffqdqGkK4S0Wtqg0Wik7D+pXUeyvYbYdsOSGFY+RvfvcIlWCJGDKYwCTlmx+SuOb
	 FUtXe9jHwZ960Mk6HU0vH5QyH7iY6ds9FBR4SNXc0A45n727oh3JVMsTlguC+pi5oWjTb
	 NDFMOkKj2XqFSa8m81jW6pPfKhieR40Ev1LWnqXaTL1nT3LFnAS6qQUe47ibi0Y1dRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=2iybPoZW;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=AY43YPuM;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 201DF60A2623
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 10:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 201DF60A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=2iybPoZW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=AY43YPuM
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 5013F14001B2
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 05:14:33 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Thu, 03 Dec 2026 05:14:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796292873;
	 x=1796379273; bh=136I1Pxf8v5QMrY1h7C8tfACfRbOqxnFtLlQbLVjgSc=; b=
	2iybPoZW8/hlyLCnEBw9b3bl4f8tIPQ5dzbhdn2y9dN2qRLOzAQCWNLAxWXTucPt
	AZeGTHH3XflTKl3MxXf91ap4wackg8627W38UTjw7rxeXJ1PLR2oRgTwj4784vc9
	pe/CbyHcqISjCjYXrUqywB06LBfetJrSEN6++I29bugkVJEzgQauY8CDcdMcYk7G
	Hwxt5WerQMi4PKcd93yfTjzzvldtoFTtO9no7nfcCQmaTwzqy5Nb253QvckenhYQ
	Cu+u8W9OiPDRr/11a4Ao4G2hXCmgqI017XPrXM7kMSkjm41Sg93q0f2AwZxS0Bxu
	lN2yfkXZT67HlBFM6BQatg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796292873; x=
	1796379273; bh=136I1Pxf8v5QMrY1h7C8tfACfRbOqxnFtLlQbLVjgSc=; b=A
	Y43YPuM5w0JHOUdl1PNLm9fltozsAPH93NfUilI4kwZMA12IzgK9ZUSplKi64mL+
	mNh9YS7oqmJVWyvtDAvTmETmkrs3Nqt2MOdcL6FHkgT+iR01Ae1cc+e73jZh9HQ8
	YznSNxqDj3eWccqq1zWLGxSp55ufcbSvrTJAnS0bqCS3NFitKz1nNOUd4WAAMP/a
	spMWSzTirQ0tek+IRiR2RVAERL3mGjjp/wdq0KfFQbvKDvXczblKxM6/ZlcXGlqw
	vWpQBKFxR2PMUPOKZfEzn5OXFctkE2g4JON8LIf5r7CSSK4/g+e+p6EzTS+w+T21
	ee8m7T82md7OQmN+quBkA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796292873; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:bkxqPW8KiSBd7TYbIOUC3dIFa+DEq35tS0G7EiZnjqJOexD
	vwk45KlJ2y0JVNjF48MpSkuQdtmz6UMH0A8vN6e0wpLxsEfG7ynktQkt5LI5G5+3
	XvsZ38ZwLBjt7QBibp1FjMCJQC+4cpM19qPVZPBNga7gQL7xPYDx8/FJgZLwhmgY
	qF3y+fEvVVsY9zOKf2oj8H6dGFOfMGFY2v6YAenxMGWCkASPpc9bVXEhC4aoKI5C
	5XmNKUARX3UlHCnk5RppZzLW+pnOgsi18nrPujv3L7jNQ9UDAkNVLEJDg4OT8DX4
	nbh+ef3vl7M1h3rKZgGBKufeU4Z+fLc2seCFPrQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:m2JM7fYz3aUR6m0CXgWukVEQ/mDirJUVHMhZQoHkkdE=:Lf4KYfogDO1jydQBEfO9hArnckQWTokK8huNtKaAzsQ=;
X-ME-Sender: <xms:CEERa1wjiYVE_NpLUrt1cjoxyHN5XvX4oHVdtGZg4ZnIB5FTg0Yl9A>
    <xme:CEERa0-LgKi-Hmg7YQNU8zM3f5g2-glnCuqBjCzX55Ot3qMkEha1uxwcyFBq2eHR0
    SPrIpH5HQubzuM3Cf5mXIqfZQUHsz41wTQItA6VIi5cRk63vVPPz54>
X-ME-Received: <xmr:CEERa6KQkn1CUkm9NRspQLEbcHToMGLVgh8g2J4J2CLGcBNYtI1JtliwNNZMKj7kpLRaG8Vd8AX2nm1Yf6EXIl4BfQMlT6qF0pnR3g>
X-ME-Proxy-Cause: dmFkZTEFgV9qLs80HTWFKEUZx6Mxs2eqTiF//4vIMbiq5rr9Ft8MMopkeeESfB7n7ktJvM
    uGWX9sSpreAV6pV5N5Xr4VoZJF0hhWBqW7KkAFDqastejh2JB8AjV4BKgNx7yhN93K5xcK
    VgZOViKitZVj50s8QVS2ufckoTyj1/BBHIAWQ5n8eer0l/6w+ZR734g5OukntzR6BstmjK
    JnOqA4sJ+MkvIilGsmgwfJYY1TEpKkD7zYiPLlyZd/WRrnM/9Zw3ONfGB5/6IadUuPcOJX
    9JJ0bj0N1QmiL3AW4QEYWohcFaNisz/hCowd8UQ76/0fQOXMr2G5Y7S1fWYUfrnspL5XSP
    80eHJX7qzCWL97+REJy0SfwaF4TW1x02qh4YzqfQqz3N8ia8mcNfKwUKjp3U+R5U8D4Y8D
    dB5dYR4tArhd6W2S8dYXTGkfHjPYp4oMX5ZvjZm9LOGT2xFzXq9pq5mjPomn+N7fU1XBp9
    bbM0Mlwm0xF4bbW15FuRFm/sSs//CRZEWXSKkoHKjKMTmleNYwPpe6KpjGEbCbzt/mcPPc
    7WAtB9zfWl6t7QMR1oykA1Qia6xtppJTtsBinqltATd66fsujHzV6KBJzn7cWPh/G01p4r
    iPczaKFVNxsXXoqd333iTLVyqmCEYdWfZxgGcJV90vqZJ0bDg6O0AhUgnBgQ
X-ME-Proxy: <xmx:CEERa5_cARXS6EhRrHN7jpCFD0ooZWdInXO_F62OkzFsHQsGUR053A>
    <xmx:CEERa2Fi2kyJeu28pfN0lY91xeVpDKDWJpCy6lwdavWmOavs0WxjDw>
    <xmx:CEERa5Nhj-dJ4J7rrxHH_3mjQc81iCFtmneWvUd7dARdMUm3dY8J5g>
    <xmx:CEERa1TPmMimqzzU4gH6r9uut6R1Xl8CIg4B6U3O8VXwh58Ukb7SxA>
    <xmx:CUERa1OhKE-0gvsdEaO7YNuxFzmPU4qeA6_y_ghG0EOvtVZ1lZuedis_>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 05:14:32 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Date: Thu, 03 Dec 2026 11:14:06 +0100
Subject: [PATCH v3 2/5] drm/gem/shmem: Initialize private objects via
 drm_gem_shmem_init() too
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-rust-drm-gem-shmem-imported-sgt-v3-2-8ca393e83e20@jannau.net>
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
In-Reply-To: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev, 
 Janne Grunau <j@jannau.net>, 
 Deborah Brouwer <deborah.brouwer@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4417; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=Lf4KYfogDO1jydQBEfO9hArnckQWTokK8huNtKaAzsQ=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmxBR4aVc/8cEOBqP5LG/9lf8N5Wcbs21hLvrit3eT77+
 1yIeHSpo5SFQYyLQVZMkSVJ+2UHw+oaxZjaB2Ewc1iZQIYwcHEKwEQe9DL8j2zpnrwxMy78Bcv/
 1H4NVz5dNebjy09X3Pv9SZ0/Mm8tA8NfkWWfJvT7fHn3jz+iQlPR543nhXi5c5GX05jFCvbx5y1
 nAAA=
X-Developer-Key: i=j@jannau.net; a=openpgp;
 fpr=8B336A6BE4E5695E89B8532B81E806F586338419

Rust drivers need to initialize private gem objects when importing
DMA-bufs. As with regular objects the ideal way is to allocate the
object in Rust and initialize it via the DRM gem shmem helper. Expose
the `private` to the exported drm_gem_shmem_init() function.

Link: https://lore.kernel.org/rust-for-linux/20261118114102.490384-1-aliceryhl@google.com/ [1]
Suggested-by: Alice Ryhl <aliceryhl@google.com>
Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
Signed-off-by: Janne Grunau <j@jannau.net>
---
 drivers/gpu/drm/drm_gem_shmem_helper.c | 34 +++++++++++++++-------------------
 include/drm/drm_gem_shmem_helper.h     |  3 ++-
 rust/kernel/drm/gem/shmem.rs           |  4 +++-
 3 files changed, 20 insertions(+), 21 deletions(-)

diff --git a/drivers/gpu/drm/drm_gem_shmem_helper.c b/drivers/gpu/drm/drm_gem_shmem_helper.c
index d654a22a30de..7042d59ef86d 100644
--- a/drivers/gpu/drm/drm_gem_shmem_helper.c
+++ b/drivers/gpu/drm/drm_gem_shmem_helper.c
@@ -51,8 +51,20 @@ static const struct drm_gem_object_funcs drm_gem_shmem_funcs = {
 	.vm_ops = &drm_gem_shmem_vm_ops,
 };
 
-static int __drm_gem_shmem_init(struct drm_device *dev, struct drm_gem_shmem_object *shmem,
-				size_t size, bool private)
+/**
+ * drm_gem_shmem_init - Initialize an allocated object.
+ * @dev: DRM device
+ * @shmem: shmem GEM object to initialize
+ * @size: Buffer size in bytes
+ * @private: Object w/o GEM backing store if true, for example dma-buf
+ *
+ * This function initializes an allocated shmem GEM object.
+ *
+ * Returns:
+ * 0 on success, or a negative error code on failure.
+ */
+int drm_gem_shmem_init(struct drm_device *dev, struct drm_gem_shmem_object *shmem,
+		       size_t size, bool private)
 {
 	struct drm_gem_object *obj = &shmem->base;
 	int ret = 0;
@@ -94,22 +106,6 @@ static int __drm_gem_shmem_init(struct drm_device *dev, struct drm_gem_shmem_obj
 	drm_gem_object_release(obj);
 	return ret;
 }
-
-/**
- * drm_gem_shmem_init - Initialize an allocated object.
- * @dev: DRM device
- * @shmem: shmem GEM object to initialize
- * @size: Buffer size in bytes
- *
- * This function initializes an allocated shmem GEM object.
- *
- * Returns:
- * 0 on success, or a negative error code on failure.
- */
-int drm_gem_shmem_init(struct drm_device *dev, struct drm_gem_shmem_object *shmem, size_t size)
-{
-	return __drm_gem_shmem_init(dev, shmem, size, false);
-}
 EXPORT_SYMBOL_GPL(drm_gem_shmem_init);
 
 static struct drm_gem_shmem_object *
@@ -133,7 +129,7 @@ __drm_gem_shmem_create(struct drm_device *dev, size_t size, bool private)
 		obj = &shmem->base;
 	}
 
-	ret = __drm_gem_shmem_init(dev, shmem, size, private);
+	ret = drm_gem_shmem_init(dev, shmem, size, private);
 	if (ret) {
 		kfree(obj);
 		return ERR_PTR(ret);
diff --git a/include/drm/drm_gem_shmem_helper.h b/include/drm/drm_gem_shmem_helper.h
index bcbb92f3fe9b..60a09a3289a7 100644
--- a/include/drm/drm_gem_shmem_helper.h
+++ b/include/drm/drm_gem_shmem_helper.h
@@ -107,7 +107,8 @@ struct drm_gem_shmem_object {
 #define to_drm_gem_shmem_obj(obj) \
 	container_of(obj, struct drm_gem_shmem_object, base)
 
-int drm_gem_shmem_init(struct drm_device *dev, struct drm_gem_shmem_object *shmem, size_t size);
+int drm_gem_shmem_init(struct drm_device *dev, struct drm_gem_shmem_object *shmem,
+		       size_t size, bool private);
 struct drm_gem_shmem_object *drm_gem_shmem_create(struct drm_device *dev, size_t size);
 void drm_gem_shmem_release(struct drm_gem_shmem_object *shmem);
 void drm_gem_shmem_free(struct drm_gem_shmem_object *shmem);
diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index 78a152f0f30c..264ab188f77d 100644
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -320,7 +320,9 @@ pub fn new(
         unsafe { (*new.as_raw()).funcs = &Self::VTABLE };
 
         // SAFETY: The arguments are all valid via the type invariants.
-        to_result(unsafe { bindings::drm_gem_shmem_init(dev.as_raw(), new.as_raw_shmem(), size) })?;
+        to_result(unsafe {
+            bindings::drm_gem_shmem_init(dev.as_raw(), new.as_raw_shmem(), size, false)
+        })?;
 
         // SAFETY: We never move out of `self`.
         let new = KBox::into_raw(unsafe { Pin::into_inner_unchecked(new) });

-- 
2.56.1

