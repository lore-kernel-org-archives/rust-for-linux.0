Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173379;
	b=p90FZXN72Hs0acmHZRc4+pi6Ir3JwNej/zF/vh3iv/XoJYY2Sst4DQWW4yKuGsotfLbm
	 dtcJBawZ3ZtG5ldLH6BkQwUxYZYDwrZvCV2NtFynFZEh8kcPWIHBB7caItwmJaGw4bnDN
	 NFeNHwi9qYkkFFne4XdQ3jPuAKQqfG7s92KGVwJJS4Tsq5T1pDuIlKtZhxvofTQSLiG3Z
	 PxqZVyc+qvGjPODpxjiXcTsJndsXTmrvCzh1P72INNdyBKF58apo533IYmzEghiiNZWJi
	 nBaZrxH4TjuAsG/gERiK5m109B0AT+X5+ksHysNmz5fsL9OC3BaAwYMJfrIbUhdytmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173379;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=ocI9ejDLnqfZ+xcN+mgaz6zI/c3VGjrUYM0Oxl2qMxw=;
	b=Ivq2gzu7iDOUCZym1FiWkvqZyX2hsaYe5QXdg7QdF0t+8oIXY4n6i4gkpzw9cCkhc9ly
	 IKPihfnTcMzEQJFyf5x/vVTEk54FEJzcNPLY5e9gozkMYvCIJliRg9EMvLeVr54Vj2dRg
	 McPPXMBRTYbC5S2H6ftvtr+cKY6SEEgMPk+ALunIw/C/3bBT5wf1rjkKA1TjFYp/xKqu8
	 Jw8VMYqiDtMQVRCJOOVIaMXuk+QLVo4zM2fxbqLKR9x5eT/hr3ZQBYFlzs2GyUlsODjqz
	 k4BcWdUYWMGyQuu5y7jXBvpNuParHLW0eiWb7lQtyq5+z6MO57Y+Vvx9IiTGB08DF2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=GzjyTR1S;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=krCwQ2+X;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C648B606A322
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 01:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C648B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=GzjyTR1S;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=krCwQ2+X
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 220987A00BE
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 20:02:58 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 01 Dec 2026 20:02:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1796173375; x=
	1796259775; bh=ocI9ejDLnqfZ+xcN+mgaz6zI/c3VGjrUYM0Oxl2qMxw=; b=G
	zjyTR1SUWlk8DJ50w7RkhACIo2usyCSV01C13Y4yVfGxht1zqcNUtviEvHerq0bD
	Pr7YQ+OwaqlVLxmqofGLfCMarA8X/ucfPGVryj1b7vfLON0znG17gTX63vA2fNfz
	lBKbWMYpaRNNvKX88VIhGYrAgzvflZq/2ZS5cRTmPFcf8z3hnP5y+4aKnPCKIZ2R
	dH9ORECymPoTNmWxBKI3Qs6wHG16qKlxwQz6EhoeO8zeIiBLy+DypErBX5w6gQir
	I33Nd9HNlXdwRuWOQKLmF25q9SKkH1JHIoYck9ZiNqFZy+y4vHnaPaR2wuJMqQBD
	UcvwKKQ0VvofuYGGVpI4g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796173375; x=1796259775; bh=o
	cI9ejDLnqfZ+xcN+mgaz6zI/c3VGjrUYM0Oxl2qMxw=; b=krCwQ2+XaeyrZYEFm
	Cl3eb3NHv2cIaJVRj/O7AjlqM8kHAbg++gqM2gNBs+yN1nRBl1xvKDxM4m8LSHQv
	cX0mcqo3bD7aJmsbmoXaKNogPKJcKVPp8+zyoAC+wdoKP4cncjVreztDfcZ1Hyx5
	PuI824AWffQDf5jN4S1iomGKZHJP3vu8LHN4XNU5fQpDZivFZjS+rTIn7IajC8Dk
	p0oEu+/UwF4/uHaCmdPVlrJ0aOANkXhtVnQsDHFEoUV6u66E0uO8sOd0KOLBzsjW
	oC3FTxvEwef69VJaXAYhHPOkBkNCxEjjWMU/S/UUdvezyarVOyxr29+K8kwtf9yw
	eXFyw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796173375; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:Ht4XSgUQmKiVzy8oNjrmwskbcYUZIbpaTHRYGAxwPLgD9GF
	UWB58XTIY8i8TNMBMOFB9dKAQIgKRqtWGFkfEMAfteaKmBpQIaSjd7IPamKHB7f/
	141laDFg4I9jqx1WeYixDBdLWhEOMs89Mr0YvZemuskQkD3hYAXd4RH15ruaLlGM
	3ORDe2VjAhG3x0qWrErRrpi8c8HMfOLHVtNPDJ2seemIkoyrxXaxjWMm3nkmRlhC
	bP+L4dLvM4t0SVnjO95j9f3S76TKqm8cqtQqmTVf4tZmJeR15M0GcRyrJkHOI2Pt
	1HfBV9jhj0pbru4AQ8K1YDWRJpzQ1gQIHgKwl4g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:gVo/jIYJd3B8nJKen39APlLNJHsaHqUS165oidNzdnw=:QPplJvr+bbPQcn5nxc7VM/3WzWVWo17caSZZ/TazdFo=;
X-ME-Sender: <xms:P24Pa0ToSqTWh3e7qz3kfPMT9R1LgqKcPkZhSM0U_9fnyFmE6cT9jw>
    <xme:P24PayNw7IqpH8zK6CZ6hA5bJ2gtFRrUiCWJtQzCFxvguGXFNyeAr76DdaBbzN6Xu
    HjCdD2yvJN4vSRfdM6s9uQ4F9G4rZzya5FKnnWKMyeyx-wXXkdBpL2L>
X-ME-Received: <xmr:P24Paxmhkq4jeTLNYQUOmr_ZKoZfjxQ2jPqjmY8_Looq-wACux8S-oJtJn76_DxcCBu3bjOqb0Pbf_w-GOw>
X-ME-Proxy-Cause: dmFkZTF/7kD9eMdc7Le4kPJJCct3hqEpgO3WVz7xHjZdY1PGXZzUZGolrUETB6bSaDjECN
    HAYQUC8t/shFP5yRjTAnVCZpq32mJH+Ddih5Ge1WAhDVgumed1zVdM1j9kKM3MDAZdB2QU
    0bLx6irf5lF2nu8AE8PtEL+LmIYWbbzYQN2+d7OuSUrexlRnnbQscSlScHxuCFmj822W+Z
    JkqelUIj5minbjEgdriv+ZefXqb6bQcH2E3sE7zm/AA2IuuyPpcp/mHpIoyTDKdeM+mas0
    ejf4xfayfkBXMepWHGHQxMA9dKj23i57AkPI/udWDefkCibdQeUzw4XKEkiuxRqG1r3yX5
    8Mb3Gbga/apnBP2yCD0BiEKM4hd9ZUL135O5em814Id/ODTzxmlp+Es1ca8sx+kVW/tPG8
    QZaX96IPzdiRL8KD7SvDSLjmUamJBg98M1twuUQ9JiCSki9RmelwLY6OmBKsB4Eu2sqJXk
    lQb7jkhuFX1HsZhpbQqhLNN940+MGO5oy9fy9wO0mZ1OX6G5vIDHyYDuE5W2LA4z49LqP1
    7Cbvu6iM564TF4OusZ1P0P8t+0z4in9YqOnhwTm/xiV7zxyDDMkP/HRk+8XEu+jFOjAifW
    ycHWPs78uJmQqSoXtDIX5L2fPBRF3oJYskx1c3FICxU3JtFBjnuZ5FMZj0RQ
X-ME-Proxy: <xmx:P24Pa0bdyJhsWn0ni5PLPdx6vznp1fQr7mlQTvBH0CUrU793oHK6yQ>
    <xmx:P24Pa3Qlhk-S91cYiFWNcih38fSbmaXvI85576euX5ADE_gswlc55g>
    <xmx:P24Pa-WJZzQFaN8nezVAozhkeK_u48mdiAmmnHshuHfNU1rxmxnHLw>
    <xmx:P24Pa2b8Zh_gFqd43-ljz2GTkeKi1rFJZzhT-JQ1_g0dHH45V92BLQ>
    <xmx:P24Pa5kunNtWu8RNfEa-LDs1F3HK6ZeD6LPTIWRjj_VLLt8sJcuHX7Xb>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 20:02:51 -0500 (EST)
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
Subject: [PATCH v2 1/2] rust: bug: make warn_flags! take a once flag
Date: Wed,  2 Dec 2026 10:01:48 +0900
Message-ID: <20261202010150.1202355-2-tomo@flapping.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202010150.1202355-1-tomo@flapping.org>
References: <20261202010150.1202355-1-tomo@flapping.org>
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

- On UML, ARM and LoongArch, use do_once_lite!. A WARN_ON_ONCE() C
  helper does not work. The helper would have only one once state, and
  all Rust callers would share it. After one Rust caller warns, no
  other Rust caller would warn.

warn_on! passes false, so its behavior does not change.

Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
---
 rust/kernel/bug.rs | 47 ++++++++++++++++++++++++++++------------------
 1 file changed, 29 insertions(+), 18 deletions(-)

diff --git a/rust/kernel/bug.rs b/rust/kernel/bug.rs
index 3b40b0bd37b5..9efb63e00355 100644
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
@@ -101,6 +114,9 @@ macro_rules! warn_flags {
             );
         }
     };
+    ($file:expr, true) => {
+        $crate::do_once_lite!($crate::warn_flags!($file, false);)
+    };
 }
 
 #[macro_export]
@@ -108,34 +124,31 @@ macro_rules! warn_flags {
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
+        $crate::do_once_lite!($crate::warn_flags!($file, false);)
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
@@ -148,9 +161,7 @@ macro_rules! warn_on {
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

