Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236861;
	b=uF8GYkmbb++3VGoNbobfKMn/iP4WbcySaKDE9Vzsy1IoiN1yVcf6zItxx+oPqM3NQStB
	 ztMXEkRmpoBI2phMLxFR/tskORES6XlBvvgY+lc+kJfGhmbOmqTemjjOHO+c/K9ROTh7w
	 aq4z3rWUum0yiw9wKPWec2XRGTcyvszfOFxdHsBjsxtWP8ueOYybAwT+A4iBzna6EWcje
	 d7pDQ+UKtdgMH5JKYClq7WM0GeIIKoL622GJvsFHQgZq0Bxf14rcrBrBkKWPGMs0ys6vN
	 5dXdlnwDd2GqdyvJVyjpUNPzohjz7erEt6i1XanEVu+PfJTplfQBbY6VKHdjBNn2czQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:X-Mailer:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Jiz+y3u+5dBiXaI4X5uy4lE4xmphVjbONdN/kClqpLE=;
	b=RaXGtm8rBnAYvyYHiIp0/bgmdZABYKibBcWyYp93+ObRJXRyqfK0kEX/fiY+WFX0Z4tt
	 uS0yeCHZWh2XtneJFjes/Jo99MSMuc6Zdii+cOFlBzni+50nctG6Ja5ymVZIqeeQkObfY
	 D5mfjtbaqQcBNUB4Ll9HWrCdYzZ8LfbRAk4WzumXSC0WP76UQaaXQ7g/B0hXdnsEZ3pys
	 Ox8lBycMk/R4hUiB6p+bmqgC+H564DIN4Juj7Yh03O4z3QaGFfXeYeHYdYcVD11tmLrP9
	 QSdALqE4mNiKfqQRlmQ3dVAkc8nen0gdO+rJl+lEAg/6EDztsGTlyA20kXMT2nTs4ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zi2l5fJs;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B92C5606A31D
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 08:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B92C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zi2l5fJs
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so1110725eec.1
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 00:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797236860; x=1797841660; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jiz+y3u+5dBiXaI4X5uy4lE4xmphVjbONdN/kClqpLE=;
        b=zi2l5fJsHxFvQmSuMLiRAcP94foQSX36Pv711+RGm7IlO7vA6W1v0NnIN4bYmyArxS
         0yOLJdvyTGTFvHvFxPvvRY0UCu0yuA0yioguQ7ET7fFYfJ39twXnN2qAzBl0idcrm95M
         0QcIlEc+LY7cFCOiiOfFMv1ufkzWenqXU6bvd/SGTqPR6dBk95zM+BT/6lih0rXtJgPV
         OHejIMm6RDVJ3NtGOiqLM6pN1OGzUDmOKHAzzhG33UdLdoiQm4RcmiNXH23ymkNK5CGR
         ePcXvujm4yOo/UpE5XXwnVww1paNjQxVLhkfFM5FzJeYBcp6DUYNba2/iKsO+nliOZyE
         350g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236860; x=1797841660;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jiz+y3u+5dBiXaI4X5uy4lE4xmphVjbONdN/kClqpLE=;
        b=XOr5FnDainFSBoJGSbmDRODPC9swb7YVWMtiQvZmd0ekrAcAWGKipHyfJUwPCzGa4W
         eDWs7H/mgdqfXxpItzJbIXZoJBvD0voNapT0QgDiT/QLDqnSK1+7CB6bz4Xltung0JIK
         SV3cvvEzJSC7g/Uj2oTqXfcUk+iDeNwOFQs+PxE55VoThbf/ATH844JYcU9KT5wvpOXm
         4p+D9jpcUPaaT6MulhJj68yDzXYzkevpSBFElgVnf9UoUjX9lGvsIeWzc1rBL/abHvkD
         EJwkM4Rl1S64rbtmsENfqHOGeNAeo9jA20zFruSOq1B9wX4cUPhqpw+WBt4Oclm/GCI3
         9OXQ==
X-Forwarded-Encrypted: i=1; AL+hErFkOJZk+JntW4GAPJqFSoOvGv0KUeDdLOKPm88e2O0y+gu/5cexRB1fdK/VJwrKIQYjYEPCMoCqREE1GMIUvA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEtnqTO/zt36zs4eBa+bVU+d1mQnhacE4/WF8rTaX+yL6awgP/q
	mpJjayT7d4evAsFGHS0L0BYC84aYMrIQop1+nvvF70MGWG1ayrRgvO8x
X-Gm-Gg: AZFdTZfR/11+yQncS1UqqC+4YJ1z4yBdig2HP1WkSx/c9q4nXzKoBQdyPOTVaGpbLBD
	gToICFlBk2NfSX4/nAEcwSMaiH+qdfJMiTPC3rH5FvYoBg7VP/I6gXeEVFu2V6J6NdIOcFL+YlL
	ZLrBeH2U+BZUnoWwTqk8hLzlWJGVy4Y3XHqw18KZS+8Mwx1ypZUFbnvg4sVV81dvUrgKzpBzvTA
	i7wLF76sz6VKJJnCsvyzMgjxVZgjDK5UKLsJ8/1t1vZwNbJF8+rk1WHAtf/Hz9LAYeqRto3h/75
	ST/UCkXh+6ZUGCnddUNTf6ENKLoSV1il2Bay2JFhwQFXiSnP9AGq0nbf12kUqEH5pwYn8DLXWtm
	FLzVkzMDINlkD7u23BBYjvCzx+KLEd9qj3elRNIej5gFFspA/y7A1yW/AdTuwZCQW9fyw1oTFxA
	qiTp5RqDSVRv4aIBNjsW2BnGUZwpRe0eibWwuaBBS1Sbq11Kcd35AG+uHSPzlZdREtOa2fUtGup
	zJDMLOK3fn1KCRA/C70fZ8MTSI1kHSghvsl2OM4NPMxppqvR5BQUviFUVOOr7198D7M6sCo3fTn
	u9IyKstGDAh/mbAKo7vyIesLtzDWB75aF4Er4keoRiYNCdxhAhQOOf/YZTmRqYPQ
X-Received: by 2002:a05:7300:6da3:b0:386:a16d:1bce with SMTP id 5a478bee46e88-389f64733d2mr7581229eec.36.1797236859635;
        Mon, 14 Dec 2026 00:27:39 -0800 (PST)
Received: from [127.0.1.1] ([108.181.4.107])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm24087166eec.20.2026.12.14.00.27.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:27:39 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>,
 Onur =?utf-8?q?=C3=96zkan?= <work@onurozkan.dev>,
 rust-for-linux@vger.kernel.org, Zixin Wang <w1355457260@gmail.com>
Subject:
 [PATCH v4] rust: error: add examples and KUnit tests for errno conversions
Date: Mon, 14 Dec 2026 00:27:22 -0800
Message-ID: <179723684242.170780.16179594317364862352@gmail.com>
In-Reply-To: <20261125130930.288234-1-w1355457260@gmail.com>
References: <20261125130930.288234-1-w1355457260@gmail.com>
X-Mailer: python-smtplib
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Add the missing rustdoc examples for the error conversions (`to_errno()`,
`to_ptr()` and `name()`), cover the boundary cases in the examples for
`from_errno()` and document its unchecked counterpart.

Doctests are compiled as a separate crate and can only access public
items, so `try_from_errno()` and `from_errno_unchecked()` are covered by
KUnit tests instead, which are reduced to just the non-public helpers.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---

Changes in v4:
- Add the missing doctest examples for `to_errno()`, `to_ptr()` and
  `name()`, and cover the boundary cases in the examples for
  `from_errno()`.
- Document `from_errno_unchecked()` and reduce the KUnit tests to
  `try_from_errno()` and `from_errno_unchecked()`, since doctests are
  compiled as a separate crate and can only access public items.
- Rewrite the commit message.

Thanks Miguel and Gary for the review.

Changes in v3:
- Keep `name_reports_errno_name` running in both configurations, with
  `cfg`-gated assertions for the `CONFIG_SYMBOLIC_ERRNAME` disabled case,
  as suggested by Miguel. Both configurations now run all six tests.

Changes in v2:
- Gate `name_reports_errno_name` on `CONFIG_SYMBOLIC_ERRNAME`: when the
  option is disabled, `errname()` is a stub returning `NULL`, so
  `Error::name()` returns `None` and the test would fail (reported by
  Sashiko).

Tooling: v4 was prepared with the help of an AI coding assistant
(Qoder), which drafted the rustdoc examples, the KUnit tests and this
commit message. The input was the v3 patch and the review feedback.

Tested with Linux v7.4-rc5 built with LLVM=1 (rustc 1.100.1,
bindgen 0.73.2, clang 23.1.7): KUnit and the `rust_doctests_kernel`
suite run under QEMU, with and without `CONFIG_SYMBOLIC_ERRNAME`,
371/371 tests pass in both cases; `checkpatch.pl` is clean.
---
 rust/kernel/Kconfig.test | 10 +++++
 rust/kernel/error.rs     | 80 +++++++++++++++++++++++++++++++++++++++-
 2 files changed, 89 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/Kconfig.test b/rust/kernel/Kconfig.test
index 5d9b571..bb5e637 100644
--- a/rust/kernel/Kconfig.test
+++ b/rust/kernel/Kconfig.test
@@ -114,4 +114,14 @@ config RUST_TIME_KUNIT_TEST
 
 	  If unsure, say N.
 
+config RUST_ERROR_KUNIT_TEST
+	bool "KUnit tests for the Rust error API" if !KUNIT_ALL_TESTS
+	default KUNIT_ALL_TESTS
+	help
+	  This option enables KUnit tests for the Rust error API.
+	  These are only for development and testing, not for regular
+	  kernel use cases.
+
+	  If unsure, say N.
+
 endif
diff --git a/rust/kernel/error.rs b/rust/kernel/error.rs
index 9003a1b..345cc29 100644
--- a/rust/kernel/error.rs
+++ b/rust/kernel/error.rs
@@ -220,11 +220,20 @@ impl Error {
     /// assert_eq!(Error::from_errno(-2), ENOENT);
     /// ```
     ///
+    /// The valid range includes its lower boundary:
+    ///
+    /// ```
+    /// # use kernel::bindings;
+    /// let max_errno = -(bindings::MAX_ERRNO as i32);
+    /// assert_eq!(Error::from_errno(max_errno).to_errno(), max_errno);
+    /// ```
+    ///
     /// The following calls are considered a bug:
     ///
     /// ```
+    /// # use kernel::bindings;
     /// assert_eq!(Error::from_errno(0), EINVAL);
-    /// assert_eq!(Error::from_errno(-1000000), EINVAL);
+    /// assert_eq!(Error::from_errno(-(bindings::MAX_ERRNO as i32) - 1), EINVAL);
     /// ```
     pub fn from_errno(errno: crate::ffi::c_int) -> Error {
         if let Some(error) = Self::try_from_errno(errno) {
@@ -253,6 +262,8 @@ const fn try_from_errno(errno: crate::ffi::c_int) -> Option<Error> {
 
     /// Creates an [`Error`] from a kernel error code.
     ///
+    /// This is the unchecked counterpart of [`Error::from_errno()`].
+    ///
     /// # Safety
     ///
     /// `errno` must be within error code range (i.e. `>= -MAX_ERRNO && < 0`).
@@ -264,6 +275,16 @@ const fn try_from_errno(errno: crate::ffi::c_int) -> Option<Error> {
     }
 
     /// Returns the kernel error code.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// assert_eq!(EPERM.to_errno(), -1);
+    /// assert_eq!(ENOENT.to_errno(), -2);
+    ///
+    /// // The conversion round-trips.
+    /// assert_eq!(Error::from_errno(EINVAL.to_errno()), EINVAL);
+    /// ```
     pub fn to_errno(self) -> crate::ffi::c_int {
         self.0.get()
     }
@@ -275,12 +296,32 @@ pub(crate) fn to_blk_status(self) -> bindings::blk_status_t {
     }
 
     /// Returns the error encoded as a pointer.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::error::from_err_ptr;
+    /// let ptr = ENOMEM.to_ptr::<c_void>();
+    /// assert_eq!(from_err_ptr(ptr), Err(ENOMEM));
+    /// ```
     pub fn to_ptr<T>(self) -> *mut T {
         // SAFETY: `self.0` is a valid error due to its invariant.
         unsafe { bindings::ERR_PTR(self.0.get() as crate::ffi::c_long).cast() }
     }
 
     /// Returns a string representing the error, if one exists.
+    ///
+    /// Whether a name is available depends on `CONFIG_SYMBOLIC_ERRNAME`; when the
+    /// option is disabled, there is no name to report.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// #[cfg(CONFIG_SYMBOLIC_ERRNAME)]
+    /// assert_eq!(EPERM.name().unwrap().to_bytes(), b"EPERM");
+    /// #[cfg(not(CONFIG_SYMBOLIC_ERRNAME))]
+    /// assert_eq!(EPERM.name(), None);
+    /// ```
     #[cfg(not(testlib))]
     pub fn name(&self) -> Option<&'static CStr> {
         // SAFETY: Just an FFI call, there are no extra safety requirements.
@@ -666,3 +707,40 @@ pub fn from_result<T, F>(f: F) -> T
 /// Error message for calling a default function of a [`#[vtable]`](macros::vtable) trait.
 pub const VTABLE_DEFAULT_ERROR: &str =
     "This function must not be called, see the #[vtable] documentation.";
+
+#[cfg(CONFIG_RUST_ERROR_KUNIT_TEST)]
+#[macros::kunit_tests(rust_kernel_error)]
+mod tests {
+    use super::*;
+
+    #[test]
+    fn try_from_errno_bounds() {
+        let max_errno = -(crate::bindings::MAX_ERRNO as i32);
+
+        // The valid range is accepted, including its boundaries.
+        assert_eq!(Error::try_from_errno(-1).map(Error::to_errno), Some(-1));
+        assert_eq!(
+            Error::try_from_errno(max_errno).map(Error::to_errno),
+            Some(max_errno)
+        );
+
+        // Out-of-range values are rejected.
+        assert_eq!(Error::try_from_errno(0), None);
+        assert_eq!(Error::try_from_errno(1), None);
+        assert_eq!(Error::try_from_errno(max_errno - 1), None);
+        assert_eq!(Error::try_from_errno(i32::MIN), None);
+    }
+
+    #[test]
+    fn from_errno_unchecked_round_trips() {
+        let max_errno = -(crate::bindings::MAX_ERRNO as i32);
+
+        // SAFETY: `-1` is within the valid errno range.
+        assert_eq!(unsafe { Error::from_errno_unchecked(-1) }.to_errno(), -1);
+        // SAFETY: `max_errno` is within the valid errno range.
+        assert_eq!(
+            unsafe { Error::from_errno_unchecked(max_errno) }.to_errno(),
+            max_errno
+        );
+    }
+}
-- 
2.56.1

