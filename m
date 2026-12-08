Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767860;
	b=oNvJGLQE09SKsCoU6tfzEPfSQWuobxEf55HlG/LzCCS8ICsk6qxoTxd8ugFSPxvur52P
	 k5sq8ng22zSCNxUKD6N+UCbjyY9gFMGBn6XNOwMyTgBou1n+LlCTaeg8/O56BeZHUTFzk
	 YmGlwEtCkNpzNIDY7WkRvMUp6cyurbwE1RPDLWuUNjEPWu7dmxaPB9Rro26Skx7MT4/v+
	 ZP6/zN9f+tIOhqEBCVU1vvfA7bjhecAV8y5L7372ugneKqKsBg8hot+S7dYLCw4ESMFTx
	 sAQBi1qEFhyXmplp4ZATYsc2Sm24yPS9ZZOeYAuknFmto4PwVNRWifZ/U+FBhvBzUvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767860;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=IQPh9KaCBgrtkI5UU8oXhsog37uzuoolLEexx/5zSME=;
	b=jckBNZpHfVSLVO6QMOgKaWytp+AkhlAFT7qV3TD5zgW2OSgTl5F6ttIcQJa1BgG2U0DC
	 p4/0UiZMbPt6URtqLrEUqKt8iODozkNbkRvhFmKWTYIFQ4fJVYMLPlnNORZOFI14Am1Fc
	 pii0wMNT8Fc/clPHIWSsbXG6rh3TdYSCbyzUwDqnTdPNMyjOqSCqzzL3JomfEK3Fs+rJ2
	 /G1K481KXbuzWRTPPQKg7RivAyhAeZINtuG8T6wdyqSJgaYfDoo5/DC2xv/zOJ1+Oa186
	 4uqozAIBzfrzVf5r8in0UHfUccO5JwQXLoGhde1fZfJXPslObxrPKRVJjj1B8mu/YoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=LiEvmQ4W;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jL2hqUgv;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B87C606A32F
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 22:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B87C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=LiEvmQ4W;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jL2hqUgv
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 8F6587A0283
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 17:10:59 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Tue, 08 Dec 2026 17:10:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1796767857; x=
	1796854257; bh=IQPh9KaCBgrtkI5UU8oXhsog37uzuoolLEexx/5zSME=; b=L
	iEvmQ4WV7aqIKgM/y9vc1fKFaXYwKECIduRR+hT+7OsTYxvE56zPjnH3nRN0cNy2
	LeXiUDULvJTZ9am3INWuKhNJ3/1dFNwG740wpd/Jr/EHO7Z9yNaQWRt3j4+qVwio
	j3TD0TcQkDTRSvpqC/DmV1JyPoT41zk9pSU4AYc5Lq8pA2uSef4iZeYll2LcSiEN
	Axzg4kuKVPdBRZWTReABI022FOYtK8wS2Cg41vkvkkZ731R3iczwP/bO8BCcYGYB
	aA5W8r5KHO+iSxr7aIlubxRnLFsFvPiiIORYS89H60K6C0RoBfMitat0w0wBRe7P
	yE5cPh9gebUBAjS3h6MCQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796767857; x=1796854257; bh=I
	QPh9KaCBgrtkI5UU8oXhsog37uzuoolLEexx/5zSME=; b=jL2hqUgvqojTgfhgE
	p7/WH9hNSNCapXg2LR9h5jOOYcrdxtnZAjV7d+jOw3J+1zCVT0h9BXUqOSQdquCu
	8HmIapyXrYLTu31sTrTwk1dbObfbJ/mRHbXjUJ6E1LZkGp1UFVyq7ZoEcwk70f98
	AW0q70Y6LDytdvfhCvtSOOZaskKQH+BpbixuqXTVSrH12wclGCPv+J5c8XadmIui
	q8S+d6zoUTZaFKK+MwlI/Wg2i1ww1kve8+plIeu2M/f6QrqVF1rt6wFnZRKY+1LH
	PF8u2uPFGWNdOrgbMLa4hpV55YsD7CW/OqWj6TXMDrCaGOMotYI7vdyVNwH9suzy
	BOyTA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796767857; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:WwObEz6KuUdm4BMmQC87J7jIkKbeM9snvdRDcLWJgn/ZY6O
	U8cSYG+uCGs79/vjw9Jg8p1yUwHIBInRso0BFfKAd8kYVIQoEnZbLT15/At0dtYb
	z8d1gh2mZz/t7UmsR5X6moSKonv5z60ijWSdcDD5UdROKxFNQBZ8WCmnlc4cJYBq
	PLjmzqcPXlTquQcwg6v1FglizJQsbzewYrH5wdWXFxilZYbC+3nOmNJxO+OfFrwV
	+345AbQq52+TOo14+MbmatAQWJV2TE4vsY+LJWjh/8bd0epHpEJ3ELbm1Buj+1LG
	IP3IJaqUdjZpKnUKHmcekrNS5Utks46IRtW/O/Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:6B48jdpoGtOWh6f8iWrANu6/NrDWsgr4gLpbiTlk+Hw=:Sqa8YR3Mw9QTjc2xAGQSJfiRZHjVjhHkpi9vmBohhUs=;
X-ME-Sender: <xms:cYAYa05YFvyn6LDTMeoaoferpeTLA6p_rMWYJNst6GHETVZWyWoxcg>
    <xme:cYAYa2UgbKhpibpwsFxIAw2Sd9WsxDJ0F0kYRLpGNZKoqOngpqIA-0br8kb5dbFFj
    zlT6KRuAnRVbloQiOiBaMwPXHul89dakiEmpjPlGQn4Os3eIC57tMDK>
X-ME-Received: <xmr:cYAYazP5I6-qxQgJBchij6-eU5RQQbr20eDpfa9aEpsnZvmZ6AqA9nHNyEUTWw1PQupEt1QMW1rAYDfWlU0>
X-ME-Proxy-Cause: dmFkZTGqf5JISQLM17ZrBsy88egp2V3pV8XvDrd+cZ9EOgOTn6CeohGrqw7utaMhhO6Ula
    lG8NVbsuIWSGzyS3itk9WmijU76oxt6cCUptjv8vbWLFzgr0Aoxl7s/FqY/mjCfJ7mRALD
    U0OsNYGG1XjkZjGF+n5Vcpm6/LGM/OxJqGodg+VM7RTjkRB7i/xbPSviUcRfVaVPRQfDxb
    qAvCO3n8xN6qFcmVdSPWSkr6wQOyEoAFbSLPTnHj7i70P85ZV9qJ/NwNqRx+lN7CWu/nt2
    7AP4gliSiUaYn8NnuL2y4cpqMNXHV/43RZ4L6iA3lFu0fXhDm9v8RzvEokH58I3ZzKKFQR
    fE9U9NSUKTOf/8qm2xVd3rOE85uwbKGPkb+uDr4ZMeKax+7n0XV5rPbQxbI1dLXeMJZWPJ
    liRhw9jMIA6pnhhERJ+HEjjqnnqT1rbpAm8XTxpbV8oZUotxLJYyZ18YDaY+ZK4E28fhz5
    k2ncptppccQSabsjxKeuRxl7AA5daws5nxjg+W5zJYIH79EzszF4pz44X0jmLqKQMAUaQU
    w4SFxJ/lF36UBdBNMXe6XESsh6clZTC3jGS0NqDQ53kNJPsXZYAumHB+AnT7FyNX9xRVPP
    MjSsxpw2bePko3XCsmU5snxIWn5muws/VFq5lm4UDJQ558Jr5gjdM7rA0ZmA
X-ME-Proxy: <xmx:cYAYa1i8yi-W9EV-lkmGBpXlXI61kVwGX65Y8L79q3WcbGrMARB5Zg>
    <xmx:cYAYax5MVIr-yYvugKkMRaiVuYo7T03-W1jMzNIutjydU5_H8N3hUA>
    <xmx:cYAYa0e8ooW9tuDdoI-1hPCcg7Cp2YRvqd2xxcONm3xQfCfFi33YxQ>
    <xmx:cYAYayB8N1PucfC9xyR_jX2ZsCL80cMOxMx0yuGBp3JP5tg9D9X5dQ>
    <xmx:cYAYayP2vAYpDBK-_STMFJ86AFYNlOxo9Bz92P0YDB-NObCA_I11xBQH>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 17:10:53 -0500 (EST)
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
Subject: [PATCH v4 2/2] rust: bug: add warn_on_once!
Date: Wed,  9 Dec 2026 07:10:32 +0900
Message-ID: <20261208221032.3473486-3-tomo@flapping.org>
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

Add warn_on_once!, the Rust version of C WARN_ON_ONCE(). It reports a
warning only the first time the condition is true, and it returns the
condition every time.

Move the body of warn_on! to warn_on_inner!, which takes the once
flag, and make warn_on! and warn_on_once! call it.

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Reviewed-by: Gary Guo <gary@garyguo.net>
Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
---
 rust/kernel/bug.rs | 52 ++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 48 insertions(+), 4 deletions(-)

diff --git a/rust/kernel/bug.rs b/rust/kernel/bug.rs
index 6ca323051dba..cebcabbee69c 100644
--- a/rust/kernel/bug.rs
+++ b/rust/kernel/bug.rs
@@ -153,10 +153,10 @@ macro_rules! warn_flags {
     };
 }
 
-/// Report a warning if `cond` is true and return the condition's evaluation result.
+#[doc(hidden)]
 #[macro_export]
-macro_rules! warn_on {
-    ($cond:expr) => {{
+macro_rules! warn_on_inner {
+    ($cond:expr, $once:tt) => {{
         let cond = $cond;
 
         #[cfg(CONFIG_DEBUG_BUGVERBOSE_DETAILED)]
@@ -165,12 +165,29 @@ macro_rules! warn_on {
         const COND_STR: &str = file!();
 
         if cond {
-            $crate::warn_flags!(COND_STR, false);
+            $crate::warn_flags!(COND_STR, $once);
         }
         cond
     }};
 }
 
+/// Report a warning if `cond` is true and return the condition's evaluation result.
+#[macro_export]
+macro_rules! warn_on {
+    ($cond:expr) => {
+        $crate::warn_on_inner!($cond, false)
+    };
+}
+
+/// Report a warning the first time `cond` is true, and return the condition's
+/// evaluation result every time.
+#[macro_export]
+macro_rules! warn_on_once {
+    ($cond:expr) => {
+        $crate::warn_on_inner!($cond, true)
+    };
+}
+
 #[cfg(CONFIG_RUST_BUG_KUNIT_TEST)]
 #[macros::kunit_tests(rust_kernel_bug)]
 mod tests {
@@ -199,4 +216,31 @@ fn test_warn_on() {
 
         assert_eq!(suppressed_count, 1);
     }
+
+    #[test]
+    fn test_warn_on_once() {
+        // SAFETY: `kunit_get_current_test()` is always safe to call (it has
+        // fallbacks for when no KUnit test is running).
+        let test = unsafe { bindings::kunit_get_current_test() };
+
+        // SAFETY: This function runs only as a KUnit test case, so `test` is a
+        // valid pointer to the running test.
+        let handle = unsafe { bindings::kunit_start_suppress_warning(test) };
+
+        // The once behavior is not tested. With the bug table, a suppressed
+        // warning does not set `BUGFLAG_DONE`, so a second call is counted
+        // again.
+        assert!(!warn_on_once!(false));
+        assert!(warn_on_once!(true));
+
+        // SAFETY: `kunit_suppressed_warning_count()` accepts any value returned by
+        // `kunit_start_suppress_warning()`.
+        let suppressed_count = unsafe { bindings::kunit_suppressed_warning_count(handle) };
+
+        // SAFETY: `test` is valid as above. `kunit_end_suppress_warning()` accepts any
+        // value returned by `kunit_start_suppress_warning()`.
+        unsafe { bindings::kunit_end_suppress_warning(test, handle) };
+
+        assert_eq!(suppressed_count, 1);
+    }
 }
-- 
2.43.0

