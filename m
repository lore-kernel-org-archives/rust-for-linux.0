Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240188;
	b=PHB1tXfSG6mC3avqgQqYa7fA6J81LlEwtugHyqFq7gfyvGXQ2pjOw/+nnkOHky0cidzf
	 PMtCq+cR+kGogvHVnltVC1VVsZBXTcsPPiUNa24ioJaw2vtTiKCw/fc1cb+HZ0mEv2orY
	 6qmpGQuS2moNppIjix7vDsm04Fd+yRXoUsqnIkCRMl9yuSmRjYc2b+fEn57tU7yXiwZvF
	 k6CZ2GyKxWKNdThdxGMDIJyc6fAR1LiLHdq3lbxy1DEBDvq6No9qVI8pp2rdu8pcinCmj
	 FBPmQG7/UQWCljbeeT/vYM6RcznxG+k8gA3xUQENUdeuNNhjQAN1qcOKmswYcbeGVXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:X-Mailer:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3JzCD09evQM8/1uVOaW4MCVtFC3aub12PQTS8echtQg=;
	b=oBeiS/IasKGx5GlRgOmzLjc1vkaAYaUGy5OTWLVD9vI+owqYccs2MT/ayHl7uPRkGgyj
	 sTo0xRd0Yeq3Ri1449pMZ3OBzRY2pzO2zfu5XriCKwQ5FUctGfBRNZz91MzMa9g2vDzka
	 HdRl3CuhJ+HT//lWbpTAQYrbi4SUcZ69oc8t/cB4vfX3kqMHybyMdwuqbso9pi2pFZH/7
	 9yWlEaA1fk7VTTfEG6kwPOv7qA7ElHuhQkwJDhWSZavX8BSKprvGD2uFMA4wJ2GIFa1Pk
	 1PT4fEuObCxZZhvAg2izifHi444Ep9Tb0/g7+t0Y1KbVOGD7LuukqJfnQclftOuN/iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1AvvVdL;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6493B606A327
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 09:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6493B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1AvvVdL
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so1119172eec.1
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 01:23:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797240186; x=1797844986; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3JzCD09evQM8/1uVOaW4MCVtFC3aub12PQTS8echtQg=;
        b=Y1AvvVdLshOTO5GzWRvnNv4jUsGa8ASa9TL8Hj7AUc5sBbWX66dE51wPswk64zTDKZ
         Zxh/KU8PPsw4u/Fc+i8cMcHJmOFOygJjDTaignB6EFM0nL2q3FcEOf05mlXNg2aiWVwS
         V2OycBDdBAQVCsS0/e+aQn+4aw4h+UwBjSwmnZEMduu7J2OIi4BpBVW4YUV1K3xpGS7V
         Gn4Aaue0X0+HsAt75qmZ5oNBiDzK7GVHStYeXwxna5E+H8HRjpUVTSzjegLqKOOhoFYG
         yZ6Bie+p+9aJ0o4PVQ+MUHKoOyxthTIXDfdCU+xPE0RxLb1amzt6iuzfUgFbjFe403Qu
         arSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240186; x=1797844986;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3JzCD09evQM8/1uVOaW4MCVtFC3aub12PQTS8echtQg=;
        b=VQ18GYzHIPoZRa/LI6Xf7+NPpx+T1dK8GExj2Y5K35RAL3j7151RRdGgqQCKtRJuDv
         5waYdEkBmE88uH8dXKp8w5TMGCHOQp/7W0jIrf5YXjYb9qW4uTg7SM++o+kSeIJVfT2g
         pN5yzcBP46WpVPzzlFMKJpUukQ25QjurHoI5HucXfAN/D4v3t30IqU9vaHGSO179M1b8
         IXysiGMy0I197AaJTXRcuLBrgm3DsCGjk6jZw1GkszV9qVYPImJPJhVJoPSh/42UDPS6
         OYKPr6hc524pBzPLMMIRlZV5a6p0EKSnIfjnwXGLh9OuquJ+8zOdM26tGG4NUAl0T44w
         iBXA==
X-Forwarded-Encrypted: i=1; AL+hErG7pc+Cw/dEmO8jhiSGCvCA4QcW+63r25wxWkAM+iSLSFH6dGtCcjgpyPH3+J905nKlxI+6vquNPGmPsbuc2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFLUH1vHF5Xop4BiOylFCy6qCiBAkOEQPHJbVhzVTCSr7IRTNJx
	Bm8qmoOPG69QvZX/BbLTBLQpALdBuN6AvN76v4PW27iY+DxfTRyXlaM+
X-Gm-Gg: AZFdTZdK2IlHu3EjJ8g6XRfzDNgFaIdVfBw48hApZ77tjeNrkrrD0iRRGNbVzutm5gc
	tlhrZnzCG9/uUg/ONSV8oAzNEAZWi+IhDS8VJBB7JW7h4vZshEu9zIoTn27Z1rQnILe7W0azZcO
	cymLJYBGBEeNX877ildxyRbFFrbNIb5HOWisn4IdkBVO7yRNM2KnbSke5IyHZIRzHIRhzkIjD8J
	tvDy+IZZi7gjATTnBUyleZbYKuorbu/vQYkA7yXlkTBokMI78ROj8glVmi/0if/QJZ7ljOHlKkY
	Z0m9cS6/rxrhjAMl1+TWEvQS790dKsoZK/wgC2fR3M8/XeznKdESojTzGbyUthqzv4op6F3K31e
	hnWznU+psKbqKZ82RVQtkpNYJMs/4YP8vaIbYTBY3JInjA95PVBWo/7/5fBpCCOxLHkdJPxaCHG
	dNkoZUcaUj8rivkROxV6DssTmtoeFRbzDM+ezoTqxEHu7/WIJSTsnM9toB+D+7k7RR3PLTQNkIf
	KGfJVoYE8aScx/eZtX+sO8dAq5YsqVi8ccgMga2iX5NqVpJ2FYRH92vLMR8MlL5PNvKzMbvo7oB
	hP1GOAu3a2dZYai7LwYAS07TkcKKAWnIg4mdIftlEuX8mC/l9OcO/u4eXji6QlBT
X-Received: by 2002:a05:7300:1911:b0:387:49fa:acd with SMTP id 5a478bee46e88-389f648ef1amr8273170eec.41.1797240186130;
        Mon, 14 Dec 2026 01:23:06 -0800 (PST)
Received: from [127.0.1.1] ([108.181.4.107])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6fesm28939222eec.7.2026.12.14.01.23.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:23:05 -0800 (PST)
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
 [PATCH v5] rust: error: add examples and KUnit tests for errno conversions
Date: Mon, 14 Dec 2026 01:22:44 -0800
Message-ID: <179724016484.273547.10379063178539278881@gmail.com>
In-Reply-To: <179723684242.170780.16179594317364862352@gmail.com>
References: <20261125130930.288234-1-w1355457260@gmail.com>
 <179723684242.170780.16179594317364862352@gmail.com>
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

Changes in v5:
- Replace `unwrap()` with a direct comparison to `Some(c"EPERM")` in the
  `name()` doctest, as reported by Sashiko.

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

Tooling: v4 and v5 were prepared with the help of an AI coding assistant
(Qoder), which drafted the rustdoc examples, the KUnit tests and this
commit message. The input was the v3 patch, the review feedback and
Sashiko's report.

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
index 9003a1b..63a5ea1 100644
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
+    /// assert_eq!(EPERM.name(), Some(c"EPERM"));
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

