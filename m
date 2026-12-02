Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173386;
	b=IY8Qttk8mSg+ZUwJ/Lh9zrv9ExUYP77m3Es2tzpXkzMSGI7sniKd/pv4eDFcP1uAQbYX
	 isGVqnnEpXWnDg5456iDSJrAl9X3KHDJa6mEwk5g1/nSQ3dSI7V2qhStU93YG9SjXqBsI
	 /Dom22CvtFWBuuAt2+awIBs22m5zQ6kPa3TV2paFxUabaGFvaSsv+4kUOW1knmLV42sRi
	 MRvqcpFm6kUHH+m8VVJIVpNVkJRj0l+1N2TLuJgHbZDzpdKcFX2W2KHIABShMJI4HO1uV
	 wAZ8DLXi10lTaLE2wNG6j3waZvthQ9BYv6jtqLeXP7/D+UTfE23cuUhvenhTO9zomQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173386;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=AyzWko7fuyLjWCZaHPN1eLE4f4qcZKZOUqHyqKd/V94=;
	b=eZPNrdUHGzROyarBMtgsf5X+2GvYhR/G15NQpOagc5kLTDD/1wEDR1Mjl7PWBFS3SC2y
	 95Rj1b6/VEyuevs9Tpi4GJEPOBKVFRFOVJYu6zdjBCUCdA6U6tE7fy7Po1w5WY6bphrQJ
	 s+lWa5/yiMzFTd0qfXOD9/vVwPEiBL/PHhxaCJaGpvIiaucabzKTQUgV6SgNZnjjJKvKJ
	 U4PEo0MjDPIWZheohirtWKxhJQfJbRNdkfjCIhxRk/Bmqz8ghMf+jw7OA37L72Zw7U6Q0
	 2vvjH6cuNbSASMAl+RjHK4lvBUefJDb9ztJiVZl0k341kqOGW8GF6agddP/lBUU6d7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=iM5lecz6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=5D4Vkojz;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B6C606A31A
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 01:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5B6C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=iM5lecz6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=5D4Vkojz
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 0C21E1D000CC
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 20:03:05 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Tue, 01 Dec 2026 20:03:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1796173382; x=
	1796259782; bh=AyzWko7fuyLjWCZaHPN1eLE4f4qcZKZOUqHyqKd/V94=; b=i
	M5lecz6ryyJDeALoUjWaxft+yDuqsmqWcw6BmeP4grzjCADOVuYTSt/fCh7MpQZu
	jaztK2YVHoz3uhh3qRxb1ngp09YnP3x8SonCUtgNgcmrZnEmzhld4e5Y5BZ16SB/
	BHTmMNd25zfdxi/zd15nQkU5ib3wpnIfAMq6219VOK/1L8y85JNSDoUAmwYqYmgK
	ONa//yWcPs7NT6PL/38ozIjWegWxEzhuGxgt9zU7Fb114n/e08fdAlL/dv4K4nI3
	DAQLdHTT6UqCvo90rLD0QKDPbRxKVPkm1MnLfIKlxcRhEbG5DZYzMwGRcrlY/Aia
	HHzqwScZTXXf7GBmaVEFQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796173382; x=1796259782; bh=A
	yzWko7fuyLjWCZaHPN1eLE4f4qcZKZOUqHyqKd/V94=; b=5D4VkojzXAkmGlF6N
	diU1ro79EQSP23tq5/G0Gmgb0fm5YRuLsZlleB1bUncc9g77WwjAEBeszRvuqGWF
	E2BXULmENV/qfrekuSKvboQY8r8ksOZvr7Gy7MnIORidKTGt15VfxZx242x4CTho
	M9b6yWKvcG/2RX8oC20yiJaxlJP0sfB0Y/fvuH8B27bbOfWFLnT4ddk2Pirj9OYu
	+g/lhPIGG7vS/kMxRTGOTdrV0XAfW1qZO9JpTXnep758xuNJvKhC8EvBn0gVpReU
	+xpLnkn12DEpdwjKv37pAPIyRDZPo2Ee0CH/hmvNP9ISOt1OiY6X9ZUkKUoFWgOg
	fjh2A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796173382; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:gWAFuocB5E2+m4yu/Mj8+vepEzx1frAznjFA2O5Nzxxf5tR
	pnCEhAYQbZYEUgLKaGEN1Zp1kUjkl77hrptxdnQ0URrOrThZTabaDkTZFpob1pU0
	XvIfi9zZzNH2A1If4TltDZxpBEmjnivXxIzZi5AR1hDMtyMEeGfWKFlWQ2FzMd+U
	ni+jPxlmSmm/cPpR9R3D9wgEXSyvDa/5M7cTdm8vRj988ZDdkYCbktHTLjbb47sD
	xDTtlMhAVEUa9KRHHwTlNMqPUevyfpigh6xHp/FRqISEXC8VLJiZJjF9MzQo3ABs
	wrdSOROApnSZZGmqnua1PYI6MuikqDbMT97sKsw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:kU6wpZVqbdX2kbpNeU8LsrFp1arWnOSfIhseum5boPA=:QOTnnRRSt5ACQxdWkJW4Ju6kDO62X8eMUfkT8lcaK2E=;
X-ME-Sender: <xms:Rm4Pa5kd34oQmu_m2SabPJE-IjmvpzQMo3R6Hwab-UcqZ7EdtIkONA>
    <xme:Rm4Pa1SDTcBf3hyyMsabxbmUSXhxncmPqV58BzJs28GGtE5fO0Wa3FD356IkmEf1k
    0-8CSASumZFx1gVd6EjM3o6orcqKUdEdy-59gUZ-ViOPOnWcfiNw9g3>
X-ME-Received: <xmr:Rm4Pa_bSUc-D6Hvcb4_ru8H7aZtxFQF529hhrFabLCRrbtlRS_5qg75ZXpwfBp0tNk6WOx8yOhEaiLrD23E>
X-ME-Proxy-Cause: dmFkZTF/7kD9eMdc7Le4kPJJCct3hqEpgO3WVz7xHjZdY1PGXZzUZGolrUETB6bSaDjECN
    HAYQUC8t/shFP5yRjTAnVCZpq32mJH+Ddih5Ge1WAhDVgumed1zVdM1j9kKM3MDAZdB2QU
    0bLx6irf5lF2nu8AE8PtEL+LmIYWbbzYQN2+d7OuSUrexlRnnbQscSlScHxuCFmj822W+Z
    JkqelUIj5minbjEgdriv+ZefXqb6bQcH2E3sE7zm/AA2IuuyPpcp/mHpIoyTDKdeM+mas0
    ejf4xfayfkBXMepWHGHQxMA9dKj23i57AkPI/udWDefkCibdQeUzw4XKEkiuxRqG1r3yf4
    2RtH8cRSifEsXtByqR36+47R27+2DtRWRw2qGJ2tNTqDCdu2Lb+gOEhK/6KI6AWUZAwuI3
    qNp0Q3pqq6hDRcFigwZ+GYc1cRzaRmj/190fh5D5Js0r89Tr9PZRN0TdNSy06vI2f8dZ/y
    V4JVUwGobpVlid3aNQxjqA/bIWb+BMJhfsIbq9NFe7UEqfcT/7alehBffISMDXmml5VOTg
    kp8q1EcNaW+rFr2oh4xVtUSoVL3kBWLLQ3POUDUcU4yZ/p1LUQYpLqWk2dEaeNL25GfodV
    lT7cJhOO5/Ao1SDu6AsNnkUGgNNJC88O627EhzVGiUQssgrYSs8GXApgjXrw
X-ME-Proxy: <xmx:Rm4Pa1-mue7Yae0YwUphdGb89mNgrhzTiBdEvubYZKe54xzQMbmP6Q>
    <xmx:Rm4Paxk7xEwRm4HsJoStUoT-pVSlBGCRyD8jGe_P-55WINc4NZNg9g>
    <xmx:Rm4Payb_ZNm9faLDqtbfkaPd-X3Pfm1hODe3D7eEVuzLALy_P76JBg>
    <xmx:Rm4PaxNPlowdXLm_qy4dVPyXjn4Yd56bQPvz9HLdcVtIlHs9qNjMcA>
    <xmx:Rm4Pa66LK4m3AXXZ-2wUO9CdW8frBj38W-vsPb43TJHnRTMjS1pwaN45>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 20:02:58 -0500 (EST)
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
Subject: [PATCH v2 2/2] rust: bug: add warn_on_once!
Date: Wed,  2 Dec 2026 10:01:49 +0900
Message-ID: <20261202010150.1202355-3-tomo@flapping.org>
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

Add warn_on_once!, the Rust version of C WARN_ON_ONCE(). It reports a
warning only the first time the condition is true, and it returns the
condition every time.

Move the body of warn_on! to warn_inner!, which takes the once flag, and
make warn_on! and warn_on_once! call it.

Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
---
 rust/kernel/bug.rs | 49 ++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 45 insertions(+), 4 deletions(-)

diff --git a/rust/kernel/bug.rs b/rust/kernel/bug.rs
index 9efb63e00355..add9fbfa4fc5 100644
--- a/rust/kernel/bug.rs
+++ b/rust/kernel/bug.rs
@@ -149,10 +149,10 @@ macro_rules! warn_flags {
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
@@ -161,12 +161,29 @@ macro_rules! warn_on {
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
@@ -195,4 +212,28 @@ fn test_warn_on() {
 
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

