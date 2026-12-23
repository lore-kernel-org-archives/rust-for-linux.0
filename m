Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044683;
	b=qGe0qcIGdh7ysZsn2UITeuwsrIe+MnYQR9eLLsJu2QXWjcwJQmZLBOwo2+h7vtI3U2cV
	 VHQqZ0TatB86zvlTvVUVkF4bI4ZiM6p5WjqCtBtgeBL+Bs9IS2CeselF8puyNcO0vEBFo
	 g5rAykRsVtKZnHy+k6Z1V24GtJ9W3XwaESOJcRtoLWjCMUfxs6FJTHwoVW2QNy6zt64jh
	 lP0SV1/q5zAh4dOEnY1W0td9b1VwtafJthR4l8wqAcpn9qI5QDmynMG+jM++LXH2v/Fbz
	 tR3xqscARqrfocsg5km+a0B0Ebenja1HJjm9NI4J5c0fiD7BlGKF6NZsZOqt9DD2QtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sLT8rAXS24whkm2/l+asoK9mQyaQlxICwn2Vm5qJ9Ig=;
	b=ISii36MIzivXMNN87Y7O0r+O3t31bRyjaKtXoaWjJ2MLWEZOruP2DdrTaGyN8DQsQA/P
	 fQ59ftatDyR70+OOHqFtnPe4MRQUbaXHPdEpJEdzGmypO/Qt7kVMxKpBhg57tkdla29RR
	 g+Ks2kPgqqjLua2mn+lzlc156NqECVQo5PPpYxjjwBAKon7sPDAx0TLEJbRP5hd3O1GTu
	 Q9Vj8A9wqVJTLLGq+ZrsOfv2XtrWJNIEG8j1VQm+TgUFu/Rws71p6xvQCk2TGAUVWWxRw
	 2ejLgHRbR69KugmYXnuvRXEFCWCkIvIFrtsGdzb7awmqYq8kINJ4mXQZFWRJrbwVfBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7H9VI89;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69F8606A31F
	for <rust-for-linux@vger.kernel.org>; Wed, 23 Dec 2026 16:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E69F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7H9VI89
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-560a49573dfso4737821cf.1
        for <rust-for-linux@vger.kernel.org>; Wed, 23 Dec 2026 08:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798044682; x=1798649482; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sLT8rAXS24whkm2/l+asoK9mQyaQlxICwn2Vm5qJ9Ig=;
        b=t7H9VI899+w2Cr8scuu52/6SKcfDMwXxW628dDKNxxPXj5OsQUQN4rFVNgbVhl2mYu
         f5UNSl5LP1RNa0A8QSgGw180ePv4MgPMMPglGT/K1mBDvmkmAZN/rrL/M0Gzb13li5QP
         czQ1ABmxgp+Xqx8epqyvME9GIl+P6h0BumnaOFtVJWOCC5r3UVCjwie2vey5bMZMcaCh
         MUTvThJH8dJRvapMM6A9vLOgK4xMNON9T5/k2gKRnH1bd+YoiNmsK04iB78k4vcuqgU6
         3dp0c9oANg6a2oLsYcqQEy0yKiwj5Lg30ZRtdEFMIxT4FOFnUkeEU/kd2lxui1L/nXyx
         hIlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798044682; x=1798649482;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sLT8rAXS24whkm2/l+asoK9mQyaQlxICwn2Vm5qJ9Ig=;
        b=GY59AhRXmMFT1BYeyn9MRXknGFs+FaddsTbaNlSeeY6g7zX+B90ZQ39CMerWKi4h8m
         zzrSn55ExjWxIjrwvpCWxHc9pbRm28KdqS4908vCx9PqHrP3NCXvo2KDUCQefkoIiEiK
         AfsjUp+DrrP5NHp84GR/7c/weU5hJ8eKqoy5hWC/8S/npL8pAuohVRMU+kvGuHYVLjga
         +FrRjYTGGAgojwuNS89Oan+/irF2GdRr0rXfFu9y9rA0DFANogR7P1S+not5wfmWjoer
         H3Kmd56xO16KT0e8bDiqDEXYcUFliZ/HGHrbe8OOXo3QsEeRclPnr+yZxGo3q93g1f7J
         InRg==
X-Forwarded-Encrypted: i=1; AL+hErGOt8QdVxM4Yf3fitlo6RS7OG2l52XLpskMIbGVWCVtq2tKRDSZ6bvgIMOW43g3HuU1vkN4lol1eoBOq+EPIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE4bIpwU/JXjKiXyaNIB/VBQP3+raMOQIE5MnCT6HdkkHRMaZm0
	9+QW4BzvfDPAGysBvkgo9kVZJUYgTiTMh2H5XA1nPiFAVA2Vx2WOPw0XxPn7OD4slaI=
X-Gm-Gg: AZFdTZe6q8gGKfEGn1u9zvjZ61FRjMBeC//LDzdz2atNJF4DjUNXMcXqwZ9sDn3mbpN
	EzpaSmsSTX6UTHdabt4hY4keLDl/5PdQFWpEKQGAkkwrwg/bt1JznTXpN32CGwWhnxU32qlxk5r
	YCbB4fLLWqvpF6fevuhHI6ozSzfgNcbRLfcvYiFSwAr2zAQDXXQ5nHVnOEaII7MN+URpOeytyim
	WZtnmmHtL0d01zJu/xnqQh11BaPV3N3eA2/kZckdbJgw4qAcKK/NIbVOdEG8s8KDcg7ppTVhMq9
	0FwvrPPQm2uwtrd6RHwANCKTHVtALPuKLEkLjosUdhdj1s/wCOGhKGuxdDB5ixOgeRlDXRXsrEQ
	n3SUknZf4vpntVwzgupeV7apGw18OVqUlsFwQtuiZi6M28RgX89OT0qX0FjjxF3z90ZITGXeDxV
	g50yqhp8JuS0e40p2sr0dNsF1wUGpZ5qd82Fri9nVqB9kC6f2TWMLJ2rSR4ZLZ6Wly9M4b+z0ha
	SLekgyrXZdrbJ8dYLnGUxvWEMqr+L2M4T4UaHUktzPK54RUWxrn0SLihuTJRYEK2dctoRQNQThM
	CyDweLQ8iacvNjfWhPpffVN2ARo8Ln0XGaDipvcSeUbBP8c95VcxHkEF9ZmKcNL4sCePkyTnH7a
	Y5VAT5KrSajKt+kGK
X-Received: by 2002:a05:622a:2b43:b0:560:4613:dea4 with SMTP id d75a77b69052e-5608f45f3admr107915691cf.26.1798044681630;
        Wed, 23 Dec 2026 08:51:21 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63cc22sm120708901cf.9.2026.12.23.08.51.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:51:21 -0800 (PST)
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
Subject: [PATCH v3] rust: io: restrict resource request flags
Date: Wed, 23 Dec 2026 11:51:09 -0500
Message-ID: <20261223165114.3845892-1-georgeandrout13@gmail.com>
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
Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
Changes in v3:
- Copy the C comment for RequestFlag::Exclusive verbatim,
  following feedback from Alexandre Courbot.
- Link to v2: https://lore.kernel.org/r/20261222204515.1711593-1-georgeandrout13@gmail.com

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
index 29771355cfce..256fea1e5c44 100644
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
+        /// Userland may not map this resource.
+        Exclusive = bindings::IORESOURCE_EXCLUSIVE,
+    }
+);
+
 /// Resource flags as stored in the C `struct resource::flags` field.
 ///
 /// They can be combined with the operators `|`, `&`, and `!`.
-- 
2.47.3

