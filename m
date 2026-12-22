Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972330;
	b=Gh1kTjcZjnQOBOfTc3TK6wyRAj77pEmcUEdK4imGN/KVxCelQ1BCoWCejEf6AsOOFhdp
	 e8q/SNxbTA1Nlo8ykYBVKqQaAGQ5ryZJZpxciblhYznzKSQxT/+/2+12YtwZ/hXAeNRqB
	 9XxZvciIFC1bmhPke+q2wwFbdcaX/tVZxmEsN7dqxxmq7t1B/1HWQTQl1cV8dzxFoaaXr
	 oNdd0GMVuyNeijA+ApiSd5GZOyGtyJEMybmHpvs04ZUkPOGCjAUoxI6i8EQeqCi/Y0dih
	 ovlixU5XePaB7eH/Z4lt9FlSY8hfwWRPsHFLtrneuv/+lbGBLI3LgVKD6fnxL1upgEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RVgWt7J++GrQuQc7MFx1NWwCUwy1fFh/VCXDMnO3SK0=;
	b=mUmjHVWOKQrE2OlE4xZNEk8PgkNCghbrWVhy+1phYaPY9Ys/9/GbduSn0MarhcKtMaHl
	 X2lmd683kC2ZtzXglW687++2Q5Ltc63wgIS3eKod6rEmZaa3aJFOqjN9qbU9CpmK1xheB
	 od9QBWBV/vDzcme8ExlXlvA0XIVZUjLZWraU47eHIXKLGEa3hN7TCSTL5oWhoK1zd8L/o
	 z6RqHGosgDMtT4NxN9oO7Y4quwKOR9tqLTKeNmNOO23AUbfCslj412pjXZG3rTCxhSS1V
	 g9i37OPpFMU5PJg5LO+E+6s0ZXg2zKCY5ovmGHEKtCEDwGFxN+9Xd4m76bFzQ7MgYqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6lKXSNp;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D5B606A31A
	for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 20:45:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4D5B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6lKXSNp
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-952863b7614so159352085a.2
        for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 12:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972329; x=1798577129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RVgWt7J++GrQuQc7MFx1NWwCUwy1fFh/VCXDMnO3SK0=;
        b=T6lKXSNpUY+Dhd3qDlXkd0O2IgThBtq4KdN9dYMWFmlL+Ow4aySKThnLo41Qeg2BjA
         g5MahMuR9om/ax2CPnEIVPhnt5L9fDNQDf5q6eGckdmh9oGZhtDzvI3Xufg9yGbL/AgF
         ahayTN9cAP8evOC/pdAXqOoQWPk8jVC+UxwlselqdzLKd8dHDiPqM0VNyarB/jm66I/S
         ZGMwghYfonaM0m2ZSSu4fbHh5dF1KgWBKyMmc1TaELdj15vgFdjcq4bVv28thZ8iBEno
         XCUXa5zPFx0++g6tZvKSOi178EX+47fARFI15wCDfCkyaL++nKcrSRu4sjntTRxrLJ4J
         IHGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972329; x=1798577129;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RVgWt7J++GrQuQc7MFx1NWwCUwy1fFh/VCXDMnO3SK0=;
        b=tEuQUVcSmZ8zFBlwZUEaZj++JUFeSmpLbscC0nW3mUvq6EUopeYo+yIwLAW72EQ7bV
         ZfSS7r4TtRtOguJVZ2Pi8dQ+sBnap8wLMoT/uHP8ckCrZ1Up9Ql31rNkXSv9d/yDNmQV
         lYE3wHt7wEx/CFPINWB+Aith9lR363K9n6ANoPG78dmt9W50SeWNlSk7QllrP8DjW6FP
         JvbRR2vuOHfKXddzS4beMbgr2BPTcF4mkqdydNEg19QmaOBFI6v9exU3lb5zHPR4LUbI
         Dd+CEkSByCFLxHaA48kvAgaAhmQv3SNQmFrGx8hNOYB11HsaJ06jNjmO7SaWhazj5MBj
         vXGQ==
X-Forwarded-Encrypted: i=1; AL+hErGsMVc2G+Ki6osDfgdeVe0bb06hHFjGiloYm6mH76iqaZ+8fL9GP4xSOrkbEMZMwelxZHlMeaqgpcrbsGs9xw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEFizv/gL1Pi5/kNUUkDq3DFP6rgkAl9oEaKvOe9r21zL/Hxv1G
	U6VAfU5VYrRi2edY3KAjipIt5rjExkB8pn44T0obLWEmxhV7iz6vfmxx
X-Gm-Gg: AZFdTZf12WwdQjxFulsCM+IjEzfRqCJ4x86jjY0HhOFd3yh40V+eurMtVzZ/LD3fpyY
	24bbTzIJyCtF8kl2IY/GqD7U9gGa+gQB5P9NZ97wYOMDX6fM1iiee1WBPNdBO/Dt+pN/cjYXpQL
	qdBq+3HKC8Xecge6XTRWjGfVIezqbYvmxx0jrvNmF4oohuKTl71K50eGSuYvtEcP1PnoZFx6Tmi
	NqY5amv9qr/7dbIcJrNkLTlg3ni2vhshGC2TFq1vt+FIqTcBTpVMGEJ1PIYbvAfvrIxXXyu3cfd
	1H9B1pF/0UcHOugyS8Mur5aZ5wteKcAsu3VTgIwYBjrKTLnBUGmhGqM/gvgjsE+zKuMyEeOiTZd
	cVVkpw9VORzf94v/LoIuyOi9A1tlOtW+jSSwttgw3g7cZJ/N9QWeQIFDLpsa4sdbp4Bu1A+4jkr
	2XsIPNyBn3i9iN0tX0zIjNaEE8aCo6ZFFV9dcM+G5A8+pHcZF8X4k70ECZSFHb+P0xQle3vNfT9
	W1re4/kyGjp1dRNnbivw3lm+P1rWRGI7h35HztztgdGXq8wIM0V9fIMU3TDZNKrseHJrnVPv/tV
	OE4EvxeUNXwIORrgh+Nu8D1WfMRTqCaSJ/eWuh/M3ZhypnCfe22SRkhhKaNvUKWPEHd0RQY=
X-Received: by 2002:a05:620a:4d82:b0:94b:3ed7:1ffa with SMTP id af79cd13be357-9562c1f055amr417337685a.51.1797972328700;
        Tue, 22 Dec 2026 12:45:28 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cffasm900330385a.8.2026.12.22.12.45.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:45:28 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: dakr@kernel.org,
	aliceryhl@google.com,
	daniel.almeida@collabora.com,
	ojeda@kernel.org
Cc: boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	tmgross@umich.edu,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	driver-core@lists.linux.dev,
	rust-for-linux@vger.kernel.org,
	georgeandrout13@gmail.com
Subject: [PATCH v2] rust: io: restrict resource request flags
Date: Tue, 22 Dec 2026 15:44:45 -0500
Message-ID: <20261222204515.1711593-1-georgeandrout13@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resource::request_region() passes arbitrary resource flags to
__request_region(). This allows safe Rust code to incorrectly mark
non-RAM resources as System RAM.

Consequently, memremap() can return an invalid direct-map address.

Introduce a dedicated RequestFlags type using impl_flags! that only
allows IORESOURCE_MUXED and IORESOURCE_EXCLUSIVE. This prevents
callers from overriding the resource type at compile time.

Update ExclusiveIoMem::ioremap() to request the region without
additional flags, since the resource type is inherited from the
parent.

Fixes: 493fc33ec252 ("rust: io: add resource abstraction")
Suggested-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
Changes in v2:
- Introduce a dedicated RequestFlags type using impl_flags! instead
  of masking resource flags at runtime, following feedback from
  Onur Özkan and Alexandre Courbot.
- Update ExclusiveIoMem::ioremap() to pass RequestFlags::empty(),
  since the resource type is inherited from the parent.
- Link to v1: https://lore.kernel.org/r/20261222063310.614883-1-georgeandrout13@gmail.com
---
 rust/kernel/io/mem.rs      |  2 +-
 rust/kernel/io/resource.rs | 20 +++++++++++++++++++-
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/rust/kernel/io/mem.rs b/rust/kernel/io/mem.rs
index 32a919099dcd..7214050221d9 100644
--- a/rust/kernel/io/mem.rs
+++ b/rust/kernel/io/mem.rs
@@ -201,7 +201,7 @@ fn ioremap(dev: &'a Device<Bound>, resource: &Resource) -> Result<Self> {
                 start,
                 size,
                 name.to_cstring()?,
-                io::resource::Flags::IORESOURCE_MEM,
+                io::resource::RequestFlags::empty(),
             )
             .ok_or(EBUSY)?;
 
diff --git a/rust/kernel/io/resource.rs b/rust/kernel/io/resource.rs
index 29771355cfce..eddb6ad2c80c 100644
--- a/rust/kernel/io/resource.rs
+++ b/rust/kernel/io/resource.rs
@@ -98,12 +98,14 @@ impl Resource {
     /// Exclusive access will be given and the region will be marked as busy.
     /// Further calls to [`Self::request_region`] will return [`None`] if
     /// the region, or a part of it, is already in use.
+    ///
+    /// The resource type is inherited from the parent.
     pub fn request_region(
         &self,
         start: PhysAddr,
         size: ResourceSize,
         name: CString,
-        flags: Flags,
+        flags: RequestFlags,
     ) -> Option<Region> {
         // SAFETY:
         // - Safe as per the invariant of `Resource`.
@@ -176,6 +178,22 @@ unsafe impl Send for Resource {}
 // to which are safe to be used from any thread.
 unsafe impl Sync for Resource {}
 
+crate::impl_flags!(
+    /// Flags for requesting a resource region.
+    #[derive(Debug, Clone, Copy, PartialEq, Eq)]
+    pub struct RequestFlags(u32);
+
+    /// Modifiers for requesting a resource region.
+    #[derive(Debug, Clone, Copy, PartialEq, Eq)]
+    pub enum RequestFlag {
+        /// Resource is software muxed.
+        Muxed = bindings::IORESOURCE_MUXED,
+
+        /// Resource is exclusive.
+        Exclusive = bindings::IORESOURCE_EXCLUSIVE,
+    }
+);
+
 /// Resource flags as stored in the C `struct resource::flags` field.
 ///
 /// They can be combined with the operators `|`, `&`, and `!`.
-- 
2.47.3

