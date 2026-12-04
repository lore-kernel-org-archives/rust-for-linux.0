Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796426411;
	b=4Q5fSjlvKF6pTeqk9e//nIoUJfnhRQXkRepSCNPr25YXD2uJaHexZ2pGK2G3CRkMgCse
	 7E8uf3VwvlCcmY0lIYlyty7QkcZC04i6B+TD5T2yACYxzX91GvyO2knxEUbbvwNqmCX3/
	 wKiacI2GHKVLeDyJ75FjLQn8WDSm06t9zwgp1QfCbt2CJhRXDvDYygfzDmwMDbcOwi7ao
	 PM6gdP5UV8OBKNW4cGhzAEH272Fl4mhLcRn2S7tcuMxYY8hJuakzBZo/8Jog4nAuAmwL7
	 AyC6BKYBnV9PNjWV4NAUD7Wq3l8nPUILrnW8WCResfDHIxRXGTBKA2EwDj/FsbjRzUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426411;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=5rwKAl6cWRvoDzZhdQWXG+lGq4dVgHJtc22QOub0Qh0=;
	b=XlQ4Safxj1FiigN9qSfP/R5VPBZfNPHRK8C0CsczSfdZ6LS4xTP4HLsuc/IplHcZTfK6
	 GGpZj+jUE/dgsf1nWsjnIi0s9cL75hU2yB8c5UCcfUVDij6VNpgplhEtRGPBbeQbSC9um
	 sx3v2pD4QNq/Cl8mvZV/9cORX3aYZBjQIIxLfR9pFD9jl9KRCpUdWa/ClW7V+fu3JTwEx
	 ek9rMGc6mja11bnF20pvDRBwrWExFeYkeH79XSPrkzwjzygrp5mIGahnZk6A0aQFLc5Fy
	 7BAlrpRbSdMaiUrolzbO7g5zEoy8sLkcLGtRLQetgDBVVcVMqI3mapZldmZ9a0+zotA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=nef3v5Oe;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nxFNBj3s;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE55606A322
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 23:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABE55606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=nef3v5Oe;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nxFNBj3s
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 0654D7A013C
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 18:20:10 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Fri, 04 Dec 2026 18:20:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1796426407; x=
	1796512807; bh=5rwKAl6cWRvoDzZhdQWXG+lGq4dVgHJtc22QOub0Qh0=; b=n
	ef3v5Oe87S8Eb/rgDUA0PS6LD0+VWuxlNMiOEzAFD3k0o60HLrDJ5rwVy3+DogIu
	snuMv2N8+IZjPZO0Cvr4KBPoIWifmvufCZ5oHhBG6wvo/fFBThEJZuz/K7AwJr0q
	yLzcAHQF2RnDYLi9Mg3mtIa6WZBoV2WlpCbWyWHzM3U1BQYVFVJyfzfrqdY0hkR9
	ZqaFEYQtg9UOP6NyMYmpv8VOfJkm8/kfn+m8k/CWPDHd9l/iwu9/+Gr5B6weRsB1
	jx8ZYYQTckDuoEbKzos5xXb/45TKaAVA5hRgEIBrnUOZivphLu24u3PyuBwnl5/8
	Jo/oy/gVhW3N8CuQ4MIIg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796426407; x=1796512807; bh=5
	rwKAl6cWRvoDzZhdQWXG+lGq4dVgHJtc22QOub0Qh0=; b=nxFNBj3sGSbSFxd7d
	9Ey+yLqlxZLDOGjWf+Ya/wJ/Y8nJtJL8kzEEZYpEw2MYYgcuEQBnpfbVjbhvGfhc
	08sdR9EoeexqtP/pqVh/MVvBBXXtd/xuCNfOntl0x0jyYiM6U/HPWH555IT4h1Uq
	Fx6arihJMZUxx48g5ys8/1GkDOuVTinqXkY/LlTD3dIUD1L/CH77PYXqsCUF/WjH
	kz+iNyC7Fp3XdzTVCTTco6hkkbABnb3/ZaVAMTV/ZQJ3AMPwUJAQX95x8zq91q9V
	G7HIUoco0+mesqV1OhsUIckbF0R0Y585p9GCayVtGPXMQoRa/eeRcgElbf1Dvoq9
	sLNBA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796426407; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:Okx/ZZHThi84NmeZtsCMjaqwGaLS8fuUyUhjqKMUgIx6j2y
	jiibmMr5pVlvILJxPs3EuoGtPj1VTZbPoQ6+fwhuaZ4pI+IFGEHYbth3KOuaILbE
	4bOGhXypuEagO7oYuxTg34C9yfyJ4GljtqiWmNglZsX2LxHVzdmTgEGdtDFJdmD3
	FNZ/jQm9Il7Yk1K4hP2LYPkt1gBZ4N3djGxWYebrkPnvEvYD2AP835WKtR2R1Wmm
	pmshF8otjX0lNfXIFtASG5b8oBP+Ya80JT/H7xYsdtZAE+JmgnWe/i4As+zV1YQI
	K4DCBZf4e8q7oJIl5gD40xeIjAndubaRlIHY4JQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:DMTUGo8BAf5cjbyhn5mOdcezwWe2gfpRBQJgKBArIqE=:Nh0Rt02h/iht2CTd9oBboWH2c6bJAJ/gJJwG1BOTYkc=;
X-ME-Sender: <xms:p0oTa4cSq_lDN_RM_D7bL1gD7wlgS455DaC_feUdU5Ko0onXFY4pUg>
    <xme:p0oTa6qgmlpmfBAXvMblsuvT2y9bDcPN5fIvb4LK7EqWDRETCYb0WlZQ99Ectd6B7
    IroFkvGn61fEdGrSSnx5Evq5sm1HCrc1vXB7zXN7oG8Cx37Vs9cvrdE>
X-ME-Received: <xmr:p0oTa5SUymnkiNghdC7GoWG8bwg3KWhtMFWrU-0G4wnjRbCC1Fm8og78RYQyHcdDo3sUiD4Ok4qy-G1xbGs>
X-ME-Proxy-Cause: dmFkZTFZ+q9Pcup3eGLi23/2ICz/OB0QAUEkF20Kg1fFXxXqqlEF9D/3J1Hjw/mjMvxxrJ
    eSFUfqCzlxam4YsY2DLUMhFkxGwl4Soa+qhOeL4ZH1TiiWnv5CVyAXoqIBm4CzdZ24wBDY
    JYj5KCyuZUAbxu07PwTnT2D/Lwv8qy5MfqiJ5Fz+qDJjfKtvWZ70qpWN/G/p4shL+keqQo
    4Gkuhq4YoJIANN7aRTsqcINwVRe2+mAx3/lzpoG03XlPm44lvgDgty6+ywKbW8TAP9I7w4
    Ly/DSwSwYO8j5SQjGllSOwM0AKV3ija16PBOY3yRbyMepqL/KANpTxEmjoM7n7NwJ4vhWb
    o/j6yV2E5ablCYIu3DouEAxCZxbeEEtC1V9lVA0pGwsc1UOyQXMpgh31xQBkIngTX5Mn7b
    VD/TUkWtLlmLGIDhGwZfyxMwm+tD4REy5BQzggg4KdTqaD9kN1qaUKqa9tyqVUi2x9dLYq
    u/nxQTHpLm+M3U7L+Yf/XI+MRsov+VIOwMqVcUo6c9PiLhxyrmcy3TISIfEAmuRBnrbKvy
    hVxNJo6Q6h66DMx5RBsWXR2Tx78c7SbJrfItGXs3syHSeNVQ23m16DIxfLVxL8nL0mkfiK
    7Aj5sfYvHWS1n+pvndwQyFROi+kX7qk6eJYKd2Y0DfpR9AsNkTA3MueFBeXQ
X-ME-Proxy: <xmx:p0oTa6UKwLNaLussJ7a09NyNpEWqyvNu5ipiiVF2KXI7-Q-vflepPw>
    <xmx:p0oTa-fQGxP8nkqC1On9zLCooL_md6GQJqsrGf12R0Btyu99iH-HvA>
    <xmx:p0oTa9zbLrugDMt6_Ik62OdyBKNpw-3bEC-PyGd_Kt4e9mXlTGezDA>
    <xmx:p0oTa5HMnFetARhgLm1ZRnPNcUcO1hI5TX7qp4-n34V5NSCS7oVs4A>
    <xmx:p0oTaxyjofXDXd3rqF8F2Xu0QTdjgc4ar5BoicTs7jatJSby_EBEKYYp>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 18:20:02 -0500 (EST)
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
Subject: [PATCH v3 2/2] rust: bug: add warn_on_once!
Date: Sat,  5 Dec 2026 08:19:41 +0900
Message-ID: <20261204231941.2321126-3-tomo@flapping.org>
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

Add warn_on_once!, the Rust version of C WARN_ON_ONCE(). It reports a
warning only the first time the condition is true, and it returns the
condition every time.

Move the body of warn_on! to warn_inner!, which takes the once flag, and
make warn_on! and warn_on_once! call it.

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
---
 rust/kernel/bug.rs | 52 ++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 48 insertions(+), 4 deletions(-)

diff --git a/rust/kernel/bug.rs b/rust/kernel/bug.rs
index 6ca323051dba..b675b0654431 100644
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
+macro_rules! warn_inner {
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

