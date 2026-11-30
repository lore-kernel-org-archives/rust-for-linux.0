Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080186;
	b=f9rWPPQ3hpwsQDVJMS9ECH1REb5S4vxrI2B7qgTvqRjr8ycre7sRecyskjyKHquSLUnQ
	 KfUbVW9FoLM0QU5fwPgAeyNp4nZoBgd/1xorMkdDYW2vsADzaWYHgt2U0vF3/ZPz0VMr5
	 8Vi10G7sBYN1GRO23wNFl8kDQERMtqwOQUajNbCymUy6BEQHWh15zHPoTgT640lDaFweD
	 U0gCN+IR13QSAmIiFIsYKWgN62iGdZK+GiibHEnmUKFFVDNM/Z+TOehzBIFfxqLQ/INtf
	 XzptuaE7fwdYBS5KXG7VXOQTmg/9UeDvlxzLzEgTxzdxL33QzfS9cnU/jtCLjDK/QPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080186;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=00bWin2OOSiON+lDP/aZk8481LmtFvSi0gSoEhwUcp4=;
	b=CILNwYqbQw13A3FT3xlTbB1t0xDFEknLZbvPF0bLYlmsI5vFU/nzvQrnCgUvai6/GfWq
	 wM1f9sAchQWUgBuG2+kT+7xnwJN0C6+xu8lKDrYtS3eTlFt3RTOYI7EmkMGFB47e6HWIW
	 57fpeZ9x9UUC4Kf8z7N1STmP5vY/J9S2FgUdJYzjpF/yELSBpRGlXRMbNkdBP9wnZSqvW
	 hUeTnym+fIdQxp2VDHsc/E53y+5rAudStD+V8Zz7HMzJIyAish+7erFtjzc0RwT3OaPrV
	 YdOTSuRsi0DgakOxOUrIDXZ4xLLjQNYAXlvmcOCVVMcnVRd1Aqk+YM4WFNpT6Xj8gJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=CUgLroQE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=cadmGdZv;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 974A2606A31A
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 23:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 974A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=CUgLroQE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=cadmGdZv
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfout.stl.internal (Postfix) with ESMTP id 074241D0050A
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 18:09:45 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Mon, 30 Nov 2026 18:09:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1796080182; x=
	1796166582; bh=00bWin2OOSiON+lDP/aZk8481LmtFvSi0gSoEhwUcp4=; b=C
	UgLroQEFhhfPlDMBGJpq+ecKB4OkJVng8o6J1kh3u1Kqua/+f6GhH0/ADmmMlro0
	6B+7ZSR0eocoPkKmvSDFBRHAh9Df/NzKSzBFKj0X+dq1106YmxM/D5kmfTVxPESI
	nXPJztUcjjTKr77cQkJtd3n2Pk92DVl8t6sUfF/kLujpZ2V95JEgMzfZtuWgtXNS
	SZmPGvCcy+uEAFPt+y2rlIg025YAHVsv+uBFmjE1MXmseUHAXzisbbbAAr+maj1u
	C2U68/7RfWWOiTZokOkKEoi4kjL76OAY1ALeNAS4p1ZrAp2tAKYGWLeDV/MWPTPo
	89qb8cRZMjBcz1sAh0v0w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796080182; x=1796166582; bh=0
	0bWin2OOSiON+lDP/aZk8481LmtFvSi0gSoEhwUcp4=; b=cadmGdZv77wwzfTBF
	xLoFQ08yvfwSwyRSSnj1R/RQhuHOqRnJeTxrfnnIi0nJy+tAjPCmob/bVYKVhN81
	o2sHidiZgKe8gI5xjS0qwqcmJGlmSFY5N5bSiONgU5Laz6nXi5VUhU20D96IfjxJ
	oUIAMyDjPJ21ZTGyhL0+bPRVEVp07hvyANYc5xwqwCD1B05w85AhbotNaSosIG+Q
	vULGmqrcnvXCok1xMuDX4sGsf6nJ8NhMrBQqERj/mSeL93TtVAEUAhvVYuhFpL20
	LnXb8dWwhnQ57LKbuRGtSHAKbDcQ8CJNyv+ADqSLqPKIoJDUli7mRlraFCoY6cQS
	+dsIA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796080182; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:IXB9KVN2/m2blYgQSR6CMoRnKMxUj8LGuvXWGCpM91f00Mh
	4Wvw9x5xCc07phHyVs7H9LMyQF2arQv9C9ARnLsyblqiZ48e4xkUr/f6miWL8xS3
	K1xWwyPVeIat0nson8QMuI7pgUHd80UeIa2+127/w7qn3KIcK6EuLaiAWN391Z8H
	PmPt4c9UMhWD8RP4fIDaBNysm+gEVwT8MxYAlP1Ie7YsZUgi4axMctQ+5k3zdeza
	lCjlo47se5pJ+GOTeak+OegOvg6g6XI9NCZMfGGBThTKhH7ov8xP9EGlLQ4Z0kxA
	NgstGwRBAp9od0aYp8gNez8Zglm48a4oCdUdHZA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:WUPDxgLm9SfoiE4hT4Cab5F5n2/lDEM+4RdiuwgHydg=:kHexYNtm2/ESm6kZwAq8sC+KoyikAoqdBuU+yEQ9dmc=;
X-ME-Sender: <xms:NgIOa350IlomMurov00ULfIGY7JJg85sRcW5RZaAajrJrnwOdtDw9w>
    <xme:NgIOa9VAJzENS385DhVmjZvUYGBcbO2DUQL1FmDmn7kWseb1hhegWLBB5p0K6u48P
    KGooxXn_FB0MW0PcbYATH51tG-BtAK1_qd4tPG382cicYUfuFZh3Nlj>
X-ME-Received: <xmr:NgIOa-NoNQ22cE0cbEsHFoZbIWfDynRnpAVcn7ipFz5kKPGvLpbdK5cAOVv8rasGhH3VXfk6KZTiwY6IDxA>
X-ME-Proxy-Cause: dmFkZTFaDbrETvlJJczor09gGkKrN4KP1SxIKJnH9jVrqyfhJXrMMUwXyaO1cJSOWe8EOp
    BXP3hfUJHwoCnBgzojopm+VhLFOtFT17pRFkTKm7RO5M8fg2NJZFugjI+wwYpI53dz+pnv
    mGkJXU9ahNEXXVpQ+q3VlF6GLh03kvMJIZm5KkMhAiVNN3v4BZqt3tEFxNRgTY2KWTNqCn
    GIg90IEl2r3mCdZ5TnREFmgVgDLdeIpnmULJgPbNEjbmn3crBbfA4hMYEJbFD9SsqEY0VV
    GLprhBoPCxT8VCEuD+nktNDnnAh9WWIMSws5erles3AJ9QvmMX99vYAEsMbtT8Pazn4QaR
    I4uWbHeFts4Ojl1zUDhmYlPaW8O1M+/WnbRaDbixsMIvsb10ULgEHAujS4bkKPF59gMTlW
    OtziZ/mlyDIVMcE33kA2fmUbcegLZoSGgZi5evpAWMQT05JT6ZcFUuaaztuhdhZrHWmSI3
    9pbFbVOBJCXwVSkxaYqDMuIVtbXt+o3Im+XluyS4r0Eo2qXaHGq3uQ8Jr1ueGtNWv8xQsE
    taP9Yzv9PPE1W9hKDbPnSAbTGL38cXpZIe7Y6eSGFECi3SIuBI4LV8SHoVtuhLbprxtxEB
    v3kJFU33MUNGczHmV9hRZo3wipSBuz5O+eD4txCtGYEZbFPqs2hzdx0/O3vQ
X-ME-Proxy: <xmx:NgIOa0hqz33FsIhlqDS_RBuYBD5RR5SrThvdTZloZYRhf6CIn_Qghg>
    <xmx:NgIOa077128vKK6DqRi0ZV-gPxKc1qPFEMos_SDI59kRYQshYstT7A>
    <xmx:NgIOa7dzWa47FqpvMImVAED3qnEeRk6I7-Uj19GDRVWEEk0WuDvkKg>
    <xmx:NgIOa9A2Eg3GKhU99eCGPmQWx0t0iLH__DOCOaXTyOMcf8IRVy1trA>
    <xmx:NgIOa1O2942SAACYavY6hI5TjmtZOBFwm_8X1VYV0NFh6ntCnSom3sb0>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 18:09:38 -0500 (EST)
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
Subject: [PATCH v1 2/2] rust: bug: add warn_on_once!
Date: Tue,  1 Dec 2026 08:09:14 +0900
Message-ID: <20261130230914.739923-3-tomo@flapping.org>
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

Add warn_on_once!, the Rust version of C WARN_ON_ONCE(). It reports a
warning only the first time the condition is true, and it returns the
condition every time.

Move the body of warn_on! to warn_inner!, which takes the once flag, and
make warn_on! and warn_on_once! call it.

Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
---
 rust/kernel/bug.rs | 49 ++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 45 insertions(+), 4 deletions(-)

diff --git a/rust/kernel/bug.rs b/rust/kernel/bug.rs
index 4c0120314cce..9c32747f4cbe 100644
--- a/rust/kernel/bug.rs
+++ b/rust/kernel/bug.rs
@@ -159,10 +159,10 @@ macro_rules! warn_flags {
     };
 }
 
-/// Report a warning if `cond` is true and return the condition's evaluation result.
+#[doc(hidden)]
 #[macro_export]
-macro_rules! warn_on {
-    ($cond:expr) => {{
+macro_rules! warn_inner {
+    ($cond:expr, $once:expr) => {{
         let cond = $cond;
 
         #[cfg(CONFIG_DEBUG_BUGVERBOSE_DETAILED)]
@@ -171,12 +171,29 @@ macro_rules! warn_on {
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
+        $crate::warn_inner!($cond, false)
+    };
+}
+
+/// Report a warning the first time `cond` is true, and return the condition's
+/// evaluation result every time.
+#[macro_export]
+macro_rules! warn_on_once {
+    ($cond:expr) => {
+        $crate::warn_inner!($cond, true)
+    };
+}
+
 #[cfg(CONFIG_RUST_BUG_KUNIT_TEST)]
 #[macros::kunit_tests(rust_kernel_bug)]
 mod tests {
@@ -205,4 +222,28 @@ fn test_warn_on() {
 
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

