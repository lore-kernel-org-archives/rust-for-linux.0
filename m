Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384958;
	b=mt60haq4CsCZzyawETElNnVbFZa3IWxM8raRWXUl12O3h4Du1reU4j7EKNhKZMuW0yuy
	 3hM38J9SO9CTnj6uTa23nA+LJ4S4yHSHe5BJlgJkFZOYNZMdofR4+V3nYfjgbuEOS6GGe
	 mbFeh7vWTYMwAtI6LYxq5mlNY507KRoH3m4e6BO2mspe0O1dOBN2yktukmCupaEv3Hme0
	 pPj9zw4SPU3xM1geCBj5ZMcglNwQ74fOrA+9KIXAXYSYuYII8rcETV3/fRiElro2+l749
	 P3fKiA63l9eHEdtIOAtD2FsirksSYbilEOJQWSvJlfCgpKb3k5GPsGCILIuLI+YIzeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=qleU6ZaeHuOLv8EzzyKhumqvN9ZdZUwsDL7QJ97SNkc=;
	b=wcSwy4Xh2QVzbDwlSyanFHzDsh/6/hIIMe4xDSrjiQn33UI17aIDx4CvZM3GHEWE2vrg
	 fi4vGwVs7CJPqqUohs9ajICADYMEN04i1DjBir7yaoDxbZB7aT7XANdYC7Bc5BnTIbHCT
	 72hdp0rKMRsaYFc4613A0gkDy8X/2vOIq4njjJtGeJfSBoyg43n/0982CDHrEC2K2Xk4Z
	 nAyMpp5raIAPRBOCQAMA6PAiXMHHVpAYlPxgIR5To73nyio3+F9GSLzsq3zX6IdydPGv0
	 dBF7TAghMLxH47nEcOnerXguj2YLrWuEm5x/7drkiFJqgNk9KW+PXnamjDoefiQLV7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KPI9CO8n;
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06D7606A32F
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 11:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B06D7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KPI9CO8n
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c525e30e645so45835566b.3
        for <rust-for-linux@vger.kernel.org>; Fri, 04 Dec 2026 03:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796384956; x=1796989756; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qleU6ZaeHuOLv8EzzyKhumqvN9ZdZUwsDL7QJ97SNkc=;
        b=KPI9CO8ncyqewZKJPAoGAKwocQ9QYMo0xg3AEkuS/tziLi/NujfyfFv5MR/FUmqcnR
         a5/bC3x3LrDDR5FPTaLUp0ZYs/2+MIzQfDUlVbzPXYx3ayBtL1+rNEXDbp6YPFETU2++
         bGzvgv+XSZyrmyh01Eca0JqsgmHP+nrEEkchrlW7mZsgTiwx28+yzG3LZGdftARQlKy0
         mDh72PlhYsu7uxvCPO6KOP3tD75+/obmeM4ksrYzHuLFJxymMGZ9Dx+60rmjTeTnbnKN
         54ghCJJzzPhbCMsGSyTMLqoDqMCVD7DrJr5NY8Yz7NZXTBVxmYg9blstjfFlQ94L2gp1
         YdUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384956; x=1796989756;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qleU6ZaeHuOLv8EzzyKhumqvN9ZdZUwsDL7QJ97SNkc=;
        b=DhSsoA55hv/jM4Uc0ZtMm6oo+wcsALlfi99W23XVGNmJMeAO8a54SwzmgoQxfwNAlv
         /zkvtrR9h6EIbwb2zlP67UD2QUNlxeN7BUqEvIjp77/Oz3Hm/7LtPfzxpB8S6iOCTw8L
         7GZ7bwCAmM8SrivAyGLPD82TRm84RtMqIAvHqVFD6Gx4tS9+Pc0S8JBJkoqZYprwmqXp
         3tq5cr6xKTX9C0UN+GzTtuquXQS2NOmt90BOt4CtRG3WQP6KcHNjzvfzePqJrrZoyF6g
         XQf2X2EwwSCY1ySrhYmS7s7tXKmpXkdUHC9asktrMK0KbfVjnMUgyC7cwZI+omfkTpab
         JVgg==
X-Forwarded-Encrypted: i=1; AL+hErHXRqK5nkVSBF5ro5BSPXiRhwIy8E6IqvRJaaHeFMW7Z03SSKBp8AA1+IcvvZ10LaPpOjqMnU4qil2uaAEs1w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9s4lthE3+GYsII9BrIgEzDSDp7PwgvxCmRzKT46oo6lTq1TzDb
	OJvJnyD7ioDIOzGPr5/TQUNTwEj3CqwUNQxNsO4cb2pl+rI6c79MjHe6MBGgUYNw67cvembCeXi
	swDHawHZe7y8fNkbpKA==
X-Received: from ejvi3.prod.google.com ([2002:a17:906:4ec3:b0:c51:a9b5:4329])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:86aa:b0:c51:24a3:208 with SMTP id a640c23a62f3a-c5262473941mr116140966b.9.1796384956076;
 Fri, 04 Dec 2026 03:49:16 -0800 (PST)
Date: Fri,  4 Dec 2026 11:49:14 +0000
In-Reply-To: <20261203-rust-drm-gem-shmem-imported-sgt-v3-5-8ca393e83e20@jannau.net>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
 <20261203-rust-drm-gem-shmem-imported-sgt-v3-5-8ca393e83e20@jannau.net>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204114914.2151379-1-aliceryhl@google.com>
Subject: Re: [PATCH v3 5/5] rust: drm: gem: shmem: Do not free SG table of
 imported objects
From: Alice Ryhl <aliceryhl@google.com>
To: Janne Grunau <j@jannau.net>
Cc: Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	"=?UTF-8?q?Onur=20=C3=96zkan?=" <work@onurozkan.dev>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Deborah Brouwer <deborah.brouwer@collabora.com>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev, 
	stable+noautosel@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 03, 2026 at 11:14:09AM +0100, Janne Grunau wrote:
> GEM shmem objects imported through gem_prime_import_sg_table wrapping
> drm_gem_shmem_prime_import_sg_table() do not own their SG table.
> SGTableMap::drop() must not free it since it will be freed on exporter
> side once the DMAbuf is not used anymore.
>
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> Fixes: 616c229ab010 ("rust: drm: gem: Introduce shmem::Object::sg_table()")
> Cc: stable+noautosel@kernel.org # no in-tree users
> Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
> Signed-off-by: Janne Grunau <j@jannau.net>

The code change itself looks good to me. Could we also update the
`# Invariants` and doc comments on `Object<T>` and `SGTableMap<T>` to
document imported objects? Something along the lines of:

diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -98,6 +98,11 @@
 ///
 /// - `obj` contains a valid initialized `struct drm_gem_shmem_object` for the lifetime of this
 ///   object.
+/// - If `self.is_imported()` is true, `(*self.obj.get()).sgt` was initialized at import time to a
+///   valid, pinned, DMA-mapped `struct sg_table` that remains valid and unmodified until
+///   `drm_gem_shmem_release()` tears down the `dma_buf` attachment in `free_callback`.
+/// - If `self.is_imported()` is false, `(*self.obj.get()).sgt` is owned by `sgt_res` (initialized
+///   at most once by `SGTableMap::new()` and unmapped/freed when `SGTableMap` is dropped).
 #[repr(C)]
 #[pin_data]
 pub struct Object<T: DriverObject> {
@@ -105,7 +110,8 @@
     obj: Opaque<bindings::drm_gem_shmem_object>,
     /// Parent object that owns this object's DMA reservation object.
     parent_resv_obj: Option<ARef<Object<T>>>,
-    /// Devres object for unmapping any SGTable on driver-unbind.
+    /// Devres object revoking SGTable access on driver-unbind (and unmapping it for non-imported
+    /// objects).
     sgt_res: ManuallyDrop<SetOnce<Devres<SGTableMap<T>>>>,
     #[pin]
     /// Lock for protecting initialization of `sgt_res`.
@@ -582,14 +588,18 @@
 
 /// A reference to a GEM object that is known to have a mapped [`SGTable`].
 ///
-/// This is used by the Rust bindings with [`Devres`] in order to ensure that mappings for SGTables
-/// on GEM shmem objects are revoked on driver-unbind.
+/// This is used by the Rust bindings with [`Devres`] to revoke Rust access to a GEM shmem object's
+/// [`SGTable`] on driver-unbind. For non-imported objects, dropping this value also unmaps and
+/// frees the underlying `struct sg_table`; for PRIME-imported objects, the `dma_buf` attachment
+/// mapping is torn down by `drm_prime_gem_destroy()` when the GEM object is freed.
 ///
 /// # Invariants
 ///
-/// - `self.obj` always points to a valid GEM object.
-/// - This object is proof that `self.obj.owner.sgt_res` has an initialized and valid pointer to an
-///   [`SGTable`].
+/// - `self.obj` always points to a valid [`Object`] for the lifetime of `self`.
+/// - `(*self.obj.as_ref().as_raw_shmem()).sgt` points to an initialized, valid `struct sg_table`
+///   that is not modified or freed for the lifetime of `self`.
+/// - If `!self.obj.as_ref().is_imported()`, `self` owns `(*self.obj.as_ref().as_raw_shmem()).sgt`
+///   and is responsible for unmapping and freeing it on drop.
 ///
 /// [`SGTable`]: scatterlist::SGTable
 pub struct SGTableMap<T: DriverObject> {
@@ -616,21 +626,27 @@
         }
         let _lock = DmaResvGuard::new(obj);
 
-        // SAFETY: We acquired the lock needed for calling this function above
-        // and the GEM object is not imported.
+        // SAFETY:
+        // - We acquired the `dma_resv` lock above.
+        // - Per our type invariants, since `!obj.is_imported()`, `self` owns `shmem->sgt` and it
+        //   is valid and initialized.
         unsafe { bindings::__drm_gem_shmem_free_sgt_locked(obj.as_raw_shmem()) };
     }
 }
 
 impl<T: DriverObject> SGTableMap<T> {
     fn new(obj: &Object<T>) -> impl Init<Self, Error> {
-        // INVARIANT:
-        // - We call drm_gem_shmem_get_pages_sgt below and check whether or not it succeeds,
-        //   fulfilling the invariant of SGTableMap that the object's `sgt` field is initialized.
         // SAFETY:
         // - `obj` is fully initialized, making this function safe to call.
         from_err_ptr(unsafe { bindings::drm_gem_shmem_get_pages_sgt(obj.as_raw_shmem()) })?;
 
+        // INVARIANT:
+        // - `SGTableMap` is only stored in `obj.sgt_res` (initialized at most once under
+        //   `obj.sgt_lock` and dropped in `free_callback` before `obj` is released), so
+        //   `self.obj` remains valid for the lifetime of `self`.
+        // - `drm_gem_shmem_get_pages_sgt()` succeeded above: for imported objects this reuses
+        //   the pre-populated `sgt` (valid until `drm_gem_shmem_release()`); for non-imported
+        //   objects it allocates and DMA-maps `sgt` exclusively for `self`.
         Ok(Self { obj: obj.into() })
     }
 }

Alice
