Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295991;
	b=1EnXMRUitWOSpxV/I4nFrEcYo72mtVvpumMEQshZ9qn1yuu07zhQqqx/3EfcJeMhq/Rv
	 tjPrQYGvwA95pbeTCmwU0foJpP8jYRA7XX0dp5MDnJCs8nmcJgRmxwnwTUFXJV9hjOL2v
	 L5u7sgnmk/MtoTqvNzSbZkyGBHb2KrMmqfn4zoNLxEkCochFGNHHCtgHWTu7ygoajkStW
	 4bAhvwKUXt7tSpt85hsUW0kfH4jv2rq5BOcQ2g12usHItcaBmRgZ8nIL6+MGy5ULUJNIO
	 VM0jwi7znFetjEZZf30IaX5M+LRxZpaIza17ForR+sHIYO8foTDx63WXv/N2mmLR6aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fn9RCGn1feevPZOluW6+mUQ1n0suoMt3IiIXEimhQ14=;
	b=JgL7PgrJazQEM3z993JvwcjcujMj0GsaCrA3NWwu09yrrOT7au5HsIfYxCxKKcPTGRJL
	 YzzNGZjtc0hOm2mPnP4UbQ3o0mXIefHlIJn3C6LgjEu5IZdVXiAMmjYx03azRtWxeFlJW
	 nC//LSFMYoienxmDPzXP1fztNee4DF0wmHNj6rgNxXXtYtMNUM5wWyFJLbUzJB7CFlMx1
	 p2pAhyM8t0o+lmtuAUmOxOQchd+3wpPZfHCDo3tr4WYYwBuYHBbhA6tAaElJjPnH/vMxF
	 GYov4CSTyZHeealucl3dKKb5MutvCIu6pdqVAim20455f6cjM/roHg9Yj76rcri1y/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYMlYLw2;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0286606A31A
	for <rust-for-linux@vger.kernel.org>; Sat, 26 Dec 2026 14:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0286606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYMlYLw2
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so1598800f8f.3
        for <rust-for-linux@vger.kernel.org>; Sat, 26 Dec 2026 06:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798295989; x=1798900789; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fn9RCGn1feevPZOluW6+mUQ1n0suoMt3IiIXEimhQ14=;
        b=FYMlYLw2GbytUWw0Do2WnDGIn3M/wjacikpbN4qq3zfkbvF8H6ul4ZCnb0/RKX+xpe
         NY/FDg8I927UMKYBIDWVZry2ZCRvAg55uV+Wp/aSwhZpi4HTFtoHMr4UFKxHOFT2gETi
         8dfPxoj2TDL5bv3VlWkem5n5FYdBfUbPVbF/GxKxdbXJbDDQxnfRbDhsQGCRnkiUQ61/
         tm/cwcyTPda4ydg6DEHZAsptJj1zCN6BAwZtNKRxkO1bVt0+3lZiMSswAaR5iuWJrdy7
         QdxLgU9RtO8dE0MFe0B/gc+BzJHeYSo0x/LjD1ANta7NoqHXlIZPJ1VNH4MCnKu/AYUG
         tyJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798295989; x=1798900789;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fn9RCGn1feevPZOluW6+mUQ1n0suoMt3IiIXEimhQ14=;
        b=R5Q9DTT+Dg9fYAUDqXrKmuyx6RdtyZtn2/AkpgbvgR8KM36G0mheyUjrzMI8zDu/sx
         XaIAZtEpmsyHmRzhJ+b7PduhSJssybLV99QeYDXNA6yqVXRKDGZ346RgHbNWhT+kZ6BM
         0AzcP4uTtqTh7FtOWkkVTGzqDp/NKYTmBiKF5oo3Ln6ekF/IwzunH3t4UFgzqV+F99dZ
         ZSQ7tHRishCO+K5894M2wHdLHcWHxXVivEOVSjRoZMPp9hddvqkUVXMyDTtlfSgladzg
         w49KfJcYiI1Duxoq9jTd9ZE0vP0RqvR8MK9ZZrv8c5rO2ur1Bj9nlPgMdLX0B01oWykv
         Xgiw==
X-Forwarded-Encrypted: i=1; AL+hErFFxkQUhUZIDMOFaxbEeOvha0whqXohDHfZ5dTE+7CQo3j7QBIlOTjfP/gTXPdNnD941EYrt+G7efKtbGCytw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH9MxXusjC88nimUFs0V5uFzj4wc424MybPqePn2vA8lPTZ2Z6E
	z9yKJZxZdr5qGHUeiuNGr2ub3oinptlM+i26+zOU02krVtXjVs7+AjYT
X-Gm-Gg: AZFdTZf2GSgYb9YyyXkKe55Ztpp+StD80FHgALDSp713FJsHO2Nhpc3bmvPJrgTFkl9
	yoPWCtGFzDBPDCT40yWvGVTULNWV1n1UyC/qYDvrhPD4M6jssdOUlKglr8icfyl8uw5E9UzATqL
	qcpprrP+hxObHvEfRQJjeuCiTXnI9Chk28r1OZh7z5ca9ORNbI9bJdYjaqM5GJzXwCIgr3jpKnY
	f72rJdazE3N6F5NYB/9aOkb6rIrdNRm6mUnHGe3NB9rQzvqA6rNqZS5zYE8k3dQjuisB2Qpz+XF
	jWzOSTLgTkYlgbIooNWx7QpaJFv0titx0R9afONgsnkgxpYHOEWDaeZOFxgcEqHa5y9aKuBQ0Rg
	QPaKHdGuKH19+jvwFIANiqtVGXttLNodtSpxACqU0NZU9jZLyDYUF65/kNSZZiPxav4BBZl2ICQ
	q7Veh09HdLmAS9tdHjCO6xsxa4/O5BlPZ0yL62/6LTn70S5FlZ1xEntT/uO54gF3cz90tzf0FFQ
	AE6wBYv1Paw7EwWZ+eHWackdj9YqUFTEgYx/hrRe4RH0qbEtQfASrCKFq3mR4KF6cj+cqY4JVbp
	kGmomAWWG815Vh+iIUoQqaR7sCPy9eqM+iWYWn6exj9bx4Jd8GTsdNZK+hqAfP/H8Q==
X-Received: by 2002:a05:6000:2c06:b0:4f1:4c59:10e1 with SMTP id ffacd0b85a97d-4f14c591263mr14239576f8f.13.1798295989233;
        Sat, 26 Dec 2026 06:39:49 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm41545613f8f.25.2026.12.26.06.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:39:48 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Daniel Gomez <da.gomez@kernel.org>,
	Matthew Wilcox <willy@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	Bjorn Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur Ozkan <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] rust: alloc: preserve FOREIGN_ALIGN for boxed ZSTs
Date: Sat, 26 Dec 2026 17:39:42 +0300
Message-ID: <20261226143943.1806-1-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

For zero-sized types (ZSTs), ReallocFunc::call() previously produced a
dangling pointer aligned only to layout.align() via
dangling_from_layout(), violating Allocator::MIN_ALIGN's guarantee that
all returned pointers are at least MIN_ALIGN-aligned.

As a result, Box<T, A> for a ZST (such as KBox<()>) held a pointer like
0x1 even though <Box<T, A> as ForeignOwnable>::FOREIGN_ALIGN is
max(align_of::<T>(), A::MIN_ALIGN) (8 on x86_64). Calling
into_foreign() returned that under-aligned pointer, breaking XArray's
tagged pointer invariants and triggering an alignment panic under
CONFIG_RUST_DEBUG_ASSERTIONS=y.

Fix both layers:
- Have ReallocFunc::call() pass max(layout.align(), min_align) to
  dangling_from_layout() when size == 0 so Kmalloc, Vmalloc, and KVmalloc
  construct ZST allocations with at least MIN_ALIGN alignment.
- Ensure Box<T, A>::into_foreign() returns Self::FOREIGN_ALIGN for ZSTs
  (including boxes created via Box::from_raw() with minimal alignment)
  and share that path from Pin<Box<T, A>>::into_foreign().
- Add a KUnit test in allocator::tests covering KBox<()>, Pin<KBox<()>>,
  VBox<()>, KVBox<()>, and Box::from_raw() with minimal ZST alignment.

Closes: https://github.com/Rust-for-Linux/linux/issues/1277
Suggested-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
Tested in QEMU via kunit.py with CONFIG_RUST_DEBUG_ASSERTIONS=y:
rust_allocator (2/2), rust_rxarray (25/25), and rust_doctests_kernel (382/382) passed.

 rust/kernel/alloc/allocator.rs | 36 ++++++++++++++++++++++++++++++----
 rust/kernel/alloc/kbox.rs      | 11 +++++++++--
 2 files changed, 41 insertions(+), 6 deletions(-)

diff --git a/rust/kernel/alloc/allocator.rs b/rust/kernel/alloc/allocator.rs
index cd4203f27..4b913a3fe 100644
--- a/rust/kernel/alloc/allocator.rs
+++ b/rust/kernel/alloc/allocator.rs
@@ -70,17 +70,18 @@ struct ReallocFunc(
         u32,
         crate::ffi::c_int,
     ) -> *mut crate::ffi::c_void,
+    usize,
 );
 
 impl ReallocFunc {
     // INVARIANT: `krealloc_node_align` satisfies the type invariants.
-    const KREALLOC: Self = Self(bindings::krealloc_node_align);
+    const KREALLOC: Self = Self(bindings::krealloc_node_align, Kmalloc::MIN_ALIGN);
 
     // INVARIANT: `vrealloc_node_align` satisfies the type invariants.
-    const VREALLOC: Self = Self(bindings::vrealloc_node_align);
+    const VREALLOC: Self = Self(bindings::vrealloc_node_align, Vmalloc::MIN_ALIGN);
 
     // INVARIANT: `kvrealloc_node_align` satisfies the type invariants.
-    const KVREALLOC: Self = Self(bindings::kvrealloc_node_align);
+    const KVREALLOC: Self = Self(bindings::kvrealloc_node_align, KVmalloc::MIN_ALIGN);
 
     /// # Safety
     ///
@@ -126,7 +127,9 @@ unsafe fn call(
         };
 
         let ptr = if size == 0 {
-            crate::alloc::dangling_from_layout(layout)
+            let zst_layout =
+                Layout::from_size_align(0, layout.align().max(self.1)).unwrap_or(layout);
+            crate::alloc::dangling_from_layout(zst_layout)
         } else {
             NonNull::new(raw_ptr).ok_or(AllocError)?
         };
@@ -320,4 +323,29 @@ fn is_aligned_to(&self, align: usize) -> bool {
 
         Ok(())
     }
+
+    #[test]
+    fn test_zst_foreign_align() -> Result {
+        use core::pin::Pin;
+        use kernel::types::ForeignOwnable;
+
+        fn check<T: ForeignOwnable>(value: T) {
+            let ptr = value.into_foreign();
+            assert_eq!(ptr as usize % T::FOREIGN_ALIGN, 0);
+            // SAFETY: `ptr` was just returned by `T::into_foreign()`.
+            unsafe { drop(T::from_foreign(ptr)) };
+        }
+
+        check(KBox::new((), GFP_KERNEL)?);
+        check(Pin::from(KBox::new((), GFP_KERNEL)?));
+        check(VBox::new((), GFP_KERNEL)?);
+        check(KVBox::new((), GFP_KERNEL)?);
+
+        // Also verify ZST boxes constructed with minimal alignment via `Box::from_raw`.
+        let dangling = NonNull::<()>::dangling().as_ptr();
+        // SAFETY: `dangling` is non-null and aligned for `()`.
+        check(unsafe { Box::<(), Kmalloc>::from_raw(dangling) });
+
+        Ok(())
+    }
 }
diff --git a/rust/kernel/alloc/kbox.rs b/rust/kernel/alloc/kbox.rs
index 2c929eb1c..ac9a415c6 100644
--- a/rust/kernel/alloc/kbox.rs
+++ b/rust/kernel/alloc/kbox.rs
@@ -525,7 +525,14 @@ unsafe impl<T, A> ForeignOwnable for Box<T, A>
         Self: 'a;
 
     fn into_foreign(self) -> *mut c_void {
-        Box::into_raw(self).cast()
+        if core::mem::size_of::<T>() == 0 {
+            // Consume `self` without running the destructor or freeing; for ZSTs no memory is
+            // allocated and `FOREIGN_ALIGN` is a non-null dangling pointer well-aligned for `T`.
+            let _ = Box::into_raw(self);
+            Self::FOREIGN_ALIGN as *mut c_void
+        } else {
+            Box::into_raw(self).cast()
+        }
     }
 
     unsafe fn from_foreign(ptr: *mut c_void) -> Self {
@@ -566,7 +573,7 @@ unsafe impl<T, A> ForeignOwnable for Pin<Box<T, A>>
 
     fn into_foreign(self) -> *mut c_void {
         // SAFETY: We are still treating the box as pinned.
-        Box::into_raw(unsafe { Pin::into_inner_unchecked(self) }).cast()
+        <Box<T, A> as ForeignOwnable>::into_foreign(unsafe { Pin::into_inner_unchecked(self) })
     }
 
     unsafe fn from_foreign(ptr: *mut c_void) -> Self {
-- 
2.53.0.windows.1

