Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798072186;
	b=0lgHfoTojIe4c91CnT5awcwMIRfHkhhccxbfI/0QGTcDd4R8XspWlHI8gXZRHABhgV08
	 j9WlbCjLnJQadql/694VCzIDH11TQ0hucKiqrcVC1NJnErGH58CcyMmzuMxzJu7ALEeg9
	 VrUwlT74iW9ECNbZ9VNG9MyeT0nS0+pUFhxkNSl9+pSxJAp/lkpH13Hfnhq2q4skYpm3E
	 B20rvGLgxFy1eeFVMcjG8CiN2QGt0b/WFsMwM8kelSlOwFlDtZufTh9ZddnJvEJ16a6dH
	 7qAjJmc9fe/c9yhAOccPE95D+/qH00kZE0CekL1HTjucwArow3ZKLPX6QIGd9ycfqvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072186;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PHZEL3SU+exqqrh9Baq+/G1tUcqXYCoQ8clMci7jgv4=;
	b=AbwUlwsieHDKeXX0nQa60apCMd8CqAN97y6BUL7PsNZUSuaUFtBJMPeox2EUt64+fzP5
	 PeRu+TdYACxANA7AHh742f2nHBO5S4pOy3CUxXQfVOZCXGtBJ4c91MKeL50GohINbDEbd
	 /Mynk5qk7O4eD90qpFTJvP6Ws6AS9Afx+rfhV6NLgplEKFWX7H8eHtBZ1IdoIN18GEc/R
	 sukl5l6NAT4IH2bqmCsKM4Lbu6E16+F48PJkJSbjtduvD8NywF6oUhh3zMnPEDuWZBtxB
	 r9/MIhGknIN79HvHiaRNYKjy29Moad2uMcN3bNe9uD6zzBG0patIrJSaKKC8VVD4POg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=aAB8c+cm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7580606A333;
	Thu, 24 Dec 2026 00:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7580606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=aAB8c+cm
ARC-Seal: i=1; a=rsa-sha256; t=1798072146; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=MUXHOAI8FVUa9srhrnwXOIChpX8FLC4CWHr2Z8Q5yi0rpOQYQSi6lfw1xVj8i8jQRzYz48j+zcaQ8dsQfP2iA58ytpLy88hshPp43MvYluoh+S6RX+OJxWGqQnXLIFMQKJXuSES9ucyNXc9bq/4MeRts7+PD1Ej2jPOmtFqbJUY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798072146; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=PHZEL3SU+exqqrh9Baq+/G1tUcqXYCoQ8clMci7jgv4=; 
	b=AojKKXOU4H6h72BA9LRPHYv6U1fxSo3/3NsTsg8pVCcTI/VVwPQJa9cF/TllpW/L7ydRDmg6WXJ3ijRzn8isy9QLiTI7emcHnagiFRTpYjF1VNZWdiL0pTUJ8QLisMGd07I31DnEkOB15g81q7P8bIhxHycI1klsMNAtAWG9Iss=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
	dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256; b=aAB8c+cm5zkSBQBMzGlkmRK0n9EnrpHpIuIWkzKYVtxTe6O47PmzfiYYRTkBEaY3AFkT5BvnXxKe1L/hcWKXZIFSd4Y8dThiJXXuKakI8w1yTyYXww7pYSvkFTDH18/EyKVIr3TIOPrIdhSOrMJoCRMf8Zk+5vjYN79yZvLqXI4=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=PHZEL3SU+exqqrh9Baq+/G1tUcqXYCoQ8clMci7jgv4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179807214362892.14358621183123;
	Wed, 23 Dec 2026 16:29:03 -0800 (PST)
From: Deborah Brouwer <deborah.brouwer@collabora.com>
Date: Wed, 23 Dec 2026 17:28:49 -0700
Subject: [PATCH 2/3] rust: drm: gem: shmem: add mmap_callback()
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
Message-Id: <20261223-b4-mmap_callback-v1-2-b20e6c9e5943@collabora.com>
References: <20261223-b4-mmap_callback-v1-0-b20e6c9e5943@collabora.com>
In-Reply-To: <20261223-b4-mmap_callback-v1-0-b20e6c9e5943@collabora.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ke Sun <sunke@kylinos.cn>, 
 Alvin Sun <alvin.sun@linux.dev>, Sami Tolvanen <samitolvanen@google.com>, 
 Deborah Brouwer <deborah.brouwer@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2559;
 i=deborah.brouwer@collabora.com; h=from:subject:message-id;
 bh=QM0kkSQWE6zNoyKSduutOaYt/aY/jcBxpEHjLBmLs80=;
 b=owGbwMvMwCVWuULzOU9c7WvG02pJDNk66d4WLnPPlwROeKeQNfFj0f2NB3dceTD/F8eBVOFuH
 95Fq95XdZSyMIhxMciKKbKctTfqEa96b6Q7/38zzBxWJpAhDFycAjCR4DuMDG9dPD1sxEJv3vIo
 W3u6Z2nBBLkkf9niktraDXb5yxrUOBkZTlrFnS7faszkn7m08urrJWlvDIxed6yY3uF2/NL3tyy
 72AE=
X-Developer-Key: i=deborah.brouwer@collabora.com; a=openpgp;
 fpr=CD3F328C177AEF322D9FFF8379A829E70C5E7DEB

Currently, the mmap entry in the GEM shmem object vtable points directly
to bindings::drm_gem_shmem_object_mmap(). This prevents drivers from using
the mmap() hook introduced in the DriverObject trait.

Create a new mmap_callback() for gem shmem objects and use it to call the
driver hook and return any driver errors before proceeding to call
bindings::drm_gem_shmem_object_mmap().

Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>
---
 rust/kernel/drm/gem/shmem.rs | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index 4c3943d9af7f..b534ac37f8ed 100644
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -144,7 +144,7 @@ impl<T: DriverObject> Object<T> {
         get_sg_table: Some(bindings::drm_gem_shmem_object_get_sg_table),
         vmap: Some(bindings::drm_gem_shmem_object_vmap),
         vunmap: Some(bindings::drm_gem_shmem_object_vunmap),
-        mmap: Some(bindings::drm_gem_shmem_object_mmap),
+        mmap: Some(Self::mmap_callback),
         vm_ops: &raw const bindings::drm_gem_shmem_vm_ops,
         ..pin_init::zeroed()
     };
@@ -160,6 +160,28 @@ pub fn dev(&self) -> &Device<T::Driver> {
         unsafe { Device::from_raw((*self.as_raw()).dev) }
     }
 
+    extern "C" fn mmap_callback(
+        obj: *mut bindings::drm_gem_object,
+        vma: *mut bindings::vm_area_struct,
+    ) -> core::ffi::c_int {
+        // SAFETY:
+        // - This callback is installed only in the vtable of Self.
+        //   GEM handle creation and PRIME import ensure that objects exposed
+        //   to userspace are of the driver's associated Object type (aka DriverAllocImpl<T>).
+        // - The caller holds a GEM reference for the duration of the callback.
+        // - GEM objects support concurrent shared references.
+        let shmem_obj: &gem::DriverAllocImpl<T> = unsafe { IntoGEMObject::from_raw(obj) };
+
+        if let Err(e) = T::mmap(shmem_obj) {
+            return e.to_errno();
+        }
+
+        // SAFETY: As established above, `obj` points to the base field of a
+        // valid drm_gem_shmem_object. `vma` is the VMA supplied by the DRM
+        // core for this mmap operation.
+        unsafe { bindings::drm_gem_shmem_object_mmap(obj, vma) }
+    }
+
     extern "C" fn free_callback(obj: *mut bindings::drm_gem_object) {
         // SAFETY:
         // - DRM always passes a valid gem object here

-- 
2.56.0

