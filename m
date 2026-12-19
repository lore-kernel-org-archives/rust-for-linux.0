Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797705828;
	b=nDLja5siwKx4pHnVUllHKzsUdY1K36DcoH8X4bvpX32XrcX+mg3+B5KQzGLpCirplC5j
	 BUBf+xjLlhI/PNKBNPsuNhi65mU1f8+jjYoPq6HlPD7MvFWqWDBJbG9HwXSCNNZRpUg3o
	 /pSeQ62FljsjA+yerInd6S+PYJhzMRpeBN3SjZDlJmYLUkWdv23dtjREbSlpwnxhHdD8Y
	 ohhqH1Oq/a7J3Lp9569fiCsqW65m7zR2gfCgZ4NkMAAApLiFqwjYQ87EJENsCHvlWETL3
	 jVXH0WtVrIfxHTTx6Wmf8U7wPVdy+2TerRz37Z2TTGgDjbCfOe12KagNjYNE0MQvrJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797705828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6tG146U4wPYorNCaFq3herBymCZ69l6KBi4KQhGHyTs=;
	b=Ob/yYhCXExVkaADH/GNSyOAvJ27aQFlCZ6Zyb3uy9hXO6b8+4ASJWiJu1xUroyppeGU3
	 JejT15DuEglDqHWn9MoKaDrHPjKB2bQuNaRPtZLBzlPusu95pPEANvAWmwebpJwPesuRR
	 l0rZScqVo1tADFnPJz523eRkK1K6YrqcSFlrpRzn+4pdFnsjZZrB5BJqNoA81OhIDfyOF
	 c9yrG7bxzy934E4Yyw9F3rOXiBXfB4DUGCrWtOSGr7qbgYJdhWFZP8oZpCIc+fIwO5f+2
	 hrBK/uJJ29joCNYeDA3UiktH2xAROCOp9jXAoVKCDcIHILGODmC9AOBBk2QV0r4AbUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akw8pkhQ;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F24B1606A333
	for <rust-for-linux@vger.kernel.org>; Sat, 19 Dec 2026 18:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F24B1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akw8pkhQ
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4d26094beso26606437b3.1
        for <rust-for-linux@vger.kernel.org>; Sat, 19 Dec 2026 10:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797705826; x=1798310626; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6tG146U4wPYorNCaFq3herBymCZ69l6KBi4KQhGHyTs=;
        b=akw8pkhQWTCUFYdUXIF1O6pG8ySS86o2u5JDqXI9sZEaSn0C2ISEAyj50dk+rjY7fa
         f3Vcp4blLB0ltFPvKXUoIFPwJul33o5J50xSdU6Rcjk3cUlmYiFtXdHuzzqPijF4iCiV
         ouZMK/4qG7NV8kj6hUKQYAf4ZBzMUbqttC3+Sr5PWHU0SSRxcOHDdC4qY/IpeDnxfY2J
         7aMiVqeVFHueVrO4R3KfqZI6QiH+sjMOD1gI7QYRILiooLnZpHUXp9qnWDW65TzFbIya
         vAjkPmcUtRbYVYEyU1EtIeQD0uzygVke9YcHPN44v4mOKn3TCvVBvRVsW8OUfAFavkcd
         phcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797705826; x=1798310626;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6tG146U4wPYorNCaFq3herBymCZ69l6KBi4KQhGHyTs=;
        b=JvUaCyKSGAqGX9m9VNXnuosKMWcf7v6XWuB+gvgrphusHWyFij5sU97HYds1ZDObjO
         FRf92lKI/+duGPHV//JLrVEnCoAjET/OzOXtQhu0Eo+4jjjnEzfUO6DHisC5DiFYEbkn
         myECenhnNi3RosYdMenzRUwjO5D6J0DLew74fvt2vt6yA+YMKjlHfWut9tfxG8akEaHq
         TCsSnTsYw7ysJSYdW2gdrmjYIsgMelFEvUz6xJ8X6sZAZuU40hus31tC3dbvNeUWZXEQ
         roXbOIif4BgQBwvyJ6szORvVNfeOQH5rph2fZmmGWAe/7bbmIxYW/vAfmf77GGqkUJQs
         Y+bQ==
X-Forwarded-Encrypted: i=1; AL+hErEuzxRUDYGUBVQG6l8NGXVF6+S98HjASELLzxTNgQGuRFy/kMv9bB5ePBUItc7DW6faxXJlHi7+P2xNJfQ1hg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH0TLEA2JAqSeoE/fVJa1DOwxNSQp8dj2bFrIbRCLPZO4jkWSDc
	zLjvtSI/TF4XxanEM+zoUhKZqCS9kt5+7t46z/NEuNfuIAj2Z4Y+K3y+
X-Gm-Gg: AZFdTZfkgoM6YGWRR2T78kKknAnrDAJ33zG5HXfq2nAxDnvtHOMmNUjz9bCQ80vFZFT
	li9Bo4DWRzIPJw0q2ADs1u7nEbwT89HWCXFefgEBwI7z8Kznj/G2xBj0I/+cBn7qvtYXlLqJrgZ
	h0ahdXHABv+Lo78VfGI9AkoGUUJWYw62b33+zrWK6ZDVuBkd5bmzEvr/xYUDx2FngtNFEChlT70
	IXoA4WzjbtsDp8/pFG3mEejpZfoJZv0c9sGNb9z2eh+lbOVKyuZ1xrMttZNnl9aUBEUxVrlSQm1
	Wl7XF5pAGCeptEo2C4Sl8BhUl3qxDVOYK6qEydsI2zqgDyR0PMSq3mssNCgfSilsrP4Otq+OcsZ
	m5DN4kostp0KbRZ60N5hfYox43lQZ68krXDW1WdiOEbH0bMmJaaKbMp998kJ8/b5Wp8A7Tdrd4+
	NtpV9r4hfQaK8LZzEtkL8vpHyipb5LHQ4D4rIb9q56Ny/aecBHzBzZw2pr+2J4k0P0b/Bu2AV/S
	INn1ADlqnHMh5vNYqaeaxTvmDT2Y8S7QsaQavxlt4gG0tkQ6DU6USHSpP31saisY5p+KxcxnbEG
	rAV8/kD31aR0gm3DttN+jyehK4o6QOGMAbqv+Mofn6nz5KFpUsDA4qJ+HjZmJpC6HIdwlwnKqKB
	f5Hd5iwmwxtZF5rxGTEng9ZLMdXDyNNTvRAiXR8cEJ3MfSazD43i694nENPtHoTcDhifXXrmJXa
	L0I62PY5ATwZXhFAaOXRW6ljvWenZHlb7UHfucoiVuiEb8A21xq6emu+/16clv+IyMGt0juxZeV
	y7tCfIDlFmeIHl/fIG55A==
X-Received: by 2002:a05:690c:585:b0:8b0:881d:aadb with SMTP id 00721157ae682-8b8e336b321mr9940047b3.32.1797705826237;
        Sat, 19 Dec 2026 10:43:46 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([181.63.25.35])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e86f19sm11601327b3.19.2026.12.19.10.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:43:46 -0800 (PST)
Message-ID: <6b26d062.fc9e4c51.348578.f035@mx.google.com>
Date: Sat, 19 Dec 2026 10:43:46 -0800 (PST)
From: Nicolas Ceron <nicocerond@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>
Cc: Georgios Androutsopoulos <georgeandrout13@gmail.com>, Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Uladzislau Rezki <urezki@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn?= Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, Onur =?utf-8?q?=C3=96zkan?= <work@onurozkan.dev>, stable@vger.kernel.org, rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] rust: alloc: align zero-sized allocations to Allocator::MIN_ALIGN
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Currently, `ReallocFunc::call()` handles zero-sized allocations by
returning `dangling_from_layout(layout)`, which constructs a dangling
pointer using only `layout.align()`. For a boxed zero-sized type such
as `KBox<()>` (or `VBox<()>`, `KVBox<()>`), this yields pointer `0x1`,
violating both `Allocator::MIN_ALIGN` and `ForeignOwnable::FOREIGN_ALIGN`
(which is `max(align_of::<T>(), A::MIN_ALIGN)`).

In particular, storing a `KBox<()>` in an `XArray` triggers a debug
assertion or corrupts the entry because `XArray` relies on the low
alignment bits promised by `FOREIGN_ALIGN`.

Fix this by making `dangling_from_layout<A: Allocator>()` align dangling
pointers to `max(layout.align(), A::MIN_ALIGN)` using
`core::ptr::without_provenance_mut()`, and passing the allocator type
from `ReallocFunc::call<A: Allocator>()`.

Also update `Box::pin_slice()` to initialize its backing `Vec` with a
dangling pointer aligned to `max(align_of::<T>(), A::MIN_ALIGN)` when
`len == 0 || size_of::<T>() == 0`, preserving both the `Box` alignment
invariant and address stability for pinned ZSTs. Update the safety and
guarantee documentation on `Allocator` and `Box`, and add a KUnit test
covering ZST alignment across `KBox`, `VBox`, `KVBox`, `Pin<KBox<()>>`,
over-aligned ZSTs, `KBox::pin_slice()`, and `XArray<KBox<()>>`.

Reported-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Closes: https://github.com/Rust-for-Linux/linux/issues/1277
Fixes: 1b1a946dc2b5 ("rust: alloc: specify the minimum alignment of each allocator")
Cc: stable@vger.kernel.org
Suggested-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Nicolas Ceron <nicocerond@gmail.com>
---
Changes in v2:
- Add Reported-by and Cc: stable tags (Miguel Ojeda).
- Add base-commit trailer via git format-patch --base.
- Resend unwrapped as 7bit plain text via SMTP.
- Link to v1: https://lore.kernel.org/rust-for-linux/CAJF0BdEZmTchOTsEpCeV9T5rh-THy3asRCyHv=Y5jJ-B6B4XBA@mail.gmail.com/

 rust/kernel/alloc.rs           | 16 ++++----
 rust/kernel/alloc/allocator.rs | 69 ++++++++++++++++++++++++++++++----
 rust/kernel/alloc/kbox.rs      | 39 ++++++++++++-------
 3 files changed, 96 insertions(+), 28 deletions(-)

diff --git a/rust/kernel/alloc.rs b/rust/kernel/alloc.rs
index 3e149165d..4fbc1bda8 100644
--- a/rust/kernel/alloc.rs
+++ b/rust/kernel/alloc.rs
@@ -181,8 +181,9 @@ pub unsafe trait Allocator {
     ///
     /// # Guarantees
     ///
-    /// Any pointer allocated by this allocator is guaranteed to be aligned to `MIN_ALIGN` even if
-    /// the requested layout has a smaller alignment.
+    /// - `MIN_ALIGN` is a power of two.
+    /// - Any pointer allocated by this allocator, including for zero-sized layouts, is guaranteed
+    ///   to be aligned to `MIN_ALIGN` even if the requested layout has a smaller alignment.
     const MIN_ALIGN: usize;
 
     /// Allocate memory based on `layout`, `flags` and `nid`.
@@ -197,7 +198,7 @@ pub unsafe trait Allocator {
     /// When the return value is `Ok(ptr)`, then `ptr` is
     /// - valid for reads and writes for `layout.size()` bytes, until it is passed to
     ///   [`Allocator::free`] or [`Allocator::realloc`],
-    /// - aligned to `layout.align()`,
+    /// - aligned to `max(layout.align(), Self::MIN_ALIGN)`,
     ///
     /// Additionally, `Flags` are honored as documented in
     /// <https://docs.kernel.org/core-api/mm-api.html#mm-api-gfp-flags>.
@@ -280,10 +281,11 @@ unsafe fn free(ptr: NonNull<u8>, layout: Layout) {
     }
 }
 
-/// Returns a properly aligned dangling pointer from the given `layout`.
-pub(crate) fn dangling_from_layout(layout: Layout) -> NonNull<u8> {
-    let ptr = layout.align() as *mut u8;
+/// Returns a properly aligned dangling pointer from the given `layout` for allocator `A`.
+pub(crate) fn dangling_from_layout<A: Allocator>(layout: Layout) -> NonNull<u8> {
+    let align = core::cmp::max(layout.align(), A::MIN_ALIGN);
+    let ptr = core::ptr::without_provenance_mut(align);
 
-    // SAFETY: `layout.align()` (and hence `ptr`) is guaranteed to be non-zero.
+    // SAFETY: `layout.align()` (and hence `align` and `ptr`) is guaranteed to be non-zero.
     unsafe { NonNull::new_unchecked(ptr) }
 }
diff --git a/rust/kernel/alloc/allocator.rs b/rust/kernel/alloc/allocator.rs
index cd4203f27..eaa4f01d1 100644
--- a/rust/kernel/alloc/allocator.rs
+++ b/rust/kernel/alloc/allocator.rs
@@ -88,11 +88,12 @@ impl ReallocFunc {
     ///
     /// # Guarantees
     ///
-    /// This method has the same guarantees as `Allocator::realloc`. Additionally
+    /// This method has the same guarantees as [`Allocator::realloc`] for allocator `A`.
+    /// Additionally:
     /// - it accepts any pointer to a valid memory allocation allocated by this function.
     /// - memory allocated by this function remains valid until it is passed to this function.
     #[inline]
-    unsafe fn call(
+    unsafe fn call<A: Allocator>(
         &self,
         ptr: Option<NonNull<u8>>,
         layout: Layout,
@@ -126,7 +127,7 @@ unsafe fn call(
         };
 
         let ptr = if size == 0 {
-            crate::alloc::dangling_from_layout(layout)
+            crate::alloc::dangling_from_layout::<A>(layout)
         } else {
             NonNull::new(raw_ptr).ok_or(AllocError)?
         };
@@ -164,7 +165,7 @@ unsafe fn realloc(
         let layout = Kmalloc::aligned_layout(layout);
 
         // SAFETY: `ReallocFunc::call` has the same safety requirements as `Allocator::realloc`.
-        unsafe { ReallocFunc::KREALLOC.call(ptr, layout, old_layout, flags, nid) }
+        unsafe { ReallocFunc::KREALLOC.call::<Self>(ptr, layout, old_layout, flags, nid) }
     }
 }
 
@@ -236,7 +237,7 @@ unsafe fn realloc(
     ) -> Result<NonNull<[u8]>, AllocError> {
         // SAFETY: If not `None`, `ptr` is guaranteed to point to valid memory, which was previously
         // allocated with this `Allocator`.
-        unsafe { ReallocFunc::VREALLOC.call(ptr, layout, old_layout, flags, nid) }
+        unsafe { ReallocFunc::VREALLOC.call::<Self>(ptr, layout, old_layout, flags, nid) }
     }
 }
 
@@ -261,7 +262,7 @@ unsafe fn realloc(
 
         // SAFETY: If not `None`, `ptr` is guaranteed to point to valid memory, which was previously
         // allocated with this `Allocator`.
-        unsafe { ReallocFunc::KVREALLOC.call(ptr, layout, old_layout, flags, nid) }
+        unsafe { ReallocFunc::KVREALLOC.call::<Self>(ptr, layout, old_layout, flags, nid) }
     }
 }
 
@@ -269,8 +270,18 @@ unsafe fn realloc(
 #[macros::kunit_tests(rust_allocator)]
 mod tests {
     use super::*;
-    use core::mem::MaybeUninit;
-    use kernel::prelude::*;
+    use core::{
+        mem::MaybeUninit,
+        pin::Pin, //
+    };
+    use kernel::{
+        prelude::*,
+        types::ForeignOwnable,
+        xarray::{
+            AllocKind,
+            XArray, //
+        }, //
+    };
 
     #[test]
     fn test_alignment() -> Result {
@@ -320,4 +331,46 @@ fn is_aligned_to(&self, align: usize) -> bool {
 
         Ok(())
     }
+
+    #[test]
+    fn test_zst_alignment() -> Result {
+        #[repr(align(8192))]
+        struct LargeAlignZst;
+
+        fn check_foreign_align<T: ForeignOwnable>(value: T) {
+            let ptr = value.into_foreign();
+            assert_eq!(ptr as usize % T::FOREIGN_ALIGN, 0);
+
+            // SAFETY: `ptr` was returned by `into_foreign` above and has not been reclaimed.
+            unsafe { drop(T::from_foreign(ptr)) };
+        }
+
+        check_foreign_align(KBox::new((), GFP_KERNEL)?);
+        check_foreign_align(VBox::new((), GFP_KERNEL)?);
+        check_foreign_align(KVBox::new((), GFP_KERNEL)?);
+
+        let pinned: Pin<KBox<()>> = KBox::new((), GFP_KERNEL)?.into();
+        check_foreign_align(pinned);
+
+        check_foreign_align(KBox::new(LargeAlignZst, GFP_KERNEL)?);
+        check_foreign_align(VBox::new(LargeAlignZst, GFP_KERNEL)?);
+        check_foreign_align(KVBox::new(LargeAlignZst, GFP_KERNEL)?);
+
+        let empty_slice: Pin<KBox<[u8]>> =
+            KBox::pin_slice::<_, _, Error, _>(|_i| Ok::<u8, Error>(0), 0, GFP_KERNEL)?;
+        assert_eq!(empty_slice.as_ptr() as usize % Kmalloc::MIN_ALIGN, 0);
+
+        let zst_slice: Pin<KBox<[()]>> =
+            KBox::pin_slice::<_, _, Error, _>(|_i| Ok::<(), Error>(()), 4, GFP_KERNEL)?;
+        assert_eq!(zst_slice.as_ptr() as usize % Kmalloc::MIN_ALIGN, 0);
+
+        let xa = KBox::pin_init(XArray::<KBox<()>>::new(AllocKind::Alloc1), GFP_KERNEL)?;
+        let mut guard = xa.lock();
+        assert!(guard
+            .store(0, KBox::new((), GFP_KERNEL)?, GFP_KERNEL)
+            .is_ok());
+        assert!(guard.get(0).is_some());
+
+        Ok(())
+    }
 }
diff --git a/rust/kernel/alloc/kbox.rs b/rust/kernel/alloc/kbox.rs
index 2c929eb1c..389125590 100644
--- a/rust/kernel/alloc/kbox.rs
+++ b/rust/kernel/alloc/kbox.rs
@@ -97,8 +97,8 @@
 ///
 /// # Invariants
 ///
-/// `self.0` is always properly aligned and either points to memory allocated with `A` or, for
-/// zero-sized types, is a dangling, well aligned pointer.
+/// `self.0` is always aligned to `A::MIN_ALIGN` as well as `T`, and either points to memory
+/// allocated with `A` or, for zero-sized values, is a dangling pointer.
 #[repr(transparent)]
 #[derive(core::marker::CoercePointee)]
 pub struct Box<#[pointee] T: ?Sized, A: Allocator>(NonNull<T>, PhantomData<A>);
@@ -172,7 +172,8 @@ impl<T, A> Box<T, A>
     /// aligned for and holds a valid `T`. The caller passes ownership of the allocation to the
     /// `Box`.
     ///
-    /// For ZSTs, `raw` must be a dangling, well aligned pointer.
+    /// For ZSTs and empty slices, `raw` must be a dangling pointer aligned to both `T` and
+    /// `A::MIN_ALIGN`.
     #[inline]
     pub const unsafe fn from_raw(raw: *mut T) -> Self {
         // INVARIANT: Validity of `raw` is guaranteed by the safety preconditions of this function.
@@ -274,8 +275,9 @@ pub fn new_uninit(flags: Flags) -> Result<Box<MaybeUninit<T>, A>, AllocError> {
         let layout = Layout::new::<MaybeUninit<T>>();
         let ptr = A::alloc(layout, flags, NumaNode::NO_NODE)?;
 
-        // INVARIANT: `ptr` is either a dangling pointer or points to memory allocated with `A`,
-        // which is sufficient in size and alignment for storing a `T`.
+        // INVARIANT: By the guarantees of `A::alloc`, `ptr` is aligned to `A::MIN_ALIGN` as well
+        // as `T`, and is either a dangling pointer or points to memory allocated with `A` of
+        // sufficient size.
         Ok(Box(ptr.cast(), PhantomData))
     }
 
@@ -366,7 +368,16 @@ pub fn pin_slice<Func, Item, E, E2>(
         E: From<AllocError>,
         E: From<E2>,
     {
-        let mut buffer = super::Vec::<T, A>::with_capacity(len, flags)?;
+        let mut buffer = if len == 0 || core::mem::size_of::<T>() == 0 {
+            let ptr = super::dangling_from_layout::<A>(Layout::new::<T>())
+                .cast()
+                .as_ptr();
+            // SAFETY: For `len == 0` or zero-sized types, `ptr` is a dangling, well-aligned
+            // pointer and `length` and `capacity` are zero.
+            unsafe { super::Vec::<T, A>::from_raw_parts(ptr, 0, 0) }
+        } else {
+            super::Vec::<T, A>::with_capacity(len, flags)?
+        };
         for i in 0..len {
             let ptr = buffer.spare_capacity_mut().as_mut_ptr().cast();
             // SAFETY:
@@ -377,7 +388,7 @@ pub fn pin_slice<Func, Item, E, E2>(
 
             // SAFETY:
             // - `i + 1 <= len`, hence we don't exceed the capacity, due to the call to
-            //   `with_capacity()` above.
+            //   `with_capacity()` above (or `usize::MAX` capacity for zero-sized types).
             // - The new value at index buffer.len() + 1 is the only element being added here, and
             //   it has been initialized above by `raw_try_init(ptr, i)`.
             unsafe { buffer.inc_len(1) };
@@ -386,8 +397,10 @@ pub fn pin_slice<Func, Item, E, E2>(
         let (ptr, _, _) = buffer.into_raw_parts();
         let slice = core::ptr::slice_from_raw_parts_mut(ptr, len);
 
-        // SAFETY: `slice` points to an allocation allocated with `A` (`buffer`) and holds a valid
-        // `[T]`.
+        // SAFETY:
+        // - For non-empty slices of non-ZSTs, `slice` points to an allocation allocated with `A`
+        //   (`buffer`) and holds a valid `[T]`.
+        // - Otherwise, `slice` is a dangling pointer aligned to both `T` and `A::MIN_ALIGN`.
         Ok(Pin::from(unsafe { Box::from_raw(slice) }))
     }
 
@@ -503,8 +516,8 @@ fn try_init<E>(init: impl Init<T, E>, flags: Flags) -> Result<Self, E>
     }
 }
 
-// SAFETY: The pointer returned by `into_foreign` comes from a well aligned
-// pointer to `T` allocated by `A`.
+// SAFETY: By the type invariant of `Box`, the pointer returned by `into_foreign` is always
+// aligned to `max(align_of::<T>(), A::MIN_ALIGN) == Self::FOREIGN_ALIGN`.
 unsafe impl<T, A> ForeignOwnable for Box<T, A>
 where
     A: Allocator,
@@ -548,8 +561,8 @@ unsafe fn borrow_mut<'a>(ptr: *mut c_void) -> &'a mut T {
     }
 }
 
-// SAFETY: The pointer returned by `into_foreign` comes from a well aligned
-// pointer to `T` allocated by `A`.
+// SAFETY: By the type invariant of `Box`, the pointer returned by `into_foreign` is always
+// aligned to `max(align_of::<T>(), A::MIN_ALIGN) == Self::FOREIGN_ALIGN`.
 unsafe impl<T, A> ForeignOwnable for Pin<Box<T, A>>
 where
     A: Allocator,
base-commit: 0af3f653e1559e651c0fe143791a3e125c7f6a29
-- 
2.47.3

