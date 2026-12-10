Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903861;
	b=JTMvZXf6mN06AY90gbJkQ3oJKe7NME6evC+PZLJnmUaR6W3+V0jAY/7ufEWB4oEVZGgs
	 RQeeSryWHHcsNovbgFtV3UVinClUFYfG7Ye7zSG4VK8n/sj1CFT888vGBJy4LsoQdzzc9
	 z9qhVlmgU0+P0C1wyvEPVVQ0163zskQ+ABpm8z6hBngHihdXr33pdr+NpBFgY3Vn5trhr
	 hc7wFhIZ3oeHntYWhl1IlY0BuL5EhLHjT/4O40y0dpj5d7M93ufFO851UgzD07xPHnVeQ
	 nMxf3Na6Cs68qW11BqEvD6xN9A76emxzPuk3DCpYHowpa97TBwJgR5YrQRRcztzutqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903861;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xacLMrxfQQGASfOfAKigzSGoxHxM9Ct3GXMGoFp1CYQ=;
	b=fyGWW6G/kfdE3QI8lynSqZRHJBIXXsEc8Ym7WFIchrDOHI/BiDlFvofhu957qq9eUHM/
	 AwGm8kA8EHv2z4koi96x8YchSMGrZaQKxM/xkrh+pfzOAwSXkF7+OdU1zOZGNmOlWSNQL
	 1yqm2QrGRA2oGwyWS1NqOPvmxy6TCKZFCjpEnyykJRcds96UtUENAb3U9bw2MHQw+pYdO
	 2/i0oLSJWg8DgiwuUiZnZo660E5gga3JNaMe8SVUSubrGH1UHcU51AXnWW/ahIujJWGKb
	 Y7Y2VhRz3zPysBDgbwugJA8HpdurNvotMSbAw5/02wOMabA4t/AtsNoz9x/Pux8E/cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=hDOLp0zA;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=r2ug6qW9;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 988B460A2636
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 11:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 988B460A2636
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=hDOLp0zA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=r2ug6qW9
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 5349814001C9
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 06:57:39 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Thu, 10 Dec 2026 06:57:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm2; t=1796903859; x=1796990259; bh=xacLMrxfQQGASfOfAKigz
	SGoxHxM9Ct3GXMGoFp1CYQ=; b=hDOLp0zA2HThKIEyAQetmmVAzND8KG3dZ5Dzh
	ANrZM+Dlqhc2jPa2lwySPbD4FmvH2hgQ8tj1nLSSWbJFJiLtXGMfq7sQ7WjlsMEb
	zx5tZEWM0V0aqfHWgaVugFFIfZs2jowized4StKn8j0fYCkWyJSkaK/jWBwoDdZh
	ooRUCdGcr05HKNbf3jkGQh9D+KtfgsVjorxfzU5f9dba0iSHy2U2rB8fksZKLmee
	i5oewdRGPZ/ZD4hLzmfKNnfzJbIjM/JqOt3DC06eMUgbHo4upDhjZvSiMyBJJdJU
	+8hLT7bLpxrXVvduRNIO2ZZ3qg/nR8VykI8qQqZKcx1O1UXOA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796903859; x=1796990259; bh=xacLMrxfQQGASfOfAKigzSGoxHxM9Ct3GXM
	GoFp1CYQ=; b=r2ug6qW9KyJaHkD/U6x3sa/+D/rVIqyT0WGZSR1s+Hci9tpFDQ4
	4X8Zh5Rx7uBy9T7+j33hbjRz1VhbDKSKVnOBqYR0uoJhx6nwVnl/xC6MBLWjbWHk
	CxdJwy8cToLGM22fESg/Zg/ktdoKxosi4/xNH4bvKDylMqqBw8g5cYNSRAFxD+8/
	+OKHKQdbUDj0e0w4dortjCVFrB4Tq/FRKqYR6PxXeddjBZcn3qKNv63XcL96iiOm
	n9ypWIiCG6kfSjQaUHh9vQ82bWRzHLlR98Lqh5ggE/rkOmdiO6yLofRFZtX92DAs
	oU72N8dR9C5DpbIIcZUb2MBNnDYU0Y1jcLw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796903859; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:HOO5FFucfXgMEVqq74s7M2gkRLMvU/ljgtsNlD/nykdOpjW
	Th44H3X9cuIjnrGldNOUbwVhByo2yG8/PpyTlCk7YxU8nwGuhyfqmZWnVlZc0P3R
	cMM6emUxqw0W/cpUS0O+7CMVsPrCmCsQivoT1uCe5FWsycJbQFUWLlRinfJYy9Hj
	aFxLbqV/SesgvVasrs35CfSuiRt6b/g/aewMrmQv9LsQK49lG/6KW2EL7huvVngH
	SUd0ApeynYe40QNWNq+acOFfltsUzZA7+6o20+6hl+P15apeSkq15MuWFOrveSSi
	A0H9PeH84FMtxMScltZUmuC/UoNL6PLDk/IA70w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:7d5FMd5D1l5gLIcFiQmgav9a5Cts2mpODELzRg52Z/E=:0CFlqOq+6WgCIH3fJ9TF+ngEHGqmKKgvfo5DkG2xAPA=;
X-ME-Sender: <xms:spMaa6mq4zcBosrwrSZD0Rw32W0YZXqSf7FI0zPcsDqsOUH1bRH78Q>
    <xme:spMaa44Wa_nEZMXBgfzLscGwkEOczXpGVmww66hWRngiLyi2Ub0PrjXGkXbLNAxzS
    NAf1luF8iDIJ7gZX8FmcoVvGIyCawwDS0vbcWr496xhx46-Eyjrab1I>
X-ME-Received: <xmr:spMaawVQjmGj7jb-1Yoc9Xk57GTe0Sh_ct0uzI1EVvpQR5MFS6CK-1GcnATR2pp6X6x4rnWY1LEeElFhi_g>
X-ME-Proxy-Cause: dmFkZTFWc3a/CTqa7LLypMLIyVHApSykDsTY7dtmj4kXo1l/hmqbHxISaetDkJeaBW7nDN
    goDQGVikUdJpU0gxJXNP6yatHX4S2eVs49HAlmtk5wsMrMNJd9O1TIG3USLqAMA+qt/czX
    ylGsHphdZntVW2hEyi2Q7lpKBE4vq84XtVlvDdkLVN5FLewrfmuMBCnrSlTV5hkJ9bbqwq
    80Z0seBn+B5rVUrct4Ks2UF8UsqmB2eUY4P0SI3jbC2XCQPom51mMsRQVa5VUrqiQhT7yd
    Xrh+MzFF6IQwEy1Zf+qbpS1D+Tin6LXAcr+rD03PhyhqivF4CddPZH0AEDaJgXRlNrPIa1
    qEdFGnGRhU/EbN9yKh4LiiKl2QP46e7kYIGspOkXGBnFqgAIp06xS71KqmWv5MuZk4xssV
    61I5/Z/CD+2Ch+7s/jl5pFfAF7FbCukFDEYPUnHnEB9iW4IdF7Xp2DVyKrN16wlxKivcM7
    jv4DYhl57IYMiCVw59sgzLsPhCum1Fdxyva/NO0f5g1n3lBTTQwBwv8kpq5Vux3Omg1zen
    JeRavW1n/eauD6lb5tFRL6HQAWPBaZfhPzomcy8Xe1Lcui8bS8zxeCtSqf6lrL2sZCRxOv
    ABdRnSQpY2LRA1Akf3B0uhUYuNQHmuw54xpJ3WP8HukgQKw0rcfq+xIWn84g
X-ME-Proxy: <xmx:spMaa09EJ0r548rzuUJquJTMM_84OObretknIGrN0QL-iC2gOcgBLg>
    <xmx:spMaa1gdpdOgd4Ac8kPPyOUrpL6VMoJK9J3UBNgx_GayrQ-AqEndWw>
    <xmx:spMaa7U_nHCF4gr2lwWM5UUOyR_0xwZmXq1tmgFIeFnd_M-EJNM87w>
    <xmx:spMaa5vCzp_BK8iQkfy8WoWfXFiowkKxKgG-TahypBUgryeiol7kDw>
    <xmx:s5Maa3ZYfKKOrCaXK44W8mCdLSrBoDx6plAIy43UwcHNjBh3S96h4kAD>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 06:57:33 -0500 (EST)
From: FUJITA Tomonori <tomo@flapping.org>
To: ojeda@kernel.org
Cc: a.hindborg@kernel.org,
	acourbot@nvidia.com,
	aliceryhl@google.com,
	ardb@kernel.org,
	arnd@arndb.de,
	bjorn3_gh@protonmail.com,
	boqun@kernel.org,
	chrisi.schrefl@gmail.com,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	gary@garyguo.net,
	guptarud@gmail.com,
	linux-arm-kernel@lists.infradead.org,
	linux@armlinux.org.uk,
	lossin@kernel.org,
	tamird@kernel.org,
	tmgross@umich.edu,
	work@onurozkan.dev,
	rust-for-linux@vger.kernel.org,
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Subject: [PATCH v1] rust: core_builtins: Implement __aeabi_uldivmod() for arm
Date: Thu, 10 Dec 2026 20:57:26 +0900
Message-ID: <20261210115726.68522-1-tomo@flapping.org>
X-Mailer: git-send-email 2.43.0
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

On 32-bit ARM, core calls __aeabi_uldivmod() for u64 division, for
example to format integers. The kernel does not provide it, so the
calls from core are redirected to __rust__aeabi_uldivmod(), a stub that
panics. As a result, printing a u64 value of 1000 or more, such as
pr_info!("{}", 1000u64), crashes the kernel:

  rust_kernel: panicked at rust/core_builtins.rs:92:1:
  __aeabi_uldivmod called: `u64` division/modulo should not be used
  ------------[ cut here ]------------
  kernel BUG at rust/helpers/bug.c:7!
  Internal error: Oops - BUG: 0 [#1] SMP ARM

Implement __rust__aeabi_uldivmod() with div64_u64_rem(). Only calls
from core are redirected, so u64 division in kernel code still fails to
link, as in C. The ARM run-time ABI returns the quotient in {r0, r1}
and the remainder in {r2, r3}. A normal Rust function cannot return
values this way, so the function is written in assembly.

Add a KUnit test that formats u64 values on ARM.

PPC32 has the same problem with __udivdi3() when the kernel is built
with CONFIG_CC_OPTIMIZE_FOR_SIZE. It is not fixed here.

Fixes: ccb8ce526807 ("ARM: 9441/1: rust: Enable Rust support for ARMv7")
Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
---
 rust/core_builtins.rs | 39 ++++++++++++++++++++++++++++++++++++---
 rust/kernel/fmt.rs    | 11 +++++++++++
 2 files changed, 47 insertions(+), 3 deletions(-)

diff --git a/rust/core_builtins.rs b/rust/core_builtins.rs
index 5eaabff87601..5b3748a513da 100644
--- a/rust/core_builtins.rs
+++ b/rust/core_builtins.rs
@@ -9,6 +9,10 @@
 //! runtime for simplicity to catch mistakes, instead of performing surgery
 //! on `core.o`.
 //!
+//! Some builtins need to be implemented instead of panicking. For instance,
+//! on ARM, `core` uses `u64` division to format integers, so
+//! `__aeabi_uldivmod` is implemented here.
+//!
 //! The stubs are here and not in `compiler_builtins`, because the compiler
 //! would otherwise decide to convert calls to [`panic!`] into
 //! `core::intrinsics::abort`, i.e. a trap that would print no message -- please
@@ -88,10 +92,39 @@ extern "C" fn $ident() {
     __aeabi_dcmpun,
 });
 
+// `core` uses `u64` division, for example to format integers, and the kernel
+// does not provide `__aeabi_uldivmod`. Only calls from `core` are redirected
+// here (see `redirect-intrinsics` in `rust/Makefile`), so other code that uses
+// `u64` division still fails to link.
+//
+// `__aeabi_uldivmod` returns the quotient in r0:r1 and the remainder in r2:r3.
+// A normal `extern "C"` function cannot return a value this way, so it is
+// written in assembly. It calls `div64_u64_rem()`.
 #[cfg(target_arch = "arm")]
-define_panicking_intrinsics!("`u64` division/modulo should not be used", {
-    __aeabi_uldivmod,
-});
+core::arch::global_asm!(
+    ".pushsection .text",
+    ".globl __rust__aeabi_uldivmod",
+    ".type __rust__aeabi_uldivmod,%function",
+    "__rust__aeabi_uldivmod:",
+    ".fnstart",
+    ".save {{r4, lr}}",
+    "push {{r4, lr}}",
+    ".pad #16",
+    // div64_u64_rem() takes the pointer to the remainder as the third
+    // argument. r0-r3 hold the two u64 arguments, so it is passed on the
+    // stack at [sp]. The remainder is stored at [sp, #8].
+    "sub sp, sp, #16",
+    "add r4, sp, #8",
+    "str r4, [sp]",
+    "bl div64_u64_rem",
+    "ldr r2, [sp, #8]",
+    "ldr r3, [sp, #12]",
+    "add sp, sp, #16",
+    "pop {{r4, pc}}",
+    ".fnend",
+    ".size __rust__aeabi_uldivmod, . - __rust__aeabi_uldivmod",
+    ".popsection",
+);
 
 #[cfg(target_arch = "powerpc")]
 define_panicking_intrinsics!("`u64` division/modulo should not be used", {
diff --git a/rust/kernel/fmt.rs b/rust/kernel/fmt.rs
index 29582b053ab1..a63c5689975c 100644
--- a/rust/kernel/fmt.rs
+++ b/rust/kernel/fmt.rs
@@ -295,4 +295,15 @@ fn test_ptr_formatting() -> core::result::Result<(), crate::error::Error> {
 
         Ok(())
     }
+
+    // On 32-bit ARM, `core` formats `u64` with `__aeabi_uldivmod()`, which is
+    // implemented in `rust/core_builtins.rs`.
+    #[cfg(CONFIG_ARM)]
+    #[test]
+    fn test_u64_formatting() -> core::result::Result<(), crate::error::Error> {
+        let cstr = CString::try_from_fmt(fmt!("{}", u64::MAX))?;
+        assert_eq!(cstr.to_str()?, "18446744073709551615");
+
+        Ok(())
+    }
 }

base-commit: 9950642ea42be282b78454b9462c58f554983f88
-- 
2.43.0

