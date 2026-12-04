Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796426403;
	b=vg9Z0ZUczBwnmvIBA0g3JrAZTJnuILvTL0vpSB02sjw4oc0KwB1JX7gsyNVy7hD1Hx+W
	 KGKTnvqEKYVmlJd/uixu1lRgEW9WVXsF92GMgTyOQH3MJkd2395kCMMQHm7VrDqoQ1wkG
	 kChdPvip2fBrmUechA/k2sjUIT1tMqK1IGc0iYYltWNysgnmTvcNYMvMuoZbGjdsVTrMH
	 3YXIColA35wCFIl35WYKriZ2djpQkDWj6Gw4nJKvwhQzxA1IS9R6VF/73b+z3UamX6DMN
	 90yYGKhRidQ/XfA8f++vuG/ygfqMIewygob9qQi9kUgO5HjK8+mq6+tsgd+FV/y4LxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426403;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=qgKzrtPWDkqDeQGFIO09LR/Cyt94+w05Dleai9jQMrg=;
	b=B3p6t7iXlzT2JB2ah0IBSujxe3RhrT7nEX4ULV16nKazCE7cQsHldQQn7ybRK0qO4fjH
	 M2aSXjYqYeAW70HnLvZwsGsOvCwvH3LNHI9qh/+SSyx1S73tHQ7N6iuvnloda8/KrSi6E
	 kXz8PkOsJNOotXDFx+EQZWRB4+lJEp84U60rSrK3KR46udIfKZM6gutJmu15SYzzarJSi
	 ExmAmJOTDa0YEy2XNk6JW4Wqd+oMbudPGmZp+Z4hnoANRv61IIC5vT+zFRGMmRsqjduRP
	 Sp/yNmO7mpV62sAnoB64nDn6Y9qLOvH8iTmvvSFRjXkJwk/aGVV+VQakY836nHEvopg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=kmrN2Zs6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="r1bPFx/Z";
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F98606A322
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 23:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11F98606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=kmrN2Zs6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=r1bPFx/Z
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 625727A0128
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 18:20:02 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 18:20:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1796426399; x=
	1796512799; bh=qgKzrtPWDkqDeQGFIO09LR/Cyt94+w05Dleai9jQMrg=; b=k
	mrN2Zs6ac5zLpPImZoL7zkz6F5DJH8+vQfx14teBUriFDexwwHx9XMxeeDx5QNfp
	v+BHxbDfrVWYnqlTj4hwK5b/SnzhNveR+DiFv4whAH7wGjSDd+AZO6CK9UBgmdl+
	jBnfbIVXKzyjl1HwGBRdrVUNTs3PnLNyQQXARj7FXWzCsJt1V1QCRpdGik8gR9Lk
	jjeXEFMwYSeG22UdMiV41BpeJ2Dp+0UMxteLEhXVKzc5swZyp1qDhDwA6gH/YXyy
	+VwWkueJVc7Yr8tKg/Dzk8U9vYCdElZOt9T1n2IexRhkI8jUKjvLCPySBo6vTC+z
	Rhnyjq/hWq8cEAi3TJCHw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796426399; x=1796512799; bh=q
	gKzrtPWDkqDeQGFIO09LR/Cyt94+w05Dleai9jQMrg=; b=r1bPFx/ZcKqDbqiXr
	se4Sd40FtaBh4AfMJJfckFngZK/Kphi328DLyyaYq/qmOB5jC79wuQpL/sRLEROY
	qncJW80DU5pZGJ8ydZ0fz6bpr5fWnPgVWKgNwObeFISzc7DGn8CDfZC6lN0p9GMn
	QV+W+/XfJYOxP4HkyjoDanpbzx2GpHVWJ6md/wNhq40XC3ny3NSdFtYZqF4bCKC9
	T4QayRsOLBQYdB4HN/spKB8H9mcQr7Wk1hygRtM9U85TcIEu7wjxR/lqgDignkSZ
	8bWBnB02C81rtlmak/OLCn7qoE4SgdHLh9vvZqMAD1U2u/jvgSfP8yKZZsA2GtdF
	1XLjA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796426399; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:gcKOA/Nz6IobcEeKB43EFHzV0aKcNv9VKzGshYW8rGzk9vl
	XkpHwTvqYI+iE6uWtyvSI5ff6mRuWkuNkZhNQ3iDGb5uQJFHalB7CPIjmt31wBfg
	xsv1fgAVi6pjx7/hVVtQfZKc0ueEqKXXHpxMMN8NtnGBGZOTkww8+xcdNWH7TX7D
	Eq1/K69L855kPqauApDiqzyqJ+v4OizILnyW0Ltdc8aNt9JZ8AT4m6c+OjO7v9Vz
	5sIA6ouQxAekcFH9kGZ3fhfHL6MTWlb7Gw7UWoGrmV5e9DHth71Jno2XIhfu9+p0
	pRp8UIFREKld46aYsGUlSTBQoI3aRH7+qpe8uzA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:XtzNCrdPoSvVsati/eOinyWdFx666m4lawMQqnxQExQ=:9iBv9NRcmRwraSkkC9FRJ12J6gNmbVWqTGxGppLLYLI=;
X-ME-Sender: <xms:n0oTawuj-ikaF7n3MHtVGGoTw7p3hJE4IuviQiL53-y-ySyxuGnYog>
    <xme:n0oTa97AARrUI8n14uiZckBuK7hUV_1QNHTegkecTfrmjGDJUzTJmKibX971XN5Lg
    ITvkWXPJmn3n6XNSM5wiDI5Fw_5HGXx0JpPx6qgQXK1jxG5d4ByzIeF>
X-ME-Received: <xmr:n0oTa7gCklewumrrDYbWDdsqBuIPePiJ5F9965JNxf2PRAyy4tmZxxCnAcNb0ZUQMGYR8lQxB9oBloNCEZ4>
X-ME-Proxy-Cause: dmFkZTGhI9yJCy/GTAPes3Yq7gQ6gb72HoLWEe2nvdouDb59UmUvvkWHKZ4yT17HlQRNG7
    WiFNDorPSJzBeZOyBOyIYcZChKuq5LpF2sc44XOLKkwCucq3cnSIW88Toj7ShxjKfVDiEX
    lAVAbs8SaV2N9Q5RNhIxSsWfYW95RfVWLEaWt7GL7pKNwHsn3mvH9yU4l8v9HS0ASE/wp2
    8tnaCpu43GgqwZpPHTjLuMsvYhhVgYtaTMUvAtxYc7R9jeKQzwROiro0e8GT2xhCEQdAY+
    kk+f7xWQvgKoRXXfcdjNIEsb+tehs7cSNpw9IhHrf28eK/fXBNObC7Ci1CqJhtTFTbL2iQ
    qoDxQknH68raaTaKyeJnrkwiSu0is2wNhS2OPJj8/LRF5rsunxYFvy3wMVpunxEGsKFonv
    R2q73Xzo2cfz4o6XfywfccmET/0zzuCKUeJhKE9NrjkiTHbnCRdZmev6GDVhKty7srenfl
    JcVHb37TzaXHnMP+rFQNqM4LXiBbsApTQfvG19SqWtipsZ8iEheVCz+4LF+anPF95lrAeP
    0iy8ofXDLHT7xAAxQBb4pr+dlUFl2OmXGzgohan4unr2gMzmcxtuf7n9W9mtYtca5pm5QC
    lnP9l5avwY22HyxBbXQRKul224L+ujbx/tn0De1q1eOSeVUoBRJxrh29ncjA
X-ME-Proxy: <xmx:n0oTa_lHzt-Gk6To76FbKHsSXxDh_sFed8BzRaafuXNXdXYZPIA0Qw>
    <xmx:n0oTa6tltQHHo9qOTzgM_CA5jYo0XDJCmeTl61YOe77ATHfE6iMQKg>
    <xmx:n0oTa1BL62oGFvV9KeoNK1_LE5Y6K9hWZs9UfqpdfBIVMjtogyYvwg>
    <xmx:n0oTa_V46s3jhi8Pmbif_eGHdbSRiMfKwYlaGS3uQxMAmowqsEVR8A>
    <xmx:n0oTa6C2e3_7EJR4w3wYj_B29GTsj-7fFo9WoHxt640G1CbfZXP9VaCT>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 18:19:55 -0500 (EST)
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
Subject: [PATCH v3 1/2] rust: bug: make warn_flags! take a once flag
Date: Sat,  5 Dec 2026 08:19:40 +0900
Message-ID: <20261204231941.2321126-2-tomo@flapping.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204231941.2321126-1-tomo@flapping.org>
References: <20261204231941.2321126-1-tomo@flapping.org>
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

- When warn_flags! uses the bug table, set BUGFLAG_ONCE in the bug
  entry. warn_bugflags(), which replaces bugflag_taint(), builds the
  flags.

- Otherwise (UML, ARM and LoongArch), use do_once_lite!. A
  WARN_ON_ONCE() C helper does not work. The helper would have only one
  once state, and all Rust callers would share it. After one Rust caller
  warns, no other Rust caller would warn.

warn_on! passes false, so its behavior does not change.

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
---
 rust/kernel/bug.rs | 51 ++++++++++++++++++++++++++++++----------------
 1 file changed, 33 insertions(+), 18 deletions(-)

diff --git a/rust/kernel/bug.rs b/rust/kernel/bug.rs
index 3b40b0bd37b5..6ca323051dba 100644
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
@@ -82,10 +96,9 @@ macro_rules! warn_flags {
 #[cfg(not(testlib))]
 #[cfg(all(CONFIG_BUG, CONFIG_UML))]
 macro_rules! warn_flags {
-    ($file:expr, $flags:expr) => {
+    ($file:expr, false) => {
         if false {
             _ = $file;
-            _ = $flags;
         }
 
         // SAFETY:
@@ -101,6 +114,11 @@ macro_rules! warn_flags {
             );
         }
     };
+    ($file:expr, true) => {
+        $crate::do_once_lite! {
+            $crate::warn_flags!($file, false);
+        }
+    };
 }
 
 #[macro_export]
@@ -108,34 +126,33 @@ macro_rules! warn_flags {
 #[cfg(not(testlib))]
 #[cfg(all(CONFIG_BUG, any(CONFIG_LOONGARCH, CONFIG_ARM)))]
 macro_rules! warn_flags {
-    ($file:expr, $flags:expr) => {
+    ($file:expr, false) => {
         if false {
             _ = $file;
-            _ = $flags;
         }
 
         // SAFETY: It is always safe to call `WARN_ON()`.
         unsafe { $crate::bindings::WARN_ON(true) }
     };
+    ($file:expr, true) => {
+        $crate::do_once_lite! {
+            $crate::warn_flags!($file, false);
+        }
+    };
 }
 
 #[macro_export]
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
@@ -148,9 +165,7 @@ macro_rules! warn_on {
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

