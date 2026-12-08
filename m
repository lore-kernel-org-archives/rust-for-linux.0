Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739077;
	b=i1Ferm7ewEUwuThY1MjRurDsLzDpzUP0adSe48hvUvpzPvJS55AONGABd+9lGutlBL9h
	 QeV0iSXbexw6IudQL7X1Yr6CJ7fs8D30E6wDifAYyprhhoislwsKy0JRWsMCvnZmZH1JU
	 zLIxwb+lxNAtQ72GKXhJH0gSbBJnFUZ3s6toqdbXxHk/KcmQWdoNUDIi1wICPUe4HYgEk
	 T/yvx+WKgfw7cSISr1clLQB3SDAdTcPhQjyCnHaqvessCihbNEWGSQZS0Vn+++OGnlHic
	 qSA85HCv3mzYCXavuBw+RN62ABjLIR4Jg2VWsNmOFOUtpBVld9O9f042P3PP4aKdTqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739077;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=m4hdHLYjODN+3w7ehCxsTY5OMvh7vGMAZoKj+R6D98Y=;
	b=40l9RBOuRRYiZ/zvHUcQzGOQdcbbO9DFGC9rHSRPWlqaVHC6mTRADPejIIhw3OhNiPB8
	 SO80ZDY1ZxFFKpcmcZAWqrH8AI7tN2uz7MvQy+VGoK4z6EwnmhWWL6ekLO0C61a/Ep0fZ
	 77bzBsCOExUMtj6+dH+eaJmZOmrhQZQ1B0JyavS++l2TCeIgdfAgpfJ7orMZsW3WD65XJ
	 iJpJXn/FORcPnLjMuQoWJ5XbhNifB6IesGhXkOQ9xHuCJzRlJenS4SWoY/Re+GMRArf75
	 HH+eg2Pkv9XFA0PPmHj4n07+zEymqisMFREQGsDm1RxzVTLKPnOWjqEQ0l/nekpdKKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZg7QN6M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E818606A688;
	Tue,  8 Dec 2026 14:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZg7QN6M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FBEF1F0092B;
	Tue,  8 Dec 2026 14:11:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739077;
	bh=m4hdHLYjODN+3w7ehCxsTY5OMvh7vGMAZoKj+R6D98Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KZg7QN6M/58u7ImUm3sk8A40ztLKIWHPFI6wCloibZQjBdSy8jFaFjmnQ1M36tXEW
	 p+zz+vUnF5GglBwsePQvpDSSB89HQhs8tYv74aIDvBhXKm4AFqEYck3LJ40tF/y6z+
	 HQFctpd5CDBEhwXShfa5H+/ARrGtQDRzqjjcEgE3Iy1HotnuoIY/qFqaI9qyUs3IOT
	 MfmLPv81UPNiYxXZ5lYU4yNCSjBe/RJYlGVyczhbqxvR8zDpTI9FiOWy2WyhqvoTZp
	 Nw5AFBnWW2U/vwmN+Vg1UB09e34MLUl/7vH0Brs18w6wKsD/X9+2LlLxdW9er5aQx0
	 nshF5f3yD2b5w==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Tue, 08 Dec 2026 15:10:56 +0100
Subject: [PATCH v4 1/2] rust: impl_flags: add conversion functions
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
Message-Id: <20261208-impl-flags-additions-v4-1-e4590231cbd4@kernel.org>
References: <20261208-impl-flags-additions-v4-0-e4590231cbd4@kernel.org>
In-Reply-To: <20261208-impl-flags-additions-v4-0-e4590231cbd4@kernel.org>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, Andreas Hindborg <a.hindborg@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5370; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=IQilAENpnGMeThxyGw0oRk66V8jyq5bQCoteMz4uj28=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrGA/0Oteg9nL1IdddL5YEFiag+790nBYt6FYs1
 FRLBP6n8aOJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxgP9AAKCRD6UCkIqsW9
 0NnQD/900ihJEnxf8mYA1Wcu8ipAZCKXO8Yd/Kevip5KO+1Yq8sLlFUxTREsf6WLj2WbIVG6V4V
 rZ/3dBsiG0AilnqN9Mf4MbPOgarq57bMqssF+0JldIle3ynvj8pzGr9xlGupPdVSykL3odJ9rgz
 1jij2EVMB3jibJ3BE8ZxkAAHEBfOxjVM2oMYMs+S1+yWwzUbg5CiOnzwMDVSo2hwaYjalXjvFh+
 1mXxuWU+/d0wmYvl2hdelu9f33fgh2OneVgwAh3g21PbzNQMI4HE37o2bUpG6ltlHeLKyf9vB5L
 DaigoZCG9FeoX+Jpemk6MganGErkorwlIJv7i64qIJk7lkcVCKokMVb8zTS7v0bJ6/Qjiui+ytU
 dJR80rdBhMmDCcX72eJ3YDKgOqAESv5G2IGVVUOCrGhhpg8lZJfYrjxwvKydmSKmc0JfO2icWdU
 BGYScNq5s5hHe38xyD1eov/qJpo8QEyxBlG55tJwi1Eiz3N07I9f8X8yGVYgMjAX2KClJcVA40N
 fGAx5igUUnDWSC6coYyF5ccswp4CMzd3zWyCrcFz1VNK9mMEv0YbW53R9bUndlcNVJa5agvrqSG
 cy2TIIUX8BEq1xrBgwEtfkV58dp3psNJRwJ5LXzwsQw3yFr3cSPauaSREUHU82f6PtHtqqBXqlC
 gtTC/PF9EHYYuYA==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

Add two conversion functions to the `impl_flags!` macro:

 - A `From<_>` implementation to convert from the flag value enum to
   underlying type.

 - A `TryFrom<_>` implementation to convert from the underlying
   representation to flag container type. The conversion fails with the
   new `UnknownFlags` error type when the value has bits set that are not
   declared flags. `UnknownFlags` converts to `EINVAL`.

The `impl_flags` module is no longer `#[doc(hidden)]`, so that
`UnknownFlags` is documented.

Drop the hand-written `TryFrom<u32> for VmMapFlags` in tyr, which now
conflicts with the implementation generated by `impl_flags!`. The
generated implementation accepts the same values. It fails with
`UnknownFlags` where the hand-written one failed with `EINVAL`, which
affects no code, because the hand-written implementation has no callers.

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 drivers/gpu/drm/tyr/vm.rs | 13 ----------
 rust/kernel/impl_flags.rs | 66 ++++++++++++++++++++++++++++++++++++++++++++++-
 rust/kernel/lib.rs        |  1 -
 3 files changed, 65 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/tyr/vm.rs b/drivers/gpu/drm/tyr/vm.rs
index 1dd11b2b1253..0d6e841a31ed 100644
--- a/drivers/gpu/drm/tyr/vm.rs
+++ b/drivers/gpu/drm/tyr/vm.rs
@@ -141,19 +141,6 @@ fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
     }
 }
 
-impl TryFrom<u32> for VmMapFlags {
-    type Error = Error;
-
-    fn try_from(value: u32) -> Result<Self, Self::Error> {
-        let valid = VmFlag::Readonly as u32 | VmFlag::Noexec as u32 | VmFlag::Uncached as u32;
-
-        if value & !valid != 0 {
-            return Err(EINVAL);
-        }
-        Ok(Self(value))
-    }
-}
-
 /// Arguments for a virtual memory map operation.
 struct VmMapArgs<'drm> {
     /// Access permissions and caching behavior for the mapping.
diff --git a/rust/kernel/impl_flags.rs b/rust/kernel/impl_flags.rs
index 6051487f6e28..016d9908a760 100644
--- a/rust/kernel/impl_flags.rs
+++ b/rust/kernel/impl_flags.rs
@@ -2,6 +2,31 @@
 
 //! Bitflag type generator.
 
+use crate::error::{
+    code::EINVAL,
+    Error, //
+};
+
+/// Error returned when an integer has bits set that are not declared flags.
+///
+/// This is the error type of the [`TryFrom`] implementation that
+/// [`impl_flags!`] generates for converting the underlying integer type to the
+/// bitmask type.
+///
+/// It converts to [`EINVAL`], so it can be propagated with the `?` operator in
+/// functions that return [`Result`](crate::error::Result).
+///
+/// [`impl_flags!`]: crate::impl_flags!
+#[derive(Debug, Clone, Copy, PartialEq, Eq)]
+pub struct UnknownFlags;
+
+impl From<UnknownFlags> for Error {
+    #[inline]
+    fn from(_: UnknownFlags) -> Self {
+        EINVAL
+    }
+}
+
 /// Common helper for declaring bitflag and bitmask types.
 ///
 /// This macro takes as input:
@@ -21,7 +46,8 @@
 /// ```
 /// use kernel::{
 ///     bits::bit_u32,
-///     impl_flags, //
+///     impl_flags,
+///     impl_flags::UnknownFlags, //
 /// };
 ///
 /// impl_flags!(
@@ -73,6 +99,24 @@
 /// // useful for passing the value to a C API.
 /// let raw: u32 = read_only.bits();
 /// assert_eq!(raw, Permission::Read as u32);
+///
+/// // Convert a single flag value to its underlying integer representation.
+/// let raw_read: u32 = Permission::Read.into();
+/// assert_eq!(raw_read, Permission::Read as u32);
+///
+/// // Construct a `Permissions` value from a raw integer. `TryFrom` rejects
+/// // integers whose set bits do not all correspond to declared flags.
+/// let parsed = Permissions::try_from(raw_read | Permission::Write as u32).unwrap();
+/// assert!(parsed.contains(Permission::Read));
+/// assert!(parsed.contains(Permission::Write));
+/// assert_eq!(Permissions::try_from(1 << 7), Err(UnknownFlags));
+///
+/// // `UnknownFlags` converts to `EINVAL`, so the `?` operator works in
+/// // functions that return `Result`.
+/// fn parse(raw: u32) -> Result<Permissions> {
+///     Ok(Permissions::try_from(raw)?)
+/// }
+/// assert_eq!(parse(1 << 7), Err(EINVAL));
 /// ```
 #[macro_export]
 macro_rules! impl_flags {
@@ -115,6 +159,26 @@ fn from(value: $flags) -> Self {
             }
         }
 
+        impl ::core::convert::From<$flag> for $ty {
+            #[inline]
+            fn from(value: $flag) -> Self {
+                value as Self
+            }
+        }
+
+        impl ::core::convert::TryFrom<$ty> for $flags {
+            type Error = ::kernel::impl_flags::UnknownFlags;
+
+            #[inline]
+            fn try_from(value: $ty) -> Result<Self, Self::Error> {
+                if value & !Self::all_bits() != 0 {
+                    return Err(::kernel::impl_flags::UnknownFlags);
+                }
+
+                Ok(Self(value))
+            }
+        }
+
         impl ::core::ops::BitOr for $flags {
             type Output = Self;
             #[inline]
diff --git a/rust/kernel/lib.rs b/rust/kernel/lib.rs
index 1ab41129d557..a190ed3e7bc2 100644
--- a/rust/kernel/lib.rs
+++ b/rust/kernel/lib.rs
@@ -85,7 +85,6 @@
 #[cfg(CONFIG_I2C = "y")]
 pub mod i2c;
 pub mod id_pool;
-#[doc(hidden)]
 pub mod impl_flags;
 pub mod init;
 pub mod interop;

-- 
2.54.0


