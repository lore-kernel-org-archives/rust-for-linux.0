Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798580420;
	b=pTyIR7FJed6llbdHg8eBfI0ervNaLKkOd/1gIcDMXM9NmRLUrz0T8AFLCCsbXpK6MMrU
	 AwjHNX93KxhsWSZ1OkZHo9kBbF19t6xJkjq7uBvVyoA4TqZ0addsLlgtwtg5obxeXHd2O
	 zJ1gnrQdRhCv/1e3A29OC/xI5ZZoZfXY5dk3GqxrznkeLts5nMgkEA9SLlLoTMcMmPVkO
	 vjJYJBhjUwF/NIMqVt+f9/aZhRnZXXTo1ngogMOm5B5mXSONI4XbMUQgpDwZtsOfxre+Z
	 Khtc2SurLebDuIhpXIkSW09SOq3pXSMYTwvZNLMUPGXqGq+EpB3vhp4DSRugWFeuRxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580420;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=h9xoHuL84z7umdxDsxe40TtZAy72rxxO3w1EY0R6SvE=;
	b=rEjyLYqk4aHdDcyDlcMxngu3wSDcQuYqxs36PEFr8hIZAQefRP8NIaOYa5ifZEZHAsSB
	 4d7AKcGy1lYIuO6NXDgp+bhXR6I6QAg4rgJPKlauTQsH3C812TLV4w8DSXRkprcvoZxKT
	 TiF/J4tgsRtHmVhOCEeZoFs53/6wGeo5AEWQuzzf22oUdNPradAnrgR3jBhmZF9YouwUa
	 BOYPvJgKaig4BHW5y214xiNlT+RmUBbOY2x45wIyU+51Mf7FIpjLNtEMvYYVP+k/5+BOe
	 42TkE7Sio/t+RHH3drnmsDowX5nBypXQfzYteBlSyH1M3KrdS/EHpCR2oecA3C1Qh+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=EGVaNfpK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8587C606A682;
	Tue, 29 Dec 2026 21:40:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8587C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=EGVaNfpK
ARC-Seal: i=1; a=rsa-sha256; t=1798580379; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=L8/ma3go2YxqJxiP2EvNwvcy+UUy2NE+yYLmlmxks3a44ARvumNXW811GtYe3eOxQXpkJMXP63SVO8o3GVSDeIax2GZBj5dpVMynrkThaGmD4RDwrYGXoQJhpD45Jz+QY4P9KyAow4BMVFw/mnVBh1kOHv5niWdHnJ4W7eDgb4Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798580379; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=h9xoHuL84z7umdxDsxe40TtZAy72rxxO3w1EY0R6SvE=; 
	b=jYssKlLQ3bBn5vosnCMepRwCejjimQqCOWlLAGF7SP85u0Z63LXQkQT7cDVeyYOgbUQ2gIPjUJRmHWL/qsMSQ0Nhsnj9DhuFBtuOFmYzKunDY4l5t6juXTRyjpED9Mt/0pA59zkHomJJ0yfN7hSE8IfW0OuOFon5zZwcmyoC7rE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
	dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256; b=EGVaNfpKwwGEAmEvdvM1qmDj7tkDvxpr27GuwXSFgUc218Obwx8CmNRg4ons3RUDENBwFAv1oc7FdYE7u0FzNDQCb4TchqefmUTT0XALirNGHzYxlOEuFQk3OwPUdMVL2oxAAiWJUI72IJf5pbJZqt3MBBun24AZpdQZyCJbQcY=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=h9xoHuL84z7umdxDsxe40TtZAy72rxxO3w1EY0R6SvE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798580377723587.2881410900843;
	Tue, 29 Dec 2026 13:39:37 -0800 (PST)
From: Deborah Brouwer <deborah.brouwer@collabora.com>
Date: Tue, 29 Dec 2026 14:39:28 -0700
Subject: [PATCH v2 2/3] rust: drm: gem: shmem: add mmap_callback()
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
Message-Id: <20261229-b4-mmap_callback-v2-2-cd95df2112e7@collabora.com>
References: <20261229-b4-mmap_callback-v2-0-cd95df2112e7@collabora.com>
In-Reply-To: <20261229-b4-mmap_callback-v2-0-cd95df2112e7@collabora.com>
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
 Deborah Brouwer <deborah.brouwer@collabora.com>, 
 Daniel Almeida <daniel.almeida@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2605;
 i=deborah.brouwer@collabora.com; h=from:subject:message-id;
 bh=CPhI8muYljFjdcG6jOdfULunqtphptu7tSWvD8E/0XA=;
 b=owGbwMvMwCVWuULzOU9c7WvG02pJDNkmGlOXGDNef3XL7WWC0t8s/5ezPuneeBk++/ZXj/s+8
 vYX2D6ndZSyMIhxMciKKbKctTfqEa96b6Q7/38zzBxWJpAhDFycAjCRlM+MDMsKrwYaTnzjV7hD
 8//x33lTf+pwv7t52/7Wmaqcr8uOnjnP8N9tUvHB5ZVCBq537f2Pplad+uh8+XHGs8+VAZxzi3d
 UdvABAA==
X-Developer-Key: i=deborah.brouwer@collabora.com; a=openpgp;
 fpr=CD3F328C177AEF322D9FFF8379A829E70C5E7DEB

Currently, the mmap entry in the GEM shmem object vtable points directly
to bindings::drm_gem_shmem_object_mmap(). This prevents drivers from using
the mmap() hook introduced in the DriverObject trait.

Create a new mmap_callback() for gem shmem objects and use it to call the
driver hook and return any driver errors before proceeding to call
bindings::drm_gem_shmem_object_mmap().

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>
---
 rust/kernel/drm/gem/shmem.rs | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index 4c3943d9af7f..2f5c44a96d99 100644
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
+    ) -> c_int {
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
2.98.0

