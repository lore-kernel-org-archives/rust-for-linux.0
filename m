Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080179;
	b=HPBETuykIhyWPLu403Ru9XHAPWvN9cg3Ywm4kbgYwAO5L5ef6jHjQXU2frUMOL6BukkU
	 Ou6ws76D3qIBfPwX0WqAphMSw2/2vb3TPTPoYUlynJLi9X7c7WTmqVePwwmfQa+57zSpt
	 0gzhVLRv2nuNLXeB6j6h47mCQiGac3Ea7u4V5ojZWRsDuweB8ChFJmRyjHcNsZdCdpKjQ
	 yvEv8lAimFZnyiizj+pt+9TlMhhGGFhnWtZIWWaqn44leNVX+UCTvPxdSeYK0ow/+amOM
	 7kXD7gD8UL/nniZn5hdP+Rv1yikUolsro5+pTpttGMzNuTa9ZhOID8lhpyCLksStnQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080179;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=1abZ5ZQa3psO3iMwZLgt6tv2T0N3EveQPzVhKqj6nnk=;
	b=CoryXueB38TuU505lq9ul9UaZ30JbLtUL6bz8TCbCFbujLUtx5f8mmDHPtfSjbQN23Ra
	 sub2uvCd+6Pnvuc/onu2i9TlmzCIGpN6Ud/UmNyGwi4YupYzEsgNB5eHpYOFL+j1A7FCK
	 DO/rNxOCHWhVSKz0PUPYf5jp25tnmVbu4ZMvTGYXuxARIBVJERbW2juVfXES4/btSM8h8
	 Oom9nhDJUcfJEAU7jDHkI2SNaTKP3ErB4O1mWkZMywzXxt5qCIjIpijXFJCG1dWLDEim+
	 V0Unc9XeJLw5nElG6S3sp0J7lWff8MQYZ5tWVAph6td+vlNI3Cclj0zwUQkvnHCK2VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=JkTZgxIn;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=jFXIWSx6;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6FD7606A31A
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 23:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6FD7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=JkTZgxIn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=jFXIWSx6
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 293DF1D0050F
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 18:09:38 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 30 Nov 2026 18:09:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1796080175; x=
	1796166575; bh=1abZ5ZQa3psO3iMwZLgt6tv2T0N3EveQPzVhKqj6nnk=; b=J
	kTZgxInBUQm3LBetSpVjtDXPJYgxK+8HZqimsDwaELCdGIkYQD2EPV/0/E6qdSGM
	YSn9dPCZmeYjBsWfh2rYxR+IvJsLXdFwokinbyUbCV86PrpSAYardXJbZzy0Z/7I
	00cAsbZ8/f5HJV1XhAPao8K07b1dcPY76AG5RfrbJTZBKUH1Q/rSj+6ehq5BlPTP
	YN4/rq/AaQ/+1MkDC6DL/3JSoQdSYtcgFtee03q9uQlEXymqjM1OkHEkzO4t7MM4
	4/q1y7j8kEI9ua5TV/sq3NT7TPCLFzIWSyKsJtRrHx86EL0TbxOK8VUyI4XT7dLN
	W/dHfIACbpp054QMsveMg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796080175; x=1796166575; bh=1
	abZ5ZQa3psO3iMwZLgt6tv2T0N3EveQPzVhKqj6nnk=; b=jFXIWSx6z+u50gu2I
	hNGgYf5a7NPcNFh07WFAbelxsTPGsrro8z99bZCHTEl8q1x2/x1pVIqF2SfkJA64
	DVihGTGAoIw3n/lav1LwMlO+8SUZCoUGL4yzVbQDkbN/ZhZvSUNolNgevmUyN/YM
	eA/3p/Ygu0cDqwYm1b0brRpr/N1tEYuCfYS9FvW7t8zy7pnQ7b7EwlITyEOxdCtm
	/Z/vzKnRPV2g5kZxLGQMdCHADhG2Y6yNoXVXKFE7SFQWQyJx/mUQffvuQ/Z8efml
	EX67zprP9ULHGIAeJgtF8llQh9qATcnNULz2DM/x9zBk7fMTU3O5cEGhU/rZiGLA
	2bWCg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796080175; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:OfnD7Iias4V05hWhbeZVUVytAOFfuV/okqWlMNKNDDGRNPr
	vrWfMF9jO0HECOJNZWsZ0gOIZgm0xuBpgaDNHLxnifCeimwr7ODBYVWXa8xRKvaL
	YSYWr7i+MvMJkym+IzFchU4JFk+Vf4U/YiVnn6wManCTONGNbC9DZ5NbO3FmymR8
	hoXr5M9Af9rpyGU68HR/NALG9KBXbWa+8UWNobYmhCWQfhFa2K4Avi/QMP33J1t8
	2nICOoYeNo1ARhkgUMavtyGCN82Y6ie5czrfm6nUgBrakzcTPPKM/zGaQrUtdnV8
	XAXF7fE2M36d+UBlLPmVnI9uClM6dX3F/olQigw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:KnWwFsCSGm0c9n2jPF0wp3nr7R5c3NESAr1FI9kYH24=:bnYW/5jdU7lVk82vuzehERdN90ALgYA6zvX0ON0tC6Y=;
X-ME-Sender: <xms:LwIOa4Qa8wRKox4Bu-IIzFuXVG39oJVdj-jG5a0sLLgMasRCh76w8Q>
    <xme:LwIOa2ZS6M9Ow_1InVn38ckTaxIODl7KOBOGyBmEpJ_41bfL3wLg8q-n2mBuuzjt-
    vt1M2BzZBgm8QenSIhp1CEbPIm9rJAa_K6kslMr_ulwKgjfueSs_ZIR>
X-ME-Received: <xmr:LwIOaw-JjAAPO0PsTWsInaJXZVJ9cuRFviuLhn94-lp-nycBefYVEc48xAbKuA1M8jIQCyvvrvZs-n1dgN8>
X-ME-Proxy-Cause: dmFkZTFaDbrETvlJJczor09gGkKrN4KP1SxIKJnH9jVrqyfhJXrMMUwXyaO1cJSOWe8EOp
    BXP3hfUJHwoCnBgzojopm+VhLFOtFT17pRFkTKm7RO5M8fg2NJZFugjI+wwYpI53dz+pnv
    mGkJXU9ahNEXXVpQ+q3VlF6GLh03kvMJIZm5KkMhAiVNN3v4BZqt3tEFxNRgTY2KWTNqCn
    GIg90IEl2r3mCdZ5TnREFmgVgDLdeIpnmULJgPbNEjbmn3crBbfA4hMYEJbFD9SsqEY0VV
    GLprhBoPCxT8VCEuD+nktNDnnAh9WWIMSws5erles3AJ9QvmMX99vYAEsMbtT8Pazn4QBv
    pNg5GMheWcrYyTuOgkI17Bt1SffZ2vfB7y+jk/bk1f77HSD1/Rqe0WHz16gD7QhGxaX2FB
    MkrokA0tlXFEvcCzBV+BgKgsXLxtDvhj9HhbiITjDbcGaK2bkPuntHa1MQK41/T7Z/5o4Y
    TJ5iZSldIfTuBt3qtfpIh4aL8uTTwOIet+yx/1w+p7T79kvNa7pmUvKkLddahogK+xX38h
    Irdt1TffiR0+A80Wjb1xD1UnDY76JUPcSX7qOnU0NZqmNWXnsmThUzsn33TiXLTNer7mJ0
    q9qy8mliT3ECN9bbEkQ8sn6cwwXE006jGir4Q/ToNIO4mJYYNTDPhAtbXmqg
X-ME-Proxy: <xmx:LwIOawngePWLCBjwtYQN1bBCs1iLHgMz8kP1j4RT90POf0AkNJMcNQ>
    <xmx:LwIOa1bZvickUeIHr4GNbDtsSItqQcoVUWK2CjdnhDovvRNbOW0lXw>
    <xmx:LwIOa4NVH2fCZFQO5M0KQzbVBgp7GnQQjMMoZ-hUmb5W1kbCujsKIQ>
    <xmx:LwIOa9dYdV2lSgnQuHrQQw-V8Ghx5Xjf0RppfhG9Z9YhfDo9fqps-Q>
    <xmx:LwIOa5yqRGpqlVbCJzvY3CavUMwwpXwIT586ohtrZR-eRF4GbHD5xgeC>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 18:09:31 -0500 (EST)
From: FUJITA Tomonori <tomo@flapping.org>
To: aliceryhl@google.com,
	ojeda@kernel.org
Cc: a.hindborg@kernel.org,
	acourbot@nvidia.com,
	bjorn3_gh@protonmail.com,
	boqun@kernel.org,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	gary@garyguo.net,
	lossin@kernel.org,
	mbkchelofficialdev@gmail.com,
	tamird@kernel.org,
	tmgross@umich.edu,
	work@onurozkan.dev,
	rust-for-linux@vger.kernel.org,
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Subject: [PATCH v1 1/2] rust: bug: make warn_flags! take a once flag
Date: Tue,  1 Dec 2026 08:09:13 +0900
Message-ID: <20261130230914.739923-2-tomo@flapping.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130230914.739923-1-tomo@flapping.org>
References: <20261130230914.739923-1-tomo@flapping.org>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

From: FUJITA Tomonori <fujita.tomonori@gmail.com>

Prepare for warn_on_once!, the Rust version of C WARN_ON_ONCE().

warn_flags! now takes a bool for "once" instead of bug flags. The once
state is kept as C does:

- When warn_flags! uses the bug table (x86_64, arm64, riscv and s390),
  set BUGFLAG_ONCE in the bug entry. warn_bugflags(), which replaces
  bugflag_taint(), builds the flags.

- On UML and ARM, use do_once_lite!, as C does with DO_ONCE_LITE_IF().
  LoongArch uses it too, since Rust calls a C helper there. A
  WARN_ON_ONCE() helper would share one once state among all Rust
  callers.

warn_on! passes false, so its behavior does not change.

Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
---
 rust/kernel/bug.rs | 83 +++++++++++++++++++++++++++++-----------------
 1 file changed, 52 insertions(+), 31 deletions(-)

diff --git a/rust/kernel/bug.rs b/rust/kernel/bug.rs
index 3b40b0bd37b5..4c0120314cce 100644
--- a/rust/kernel/bug.rs
+++ b/rust/kernel/bug.rs
@@ -6,14 +6,28 @@
 //!
 //! C header: [`include/asm-generic/bug.h`](srctree/include/asm-generic/bug.h)
 
+#[doc(hidden)]
+#[cfg(not(testlib))]
+#[cfg(all(CONFIG_BUG, not(CONFIG_UML), not(CONFIG_LOONGARCH), not(CONFIG_ARM)))]
+pub const fn warn_bugflags(once: bool) -> u32 {
+    // Same as `BUGFLAG_WARNING | BUGFLAG_TAINT(TAINT_WARN)` in C.
+    let flags = bindings::BUGFLAG_WARNING | (bindings::TAINT_WARN << 8);
+
+    if once {
+        flags | bindings::BUGFLAG_ONCE
+    } else {
+        flags
+    }
+}
+
 #[macro_export]
 #[doc(hidden)]
 #[cfg(not(testlib))]
 #[cfg(all(CONFIG_BUG, not(CONFIG_UML), not(CONFIG_LOONGARCH), not(CONFIG_ARM)))]
 #[cfg(CONFIG_DEBUG_BUGVERBOSE)]
 macro_rules! warn_flags {
-    ($file:expr, $flags:expr) => {
-        const FLAGS: u32 = $crate::bindings::BUGFLAG_WARNING | $flags;
+    ($file:expr, $once:expr) => {
+        const FLAGS: u32 = $crate::bug::warn_bugflags($once);
         const _FILE: &[u8] = $file.as_bytes();
         // Plus one for null-terminator.
         static FILE: [u8; _FILE.len() + 1] = {
@@ -52,8 +66,8 @@ macro_rules! warn_flags {
 #[cfg(all(CONFIG_BUG, not(CONFIG_UML), not(CONFIG_LOONGARCH), not(CONFIG_ARM)))]
 #[cfg(not(CONFIG_DEBUG_BUGVERBOSE))]
 macro_rules! warn_flags {
-    ($file:expr, $flags:expr) => {
-        const FLAGS: u32 = $crate::bindings::BUGFLAG_WARNING | $flags;
+    ($file:expr, $once:expr) => {
+        const FLAGS: u32 = $crate::bug::warn_bugflags($once);
 
         if false {
             _ = $file;
@@ -82,23 +96,30 @@ macro_rules! warn_flags {
 #[cfg(not(testlib))]
 #[cfg(all(CONFIG_BUG, CONFIG_UML))]
 macro_rules! warn_flags {
-    ($file:expr, $flags:expr) => {
+    ($file:expr, $once:expr) => {
         if false {
             _ = $file;
-            _ = $flags;
         }
 
-        // SAFETY:
-        // - The file name is a null-terminated string with `'static` lifetime.
-        // - `TAINT_WARN` is a valid taint number.
-        // - `fmt` can be NULL, and NULL is passed.
-        unsafe {
-            $crate::bindings::warn_slowpath_fmt(
-                $crate::str::CStrExt::as_char_ptr($crate::c_str!(::core::file!())),
-                line!() as $crate::ffi::c_int,
-                $crate::bindings::TAINT_WARN,
-                ::core::ptr::null(),
-            );
+        let warn = || {
+            // SAFETY:
+            // - The file name is a null-terminated string with `'static` lifetime.
+            // - `TAINT_WARN` is a valid taint number.
+            // - `fmt` can be NULL, and NULL is passed.
+            unsafe {
+                $crate::bindings::warn_slowpath_fmt(
+                    $crate::str::CStrExt::as_char_ptr($crate::c_str!(::core::file!())),
+                    line!() as $crate::ffi::c_int,
+                    $crate::bindings::TAINT_WARN,
+                    ::core::ptr::null(),
+                );
+            }
+        };
+
+        if $once {
+            $crate::do_once_lite!(warn())
+        } else {
+            warn()
         }
     };
 }
@@ -108,14 +129,21 @@ macro_rules! warn_flags {
 #[cfg(not(testlib))]
 #[cfg(all(CONFIG_BUG, any(CONFIG_LOONGARCH, CONFIG_ARM)))]
 macro_rules! warn_flags {
-    ($file:expr, $flags:expr) => {
+    ($file:expr, $once:expr) => {
         if false {
             _ = $file;
-            _ = $flags;
         }
 
-        // SAFETY: It is always safe to call `WARN_ON()`.
-        unsafe { $crate::bindings::WARN_ON(true) }
+        let warn = || {
+            // SAFETY: It is always safe to call `WARN_ON()`.
+            unsafe { $crate::bindings::WARN_ON(true) };
+        };
+
+        if $once {
+            $crate::do_once_lite!(warn())
+        } else {
+            warn()
+        }
     };
 }
 
@@ -123,19 +151,14 @@ macro_rules! warn_flags {
 #[doc(hidden)]
 #[cfg(any(testlib, not(CONFIG_BUG)))]
 macro_rules! warn_flags {
-    ($file:expr, $flags:expr) => {
+    ($file:expr, $once:expr) => {
         if false {
             _ = $file;
-            _ = $flags;
+            _ = $once;
         }
     };
 }
 
-#[doc(hidden)]
-pub const fn bugflag_taint(value: u32) -> u32 {
-    value << 8
-}
-
 /// Report a warning if `cond` is true and return the condition's evaluation result.
 #[macro_export]
 macro_rules! warn_on {
@@ -148,9 +171,7 @@ macro_rules! warn_on {
         const COND_STR: &str = file!();
 
         if cond {
-            const WARN_ON_FLAGS: u32 = $crate::bug::bugflag_taint($crate::bindings::TAINT_WARN);
-
-            $crate::warn_flags!(COND_STR, WARN_ON_FLAGS);
+            $crate::warn_flags!(COND_STR, false);
         }
         cond
     }};
-- 
2.43.0

