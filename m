Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651258;
	b=yQe4w/9sB1StKFdZOC/5V24mAsTWZkku1N2cVn8NbfFpvMUvs/Aetiqc8UAP9U6pJHP5
	 oW5Pa/bUkD/UosmUK1BgSWMb7qYX9Dq0nxcKgjsWsafWULGpKekdEd2jkZzlkapdUqsMX
	 /RnEAAO2xa8yc4poF2iYdXxgsSa2d5tVR2tOo2eCkzyhkswoDrIhnzQER7ZNGtaMUs1tZ
	 +t8TYHmbTodnPsdewG9UNq81weDaAaicBOpB7K0Y0jprzp1+J22KAR9BGlyuWE6zVwiO6
	 +5Xp181FO264cYKodsFWXz1JwCHUv8RSnk2CCdLIqNmOgvaC/xhOy+bei/uldKSCT9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=0BbeMhKWeJYt/XP0TZrKx1oQQwTW3wptVUUxdmuWVyw=;
	b=TjJU/4wk0GEINxp0S2qiXrYGgKrItoJ9XAh37w3EXJBRJ+w0KNd9VcsuSKfWdUZvsAsa
	 N5DN760XZP3y6/XQ269p64rGj5KYIYdeN/ZFKyh7qiwBdirS+MEOemZWcQTLyvLFXrYOL
	 IxHKY7kaUQOsHu5kfl+ZhINA1+JRGK1H4F6x7FtW+cyyfBXMBJBGFVzB/tfe1mLya6GOO
	 TZxjOGiP0W7V5O/Y+457foLuu/kBk8iiey3GJaD3xBcHMuY/5NozZOY8b9q3TOIp85Xge
	 DOkRDO94svedFGUdiVBTfIxPcaIYBipHe3LwEbyrUgG9FvpwW4/kLhS38iaqEKVmSPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P+//AzP7";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677EF606A31D
	for <rust-for-linux@vger.kernel.org>; Mon,  7 Dec 2026 13:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 677EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+//AzP7
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0414c1062so19686465ad.2
        for <rust-for-linux@vger.kernel.org>; Mon, 07 Dec 2026 05:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796651258; x=1797256058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0BbeMhKWeJYt/XP0TZrKx1oQQwTW3wptVUUxdmuWVyw=;
        b=P+//AzP72R5Pvp3qJYaoMHjkBzc3AKxBFvyJNQSZ8vDpQzojb3LdMUfMvtpBVUgHqa
         v6eucwOqKx5+D9Hwzw2+7Hc1y+U4BKr2ET2UyoQ3XSCJNP59/iIeGN+qk3HOdLnFtIRP
         ueqAldxY2CvZ0qI3sHGSdauZspdgpPs5Dnjh2bxh+eQHaso6xaXR+WyFPMa7V5w/44ct
         9eqIvldncC68N/Ad0xEcDkuQfUxdwUxwFVOg86TCXg2Qp0Wk0sgb8vBHjTvyb1ddp/Jn
         4A/WEMKd4y2a093D4GzU6rSzEx+LkvrCVrdqrkfooG9z992fXchHD9uWHc0XFd2wLVaW
         ZmzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651258; x=1797256058;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0BbeMhKWeJYt/XP0TZrKx1oQQwTW3wptVUUxdmuWVyw=;
        b=p2M1tkxh+9Mk1zH9LQofk5GTkiX92uyw8anmT96aM6+5dkF8s88ue653Lx74KurAOt
         aCl2K8v2THHZeSgD0En6sBLC4BRFdk6kWPbEcZHD01x44ReYqNoJEp//mMqGQlPbwjBp
         k9rbgMwqSiooP4X2p1m/g+KxOWw993PsXoKvRW8LpdzWUxFMwtu0pGzyeHDPC5OIyTev
         u95zZU5HBtj9LboXRMZgjA1cgcOp75kb3tHf5PHPnZoW7oREE2qCHw4ygkLh8Jyuucox
         hYTFLQ7oLjuVPaYOXFC5HC5RTExy7mRjnVEkCoN3EOtEnAaOs0R0QDATlaiLOD38tVTu
         iMRA==
X-Forwarded-Encrypted: i=1; AL+hErE2dchh/rTzUKTyjsMbVcHkBLvNIK1E1+H3ybzXaNl4rP9lPIX3O8f46857p9YTWk+cHDts4jqv5fOCTUhbkQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEGEl23Rxx5VbbtZi+6O5RqtXd1FGwQh7HgTge6OQGNJuSv5Ik0
	LZkbhQYCO5Vvszj2DfKd4Me4iVwhUb46lW1XVbEE+M6lPe0YAzjd+5Rh
X-Gm-Gg: AZFdTZeDFYn7RCgJXmKlPrTdhnhkmzbejtiIYlIPdR4rjmKSMdB248MUeSdhvPJICAF
	nqIu2ma1UkMnxoXLIqgbz3cTvSPQcrWCOtexbFUD1hy+4UrrVRa6vqydU28Tn3/zCFoLHnmhgGL
	YKRRKU9T4T5W6SyPvTUnwhFYkcnK1N3+5Lb5+mQfJraxC50nZ9uXKw5umRTXWSP36l+dNqf7g5C
	zW2MLQykXFu6qXMcF+KHr43k9Jimlo1eWXtqUQuUkv2bW3AA5cjWgqLwtyI1qlLJzx+smckWgUa
	XSvdrS0zDiTpLYx8YYVSIL4ksTF42tUGvlybicmmBLS5MkUn5oRe0RQFcUSG5wt3rRr8+VHdgO5
	qauRD+SbFU1rY4HnZlIACGddGDMN5aJttefM+CVih/RiIL/ocPnYu49uyVWrJijfU0lTmz1igYs
	ALMmLsAb0cKhdy1wvI8yl0ZKnpRSrnQqTBecIoc4BiZDwXXATkkGHYC8g5jPfMqDJjQQXnKXI+s
	8b9emknow/2fixbgxDqnJIbxUw5N/75XWNfDHsGEVSEivz9K7IH5TEnYZotrLifqtkeZHlzeCyg
	Wb5i1/3ky3yEcbbHhk/z43ekZ9aRWmrpBIizXginUxePC2xGmWELVxM6TWcImdBnDiTAPwE4qFr
	EGKPPaUVqA5rUCY59ZM56lBCp
X-Received: by 2002:a17:903:350c:b0:2ea:fb8b:258d with SMTP id d9443c01a7336-2f1ba00a22fmr99953795ad.6.1796651257472;
        Mon, 07 Dec 2026 05:47:37 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e04esm50626375ad.9.2026.12.07.05.47.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:47:37 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Asahi Lina <lina+kernel@asahilina.net>,
	Lyude Paul <lyude@redhat.com>,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust: drm: gem: validate the object type when looking up a handle
Date: Mon,  7 Dec 2026 21:47:14 +0800
Message-ID: <20261207-emailbox-review-0006-v1-1-71ac62a864d7@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261207-emailbox-review-0006-54c92db617bb
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

The GEM handle table belongs to a drm_file and can contain objects
allocated by the C helpers as well as Rust objects. The shmem allocation
operations expose drm_gem_shmem_dumb_create() and
drm_gem_shmem_prime_import_sg_table(), which can create plain C shmem
objects. Looking up such a handle and converting it to the driver's Rust
object type interprets memory beyond the C allocation as Rust fields.

Check the free callback before converting a lookup result to Self, and
release the lookup reference if the object belongs to another
implementation. Require both sealed IntoGEMObject implementations to
provide this check and document the pointer validity requirement.

The existing driver type constraints identify the Rust object type once
the C helper objects have been excluded. Tyr currently has no caller of
lookup_handle(), so this addresses soundness of the abstraction.

Fixes: c284d3e42338 ("rust: drm: gem: Add GEM object abstraction")
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0006

Reviewed the error paths, revised the code and commit messages, and
ran local validation.

Validation used Linux 7.4-rc5, rustfmt, checkpatch and LLVM kbuild with
CLIPPY=1 for rust/kernel.o, tyr.o and rnull.o. Hardware timeout and
module-unload behaviour have not been tested on a running kernel.

Tyr currently has no lookup_handle() caller. Please consider the
backport scope together with users of the DRM Rust abstractions.
---
 rust/kernel/drm/gem/mod.rs   | 44 +++++++++++++++++++++++++++++++++++++++++---
 rust/kernel/drm/gem/shmem.rs | 14 ++++++++++++++
 2 files changed, 55 insertions(+), 3 deletions(-)

diff --git a/rust/kernel/drm/gem/mod.rs b/rust/kernel/drm/gem/mod.rs
index 85657a39e146..1749d080fef9 100644
--- a/rust/kernel/drm/gem/mod.rs
+++ b/rust/kernel/drm/gem/mod.rs
@@ -122,6 +122,19 @@ pub trait IntoGEMObject: Sized + super::private::Sealed {
     /// - The caller promises that holding the immutable reference returned by this function does
     ///   not violate rust's data aliasing rules and remains valid throughout the lifetime of `'a`.
     unsafe fn from_raw<'a>(self_ptr: *mut bindings::drm_gem_object) -> &'a Self;
+
+    /// Returns whether `obj` was allocated by this implementation.
+    ///
+    /// Generic GEM helpers may put objects of another implementation into the
+    /// same `drm_file` handle namespace (for example, the C shmem helpers used
+    /// by `drm_gem_shmem_dumb_create()`). A handle therefore does not, on its
+    /// own, prove that the object is an instance of `Self`.
+    ///
+    /// # Safety
+    ///
+    /// `obj` must point to a valid, reference-counted GEM object whose function
+    /// table remains valid and unchanged for the duration of the call.
+    unsafe fn is_valid_object(obj: *mut bindings::drm_gem_object) -> bool;
 }
 
 extern "C" fn open_callback<T: DriverObject>(
@@ -168,6 +181,20 @@ unsafe fn from_raw<'a>(self_ptr: *mut bindings::drm_gem_object) -> &'a Self {
         // function
         unsafe { &*crate::container_of!(Opaque::cast_from(self_ptr), Object<T, Ctx>, obj) }
     }
+
+    unsafe fn is_valid_object(obj: *mut bindings::drm_gem_object) -> bool {
+        // SAFETY: The caller guarantees that the object and its function table are valid.
+        let funcs = unsafe { (*obj).funcs.as_ref() };
+
+        funcs.is_some_and(|funcs| {
+            funcs.free.is_some_and(|free| {
+                core::ptr::fn_addr_eq(
+                    free,
+                    Self::free_callback as unsafe extern "C" fn(*mut bindings::drm_gem_object),
+                )
+            })
+        })
+    }
 }
 
 /// Base operations shared by all GEM object classes
@@ -195,6 +222,9 @@ fn create_handle<D, F>(&self, file: &drm::File<F>) -> Result<u32>
     }
 
     /// Looks up an object by its handle for a given `File`.
+    ///
+    /// Returns [`ENOENT`] if the handle does not exist, or [`EINVAL`] if the
+    /// object was allocated by a different GEM implementation.
     fn lookup_handle<D, F>(file: &drm::File<F>, handle: u32) -> Result<ARef<Self>>
     where
         Self: AllocImpl<Driver = D> + AlwaysRefCounted,
@@ -207,12 +237,20 @@ fn lookup_handle<D, F>(file: &drm::File<F>, handle: u32) -> Result<ARef<Self>>
             return Err(ENOENT);
         }
 
+        // SAFETY: The lookup reference keeps the object and its immutable function table alive.
+        if !unsafe { Self::is_valid_object(ptr) } {
+            // SAFETY: `drm_gem_object_lookup()` returned an owned reference.
+            unsafe { bindings::drm_gem_object_put(ptr) };
+            return Err(EINVAL);
+        }
+
         // SAFETY:
         // - A `drm::Driver` can only have a single `File` implementation.
         // - `file` uses the same `drm::Driver` as `Self`.
-        // - Therefore, we're guaranteed that `ptr` must be a gem object embedded within `Self`.
-        // - And we check if the pointer is null befoe calling from_raw(), ensuring that `ptr` is a
-        //   valid pointer to an initialized `Self`.
+        // - `is_valid_object()` checked that the object uses this implementation's free callback,
+        //   excluding objects allocated by the C helpers. Together with the driver type above,
+        //   this ensures that `ptr` is embedded in an initialized `Self`.
+        // - The lookup reference keeps the object alive until ownership is passed to the `ARef`.
         let obj = unsafe { Self::from_raw(ptr) };
 
         // SAFETY:
diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index 24cb5343e0db..e6d85874550f 100644
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -380,6 +380,20 @@ unsafe fn from_raw<'a>(obj: *mut bindings::drm_gem_object) -> &'a Self {
             &*container_of!(obj, Self, obj)
         }
     }
+
+    unsafe fn is_valid_object(obj: *mut bindings::drm_gem_object) -> bool {
+        // SAFETY: The caller guarantees that the object and its function table are valid.
+        let funcs = unsafe { (*obj).funcs.as_ref() };
+
+        funcs.is_some_and(|funcs| {
+            funcs.free.is_some_and(|free| {
+                core::ptr::fn_addr_eq(
+                    free,
+                    Self::free_callback as unsafe extern "C" fn(*mut bindings::drm_gem_object),
+                )
+            })
+        })
+    }
 }
 
 impl<T: DriverObject> driver::AllocImpl for Object<T> {

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-emailbox-review-0006-54c92db617bb

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

