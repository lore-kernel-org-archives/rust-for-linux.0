Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556321;
	b=UabUWx07rVKvLe8BKE/lQpFw56PKBcG/aM37YmvhfPl1a+qKXP0F1qmuZKdlHsdlyfBb
	 4gY7LDayjuosOHUbkYFsK9crolWRw0HCYb3CcYA4z3vhMLIdM/goArmtEMXL4Cp6QOT0N
	 ZVhIJGTNBuQ4Q/TfnJO9f272rHzSPCpTUrAQ93edw2xTqBz0V/9PAibsgySYH250m9tAA
	 MdUYnY+9POtXGDvJ+Bz2C+YNR8aX3KSLhIsk0sIvKKMRwcz9oxnS6uvc8Fq9sFxgjnir7
	 2emZ6jyWYq3ENIYBt6/pBMWKwO9eV0z1Wnd9F6CtJC2nWiXs4GPHjfUmtQORhV1n0uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MFQN4OEmnK+kjWUCN6k9UXewrtn2HW5PB665LF8JqPo=;
	b=vGrc1He9/MPSin8Sh/lTlVlYQAOxBCapFBfJVodDCVpo/ceqXs8WoCN8kCnXYrs7VyKo
	 MS8gJHduaP1UtpdhdGawuwI2dV7KPEMcpgxuf7yg7a0alFcgbGEFLj32tHkD7W39ZT5qT
	 +eWLsHZLSvpPgKRaJxnBsKc0Pbu/5USt0m6w5EgGXjr6JnwfccEBOPQYrcXe0OCnVs9tR
	 kB7vvpHKQSwIuTG+QgfKrJrbMp22KkdJrGFlQfgNDeqp9D1vUJ7zWgJmRnjaiH7IREdhw
	 7YCpsf0+nboSQRRJEJfvgLSmWoZRboVlLAp8k0UdsL5+i9SlXJySUH+qq9A2VPM0UqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LN0mcALr;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB62B606A31F
	for <rust-for-linux@vger.kernel.org>; Tue, 29 Dec 2026 14:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB62B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LN0mcALr
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso41111875e9.3
        for <rust-for-linux@vger.kernel.org>; Tue, 29 Dec 2026 06:58:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556319; x=1799161119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MFQN4OEmnK+kjWUCN6k9UXewrtn2HW5PB665LF8JqPo=;
        b=LN0mcALr98U9UVkMJxIkNqH98R7chmHFbLsd8581J1OAAi2733qbsqrdHKq0pdydXW
         Qe9zyPA09vly28Bp3bZw102j260UH+omkv1YrUJqGKLMHve+ErUKEM1KmVZv0A08+Nlq
         a6DKT6/vBQvlyLUJ4Sf1cin/QpS9zwbcaA9IGXZ2ObPWDBmIVwaBtyVpXkkldwbkuseu
         85jzyqDjTzzkuT91zE56O5wFJLKz6V7JWroyqKir2dc0Yccfy9hHCsOB5Uu868c1majb
         /TolwG5gNSDIxmKslMjHererI/em/CbtQQWAqnmqlOLILE3Og16MIH6kjhTZdxrcj0co
         6rig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556319; x=1799161119;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MFQN4OEmnK+kjWUCN6k9UXewrtn2HW5PB665LF8JqPo=;
        b=Qt7q450GpycIZId3JdGSu3uu8A4yIiU8zUjV1SZq46z5S+B5555lU07jtt+OxHRpMO
         DfRESTzLwIkK7L6+SuJeI4sjyskkuCVYSsyIYKIvZOdMDDmiq/63xFJ6f7cEC6ySPU4k
         6b6K+FK26NeQ0L9LOOVC/TWY67rnskTzGpssg5307zcg5M7C2hR7UhgjEEmc2PnqGMGR
         H6y22Z8/O7VXvvhTi4zqqgizpkBZ/n5M+pTOGZEU55CKGKo3IrB7JGyfyxGpXc8PHUkX
         dYN68GSPUhwzIXkW5lxByrkyHG5UlwVtkAFTnoMpwuMUVS8HAbch26mbo+8xaFJsoHaf
         ahQQ==
X-Forwarded-Encrypted: i=1; AL+hErFq2qw8AJKy1Eyink9MjdarxVEES5JjGdhx7tU9NZ5CQ7V9KGg6M1P7TfCObvr2NjnenAXyXFaZ3SasfZ3ujQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHRdpzSCfEUJHSxXVCpN+3GJp++BfluHS3KIYgfZf4tsYe1Yp/y
	i4OBCArGJjYqROXyRZgU5xsySQcpc8/rsEQNko3TaUAoTN6Rbcb0Ru+a4lsMZXX5
X-Gm-Gg: AZFdTZcnHxbo9K3Nke3e8GF/z51XgqO4ozK8SLqrf9Et4SFv6y22rVGQ9VHjrhgXLiM
	CWV3ik4UfC+rAuipup6i8lDO8FNlDJqt9E3nibUHoTHUoTSTGZcZf0pP+hwZ01qL1VyZ4wRHxTF
	cbhQaX7jYQ//DhOPDKExKfQDnwl4cR+CVFGFleAucetsjIaj7HZIO6xJ4UqNvjSi2CqcznJ9dYk
	SBE9yomlEoxTQ107KFHOQVEQKx7UGBzBvNY7UpSb62v1NPfZjpNYMZrowRoBELWzvV8EBHg2x1y
	hrePW3arYrRHXCKF0AumjYyaQILZwnKqI7G8H2YHqN4MYmobHpu4pQvnUnOCakDHdbmk5/8MT7l
	tvRzit5pTJKGCIntMmPpBrfD6W1k/vvMCzIlgRHwAC3RBRm0kzti3PrwdgckM1Setv5sNZ/vcn9
	gCC4q257ZORl+1U1ngEaSHlhPHNGa5eyN978/qjDfegVzRHrGCmRfk+cLTSCq3F/gb1IOVRb5LN
	uJYNLj77a0fo/5h14KztMzNe9WFjc1trDJ/Zcc7VkiBloCAMA7FVvjGDXy2Zs2/SHwL57UtSpoQ
	H+tn0yoTI0FxRz6n8BsJuxd9uTB8hk3g9pGHqD17IBbK75pv9dckSxf/OqKBq4DiUOL+1EXtmAj
	8lEs/45vB5U7ypApvPuaJSUser6MHSytiVqxtNUNkeWPek9VfD2LGkL6GeVI=
X-Received: by 2002:a05:600c:4f4a:b0:4bd:b570:c596 with SMTP id 5b1f17b1804b1-4bdcf8ba046mr386693865e9.11.1798556318831;
        Tue, 29 Dec 2026 06:58:38 -0800 (PST)
Received: from mamur-Yoga-Pro-7-14ARP8 ([213.74.192.122])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf3baa405dsm105394375e9.14.2026.12.29.06.58.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:58:38 -0800 (PST)
From: Yusuf Salih Mamur <yusufsalihmamur@gmail.com>
To: ojeda@kernel.org
Cc: boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	rust-for-linux@vger.kernel.org,
	Yusuf Salih Mamur <yusufsalihmamur@gmail.com>
Subject: [PATCH] rust: mem: move `Alignment` from `ptr`
Date: Tue, 29 Dec 2026 17:58:25 +0300
Message-ID: <20261229145825.327418-1-yusufsalihmamur@gmail.com>
X-Mailer: git-send-email 2.55.0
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

Rust moved its own Alignment from core::ptr to core::mem in 1.96, and the
kernel type is a stand-in for that one, so it should live in the matching
place.

Move Alignment and its impls in place of the re-export in `mem`, resolving
the TODO there.
Re-export it from `ptr`, so existing users keep working.
Replace `use kernel::ptr::Alignment` with `use kernel::mem::Alignment` in
the doc comments.

No functional change intended.

Signed-off-by: Yusuf Salih Mamur <yusufsalihmamur@gmail.com>
---

Built `kernel` and `nova-core` crates with LLVM=1, and ran the KUnit Rust
doc tests.

Would you want the remaining `ptr::Alignment` imports covered in follow-up
patches, or left as they are?

 rust/kernel/mem.rs | 168 +++++++++++++++++++++++++++++++++++++++++++-
 rust/kernel/ptr.rs | 169 +--------------------------------------------
 2 files changed, 168 insertions(+), 169 deletions(-)

diff --git a/rust/kernel/mem.rs b/rust/kernel/mem.rs
index cd00289de..aebc44b61 100644
--- a/rust/kernel/mem.rs
+++ b/rust/kernel/mem.rs
@@ -2,10 +2,172 @@
 
 //! Basic utilities for dealing with memory, values, and types.
 
-use crate::prelude::*;
+use core::num::NonZero;
 
-// TODO: `Alignment` should be moved here as well, Rust moved it upstream in 1.96.
-pub use crate::ptr::Alignment;
+use crate::{
+    num::FromConst,
+    prelude::*, //
+};
+
+/// Type representing an alignment, which is always a power of two.
+///
+/// It is used to validate that a given value is a valid alignment, and to perform masking and
+/// alignment operations.
+///
+/// This is a temporary substitute for the [`Alignment`] nightly type from the standard library,
+/// and to be eventually replaced by it.
+///
+/// [`Alignment`]: https://github.com/rust-lang/rust/issues/102070
+///
+/// # Invariants
+///
+/// An alignment is always a power of two.
+#[repr(transparent)]
+#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Hash)]
+pub struct Alignment(NonZero<usize>);
+
+impl Alignment {
+    /// Validates that `ALIGN` is a power of two at build-time, and returns an [`Alignment`] of the
+    /// same value.
+    ///
+    /// A build error is triggered if `ALIGN` is not a power of two.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::mem::Alignment;
+    ///
+    /// let v = Alignment::new::<16>();
+    /// assert_eq!(v.as_usize(), 16);
+    /// ```
+    #[inline(always)]
+    pub const fn new<const ALIGN: usize>() -> Self {
+        const_assert!(
+            ALIGN.is_power_of_two(),
+            "Provided alignment is not a power of two."
+        );
+
+        // INVARIANT: `align` is a power of two.
+        // SAFETY: `align` is a power of two, and thus non-zero.
+        Self(unsafe { NonZero::new_unchecked(ALIGN) })
+    }
+
+    /// Validates that `align` is a power of two at runtime, and returns an
+    /// [`Alignment`] of the same value.
+    ///
+    /// Returns [`None`] if `align` is not a power of two.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::mem::Alignment;
+    ///
+    /// assert_eq!(Alignment::new_checked(16), Some(Alignment::new::<16>()));
+    /// assert_eq!(Alignment::new_checked(15), None);
+    /// assert_eq!(Alignment::new_checked(1), Some(Alignment::new::<1>()));
+    /// assert_eq!(Alignment::new_checked(0), None);
+    /// ```
+    #[inline(always)]
+    pub const fn new_checked(align: usize) -> Option<Self> {
+        if align.is_power_of_two() {
+            // INVARIANT: `align` is a power of two.
+            // SAFETY: `align` is a power of two, and thus non-zero.
+            Some(Self(unsafe { NonZero::new_unchecked(align) }))
+        } else {
+            None
+        }
+    }
+
+    /// Returns the alignment of `T`.
+    ///
+    /// This is equivalent to [`align_of`], but with the return value provided as an [`Alignment`].
+    #[inline(always)]
+    pub const fn of<T>() -> Self {
+        // This cannot panic since alignments are always powers of two.
+        //
+        // We unfortunately cannot use `new` as it would require the `generic_const_exprs` feature.
+        const { Alignment::new_checked(align_of::<T>()).unwrap() }
+    }
+
+    /// Returns this alignment as a [`usize`].
+    ///
+    /// It is guaranteed to be a power of two.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::mem::Alignment;
+    ///
+    /// assert_eq!(Alignment::new::<16>().as_usize(), 16);
+    /// ```
+    #[inline(always)]
+    pub const fn as_usize(self) -> usize {
+        self.as_nonzero().get()
+    }
+
+    /// Returns this alignment as a [`NonZero`].
+    ///
+    /// It is guaranteed to be a power of two.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::mem::Alignment;
+    ///
+    /// assert_eq!(Alignment::new::<16>().as_nonzero().get(), 16);
+    /// ```
+    #[inline(always)]
+    pub const fn as_nonzero(self) -> NonZero<usize> {
+        // Allow the compiler to know that the value is indeed a power of two. This can help
+        // optimize some operations down the line, like e.g. replacing divisions by bit shifts.
+        if !self.0.is_power_of_two() {
+            // SAFETY: Per the invariants, `self.0` is always a power of two so this block will
+            // never be reached.
+            unsafe { core::hint::unreachable_unchecked() }
+        }
+        self.0
+    }
+
+    /// Returns the base-2 logarithm of the alignment.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::mem::Alignment;
+    ///
+    /// assert_eq!(Alignment::of::<u8>().log2(), 0);
+    /// assert_eq!(Alignment::new::<16>().log2(), 4);
+    /// ```
+    #[inline(always)]
+    pub const fn log2(self) -> u32 {
+        self.0.ilog2()
+    }
+
+    /// Returns the mask for this alignment.
+    ///
+    /// This is equivalent to `!(self.as_usize() - 1)`.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::mem::Alignment;
+    ///
+    /// assert_eq!(Alignment::new::<0x10>().mask(), !0xf);
+    /// ```
+    #[inline(always)]
+    pub const fn mask(self) -> usize {
+        // No underflow can occur as the alignment is guaranteed to be a power of two, and thus is
+        // non-zero.
+        !(self.as_usize() - 1)
+    }
+}
+
+impl<const V: i128> FromConst<V> for Alignment {
+    const VALUE: Self = match Alignment::new_checked(<usize as FromConst<V>>::VALUE) {
+        Some(alignment) => alignment,
+        None => panic!("constant is not a power of two"),
+    };
+}
 
 /// Trait indicating that [`Align<N>`] is a valid alignment.
 pub trait ValidAlign {
diff --git a/rust/kernel/ptr.rs b/rust/kernel/ptr.rs
index ea12bc7f4..5e0c5c80b 100644
--- a/rust/kernel/ptr.rs
+++ b/rust/kernel/ptr.rs
@@ -5,172 +5,9 @@
 pub mod projection;
 pub use crate::project_pointer as project;
 
-use core::num::NonZero;
-
-use crate::{
-    num::FromConst,
-    prelude::*, //
-};
-
-/// Type representing an alignment, which is always a power of two.
-///
-/// It is used to validate that a given value is a valid alignment, and to perform masking and
-/// alignment operations.
-///
-/// This is a temporary substitute for the [`Alignment`] nightly type from the standard library,
-/// and to be eventually replaced by it.
-///
-/// [`Alignment`]: https://github.com/rust-lang/rust/issues/102070
-///
-/// # Invariants
-///
-/// An alignment is always a power of two.
-#[repr(transparent)]
-#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Hash)]
-pub struct Alignment(NonZero<usize>);
-
-impl Alignment {
-    /// Validates that `ALIGN` is a power of two at build-time, and returns an [`Alignment`] of the
-    /// same value.
-    ///
-    /// A build error is triggered if `ALIGN` is not a power of two.
-    ///
-    /// # Examples
-    ///
-    /// ```
-    /// use kernel::ptr::Alignment;
-    ///
-    /// let v = Alignment::new::<16>();
-    /// assert_eq!(v.as_usize(), 16);
-    /// ```
-    #[inline(always)]
-    pub const fn new<const ALIGN: usize>() -> Self {
-        const_assert!(
-            ALIGN.is_power_of_two(),
-            "Provided alignment is not a power of two."
-        );
-
-        // INVARIANT: `align` is a power of two.
-        // SAFETY: `align` is a power of two, and thus non-zero.
-        Self(unsafe { NonZero::new_unchecked(ALIGN) })
-    }
-
-    /// Validates that `align` is a power of two at runtime, and returns an
-    /// [`Alignment`] of the same value.
-    ///
-    /// Returns [`None`] if `align` is not a power of two.
-    ///
-    /// # Examples
-    ///
-    /// ```
-    /// use kernel::ptr::Alignment;
-    ///
-    /// assert_eq!(Alignment::new_checked(16), Some(Alignment::new::<16>()));
-    /// assert_eq!(Alignment::new_checked(15), None);
-    /// assert_eq!(Alignment::new_checked(1), Some(Alignment::new::<1>()));
-    /// assert_eq!(Alignment::new_checked(0), None);
-    /// ```
-    #[inline(always)]
-    pub const fn new_checked(align: usize) -> Option<Self> {
-        if align.is_power_of_two() {
-            // INVARIANT: `align` is a power of two.
-            // SAFETY: `align` is a power of two, and thus non-zero.
-            Some(Self(unsafe { NonZero::new_unchecked(align) }))
-        } else {
-            None
-        }
-    }
-
-    /// Returns the alignment of `T`.
-    ///
-    /// This is equivalent to [`align_of`], but with the return value provided as an [`Alignment`].
-    #[inline(always)]
-    pub const fn of<T>() -> Self {
-        // This cannot panic since alignments are always powers of two.
-        //
-        // We unfortunately cannot use `new` as it would require the `generic_const_exprs` feature.
-        const { Alignment::new_checked(align_of::<T>()).unwrap() }
-    }
-
-    /// Returns this alignment as a [`usize`].
-    ///
-    /// It is guaranteed to be a power of two.
-    ///
-    /// # Examples
-    ///
-    /// ```
-    /// use kernel::ptr::Alignment;
-    ///
-    /// assert_eq!(Alignment::new::<16>().as_usize(), 16);
-    /// ```
-    #[inline(always)]
-    pub const fn as_usize(self) -> usize {
-        self.as_nonzero().get()
-    }
-
-    /// Returns this alignment as a [`NonZero`].
-    ///
-    /// It is guaranteed to be a power of two.
-    ///
-    /// # Examples
-    ///
-    /// ```
-    /// use kernel::ptr::Alignment;
-    ///
-    /// assert_eq!(Alignment::new::<16>().as_nonzero().get(), 16);
-    /// ```
-    #[inline(always)]
-    pub const fn as_nonzero(self) -> NonZero<usize> {
-        // Allow the compiler to know that the value is indeed a power of two. This can help
-        // optimize some operations down the line, like e.g. replacing divisions by bit shifts.
-        if !self.0.is_power_of_two() {
-            // SAFETY: Per the invariants, `self.0` is always a power of two so this block will
-            // never be reached.
-            unsafe { core::hint::unreachable_unchecked() }
-        }
-        self.0
-    }
-
-    /// Returns the base-2 logarithm of the alignment.
-    ///
-    /// # Examples
-    ///
-    /// ```
-    /// use kernel::ptr::Alignment;
-    ///
-    /// assert_eq!(Alignment::of::<u8>().log2(), 0);
-    /// assert_eq!(Alignment::new::<16>().log2(), 4);
-    /// ```
-    #[inline(always)]
-    pub const fn log2(self) -> u32 {
-        self.0.ilog2()
-    }
-
-    /// Returns the mask for this alignment.
-    ///
-    /// This is equivalent to `!(self.as_usize() - 1)`.
-    ///
-    /// # Examples
-    ///
-    /// ```
-    /// use kernel::ptr::Alignment;
-    ///
-    /// assert_eq!(Alignment::new::<0x10>().mask(), !0xf);
-    /// ```
-    #[inline(always)]
-    pub const fn mask(self) -> usize {
-        // No underflow can occur as the alignment is guaranteed to be a power of two, and thus is
-        // non-zero.
-        !(self.as_usize() - 1)
-    }
-}
-
-impl<const V: i128> FromConst<V> for Alignment {
-    const VALUE: Self = match Alignment::new_checked(<usize as FromConst<V>>::VALUE) {
-        Some(alignment) => alignment,
-        None => panic!("constant is not a power of two"),
-    };
-}
+// `Alignment` is now defined in `mem` and re-exported here for compatibility
+// with existing imports from `ptr`.
+pub use crate::mem::Alignment;
 
 /// Trait for items that can be aligned against an [`Alignment`].
 pub trait Alignable: Sized {

base-commit: 36a892d0dc65d9e8720dba821643dd267079a54e
-- 
2.55.0

