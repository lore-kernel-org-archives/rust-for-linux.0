Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008943;
	b=Mji9gtPaUzGhH6goWDYsEmvzNv6iIHLVvJBz9aZA5G/mTverKIrTZdZGXp7zAVuPO8GT
	 x/RHHFnLkyeeXHhRWqbvNv7fnJfPbFnJbeuZ0zsXEUB0pARwJSJCplNhS9s8vcxkwC1P6
	 NIOckaI6XQ4qqqsgDhcGB6V5jCEL3g2Z7kcbn6YhgCroo7twRBj+3xdnP8BT5eKkIlhL1
	 /3OLr5XtYvrA4/NJYrx08EPW2N0Y2adnnAR5JLGhAVqaKVfuC22KcvbLgmoio4y79YsWI
	 rrbcfrYiPP4RdWgpUOFPsR5/tEar0punz4JjRJS1inCfD/weBzC4DhS9S0ry3ODApTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008943;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1aJLaVQ8c5Mk6anzFI1wbpMwjJJ5PNd6R0qqccqv9Dc=;
	b=OZaito/EZrPRciuivJMTEInkADyXvRsIO4Lt/XREih3E3gEPZPyG5EbDcDQd5yuOR9Jh
	 dq3rZIS4231qmenh1T39WuRLe5t3UxzSnUvMnshyLam7why3W8Jg22XXkj91hpBvADZLq
	 PIOo5PrB7Jd2WH2eGZEly+oeYyFucHI6dfAop04RuGh1nuIpq3PrKSH5sgBBPguaDt29c
	 +iIFa+NTSd2g/GCGbHE9II7jjr3D3dsiFcW9se9ZhipgGGA6VmTJC3t5ODQ59/F6yL/5w
	 9A2H7RH5YePH+cuAHTJgJAW7LBg9sG3BxnGboomQvUbWlB7dopzBkRwgeVSgJwphhnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOSpWy8m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF00606A330
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 17:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOSpWy8m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797008943;
	b=jFqaZT43sdFHcpfNSO7B2VkxoWiHeZv8f/f24rbjmJADsj+E4VapTGg+uwVR4Z0BR2q+
	 N41pNtcfQvDt68Pm1eXaI5u82gzwvN3r1Zqsyhn31AibyF/mzKdptIs42jibZ8yE8Fuzb
	 bQ6YkvP9XZna+cm+86vjcavJ/AVV687YZcE1t7qlzg/Y177QeOA6d+byIMuN3e8jMZJPN
	 vor2V71TJg25GH9DHjsXBShm4I1WkUnlqI8Hee6MF8XFXsKuAAVL8TW8W3GpMGxGjL4IK
	 /NCqyHrnGq7FGCWXzwctgqs0qe6jCmfGUQOE63GrnSIzPinVt5yzQ8XVPw64WzqMJxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797008943;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1aJLaVQ8c5Mk6anzFI1wbpMwjJJ5PNd6R0qqccqv9Dc=;
	b=Utai2y1mOTEaOkluEiH/o8HJAGGiDZBmj7G/FQAHS0k8bZew+V4x6i2LTq1txvJfSTgC
	 NLMI6UE7FbdBasrOJ1nKZFHv3Os0s91UCXLWbzP1MtAhz0f4nxHwWeQD9gpiID36v8sXR
	 lGIFP7tK6hWtXadu9rJ9Xt/BHq5fd2s5HVjo5ck+ovXEyUPZZQeDOwCScDobL3vjxhYCZ
	 n/u+iB0IQw41y3EPIZ8i6B9hCe5bJ9hCwAG6NMPCHOKG6U79HzmLfYSfD0HNqvUjjXsiU
	 gIOzOutR+0iNfHZb1FmH+7vsV8YRvDK27xR3i27AdTLJD7FvOIRXPDLzzd7NLOUNP7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D478D1F01563;
	Fri, 11 Dec 2026 17:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008943;
	bh=1aJLaVQ8c5Mk6anzFI1wbpMwjJJ5PNd6R0qqccqv9Dc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=gOSpWy8m5UUkX8y5npU7jZ3PtJZKpRbOKeaxhDWYAJDR0meXRei654/qp6OxPgT2W
	 Mx4Q8hWVF4+Tla4Mc0rZp5l3TsaDioLLXZgqLltCXnuZoL+xjGFK9kBciXDMGa1/I8
	 rUrXobyjPPJnbBy3xNs6+Qq++P3eQ0Dawo19dfC5lleTMHGoMVp71nEFS1hqr17biq
	 nyevKDQ3awM0868Edjc/Wrt/CbermWWqvd+m+POo6cvg+RHH9ULEulGSgbfGUyf7Jq
	 qG5bZ0LSU1PGcvmkTztECqrGjJS3QWYlu12vwgwfdPGlDOUeDkMJy7YQfJm+oqKNYQ
	 XRt4QqTqQra0w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4821E5290B;
	Fri, 11 Dec 2026 17:09:02 +0000 (UTC)
From: =?utf-8?q?Jessica_H=C3=B6ck_via_B4_Relay?= <devnull+thedirtypanda001.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 18:08:54 +0100
Subject: [PATCH] rust: print: document SAFETY comments and refine
 call_printk contract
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
Message-Id: <20261211-second-safety-todo-v1-1-c069590d0b07@gmail.com>
X-B4-Tracking: v=1; b=H4sIACUuHGsC/yXMMQ7CMAxA0atUnrFUWwilvQpiCIlD3SFBcUCgq
 ncnwPiG/zcwqSoG87BBlaealtxBhwHC4vNNUGM38MgnYiI0CSVHNJ+kvbGVWDC5kXkK7ugdQQ/
 vVZK+ftPz5W97XFcJ7XuCff8A1XR3wXYAAAA=
X-Change-ID: 20261211-second-safety-todo-f80229c84a81
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: rust-for-linux@vger.kernel.org, 
 =?utf-8?q?Jessica_H=C3=B6ck?= <thedirtypanda001@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797008940; l=2386;
 i=thedirtypanda001@gmail.com; h=from:subject:message-id;
 bh=Nd9qquxYtwIG7uVPIVOK9EbD+zNwVeSz6y+ZgHfmp4Y=;
 b=NBkC/uvwRxQiydC2FwfVPxu6bxRXnUc5B/Dz0HWp7eiYcRx530yKmgO9ndE151ebEGgtSuAQp
 6MlFXP7RE9bBYmRmbCB+MrAQg+ovQoXxuz57KT+CWgGkln8nnZ8JQmL
X-Developer-Key: i=thedirtypanda001@gmail.com; a=ed25519;
 pk=r3RWSQDcZ1ZPSZzOZaryoWMxxfJPBDViV6zfaRNeO6Q=
X-Endpoint-Received: by B4 Relay for thedirtypanda001@gmail.com/default
 with auth_id=1840
X-Original-From: =?utf-8?q?Jessica_H=C3=B6ck?= <thedirtypanda001@gmail.com>
Reply-To: thedirtypanda001@gmail.com
Content-Transfer-Encoding: 8bit

From: Jessica Höck <thedirtypanda001@gmail.com>

Replace the placeholder `// SAFETY: TODO.` comments in
`rust_fmt_argument` and `call_printk` with explicit safety
justifications.

Also tighten the `# Safety` contract of `call_printk` to explicitly
exclude `format_strings::CONT`, since `call_printk` passes two format
arguments (`%s` and `%pA`) whereas `CONT` only expects `%pA`.

Signed-off-by: Jessica Höck <thedirtypanda001@gmail.com>
---
 rust/kernel/print.rs | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/rust/kernel/print.rs b/rust/kernel/print.rs
index 0d62beeed..0997fd850 100644
--- a/rust/kernel/print.rs
+++ b/rust/kernel/print.rs
@@ -29,7 +29,9 @@
     use fmt::Write;
     // SAFETY: The C contract guarantees that `buf` is valid if it's less than `end`.
     let mut w = unsafe { RawFormatter::from_ptrs(buf.cast(), end.cast()) };
-    // SAFETY: TODO.
+    // SAFETY: The C `%pA` format specifier contract guarantees that `ptr` points
+    // to a valid, properly aligned `fmt::Arguments<'_>` instance that remains
+    // alive for the duration of this call.
     let _ = w.write_fmt(unsafe { *ptr.cast::<fmt::Arguments<'_>>() });
     w.pos().cast()
 }
@@ -96,8 +98,8 @@ pub mod format_strings {
 ///
 /// # Safety
 ///
-/// The format string must be one of the ones in [`format_strings`], and
-/// the module name must be null-terminated.
+/// `format_string` must be one of the constants in [`format_strings`] other
+/// than [`format_strings::CONT`], and `module_name` must be null-terminated.
 ///
 /// [`_printk`]: srctree/include/linux/printk.h
 #[doc(hidden)]
@@ -108,8 +110,12 @@ pub unsafe fn call_printk(
     args: fmt::Arguments<'_>,
 ) {
     // `_printk` does not seem to fail in any path.
+    //
+    // SAFETY: By the function's safety contract, `format_string` is a valid
+    // null-terminated format string expecting `%s` and `%pA`, and `module_name`
+    // is null-terminated. `args` is a valid `fmt::Arguments<'_>` for `%pA`
+    // that remains alive for the duration of the `_printk` call.
     #[cfg(CONFIG_PRINTK)]
-    // SAFETY: TODO.
     unsafe {
         bindings::_printk(
             format_string.as_ptr(),

---
base-commit: 21227ca9c49b3755414b4cfc8e492538d1dee0a4
change-id: 20261211-second-safety-todo-f80229c84a81

Best regards,
--  
Jessica Höck <thedirtypanda001@gmail.com>


