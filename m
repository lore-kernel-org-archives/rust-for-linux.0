Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495602;
	b=JX0vriwSpC3V0b+vkch9fP3X3jkbunhOyiU5V576k4x891zJkkRGWS6Th+tIyXG26jPM
	 M+D8HpPV8gPscrBATnZLXkWPSIgL0rjRBkO89G07U02X7EOFw/1sv8ZBUy6YuI2P6yrZz
	 ok8oLX6eSulFz2e8Av8s6rH5sUejavfztm/ZDgS1YHSg05bbZdZ0gcQA0fkigWgcqdRDJ
	 byGSMUc+w/qEc4nBfFryzBegdtWp9DrJ1sG/X4PDyFy7s9VRBRBSNv/2o9XUdF6QmQITH
	 Q+kyqEH5cLQ3IA7tjlWRO3Tp7R2aibjqhaMVGNVu8+lX9002SI8CJpIwlxN6Cs63bDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OITs4VlcGzGjgyJ2s+CZiUNVRGMLsuZPh94VRQjAPm4=;
	b=LqsjeEbKkPYlXY/G6Rik64tw8m19m7JR2nNfYnUZO9b/4/rSsm6LowT/QyJqbpoqhFwq
	 YdgtPy/yaS1i5cr82I/NDN70V+lyaSiJOLFaoKkB0j6fVMXIHPVQHZs4LArj5uk5tuFxE
	 DqBgPpmAVdPiK/DJOUq0N/LjnXnlUNkSlj5STFTGQtg8ZKAlQ26IWZfNmzEFgTg6mr2wA
	 5GB2gZc7lrhH4k4Fpo6oddFBRaFOKZ7WvGBHKpYN7uCBwQngfOBAxIIShup2t1qkb9LYK
	 yG7lYCs4gSDFw+DuMCuBjrvT7JfRYO1cFF4U7/r5ff/7tUlWpkUdBgsr0VCpowFeIlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFsztap7;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2923A606A329
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 08:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2923A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFsztap7
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso3308495e9.1
        for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 00:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495600; x=1798100400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OITs4VlcGzGjgyJ2s+CZiUNVRGMLsuZPh94VRQjAPm4=;
        b=hFsztap7Mh7kTSghr2CYbzvXv+PVTrboTbiTx1M6TTRf36w6sQeGnrI6cYIOgNh/Jr
         a/tpze4ZUS6ptXZ5OPq4TGEJajU2JX0znt2oczR0QcTzauKc9BEG/FA1EN7kfOlXWf8s
         hikhOxLyUFT0vzaeUEXfg0tCKB67WfUo1nIU8wM3LQGorN87GovncMvqex2QpoKOpBY9
         fXsTI2BSDphj3kTWgNcnODVf/3oUYhPTiV6zsHGjt09AmKAqAS9CCf0Q7MK8l8wNiUx5
         A0xfcweQidDyqvv6VWE/6VfxHHTCrONbkXAV7QGvR0dyVxvvXO2iTYgEReCKC+whCoPP
         Pbzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495600; x=1798100400;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OITs4VlcGzGjgyJ2s+CZiUNVRGMLsuZPh94VRQjAPm4=;
        b=rNczRRGlNe3x1bEDlhQpBJz6hh2HVnKIRTcs0mff6w1njo6d8xmc5LZrZh5onC6vHP
         njGfyM1YwHpaemV8oYS0w+Ptnb+LS0BLhkWRXT7clOs2QtnniKN0EGiY6s9vS3M2od3q
         CHceky94YmNbghZmEkU9KYac79X1AdzwSY4Csk8BG9A4m1tQJQ1WUqcwn7W6oiFmMjQv
         UqWEO+Z5VHFeMjZ3OhFz4QHMIwYIYjGE1/umkRSwI/9XDZAKnbY+k4RCJ35TiwwOGthm
         yc9L/72pbsJQvVGxelka733ToHDR5FoLQk3f1z+MfktlC8F00Ds9RF6xrD81XfONhdtn
         XkDA==
X-Forwarded-Encrypted: i=1; AL+hErEAPcSBxtB04c2uuqcETQHe+ObeH0sXNboTKtbYp/cVNvu/57VqIiFLpDcyMO/abHb4OjilaSP15ij8Pgg7iA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG1L6WywI3Hqlf9Xw3WdDZs6MASjADjVKx/lKTLstIfboeaz/wZ
	reMXmrFKCwLuWjNv0tWm6rMBbbNGJMMKJiYo9IuwSN7BDddr3z6BkKGJ
X-Gm-Gg: AZFdTZd4NpJyj3mzn6pBCk/YftpljOBsOOFSn13yMOQsBUA+FqWyNZnVw4JPEGC3Dze
	I4xHOo/nfApKlZKIr0Af6Xn5yubh5YPJzETpbMVDW3xa0d7afgmuy2U5cDHDylBBIHcLhMParqS
	mMegtmU/kfeDAyh/DDIxesUFBxjAizmbNOr/e2POqFzmbUt3E23Eb51Dn/rtZ3uXFfIRAgO8iNR
	Le8vCa8pZ3tpShtG7iG4Q7WppNQ1lsqLPUdUvih9bk2DSVVC6uaEpkbsddpwVTxPVldf9nB+bvN
	4yemgBd/pu453Wa/yR0Z1HcJPkUUwP5NqOGD7yHdkf1hAsFnYRzfcfPGMDLNUvER50Pp8R1urUd
	IzFAJ2y6WOW24Cou0SVsAywWvXqUXkQEPOlTYT0DVNXBGSNzWoonM4OZ0WMSM9cPuFDGl0JbSUj
	WXt6SN1rFhWY8D3ydMD2CWq4iXyQm+owatyW2hakMPZYsEK6o8I6Rx5pmZ+xO1v2L8SKd0gEQUX
	eORqD7b7AKpYU87EMmJxkh2ypwIYT0wNIhlnKmA/kwh+jKwOswAhdMETOfVFqY74Cjkh8sXHSij
	vZscK+6fbagSF5f8wINJqHAHoy+3iL2wcXDIX6H8wlWlcfgZK2dt8i8s8VBjWOWuhSA=
X-Received: by 2002:a05:600c:350e:b0:4bd:96bb:ce59 with SMTP id 5b1f17b1804b1-4bd9e124c57mr17733075e9.26.1797495600286;
        Thu, 17 Dec 2026 00:20:00 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.134])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec982a2dcbsm215897f8f.57.2026.12.17.00.19.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:19:59 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Igor Korotin <igor.korotin@linux.dev>,
	Miguel Ojeda <ojeda@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rust: i2c: mark trivial I2cClient and Registration wrappers as inline
Date: Thu, 17 Dec 2026 11:19:54 +0300
Message-ID: <20261217081954.312274-1-kerem300yt@gmail.com>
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
trivial wrapper symbols in rust/kernel/i2c.rs are emitted in
rust/kernel.o:

  - <I2cClient as AlwaysRefCounted>::inc_ref
  - <I2cClient as AlwaysRefCounted>::dec_ref
  - <Registration as Drop>::drop

These methods are thin wrappers around C functions (get_device,
put_device, i2c_unregister_device), while the corresponding I2cAdapter
AlwaysRefCounted methods in the same file are already marked as
`#[inline]`.

Mark them and `<I2cClient as AsRef<device::Device>>::as_ref` as
`#[inline]` so callers invoke the underlying C functions directly
without going through Rust wrapper trampolines.

After applying this patch, none of the three wrapper symbols above are
emitted in rust/kernel.o.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Link: https://github.com/Rust-for-Linux/linux/issues/1145
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
Tested on rust-next (2938a4ce7) with llvm-23.1.7-rust-1.100.1-x86_64:
- rustfmt --check rust/kernel/i2c.rs: clean
- make LLVM=1 CLIPPY=1 rust/kernel.o rust/doctests_kernel_generated.o: clean
- nm --defined-only --demangle=rust rust/kernel.o: all 3 wrapper symbols removed

 rust/kernel/i2c.rs | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/rust/kernel/i2c.rs b/rust/kernel/i2c.rs
index b4ff25c83..a4684c8f9 100644
--- a/rust/kernel/i2c.rs
+++ b/rust/kernel/i2c.rs
@@ -493,11 +493,13 @@ unsafe impl<Ctx: device::DeviceContext> device::AsBusDevice<Ctx> for I2cClient<C
 
 // SAFETY: Instances of `I2cClient` are always reference-counted.
 unsafe impl AlwaysRefCounted for I2cClient {
+    #[inline]
     fn inc_ref(&self) {
         // SAFETY: The existence of a shared reference guarantees that the refcount is non-zero.
         unsafe { bindings::get_device(self.as_ref().as_raw()) };
     }
 
+    #[inline]
     unsafe fn dec_ref(obj: NonNull<Self>) {
         // SAFETY: The safety requirements guarantee that the refcount is non-zero.
         unsafe { bindings::put_device(&raw mut (*obj.as_ref().as_raw()).dev) }
@@ -505,6 +507,7 @@ unsafe fn dec_ref(obj: NonNull<Self>) {
 }
 
 impl<Ctx: device::DeviceContext> AsRef<device::Device<Ctx>> for I2cClient<Ctx> {
+    #[inline]
     fn as_ref(&self) -> &device::Device<Ctx> {
         let raw = self.as_raw();
         // SAFETY: By the type invariant of `Self`, `self.as_raw()` is a pointer to a valid
@@ -560,6 +563,7 @@ fn try_new(i2c_adapter: &I2cAdapter, i2c_board_info: &I2cBoardInfo) -> Result<Se
 }
 
 impl Drop for Registration {
+    #[inline]
     fn drop(&mut self) {
         // SAFETY: `Drop` is only called for a valid `Registration`, which by invariant
         // always contains a non-null pointer to an `i2c_client`.
-- 
2.53.0.windows.1

