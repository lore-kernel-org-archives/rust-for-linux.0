Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317385;
	b=DkAsPir4PaY7sbpS4q0PMVDa08kDPdApxYlSmJziZgaFICIIhMf7LwdJWCpI4D3GTqQo
	 1jVYR70XXafV2jNJxT1yRnf08h/f1mu7wWfI7C2S1lc3ZOehPw4nr3Md/MIEE8/E1Cb5n
	 g8rH8SvfLDf3Adknh6DOmKkx9XgqARQgi/sdZ9qIFxl4xCK5aNjxHl/SQw7RgootIwUND
	 iG4pPXfSocKxk69ZVHTbTyiNd2nBfKzFg7rsKCandsqmMNhER7xlg7wzvc7yCf4FsdtHl
	 HxuHqR9y3zBcFdLWcIrTta/yPXSNWr5VF68YhBYQUyL5PKWnUShHaZk4mObljHQsfXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EnHZBsdvkFr12aOhw0Qpv3HSFkBlhBCC88g9h+eTrb8=;
	b=s3oaWmk+G8LMP8tdwOXfqoC0IaTXp0ZTFpiUgb8xWLvkgqho4gx5UCby/o+mXbD12QHl
	 FLY6oaI5YYGVzYjYGcsaquhVPvrs2RIXsQSoeqR1HWQ20U/UBskLaDUi9Wj+Pm4v8Q7LS
	 n7vG5z82I7WOAh3EtasNmqkLgtqnX3jDB165kSk5cAahNBhpXcPGVVbuYrmO+Rh7bTCWH
	 6VjMdqtbor2dKYSoA09tLIQE3DlERc3njHCTN1y80s4nuyEwG2N5VpXRyxV1soGmAQcYs
	 bq/RuihpGg9o/vWs+SYRHET0bDjhQqld85DksS40kbV2q0dXxyTQWkRNHTBPmITFDtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOAWvy5f;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F98606A31A
	for <rust-for-linux@vger.kernel.org>; Sat, 26 Dec 2026 20:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4F98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOAWvy5f
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94bc68130cfso448547385a.2
        for <rust-for-linux@vger.kernel.org>; Sat, 26 Dec 2026 12:36:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798317384; x=1798922184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EnHZBsdvkFr12aOhw0Qpv3HSFkBlhBCC88g9h+eTrb8=;
        b=YOAWvy5fHxfQfyhdlDL33i4ua4EXPc799QWhImofNJj7jrI53binNJYTuSJJUpWsT5
         WjGhPv90IgKU7Bb9vy+QFzP8dTumRasPSBl8+0pQoQ4uXja6vZPlV7uihGwLtBLKHgBm
         lDIZnxkO3ms5Mqvi1OMBwez+b2WkWT58LxLT82/II7gwmDn91WYc77ygPbAJ4HG8k2NT
         DDzXRRD8Ty0itIlkzKbPjjDCrFu8Iz8jegkNp9mDCqXSadQnCmOpyMgOn23f1yahN0qM
         CNVwQtRsSvBomWSv+KbErZJn6kLDJ34ObsdGi1cn7HkKrTP5aTKh2dDFGH8C9V7/fiEA
         4P0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317384; x=1798922184;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EnHZBsdvkFr12aOhw0Qpv3HSFkBlhBCC88g9h+eTrb8=;
        b=UAOjAgZLu+WP2YT5vG/wApm7qIYE+RTwiYoL+9AakW5vUQbgOiNeDj1s1xBvrxPhDI
         Ar2y4DmaOWLX8tzvgokIL0IdCAfXeqRDK9K0qPJOlLt0bPB/oBkqZhcn9cIRvLYt/97s
         vLwanI3tBtoU7muHqNGdR+r/61AQNMfPwTJ8fuEx128mLik/8LW6y7E28uU2bQ8iPsp3
         wrSbHic51ewX+uVneeAJR6x+yEKykDzPMOHheqKnmW+WN3PKyAB0XwE7wJXSil8Kyxsv
         mpF70zo2Q4PjifUOhyk48OpxrcAyDjzMbGreD+W3Eeic9QXRS/K+Wl6c1AXdxewTiblK
         ufcw==
X-Forwarded-Encrypted: i=1; AL+hErE82W34U/VBUWwOm8GHA5zop8X6ttA4UcoUvB5OKTZTOSiGK6u2XryAwjAa/6FsxjIlahmrd1SnhIG5PlHWUQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGw3nOYK0o1oP4yRs/WPGd5OOKpzMUv+Spn+yvx1+rqDiOEI6Ad
	/q+7oDHxZ+dkvn+j9o6Z80THmBnG0zbzEA3ApOC7KrWJecsiSFGxU/sC
X-Gm-Gg: AZFdTZdtV5xEvA8DnMxkOg0cQrT2McjeMBpOT4BNUnBxwuZc+9BuiCcHRUCyrUqCApW
	IF17usLTI1Tg7GmsmekLmsO/LDjjzim9Nkq9Evwa/11xrtrVlOvzW8DNAxOBBOg/U4HKRJiBv1Q
	o7KJanZvm7amuTQ5tsFAmOZkyBCKrsxGW+oLv0lkAZ9ocw9vZJ/Xor4pMus30Gjr6kY6+/KtQ7g
	Iq3LiLgsqJLnh32nHGVSdo663LPhPfkHbX87BiliXSdlU+u+5TsPiqEw80MeIaMlADus0ma7krK
	rTtcniJDxLbjawylVqUu6OTKK10cjRFg0KE6Ksm5RWbPO3kj4pZ7/q8MSKhVsXciMzaw28viQ2s
	h1NPrnk5lFm++AZ+xaWgFLEH9MSsz8S1W9Zg2F9KPkvLh4gh9ntDAAil37AMbie8THg4PWdIVy7
	eTZqwcUC+YsYF2evU1QFVCdDvd+DQgajwvMsMeJYpXFQFbBimiuYoHCOiipRY4zbeuHOvF6s1Qr
	HgV5lGVidJJ1NDtX37m0iUzhO35UwG8/eXdiBBDQRwMm6bm7tCtRc1EyTZ0ugZ9TUn4zv5z5Itf
	e8D23HTZ6dLkE1BdqB9BJ+HYZH7DWROp0TyeZbWwiWN0lxMMj3AiC45ZXDDUi3UZNBVvNf0=
X-Received: by 2002:a05:620a:a78d:b0:951:ff81:1d96 with SMTP id af79cd13be357-9562d089ecemr1892591985a.72.1798317383649;
        Sat, 26 Dec 2026 12:36:23 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951e01ce79csm1816405085a.42.2026.12.26.12.36.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:36:23 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: airlied@gmail.com,
	simona@ffwll.ch,
	dakr@kernel.org,
	aliceryhl@google.com,
	ojeda@kernel.org
Cc: boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	tmgross@umich.edu,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	lyude.paul@maintainer.cc,
	j@jananu.net,
	klarasmodin@gmail.com,
	ecourtney@nvidia.com,
	lina+kernel@asahilina.net,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Subject: [PATCH] rust: drm: gem: reject unaligned object sizes
Date: Sat, 26 Dec 2026 15:35:35 -0500
Message-ID: <20261226203535.2443017-1-georgeandrout13@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Both gem::Object::new() and gem::shmem::Object::new() accept
arbitrary sizes and pass them to the C GEM initialization helpers.

These helpers eventually call drm_gem_private_object_init(), which
triggers a BUG_ON() if the size is not page-aligned.

Check the size before initializing the object and return EINVAL
if it is not page-aligned.

Fixes: c284d3e42338 ("rust: drm: gem: Add GEM object abstraction")
Fixes: 80df573af9ef ("rust: drm: gem: shmem: Add DRM shmem helper abstraction")
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
 rust/kernel/drm/gem/mod.rs   | 6 ++++++
 rust/kernel/drm/gem/shmem.rs | 6 ++++++
 2 files changed, 12 insertions(+)

diff --git a/rust/kernel/drm/gem/mod.rs b/rust/kernel/drm/gem/mod.rs
index 85657a39e146..4ace2e556f33 100644
--- a/rust/kernel/drm/gem/mod.rs
+++ b/rust/kernel/drm/gem/mod.rs
@@ -305,7 +305,13 @@ extern "C" fn free_callback(obj: *mut bindings::drm_gem_object) {
 
 impl<T: DriverObject> Object<T> {
     /// Create a new GEM object.
+    ///
+    /// Returns `EINVAL` if `size` is not page-aligned.
     pub fn new(dev: &drm::Device<T::Driver>, size: usize, args: T::Args) -> Result<ARef<Self>> {
+        if !size.is_multiple_of(crate::page::PAGE_SIZE) {
+            return Err(EINVAL);
+        }
+
         let obj: Pin<KBox<Self>> = KBox::pin_init(
             try_pin_init!(Self {
                 obj: Opaque::new(bindings::drm_gem_object::default()),
diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index 24cb5343e0db..15e9bb9d6252 100644
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -296,12 +296,18 @@ pub fn sg_table<'a>(
     /// Create a new shmem-backed DRM object of the given size.
     ///
     /// Additional config options can be specified using `config`.
+    ///
+    /// Returns `EINVAL` if `size` is not page-aligned.
     pub fn new(
         dev: &Device<T::Driver>,
         size: usize,
         config: ObjectConfig<'_, T>,
         args: T::Args,
     ) -> Result<ARef<Self>> {
+        if !size.is_multiple_of(crate::page::PAGE_SIZE) {
+            return Err(EINVAL);
+        }
+
         let new: Pin<KBox<Self>> = KBox::try_pin_init(
             try_pin_init!(Self {
                 obj <- Opaque::init_zeroed(),
-- 
2.47.3

