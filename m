Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257985;
	b=KlJ0aE6V7pXnJIChUz9CRvV3JCzFbWCsmGiUfI2m3xZWsAV+ivaCbdvtmEPZIAUxWHPu
	 GAqANrBhhFIWCqXC4UEh8gGA+aLT2rhjAvV2wbjfbWEAEEHYUoIABKb4O08MuE2hJrXUd
	 bK350Pw+vjscPAfvIVY2GF+EuMiC80blNM0IiBqpBvOcch7zXwfHOKe9WyZ8CW+kcDxXu
	 S6dNCyw1rVt414RtdupyG/KlFS8Gy9Raly8aC3/jP6SEd9ckRfLDHjZq3sTjp8pav+MM9
	 lCBqs2Wx6dfNAtcdA9RR7dFxrxKJC4rVYvfl99NctiYbUXCoHjkBVHHMTvCdUbMD+3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uLBMH52V+zk13t1rCzcYmDor1xg7k/EAEsoyEBDoCfM=;
	b=d2+mFOFeEOnFPhvGYsnrVsOENMIW5iMI1d2N8gAYWfHmcp0lV1YaPtiFIKH3uWpMB/Eh
	 2spau8HE6xKCymS2Pux5EctUFoR0jVOd9rNBPje+sY1pQtpkmKpLUbGo482RZWI4hs68N
	 uT9mxSMcpFA7GUsgQMhfD55MVsMbt3YVA/EWPN3WeAOr6VljysdXbgyA4z+0XzVZodx5z
	 9/Ut0zkeclk3oDjfroseWjMtCJvy4FXBDt4Cn1DuCBeZ+eD+Ro88hWUabRgidP32o34os
	 4atn189sNozH8Ekq4pg7auWYs/yqRFuGW5n7CK6M9Kv/j4jluE/ZTM4JrU/O/lfHlJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w8ZhR1vs;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44AA6606A327
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 14:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44AA6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w8ZhR1vs
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so28957495e9.1
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 06:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257984; x=1797862784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uLBMH52V+zk13t1rCzcYmDor1xg7k/EAEsoyEBDoCfM=;
        b=w8ZhR1vshAk7tuBzxl8eJNdBwWHtNPyXmRZCAdlTG4czJKDdPDmvHD8XBycr224GxE
         lzp/WOhe3J5UnaYu4SXv4IXIc/40vXsVMAJd3P24BQaZ7Idm8cPqy6mYN2FbBs7pyo2h
         ReaqxuUdKGntq7uWEnBHWEKTYkwnfpny9rz4flnIlsL3n02EGz3Se/ILrUgQC+u9fSRf
         xq+Qs2p76bHP1ZHY55cPDMhrzb/4/07xswrAvv/rAPNaO7XttlJkE/UTn3nQ7KU9MB0j
         kDfdThkwtyGfF4IHsWXuNGB5PycolYTRJGTrHgDksaIjbKWy7DlPN8cIbfdEYGjHCagC
         mjQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257984; x=1797862784;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uLBMH52V+zk13t1rCzcYmDor1xg7k/EAEsoyEBDoCfM=;
        b=MqMx6hbUuYeyHG/FZZWL9eJ22cohTXZTgikSAx19akNK8rm4TjZ06hcfzenB1UEcah
         UFA1A4GKVpH6etZ0XTP5ByYC0U7C0aGdkng9HOkzJ4ybU08gkcOQbsznW2zF1vQFWv7A
         5JnAChmFqJ3kt7Dn4Qs8bjAeJ33DctpIG0LprBgszwmJGP3s1jwtMwYALb6Yo7227TZ4
         et4vvXFyydXidgwKsYueeDMKqtnbSqR5EFTGhIwPlww908l+KdNGympfhbmKWSer6NrI
         4nn54Xx3RX6i8o2N9yX8xPWH9+Fr884Xz2EDXoNmkVP7QfyC+oeVlwedRT7w5+616O9j
         i2nQ==
X-Forwarded-Encrypted: i=1; AL+hErHb5h2mspLBGhlSFvEM1p12v/CjZ+l+kNgqxstTHKOmlN6POIFqmQqDP0bf59M9DeyABCRKbDXCRUsOKM1kbQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/e9eLhCHLzHO7AlGTF2oG9nQqibByf2pA4V2SrIgTca5vueFde
	JE9dAPtdDzeDMU1CvjO8bXoCoTTkWzgIkSgeUYzL0iWHrLxQQuBOvHnC
X-Gm-Gg: AZFdTZfjo3V0eBKWCs/mvA3V3yLMzW/f5Iii/6FLhBaVaGd/XinByFTVG5TWe4C2nlK
	9cAL/StWlg+9rzqXjgrR9vGUhtG22w7JL4/s7gBYI74nJpfGz+LPPxZwsImgs9G8gNiDk/uEGDp
	hPiyYxdZHvPtw6SpZAaR8xNH2vqyjmj6/pEF2U9cmXo8SZ2ccWyo9mKQlZUSR18mAddqTmZzItW
	F1BSDQBQ4Nh00tHGNlVZ30KSZyOCGG3ulmt1G9wpspZlQ/VU2lQuJdx4uxT+2OtBWwVyk6VKaXl
	RU53QL9TXOvjCyTTkrG5GvAYlVLnI2/i//fe7CH2WK9LGFvfJlTMCR2/tgj8TPwSCz/yyMfQve+
	LaqjJCN/N2Y+9hYbmAI4OtwuZysHkDzPMLqQZ3lil8zpTnCKNt72H9Hb0C0tS5M5Y0kDeuYKbJe
	gG7fNdh/U1894Wq3d3VqpceABP+OWziWnT1bC81jHLTalarr8u4SPRz3zyDukTusz+3ql6AFO0r
	dB7yOO891JXPDleXk7UfLgTlAXajUJuZcxNP23qhSDSrI9I70+KX/Q6dgD+U42F/YU0Wv442pNG
	cFsUF03Lpes79nJDZdRhtrgimlyENtzJEW8i46Vn1dXr7w==
X-Received: by 2002:a05:600c:a46:b0:4bd:8348:62b2 with SMTP id 5b1f17b1804b1-4bd834864cdmr47168445e9.29.1797257983528;
        Mon, 14 Dec 2026 06:19:43 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.167])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261266sm11065640f8f.46.2026.12.14.06.19.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:19:43 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	FUJITA Tomonori <fujita.tomonori@gmail.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Lyude Paul <lyude@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	John Stultz <jstultz@google.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rust: time: mark ClockId C wrappers as inline
Date: Mon, 14 Dec 2026 17:19:39 +0300
Message-ID: <20261214141939.1716-1-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

When building the kernel with CONFIG_RUST=y using the kernel.org
llvm-23.1.7-rust-1.100.1-x86_64 toolchain on x86_64, the following
ClockId symbols are emitted in rust/kernel.o:

  T <kernel::time::Monotonic as kernel::time::ClockId>::ktime_get_seconds
  T <kernel::time::Monotonic as kernel::time::ClockId>::ktime_get
  T <kernel::time::BootTime as kernel::time::ClockId>::ktime_get_seconds
  T <kernel::time::BootTime as kernel::time::ClockId>::ktime_get
  T <kernel::time::Tai as kernel::time::ClockId>::ktime_get_seconds
  T <kernel::time::Tai as kernel::time::ClockId>::ktime_get
  T <kernel::time::RealTime as kernel::time::ClockId>::ktime_get_seconds
  T <kernel::time::RealTime as kernel::time::ClockId>::ktime_get

Each of these methods is a single-line wrapper around a C ktime_get*()
function (compiling to an endbr64 + jmp trampoline), while callers such
as Instant::now() and InstantUnit::now() are already marked #[inline].

Mark the ClockId implementations for Monotonic, RealTime, BootTime, and
Tai as #[inline] so callers invoke the underlying C timekeeping
functions directly.

After applying this patch, none of these symbols are emitted when
running `nm --defined-only --demangle=rust rust/kernel.o | grep ClockId`.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Link: https://github.com/Rust-for-Linux/linux/issues/1145
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
Tested on rust-next (c8346416f) with LLVM 23.1.7, rustc 1.100.1,
bindgen 0.73.2, and CONFIG_RUST_DEBUG_ASSERTIONS=y: rustfmt --check,
LLVM=1 CLIPPY=1 build of rust/kernel.o and rust/doctests_kernel_generated.o
all pass with zero warnings, and all 8 ClockId symbols are no longer
emitted in rust/kernel.o.

 rust/kernel/time.rs | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/rust/kernel/time.rs b/rust/kernel/time.rs
index c5d3a45cb..9e0669883 100644
--- a/rust/kernel/time.rs
+++ b/rust/kernel/time.rs
@@ -109,11 +109,13 @@ pub unsafe trait ClockId {
 unsafe impl ClockId for Monotonic {
     const ID: bindings::clockid_t = bindings::CLOCK_MONOTONIC as bindings::clockid_t;
 
+    #[inline]
     fn ktime_get() -> bindings::ktime_t {
         // SAFETY: It is always safe to call `ktime_get()` outside of NMI context.
         unsafe { bindings::ktime_get() }
     }
 
+    #[inline]
     fn ktime_get_seconds() -> bindings::time64_t {
         // SAFETY: It is always safe to call `ktime_get_seconds()` outside of NMI context.
         unsafe { bindings::ktime_get_seconds() }
@@ -141,11 +143,13 @@ fn ktime_get_seconds() -> bindings::time64_t {
 unsafe impl ClockId for RealTime {
     const ID: bindings::clockid_t = bindings::CLOCK_REALTIME as bindings::clockid_t;
 
+    #[inline]
     fn ktime_get() -> bindings::ktime_t {
         // SAFETY: It is always safe to call `ktime_get_real()` outside of NMI context.
         unsafe { bindings::ktime_get_real() }
     }
 
+    #[inline]
     fn ktime_get_seconds() -> bindings::time64_t {
         // SAFETY: It is always safe to call `ktime_get_real_seconds()` outside of NMI context.
         unsafe { bindings::ktime_get_real_seconds() }
@@ -166,11 +170,13 @@ fn ktime_get_seconds() -> bindings::time64_t {
 unsafe impl ClockId for BootTime {
     const ID: bindings::clockid_t = bindings::CLOCK_BOOTTIME as bindings::clockid_t;
 
+    #[inline]
     fn ktime_get() -> bindings::ktime_t {
         // SAFETY: It is always safe to call `ktime_get_boottime()` outside of NMI context.
         unsafe { bindings::ktime_get_boottime() }
     }
 
+    #[inline]
     fn ktime_get_seconds() -> bindings::time64_t {
         // SAFETY: It is always safe to call `ktime_get_boottime_seconds()` outside of NMI context.
         unsafe { bindings::ktime_get_boottime_seconds() }
@@ -195,11 +201,13 @@ fn ktime_get_seconds() -> bindings::time64_t {
 unsafe impl ClockId for Tai {
     const ID: bindings::clockid_t = bindings::CLOCK_TAI as bindings::clockid_t;
 
+    #[inline]
     fn ktime_get() -> bindings::ktime_t {
         // SAFETY: It is always safe to call `ktime_get_tai()` outside of NMI context.
         unsafe { bindings::ktime_get_clocktai() }
     }
 
+    #[inline]
     fn ktime_get_seconds() -> bindings::time64_t {
         // SAFETY: It is always safe to call `ktime_get_clocktai_seconds()` outside of NMI context.
         unsafe { bindings::ktime_get_clocktai_seconds() }
-- 
2.53.0.windows.1

