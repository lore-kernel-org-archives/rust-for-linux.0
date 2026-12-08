Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767853;
	b=iR2Glsw1rb6HR3AOfpbdwiLYMHl0RZU0a2ANrAB7lTBDPjPUa3y/MjnyOZiCoZNO8yZT
	 /aPs8zo80uf6BpDSU1gzSwruwrX4yXe+WsnSuB5cSxBlkkSU+p4bKIAZ7KiUJBa2Pb1yS
	 sDKs1SgJGGO88aQfvUVeABiKhITEnLgXA5h82ppB5e4OJhff+WEOlzBfPauacwGjeVV+C
	 CoxeBdL4qLtpp7+3PlkjPBXSkgpBkgmK+dHdWgyQ8GWn/G3E6m9ijWLi3MEzwADzF/Mid
	 l2+Vwu/2bjo4uHXwC5kjeehNS9qztBOCK4z6R8clgimq/1uYJouyHwcVe8ykKq/ldyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767853;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=uq5wyUKPoLVNFuY4jYYz8kMw0NspOrYyCXd0qimgKEk=;
	b=WkUnmnvakoN3jMg/2n6h4J5OV77qQvvDPKK4M0WpwJ8QsIOfkowuW7ks5ZEn+OdWLznX
	 jNKrRJ/qxgOqbLChHPJZQgM2Xr9786ejRLSvQSu/dJzGEHcmJIYR4Ra1mlFfbBWjuJth3
	 LUVj5QidSbs9/XlnDo1kQ63RXBloo+bLlE2bdEoEacD5i68Rd2yna5ujRkyvR5exV+AdK
	 ACbJ8TAavenQ82abnWkFW1ePodreTqhaZPV+mac11gN/sEdn4px57ewuEK4jo2+hCcYrl
	 p5CQLwS1KPz+xXIoEAd3x7c0xXH6aIXom7zIuh69/DCcLaD6YtgqslIm+L/MBeLgsFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=XSkJyDMi;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pkcKapTQ;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32349606A338
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 22:10:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32349606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=XSkJyDMi;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pkcKapTQ
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id AD6B07A029D
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 17:10:52 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Tue, 08 Dec 2026 17:10:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1796767850; x=
	1796854250; bh=uq5wyUKPoLVNFuY4jYYz8kMw0NspOrYyCXd0qimgKEk=; b=X
	SkJyDMi+QCdPpO1mdPp1TlITFV/es9WsKSPE27sFZgKuPvNPkriwrGYExEPthKBM
	iPd2iLo+Ap62x7vz5wLXs5cTFQ6+jxOV3KOZ7M3YaIRGQOGPIYaqdOsuXa9RyW2p
	bQonfE906jemKSS3vHnxghFdebl8o7xMz4ZvWFL4qhzbts0btqYVAtBneB3sPfj2
	P2sheXr2fBw5yRYny1flG/QvctoDJflXYPjCSr/vBGxKQTGugqspgf7704KW1jqc
	l43FJzm4G6IsFutKJsgChFrXwzTW1MJ6yDT/IcD8Gz6PCyZrT4+XZgwQ8JTHupng
	3vt4qzcUdMYQ/gviORyGA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796767850; x=1796854250; bh=u
	q5wyUKPoLVNFuY4jYYz8kMw0NspOrYyCXd0qimgKEk=; b=pkcKapTQtktLQ90WW
	sL/9oBzSKj7QbXzKzt1zo5zf850lI+4dC9lNQ0+l52eISYj9zWDt9xIO/xV6SHYD
	jyugpzkK20bvKtjTbNPVKyTdbw7vmRxVIEZk8/uiuyPx2vg7BHWY8ANL+wPfYMT5
	IyYVD3XSjaxF1sR1xq5zwwe4GclkF3Kf+5nUGHnNi2HNhlQwAu9KzcBNA6YEAlWh
	7ExndIf41RjuuFwFXp4/FR9+P7351Pa2VzQN5GU655HKz3+dunnehslgsA59pAC7
	hP3U7CyMWzuB7a4nsiSZJjiR0jxU27W6vbo9i2QE8qe++d1/ie0KX5HuDlmPXZ5O
	YqkHQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796767850; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:kkSwbtxmRe39p7RqnaAQrKWYkAarTbqhRRGyTjH1QS0a5Qb
	tGuKntgZZLKBWmoP6r3cIE8pG5/4pLpv9lWjv2plxTNKObncEwXG/TAU614MqXOZ
	laYgyRnEQvHVzgpphkvqIC+ojfkyxiYqTZqzR11lYQcQJa0DTMhrlLzG5N1GcMdh
	Lzrki+N6D4RpTS69mOQOwFbA8KySx4rZwyQWYF7wvKh7oEVr+vrXxSFJ3Ms8aSfM
	QmksWP8DVutx0Xs9fKK1AsyTGReqg6IaLLL6a2fbxriY59SaGhPtuGjimEVDhKvf
	WrKmxWIUNgfDEy6EaLTQKrqqNoLbSiLmtu2bmnA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:525itzgjnAZ51vmleSWqfgaqOgwlZ4IO/cjgYNMFrSk=:mDbhBtJt8VkROEQwjjUOzIo7Mr2pTrmH24imknTEpSU=;
X-ME-Sender: <xms:aoAYa3UxyPrzJp1HR6vIDS-XzIObwIk-IMimJqGeyFBHUcNJZt2p_w>
    <xme:aoAYawCgMuVuwjNQTTW_3ZOfjc9uKnYlXDHIQlk36gRp5jQkB3uNkAigL6uVnht6u
    fwvvbVRij5Oer0bEKLbNmxT82_IzEeX4-TDDFcJygNe_-EbYkttlpwP>
X-ME-Received: <xmr:aoAYazKQMfN8ipq1CKKr2NTb19P8IkKGG22Da5IH-dBqA0fbME4HaqERCqHu7bgKVVTqQpSyNyi8qWaNe80>
X-ME-Proxy-Cause: dmFkZTGqf5JISQLM17ZrBsy88egp2V3pV8XvDrd+cZ9EOgOTn6CeohGrqw7utaMhhO6Ula
    lG8NVbsuIWSGzyS3itk9WmijU76oxt6cCUptjv8vbWLFzgr0Aoxl7s/FqY/mjCfJ7mRALD
    U0OsNYGG1XjkZjGF+n5Vcpm6/LGM/OxJqGodg+VM7RTjkRB7i/xbPSviUcRfVaVPRQfDxb
    qAvCO3n8xN6qFcmVdSPWSkr6wQOyEoAFbSLPTnHj7i70P85ZV9qJ/NwNqRx+lN7CWu/nt2
    7AP4gliSiUaYn8NnuL2y4cpqMNXHV/43RZ4L6iA3lFu0fXhDm9v8RzvEokH58I3ZzKKFmq
    15FE61OxctQZwNmvbW4GkmfqQu06iy7c7SZa1ym+rilfWRw9YEkGPjKDR1gKDFo3QdUK4b
    EYrXKMVU2dJYoyY8FdfzL58V0J+RBhNaxIIyltGIow2ydwWBLAwybNDUSFwDUFqUlMCq9t
    Oy9wcohoCp5K2qrDtYJFFegsSJYAH5xnOkhENHV/k0/+KwAWMsjS6yN0h1WgCa4HvVZ8bU
    DU8eEq4f9b4vQ1iY90K2Yd1SGi1AZssn02Cteu0HVR/3xkJ6LXGVEvLcvbs785BBYB0WQO
    6fBEy2maVAzoDxblTBNNZ1uNqhdKgICNLPOgUUZQjXaMt800r55dvwHL7xNA
X-ME-Proxy: <xmx:aoAYa-sgUbQVHjUTU9sQYk0hvGFOIbCGTwTgwaBOhs7MZMd-qxbZ5g>
    <xmx:aoAYa7UwbefeZwqql9zNvzsTT9N6Qs_zYoeADj4dBlRlObHrfFMshg>
    <xmx:aoAYa5K6zzPtuT18wzSSTOiXSpwVhgJUzwRfCaKdlEwQTgDyuiNQpw>
    <xmx:aoAYaw8k-1-IJ9yVMfXSe5ZDbzg5iurhfvMHJlvXx-Af_f-TPhF0mQ>
    <xmx:aoAYa4pkmMvfHXvri1DAneU9xwobpym_mWqiJcCfoCDEAl3zWp0tjFtb>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 17:10:46 -0500 (EST)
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
Subject: [PATCH v4 1/2] rust: bug: make warn_flags! take a once flag
Date: Wed,  9 Dec 2026 07:10:31 +0900
Message-ID: <20261208221032.3473486-2-tomo@flapping.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208221032.3473486-1-tomo@flapping.org>
References: <20261208221032.3473486-1-tomo@flapping.org>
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
Reviewed-by: Gary Guo <gary@garyguo.net>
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

