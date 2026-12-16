Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410711;
	b=gE8n4iK/mQdeG8x1hBW4ZaxI9mhxL2cPLmjVGV0K2ubeQiGQT7NFDh8YXuu+UjYiYvQ2
	 4vIN4nBTIgjYiLgPaxgHLzBDMvD8h/RoDpgd78EzhJt77WU2m62ZZ7dFF7XpyjJnb+K3k
	 LZzowU4k1goNEQ1YlzmrSKwuchx82L66PgHaRGZGclbGWk/DVT0OyssxQGZSJk79YL63Z
	 NQJPDM3qFZ2nxbTIXWyU/5XP+bV9oUMXARUCGA1hfrUzS0eWNQ8JQXJx6rfmqHzZ8epro
	 XnsbGOgOZAZJnUlnl2EJOyfh6O0SRKHCPbgfBrmT56w7eUYPHxd7RBsDI4ro4ZE8oyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410711;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:Date:Subject:
	 MIME-Version:Message-Id:References:In-Reply-To:To:Cc:
	 X-Developer-Signature:X-Developer-Key:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=nK+6qvXB7HqXwUkrOPTPAefTnU7PtcqSK+6/mlDzHbY=;
	b=WoJaLA+y2/3sdnHtPqLailtTjB60xYK1O0uxSBe4d9bznWxbsyIGjDHjzeZFMjytRWc4
	 +a+3zRKwr4JRdobr0SR7hIuP1Hm4fBOh85k3k741DvtXF8zEDX/F5SySFhFLi+I9g9/h0
	 70e4BpC4MkDoUNE+stnriKJONGE8AErYc3jc8f8oEFpOXvyv8zbyzBqIrFBJv/xPbk1VJ
	 LKxerG6DnVwHnaiGL/EBQIwYabKGLTR/XCJkY8HMMEaPZgzbBzP+Rc4S6PjsAsh1TEp/i
	 gVmh8HTpPOPHKHy2cSsgQGyFo6y3WVzlfpUB92bhc5iGz8ffZ/5Djs2jGq0d5cZuPUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RLaaO9zY;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42ABC606A321
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 08:45:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42ABC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RLaaO9zY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797410710;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nK+6qvXB7HqXwUkrOPTPAefTnU7PtcqSK+6/mlDzHbY=;
	b=RLaaO9zYEjdVTAnn1SWy7VY3QEgTBfqCobeIxryFNYoMYbv+i/HbebKb0rWjecwBjxFiqG
	MiAr7S4z+MJvXndChhEtcvDkuxSRb92+JvEfIJcK+Gp0p4RPzQowBF7yGZ1z79jc9YFks7
	N0HAiXHCtfRIkxpdyUSEO2M21GpwKSo=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-94-kZnyuVO7PSq0a1Uc3k9xNg-1; Wed,
 16 Dec 2026 08:45:06 +0000
X-MC-Unique: kZnyuVO7PSq0a1Uc3k9xNg-1
X-Mimecast-MFC-AGG-ID: kZnyuVO7PSq0a1Uc3k9xNg_1797410703
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 171B11956094;
	Wed, 16 Dec 2026 08:45:03 +0000 (UTC)
Received: from aesteve-thinkpadp1gen8.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2DAF318004F9;
	Wed, 16 Dec 2026 08:44:56 +0000 (UTC)
From: Albert Esteve <aesteve@redhat.com>
Date: Wed, 16 Dec 2026 09:44:23 +0100
Subject: [PATCH 5/7] rust: drm: add bridge consumer abstractions
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261216-drm_bridge_bindings-v1-5-6d6239c260c0@redhat.com>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
In-Reply-To: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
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
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Igor Korotin <igor.korotin@linux.dev>
Cc: rust-for-linux@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Albert Esteve <aesteve@redhat.com>, mripard@kernel.org, 
 luca.ceresoli@bootlin.com
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797410662; l=9818;
 i=aesteve@redhat.com; s=20260827; h=from:subject:message-id;
 bh=6rKE9MC2wGCoBA53NlPt9UOgR22shEV2ycqXAbkUZC4=;
 b=dPO9ZkN+y3XnKyGjmFEfDlhL7/+2s8ipNVBbq/P2MBxNsgmc5lqccN1MelBPPQhGhw6yDsxAi
 tNjTiFts0HkBxjXAyfzBR20FxotbsKowEPpj1y4dCTUbznABPsu7HcW
X-Developer-Key: i=aesteve@redhat.com; a=ed25519;
 pk=zI2RBeZgocwYm3AkJW4CtjoJnKoDZrfBl1xe5Ed6h+U=
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-MFC-PROC-ID: x3s3c-3EiMvuXjkzPELduY_zNy3Z4EVsU1PekfFJpR4_1797410703
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Add a Rust abstraction for the DRM bridge subsystem, covering
the consumer side of the bridge API.

`Bridge` wraps a reference-counted `struct drm_bridge` and
implements `AlwaysRefCounted`. It exposes consumer-side
operations (attaching the bridge to an encoder chain,
filling connector modes, and reading EDID data and notifying
hot plug detection status) and provides the `from_of_node()`
associated method for looking up a registered bridge by
device tree node.

`AttachFlags` wraps `enum drm_bridge_attach_flags` and allows
combining the flags passed to `attach()`.

Since `of_drm_find_and_get_bridge()` is a static inline stub
when `CONFIG_OF` is disabled, add a C helper so that it is
always callable from Rust bindings.

Following patches will handle the producer side.

Signed-off-by: Albert Esteve <aesteve@redhat.com>
---
 rust/bindings/bindings_helper.h |   1 +
 rust/helpers/drm.c              |   8 ++
 rust/kernel/drm/bridge.rs       | 176 ++++++++++++++++++++++++++++++++++++++++
 rust/kernel/drm/mod.rs          |   1 +
 4 files changed, 186 insertions(+)

diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
index 6e3a3044b909..0713927dc020 100644
--- a/rust/bindings/bindings_helper.h
+++ b/rust/bindings/bindings_helper.h
@@ -30,6 +30,7 @@
 
 #include <linux/acpi.h>
 #include <linux/gpu_buddy.h>
+#include <drm/drm_bridge.h>
 #include <drm/drm_connector.h>
 #include <drm/drm_device.h>
 #include <drm/drm_drv.h>
diff --git a/rust/helpers/drm.c b/rust/helpers/drm.c
index 65f3f22b0e1d..470ec3b00122 100644
--- a/rust/helpers/drm.c
+++ b/rust/helpers/drm.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 
+#include <drm/drm_bridge.h>
 #include <drm/drm_gem.h>
 #include <drm/drm_gem_shmem_helper.h>
 #include <drm/drm_vma_manager.h>
@@ -75,4 +76,11 @@ rust_helper_drm_gem_shmem_object_mmap(struct drm_gem_object *obj, struct vm_area
 }
 
 #endif /* CONFIG_DRM_GEM_SHMEM_HELPER */
+
+__rust_helper struct drm_bridge *
+rust_helper_of_drm_find_and_get_bridge(struct device_node *np)
+{
+	return of_drm_find_and_get_bridge(np);
+}
+
 #endif /* CONFIG_DRM */
diff --git a/rust/kernel/drm/bridge.rs b/rust/kernel/drm/bridge.rs
new file mode 100644
index 000000000000..0cbf9492c30e
--- /dev/null
+++ b/rust/kernel/drm/bridge.rs
@@ -0,0 +1,176 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! DRM bridge abstractions.
+//!
+//! C header: [`include/drm/drm_bridge.h`](srctree/include/drm/drm_bridge.h)
+
+use crate::{
+    bindings,
+    drm::{
+        connector::{Connector, ConnectorStatus},
+        edid::Edid,
+        encoder::Encoder,
+    },
+    error::to_result,
+    of,
+    prelude::*,
+    sync::aref::{ARef, AlwaysRefCounted},
+    types::Opaque,
+};
+use core::ops::BitOr;
+use core::ptr::{null_mut, NonNull};
+
+/// Flags for [`Bridge::attach`].
+#[derive(Clone, Copy)]
+pub struct AttachFlags(bindings::drm_bridge_attach_flags);
+
+impl AttachFlags {
+    /// When this flag is set the bridge shall not create a drm_connector.
+    pub const NO_CONNECTOR: Self =
+        Self(bindings::drm_bridge_attach_flags_DRM_BRIDGE_ATTACH_NO_CONNECTOR);
+}
+
+impl BitOr for AttachFlags {
+    type Output = Self;
+
+    fn bitor(self, rhs: Self) -> Self::Output {
+        Self(self.0 | rhs.0)
+    }
+}
+
+/// A DRM bridge object.
+///
+/// Wraps `struct drm_bridge`. Instances are reference-counted via `drm_bridge_get()` and
+/// `drm_bridge_put()`; use `ARef<Bridge>` to hold an owned reference.
+///
+/// # Invariants
+///
+/// The inner pointer is always a valid, non-null pointer to a `struct drm_bridge` with a
+/// positive reference count.
+#[repr(transparent)]
+pub struct Bridge(Opaque<bindings::drm_bridge>);
+
+impl Bridge {
+    /// Creates a reference from a raw pointer.
+    ///
+    /// # Safety
+    ///
+    /// `ptr` must be a valid, non-null `struct drm_bridge` pointer that remains
+    /// valid for the lifetime `'a`.
+    pub unsafe fn from_raw<'a>(ptr: *mut bindings::drm_bridge) -> &'a Self {
+        // SAFETY: Caller guarantees `ptr` is valid and lives for `'a`.
+        unsafe { &*ptr.cast() }
+    }
+
+    /// Returns the raw pointer to the underlying `struct drm_bridge`.
+    pub fn as_raw(&self) -> *mut bindings::drm_bridge {
+        self.0.get()
+    }
+
+    /// Called by a kms driver to link the bridge to an encoder's chain. The `previous`
+    /// argument specifies the previous bridge in the chain. If `None`, the bridge is
+    /// linked directly at the encoder's output. Otherwise it is linked at the
+    /// previous bridge's output.
+    ///
+    /// If non-`None`, the previous bridge must already be attached by a call to this
+    /// function.
+    ///
+    /// The bridge to be attached must have been previously added to the global
+    /// bridge list with `drm_bridge_add()`.
+    pub fn attach(
+        &self,
+        encoder: &Encoder,
+        previous: Option<&Bridge>,
+        flags: AttachFlags,
+    ) -> Result {
+        // SAFETY: `encoder.as_raw()`, `self.as_raw()` and the `previous` bridge
+        // (if any) are valid pointers by their type invariants. On success,
+        // `drm_bridge_attach()` takes its own reference on the attached bridge.
+        to_result(unsafe {
+            bindings::drm_bridge_attach(
+                encoder.as_raw(),
+                self.as_raw(),
+                previous.map_or(null_mut(), |p| p.as_raw()),
+                flags.0,
+            )
+        })
+    }
+
+    /// Fill all modes currently valid for the sink into the connector.
+    ///
+    /// If the bridge supports output modes retrieval, as reported by the
+    /// DRM_BRIDGE_OP_MODES bridge ops flag, call &drm_bridge_funcs.get_modes to
+    /// fill the connector with all valid modes and return the number of modes
+    /// added. Otherwise return 0.
+    pub fn get_modes(&self, connector: &Connector) -> Result<i32> {
+        // SAFETY: `self.as_raw()` and `connector.as_raw()` are valid pointers
+        // by their type invariants. The C function returns the number of modes
+        // added, or a negative errno on failure.
+        let ret = unsafe { bindings::drm_bridge_get_modes(self.as_raw(), connector.as_raw()) };
+        if ret < 0 {
+            Err(Error::from_errno(ret))
+        } else {
+            Ok(ret)
+        }
+    }
+
+    /// Notify the bridge of a hot plug detection status change.
+    ///
+    /// Call &drm_bridge_funcs.hpd_notify with the given status, and the
+    /// previously registered hot plug detection callback, if any. This function
+    /// is meant to be called by bridge drivers, in case of a change in the
+    /// output status, and should only be used in combination with
+    /// DRM_BRIDGE_OP_HPD.
+    pub fn hpd_notify(&self, status: ConnectorStatus) {
+        // SAFETY: `self.as_raw()` is a valid pointer by the type invariants,
+        // and `status` maps to a valid `enum drm_connector_status` value.
+        unsafe { bindings::drm_bridge_hpd_notify(self.as_raw(), status as _) }
+    }
+
+    /// Read the EDID data of the connected display.
+    ///
+    /// If the bridge supports output EDID retrieval, as reported by the
+    /// DRM_BRIDGE_OP_EDID bridge ops flag, call &drm_bridge_funcs.edid_read to
+    /// get the EDID and return it. Otherwise return `None`.
+    ///
+    /// Ownership of the returned EDID is transferred to the caller; it is
+    /// released when the returned [`Edid`] is dropped.
+    pub fn edid_read(&self, connector: &Connector) -> Option<Edid> {
+        // SAFETY: `self.as_raw()` and `connector.as_raw()` are valid pointers
+        // by their type invariants. Ownership of the returned EDID is
+        // transferred to us; the caller frees it via `drm_edid_free()`.
+        let ptr = unsafe { bindings::drm_bridge_edid_read(self.as_raw(), connector.as_raw()) };
+        Edid::from_raw_owned(ptr)
+    }
+
+    /// Look up a bridge by device tree node.
+    ///
+    /// Returns the bridge registered for `node` with its reference count
+    /// incremented, or `ENODEV` if no bridge is registered for the node.
+    pub fn from_of_node(node: &of::Node) -> Result<ARef<Self>> {
+        // SAFETY: `node.as_raw()` is a valid `struct device_node` pointer by
+        // the type invariants. The function returns NULL when no bridge is
+        // registered for the node, and a bridge with an incremented
+        // reference count otherwise.
+        let ptr = unsafe { bindings::of_drm_find_and_get_bridge(node.as_raw().cast_mut()) };
+        if ptr.is_null() {
+            return Err(ENODEV);
+        }
+        // SAFETY: `ptr` is non-null and we own the reference count taken by
+        // the lookup; the new `ARef` takes it over.
+        Ok(unsafe { ARef::from_raw(NonNull::new_unchecked(ptr.cast())) })
+    }
+}
+
+// SAFETY: By the type invariants, this type is always refcounted.
+unsafe impl AlwaysRefCounted for Bridge {
+    fn inc_ref(&self) {
+        // SAFETY: The type invariant guarantees the pointer is valid.
+        unsafe { bindings::drm_bridge_get(self.as_raw()) };
+    }
+
+    unsafe fn dec_ref(obj: NonNull<Self>) {
+        // SAFETY: The existence of `obj` guarantees the refcount is positive.
+        unsafe { bindings::drm_bridge_put(obj.cast().as_ptr()) };
+    }
+}
diff --git a/rust/kernel/drm/mod.rs b/rust/kernel/drm/mod.rs
index 954ae3c932f1..58da59824eef 100644
--- a/rust/kernel/drm/mod.rs
+++ b/rust/kernel/drm/mod.rs
@@ -2,6 +2,7 @@
 
 //! DRM subsystem abstractions.
 
+pub mod bridge;
 pub mod connector;
 pub mod device;
 pub mod driver;

-- 
2.55.0

