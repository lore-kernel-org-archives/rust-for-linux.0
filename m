Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479298;
	b=sOpO8ovYMlQbZcksHLoNrRNs1YySXQF8FU/Yq1cuXLGDACMurEeQJJNTrYGAT1+B01iJ
	 HAfH9hgM4NMW8ikDo2OUP+oBxv6GSV3yLh4pScB5155BBBMGRz+oOYtJpU0nbOyRvhGxZ
	 N84fOxNhaCxYmv7s14ldbcSXY0y8UBqC3UqqVUirdNYdK5iQazVOH0dowLLnLIeuBZaTb
	 YrD7yhvelrZQUKMXor1J+VXHx9xpDtoV+2CL/ZT3hVpPXL/Mwpv+kjsBmO3s0a41fjXb0
	 DJYhSOHwfYuh9Mm4nuuC75RKmCzfdyB7ei2X2LMJCcO1Wn2/PJFd2E6NgVdJ8yycKCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2zQi0AgttpEJp90gGdlKlUsyOSZiSi5BtTpU9+kT1rQ=;
	b=SgCmZeWfDDncHY83jGZdyiPIhQT1ZgqCaE8UWlg+BPmm5BTqhfsiXcoqs1zApH//f9XC
	 MIgxND0BZgaIeyPtufF2IaqGnFiPSyo4v6aH44eWheMPWZTXew6X8RzK0LYxU0dPfvrJa
	 waa2mFT4EDYOsqEjbmPZNhQfjUKo08kSUeW6oci6qvpAj5xbAyvhA8dBP9gK6e+7oJUDf
	 fZ17N2dUL8OHPv8kPATnmzpesG1NsLaF0BxtQ0t5PFhUSuOSBgJKCqojAohRyzblyFi9E
	 m5NGI5Uey4i7eBTUYpvway4OiQrzlT4F+ldEqVkMBTbpEhUdDDuhJwp6MrwzUDZ0S9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DnX4/XJz";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4B6606A31D
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 03:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE4B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DnX4/XJz
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso164465a91.2
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 19:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797479297; x=1798084097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2zQi0AgttpEJp90gGdlKlUsyOSZiSi5BtTpU9+kT1rQ=;
        b=DnX4/XJzIRiJg2i0e+49SwUBMPLBG9AZ9ibD4pGyvP0N0K/7ZndKo22B0b51id3D7a
         3TGyKeAdOAxAQFRvCyZbOKXgoIq62P9L5tB7RRwnQhue+4jTbw4vHOaVzuUYFuX45BDe
         M/U7GtNttHQJvCH8PiXuhINIyhRaD4nYliV81VXM0acnqC2r6wDfu1h8sv7ooPENNkZR
         Uo1IT1cWG1oCare7dZ6rFk84bpzNQFREs//hOAUYww4a/AYer5ZQoY2sdCTmT9DnxoVr
         PIQLGfzDyJqENGHX6gBTyv59HUtpoH+ufTHEzaRMWp5JFXLAKdrmNy20+mfuUhD5zww+
         e9iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479297; x=1798084097;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2zQi0AgttpEJp90gGdlKlUsyOSZiSi5BtTpU9+kT1rQ=;
        b=lz3Gnl2gUO/D/s5DTjwp+AKCT3rq6ZIBYYSqzITZZHXM4CClWhkHGpBuxqdnhhqq34
         ncxkw69+elud39sE55D1Sd+JnHvab2Dt32y345mIff/8qf5uGxUrr3AJlPHK04VW26KI
         /A3gS7m60ph5VCF5VhzMlTv3LT1K6mkvnIbgipykqEPSUvM5+/2y5L+FP7h2E2VCGfQi
         hkxG5XOsyJtR+Mptk5AOgmmjZ2obxSEZkJKtqDfJIvv/qijHNJCgRarqrqiOMo0qYn/Z
         itukaa7E6nqGRMzoSFr59ip+WxWeYFmTXoSxxTBVLVS1qefSBdhmFvyFtTaHZzDsEtFK
         tPBQ==
X-Forwarded-Encrypted: i=1; AL+hErHqToeXfmzYJvtHG0af9ZR2IXG7DLpWd2Xm56O55Ws0fSdsA2yVQCMWwTnE1GWxd3l3IBcsgr+BaxpTZoDCLQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF2NEZdw9tCAalsgO8hWBwtp3nxqp2KENndd04SYWxvIl8HX/2y
	Uwl5Uzzq2JPJyOLYogWAsxJCaQo8edd8F5m8Ze0PsA9l7nERAwa6xIi+
X-Gm-Gg: AZFdTZcGUHv1VtIk0PopvdjHbf36HEKCm/WQP75pANr6W6Jk/E39Up0q8Cy8IUm+T1+
	kIEBSARfCvmzb0ADkj5tCuYM7pKscbfydhmIaGzFbM3fUWu8JMOALPreFrVPR81lUQROd0YigyZ
	J1VZqDzkGz+h5arzUgGUa7sm8IM0rhEKLek0amy6X37lqPyT0gUHDf+eoIzTuN8IaPfBUG+HA97
	jkFAubZo42i5ne+diZJD9O+6N5CVy2Mo3HBugAmlsiAvXB21vJNMTsTAQk97bPgpC++aPp2M/9n
	itPbFJ6wdFAWa4WemKV0O7qD5iLRA6zGLq3yj3V8R15BEVGemW+1NsRGGl+aCvTCIdLAIgAzjtW
	8bQBsM/cP+VnE6nwnX8PyZNFXzyqSyje4rj1uGM47CqP7uh4IkDwWr+iB2wNoo2wnJJ3Ejze88P
	iKE5SIwqCP3PBUaXWkcTDuKBqPbOOha219vYFBHF5oehMNVBcVhrJ8SrCyFStWI7xL5tPe4Ao4p
	AXc/lNUOMGT041QZNVQTQdlvWR2MA+ySf+1+eIumTLM5bIQ355kzYrLnP9w2ezM4SBrOXbK1w2P
	hfWVX3fYm3j6XQPlNijbOyZsfw7BTiHIiAfe3yOhC29SmT3Bl1fgdZlggicURr9FJfg0nIrA
X-Received: by 2002:a17:90b:2fd0:b0:3b3:b417:607e with SMTP id 98e67ed59e1d1-3b96ffd7091mr400326a91.44.1797479297050;
        Wed, 16 Dec 2026 19:48:17 -0800 (PST)
Received: from aayush-windows.localdomain ([182.77.78.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b958b0cc91sm4813409a91.12.2026.12.16.19.48.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:48:16 -0800 (PST)
From: Aayush Khanna <ayush25khanna@gmail.com>
To: Alexandre Courbot <acourbot@nvidia.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	rust-for-linux@vger.kernel.org
Cc: Aayush Khanna <ayush25khanna@gmail.com>,
	Yury Norov <yury.norov@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] rust: num: Enforce bit-width invariants in Bounded::default
Date: Thu, 17 Dec 2026 03:48:09 +0000
Message-ID: <20261217034809.97544-1-ayush25khanna@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Bounded<T, N> requires N > 0 and N <= T::BITS. __new() enforces both,
but the derived Default implementation sets the inner value directly
and skips them. Safe code can therefore build invalid values like
Bounded::<u8, 0>::default(), and dereferencing one can trigger an
arithmetic overflow panic or break the type invariants.

Implement Default by calling __new() instead. Invalid bit widths are
then rejected at build time. The default value of the backing integer
is zero, which fits in any nonzero number of bits.

Fixes: 01e345e82ec3 ("rust: num: add Bounded integer wrapping type")
Reported-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Closes: https://github.com/Rust-for-Linux/linux/issues/1280
Signed-off-by: Aayush Khanna <ayush25khanna@gmail.com>
---
Thanks for the feedback. I addressed the comments by adding #[inline] to
Default::default() and a Fixes tag, then reran checkpatch.pl --strict,
rustfmt, the full x86_64 kernel build with the same Rust config, and the
compile-time checks. All passed.

Changes in v2:
- Add #[inline] to Default::default().
- Add Fixes tag.

v1: https://lore.kernel.org/rust-for-linux/20261217031838.48743-1-ayush25khanna@gmail.com/

 rust/kernel/num/bounded.rs | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/num/bounded.rs b/rust/kernel/num/bounded.rs
index eed1544c6..e175ffb26 100644
--- a/rust/kernel/num/bounded.rs
+++ b/rust/kernel/num/bounded.rs
@@ -239,9 +239,19 @@ fn fits_within<T: Integer>(value: T, num_bits: u32) -> bool {
 /// assert_eq!(v, None);
 /// ```
 #[repr(transparent)]
-#[derive(Clone, Copy, Debug, Default, Hash)]
+#[derive(Clone, Copy, Debug, Hash)]
 pub struct Bounded<T: Integer, const N: u32>(T);
 
+impl<T: Integer + Default, const N: u32> Default for Bounded<T, N> {
+    #[inline]
+    fn default() -> Self {
+        // SAFETY: `Integer` is sealed and only implemented for primitive integers,
+        // whose default value is zero, which fits in any nonzero number of bits.
+        // `__new` checks the bit width at build time.
+        unsafe { Self::__new(T::default()) }
+    }
+}
+
 /// Validating the value as a const expression cannot be done as a regular method, as the
 /// arithmetic operations we rely on to check the bounds are not const. Thus, implement
 /// [`Bounded::new`] using a macro.
-- 
2.53.0

