Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477528;
	b=UgNOxbBTwxz9/3/1+TWuf4q2abdFeaiLAyp5MQbtXJOfr7YTxyxCXyO/Z1d5V4Hmetu3
	 J2a2Bpgi5Y6S2EmZXTHu/Fy0k/NtACM6FJvap1OiOPMwPDYNWHE6/UKXXOzWkW1m/HL1H
	 HEMsAzv7nGbMwHCJXUIdqbuqT2VwiyvpOgaHx2IylfFejFoYagB6MjmrUruHhJsqwTPXO
	 V8B4Ie66wq/d7jOZmHJUfC10gDy/rsZS9WCOz+ivcwA41NiBC5pzLxke+ukDvlURTKk+Q
	 Hyy6kM6pPojhOQe9y4+swOErrYvk500ciR3kK5BCkg5uR7s/IKWzvNczfJB0DkP3BWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vdM6eprIPI3DyQFCM7TPh9p2NlIn1Gn3o514VmGva3U=;
	b=fAq9SEvPHcU6tJvpZt6c5Eapz6339HQzpY/DUvfqhr68BG/Kbqxtpsf2odtmgRjg7P8P
	 dFXtj4idqEUaCuL7cPV3RPO1k2urtkYXGWLgKjW04+CVYHtA3sAPq6x7U3KFbd7CqVr9n
	 6KeN2VhZH6IJKwHY40MN6P6IJVcCgllk09IIKU0Jdn80M1Kwf+YhTx3quVmuz/BVBBkfc
	 BPJq4UFjWVLInMYBp79LVIBvB9toooxnXiS9A4MMcrUb3kqklFmHHNCv/A63c2q6RNToV
	 +By/uOx0Gv6tm8SHCsNGtSfooklVHAOy0d2zvQW204kAY8R9/+eNa4dkNfGjHaKoC0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnirNwCg;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC850606A31D
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 03:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC850606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnirNwCg
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so125550a12.2
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 19:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797477527; x=1798082327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vdM6eprIPI3DyQFCM7TPh9p2NlIn1Gn3o514VmGva3U=;
        b=BnirNwCgVezs28w70wI90zxT9ABGzU8uVgRsMztBypiFc5NeXmXxpUFrj8OhWz33qO
         +ff/jlR695+/0QjPryrDsn9SyC3l/cBHjWyqoR4IckbUh77UdIrWG2DqRQzLashVyG+R
         sr+26iUHTaxO7jV9BnOtiAOA5qZkLSzD6lbAbTPJ01ZOpJWixxgd6iiH8hDzuy6x9TGL
         dVp93sTlX9VaoXKnQ0d5DvgwmQ93LOCSpk2csmhjxrcs0oNw4cR68qthQ1s3CUyE8Crh
         AkBpmEmpxquCwfsvBhR9IDM1KcAG3tyf8398suKTqdBT3K8tXKmW7WYC927iBwbmvmnl
         67dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477527; x=1798082327;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vdM6eprIPI3DyQFCM7TPh9p2NlIn1Gn3o514VmGva3U=;
        b=gKTCxoMf3Q/MDpPc1wgtb4SeL0IWjQfPkUAOgGsVpoiwAE1ka2BJw3SGsAdHRwo/AC
         D2XJaCdtuSo3fjx7JNzLeILinb9/FQkFOmOXL/QZ1/0naXmaya1EinK2vF/0MQfRo7z5
         d8z5r45pih3NELLdBiPTeyxdIFsQt3n2NhjzMV3t+BhcFPH2ibQ3HdRHuC477PPH39mi
         3TcGIeEXIpep339h4RhsPWxauNdH9Trwibkes9PX7Ade8FbZSfBsQiasNeeOySvlXwPC
         Kt4asL4OKww01mStpE98Bsiw3GJkwxjuGptFex1z6fgSyKdI6xUL/oJ4BYSNrwAmXyBP
         PqzQ==
X-Forwarded-Encrypted: i=1; AL+hErHNxYI++OGJhB9OXJ8bfdkV7cFO/jQ2u6I9eexFczh8u5GJNr5VKiYnA18X48PMkhOGJSSUKjixYOnjFrb0KQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFUON0whSN+ZfjSq5OMie8ToHxHZvosMKOIBE1lZiI5Ee5CcYuf
	B1Yl4ClM0Gf6M5csVEf1/GWwAfdDuIw2tkn65ntZuccVXsR4r+D5RSkn
X-Gm-Gg: AZFdTZcCKwQhC1nbSaP6mo3icFE5dZqK4Lj/79Ovyui/hGIahF/I5xB/W1mhuqM98n3
	xESkuCwrKah2l1T5qtjrXIGvi3xRpW9n1vQ7LZM6SAFQZmxHvRSY9NBoHppA/lj9kRYyVNrDI9Y
	iigwIccV6YYI7yab+DmYxhkvqnKdTFG1sgSy3zMrxpqlUo4Rbsy20sHZO/YSmzuPg6HMI/hAL3K
	0xVZjJfVeNOtZtkbTpLZ7D6l2wEZBXXkJss8uWk0wqqHywpbB8JpF97pmnU+ZeGBhZpXSckxRWT
	1tv/d6KQfQN+MJflImGoZ4llpdy1JS4+0Ay6E8DsxW6QLt3rw5D6NEgtZAfu9mBUIfNcXto+fb5
	aQ6MmLZyBCAxGEIJnnvQSJXR43LWA1iQ9ybm0jrUJPLbib7XC+CB9724Xn821e/UQa0g0Y1YrYT
	mHFNhiBrKsgvR/eSn1G9ZVtCbDogM9oHs7bGN6f/RQRnLnaREnGqonJdSLFUqSIhi8eWy5Vkg9T
	2zd5XdXRjKkI9bjX6UhkmKgqvfGAwjz0glJZFYYcJwaKiJD41yNG4SA8DXXMxM37IInwBJTlh/s
	pfH42jqsTUvidf35AMjltH07/5dojdwJnMpJ2GSsxmogVLJ66QW4V4zgM9/P8uBMhz2Yog15
X-Received: by 2002:a17:90b:48ca:b0:3ac:9e5e:d195 with SMTP id 98e67ed59e1d1-3b9701ec308mr296014a91.61.1797477526994;
        Wed, 16 Dec 2026 19:18:46 -0800 (PST)
Received: from aayush-windows.localdomain ([182.77.78.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d79cdsm13202077a91.4.2026.12.16.19.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:18:46 -0800 (PST)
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
Subject: [PATCH] rust: num: Enforce bit-width invariants in Bounded::default
Date: Thu, 17 Dec 2026 03:18:38 +0000
Message-ID: <20261217031838.48743-1-ayush25khanna@gmail.com>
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

Reported-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Closes: https://github.com/Rust-for-Linux/linux/issues/1280
Signed-off-by: Aayush Khanna <ayush25khanna@gmail.com>
---
Hi, this is my second kernel patch. I'm still learning kernel development, so any feedback is welcome.

Issue: https://github.com/Rust-for-Linux/linux/issues/1280

I ran checkpatch.pl --strict and rustfmt, and both passed. A full x86_64
kernel build passed with LLVM=1, CONFIG_RUST=y,
CONFIG_RUST_OVERFLOW_CHECKS=y, and CONFIG_RUST_DEBUG_ASSERTIONS=y. I
also checked that Bounded::<u8, 4>::default() compiles, while
Bounded::<u8, 0>::default() and Bounded::<u8, 9>::default() fail to
compile.

 rust/kernel/num/bounded.rs | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/num/bounded.rs b/rust/kernel/num/bounded.rs
index eed1544c6..119284f4e 100644
--- a/rust/kernel/num/bounded.rs
+++ b/rust/kernel/num/bounded.rs
@@ -239,9 +239,18 @@ fn fits_within<T: Integer>(value: T, num_bits: u32) -> bool {
 /// assert_eq!(v, None);
 /// ```
 #[repr(transparent)]
-#[derive(Clone, Copy, Debug, Default, Hash)]
+#[derive(Clone, Copy, Debug, Hash)]
 pub struct Bounded<T: Integer, const N: u32>(T);
 
+impl<T: Integer + Default, const N: u32> Default for Bounded<T, N> {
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

