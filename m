Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873852;
	b=UCnM/hk2kzEp4FN3ljc1IZCIVAkQ4AJa+Tb4tnulBqu1pjZ4/wR/3T4YIPeRpa2HaAUI
	 ku+AT9FuGpW0gO9xFmSNYBFNEQzAeURoMvuHjILEULtx+WfBVgLj2JoA/uq5pOhwEm5Zh
	 aBB6RSPEoaUEgpVlg7Ae1DIPNJ7IFxDUEZ2CtccFL6TgZg6KRKEcRKZQDWUJRICmn6Jgh
	 PHhQsdV3qkvg6tfNnBEgZbtGMqh3O3NtMjttcWZkpxuBaSkzRggIfKhM6KkODDLpPq6dq
	 PzNXRBnI+AUeWNDpcNM0vXDOmbAsyQYj8Ey1lIsAVmMB+BBtzRTjig+7YI6mxTnyc/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RIABxFETyMpuEZgOSHiKqQ0sflnAQgTbwGOxkQe1TqI=;
	b=A07Qeb2QBoh554dH+JuznLXUoh+rE4RHs+ZSdsh7N8fyPOTzwC586MF3FYjAWUlTEPwZ
	 5io66TadHR/G521iGLcUWWcC3IhiYNNX+2SgJc5cXsw/tuoHtT+UY8hM/aHk/JBUceTRd
	 lqqZBF/RQ25Fqd74SZ9p5h6/dZGBrHmvYTI+OP7JCfjnWS70zoVGJW5XCU41HWTKwjCR1
	 AD2jQosPg8KTk8jzChora0lqv6fDO9pnx1tj3CeQhYoNZCqbaoRwKdrcq1hGq95uShn0n
	 OVj8V06rFazVGIBRgU5cr8km0zfX0Sj4yPSy2LqeqN9I79RFTimAcXv//ERHlElR2Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DzODA0Sq;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82FF60C2183
	for <rust-for-linux@vger.kernel.org>; Mon, 21 Dec 2026 17:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A82FF60C2183
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DzODA0Sq
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so2037396a12.0
        for <rust-for-linux@vger.kernel.org>; Mon, 21 Dec 2026 09:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797873851; x=1798478651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RIABxFETyMpuEZgOSHiKqQ0sflnAQgTbwGOxkQe1TqI=;
        b=DzODA0SqY3hS1nqFdRI3/JgGyQad8Wz0Taz9Xf5Px5jzEcVF1AcyOHYnYZ4/KGYhNR
         RgoY0bheJ6Sbk7cMq4kWljWd07WfvjRJ3doA+vGclPoFQgGIOCdky9Ydz2F+QlNHnFTn
         0ZVNf83a1fHRxOLJsSndE8/bnABFiCtzJMbRRk+eIj8su9hHzClQTrZDgJlDJ09sJkGG
         e+0Anm4qD9pqihq/AmBXUdn605P0psQtHv47Gl6mKxv0wZFUJ6ct53kNCi07mk5qEcS8
         oN+V4c3PM9iuuFKz2sGiq9cYff7s5VRiHbWHKa0W2C0nt54pSKipjcYSxnrBtWKWvyQ1
         PSEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873851; x=1798478651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RIABxFETyMpuEZgOSHiKqQ0sflnAQgTbwGOxkQe1TqI=;
        b=MhpqV5KTXrjZcF15lLaeIVs2PnA8JLn4MeysRKgnOFS/PHrgAAYH1nVwZGhJK8oKYO
         OMSxL1y1nv0RG2weX3UzDIxsf9Hxsp5J4H7eotY2bUK6a0wyeQhSqVjhucgpmbWKQHA4
         Lu9twG3W42vlZ6djm5FFFOEh6PVCZB+B7i98Byli0G1l50+40osUSFzIoqwDXM7ibuGH
         mIxn23tT5iGr8K5drYSlDFyQO1K7NOQSOi9BWO/PVpFdULLlsaJyXYGgvnVGbbDsoBWM
         2LJ5zQmAY7JYm3jwo5f6Gj5w/gNH6z0tqO252AnKgarMjOgDk0dIoxamv5bMkVwAeUYp
         Payg==
X-Forwarded-Encrypted: i=1; AL+hErEB5teN+T1PoDS3F6U+vtO7ytvg3lb8H6GRI0YHdmi0putYNntWt8tOuWYvSbRgGGnzG93RwXt4Th04IGQHlA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFRlv99LqiUw3e3uIUzMjUf8CTIMmWNwjDV3JzSVl/UnoGxYOSn
	5J/glcIxhkmsZjLjpOAtlWfQFjQ8McssPEI+ZTYjPReAkRDFHDpj5D4X
X-Gm-Gg: AZFdTZfnWqfkERQvXiPAusbNsqDEd+M9OVt+Em8JfnonF5yGnHYxHuKtv8LytJN/uXw
	o8Y/TofmNjjMBMES0gGkn7w6wS2Ic2pNNkZAjE+0wZ33Tjo98UH04Jf+VvVSojF+dhKo3xd6rHx
	lcZRZvSXyODGa9iKOs3qAuqD6uzSAsHlqkn7Nu+zzgczXu/v2sJkSktfZNhOt3owfUt43nJP686
	ddorjeJ/l0ZJ68DhbcL51G3R0kMIJ+r2nZdgBIdxHkIhs37bL6z2NwJrcoZFzQX5Ek7EdJX7yqR
	cFqO5B54kxw6ScUSY6IAtjgAxZ5HtVscImV4j1tixtZzWHensL3TWh4wh9+VGsyR+2+/yeK43Q+
	2x+FCvpxe01fldMmkFEzOgyUf/jm8z6/c9NvzFg+H2FpGXj7behJo4htKXdpjcueJaLYBGX2+Al
	TuZmf4VGMlbSEKoE0jPoXPAUs3Se1v2R03185oUs8XFZ7Ib+p4adhDcKLnpuTWrzZ5NNocf1GUb
	NCDhq+PedbJZR2gQGo7TLKqbj/My/BL6tNKPYjaOIB0NWEqY/EwalOrbmlMwr7SfvZDowtE1MOS
	euyzrTk8gEc3fJgovSqyahAQjQU9fPoXiJzlv6sx2qT1OaFI0OAgeomGF8CegFz+DIT6jOHLx4Y
	rvpwmAwujj3XaB7M=
X-Received: by 2002:a05:6a20:e212:b0:41c:945f:7083 with SMTP id adf61e73a8af0-42cb7c79ddfmr6673028637.60.1797873850847;
        Mon, 21 Dec 2026 09:24:10 -0800 (PST)
Received: from localhost.localdomain ([182.8.41.239])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce434e9e5ecsm2516541a12.26.2026.12.21.09.24.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 09:24:10 -0800 (PST)
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Igor Korotin <igor.korotin@linux.dev>,
	Danilo Krummrich <dakr@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Mark Brown <broonie@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Markus Probst <markus.probst@posteo.de>,
	Bruce Robertson <brucer42@gmail.com>,
	Shuai Liu <847807867@qq.com>,
	linux-iio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v9 1/4] rust: io: add FallibleIoCapable
Date: Tue, 22 Dec 2026 00:23:54 +0700
Message-ID: <20261221172358.4635-2-muchamadcoirulanwar@gmail.com>
X-Mailer: git-send-email 2.50.0
In-Reply-To: <20261221172358.4635-1-muchamadcoirulanwar@gmail.com>
References: <20261221172358.4635-1-muchamadcoirulanwar@gmail.com>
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

Add a fallible I/O capability for backends whose accesses may fail
independently of address validation.

Route try_read, try_write, try_write_reg, and try_update through the
fallible capability. Provide a blanket implementation for infallible
IoCapable backends so existing users retain their current behavior.

This allows transport-backed implementations such as I2C to expose only
fallible access while keeping infallible operations unavailable.

Suggested-by: Danilo Krummrich <dakr@kernel.org>
Tested-by: Markus Probst <markus.probst@posteo.de>
Tested-by: Bruce Robertson <brucer42@gmail.com>
Signed-off-by: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
---
 rust/kernel/io.rs | 62 ++++++++++++++++++++++++++++++++++-------------
 1 file changed, 45 insertions(+), 17 deletions(-)

diff --git a/rust/kernel/io.rs b/rust/kernel/io.rs
index a877df11a03e..b93a540c28da 100644
--- a/rust/kernel/io.rs
+++ b/rust/kernel/io.rs
@@ -356,6 +356,31 @@ pub trait IoCapable<T>: IoBackend {
     fn io_write<'a>(view: Self::View<'a, T>, value: T);
 }
 
+/// I/O backend capability for operations that may fail independently of address validation.
+///
+/// Infallible backends implementing [`IoCapable`] also support fallible operations. Backends
+/// implementing only this trait cannot use the infallible [`Io`] accessors.
+pub trait FallibleIoCapable<T>: IoBackend {
+    /// Read from `view`, returning a transport error if the operation fails.
+    fn io_try_read<'a>(view: Self::View<'a, T>) -> Result<T>;
+
+    /// Write `value` to `view`, returning a transport error if the operation fails.
+    fn io_try_write<'a>(view: Self::View<'a, T>, value: T) -> Result;
+}
+
+impl<B: IoCapable<T>, T> FallibleIoCapable<T> for B {
+    #[inline(always)]
+    fn io_try_read<'a>(view: Self::View<'a, T>) -> Result<T> {
+        Ok(Self::io_read(view))
+    }
+
+    #[inline(always)]
+    fn io_try_write<'a>(view: Self::View<'a, T>, value: T) -> Result {
+        Self::io_write(view, value);
+        Ok(())
+    }
+}
+
 /// Trait indicating that an I/O backend supports memory copy operations.
 pub trait IoCopyable: IoBackend {
     /// Copy contents of `view` to `buffer`.
@@ -759,7 +784,7 @@ fn copy_to_slice(self, data: &mut [u8])
     fn try_read8(self, offset: usize) -> Result<u8>
     where
         usize: IoLoc<Self::Target, u8>,
-        Self::Backend: IoCapable<u8>,
+        Self::Backend: FallibleIoCapable<u8>,
     {
         self.try_read(offset)
     }
@@ -769,7 +794,7 @@ fn try_read8(self, offset: usize) -> Result<u8>
     fn try_read16(self, offset: usize) -> Result<u16>
     where
         usize: IoLoc<Self::Target, u16>,
-        Self::Backend: IoCapable<u16>,
+        Self::Backend: FallibleIoCapable<u16>,
     {
         self.try_read(offset)
     }
@@ -779,7 +804,7 @@ fn try_read16(self, offset: usize) -> Result<u16>
     fn try_read32(self, offset: usize) -> Result<u32>
     where
         usize: IoLoc<Self::Target, u32>,
-        Self::Backend: IoCapable<u32>,
+        Self::Backend: FallibleIoCapable<u32>,
     {
         self.try_read(offset)
     }
@@ -789,7 +814,7 @@ fn try_read32(self, offset: usize) -> Result<u32>
     fn try_read64(self, offset: usize) -> Result<u64>
     where
         usize: IoLoc<Self::Target, u64>,
-        Self::Backend: IoCapable<u64>,
+        Self::Backend: FallibleIoCapable<u64>,
     {
         self.try_read(offset)
     }
@@ -799,7 +824,7 @@ fn try_read64(self, offset: usize) -> Result<u64>
     fn try_write8(self, value: u8, offset: usize) -> Result
     where
         usize: IoLoc<Self::Target, u8>,
-        Self::Backend: IoCapable<u8>,
+        Self::Backend: FallibleIoCapable<u8>,
     {
         self.try_write(offset, value)
     }
@@ -809,7 +834,7 @@ fn try_write8(self, value: u8, offset: usize) -> Result
     fn try_write16(self, value: u16, offset: usize) -> Result
     where
         usize: IoLoc<Self::Target, u16>,
-        Self::Backend: IoCapable<u16>,
+        Self::Backend: FallibleIoCapable<u16>,
     {
         self.try_write(offset, value)
     }
@@ -819,7 +844,7 @@ fn try_write16(self, value: u16, offset: usize) -> Result
     fn try_write32(self, value: u32, offset: usize) -> Result
     where
         usize: IoLoc<Self::Target, u32>,
-        Self::Backend: IoCapable<u32>,
+        Self::Backend: FallibleIoCapable<u32>,
     {
         self.try_write(offset, value)
     }
@@ -829,7 +854,7 @@ fn try_write32(self, value: u32, offset: usize) -> Result
     fn try_write64(self, value: u64, offset: usize) -> Result
     where
         usize: IoLoc<Self::Target, u64>,
-        Self::Backend: IoCapable<u64>,
+        Self::Backend: FallibleIoCapable<u64>,
     {
         self.try_write(offset, value)
     }
@@ -958,9 +983,12 @@ fn try_read<T, L>(self, location: L) -> Result<T>
     where
         T: AsReprMut,
         L: IoLoc<Self::Target, T>,
-        Self::Backend: IoCapable<<T as AsRepr>::Repr>,
+        Self::Backend: FallibleIoCapable<<T as AsRepr>::Repr>,
     {
-        Ok(io_read!(self, try: location))
+        let view = io_project!(self, try: location);
+        Ok(T::from_repr(Self::Backend::io_try_read(io_view_as_repr(
+            view,
+        ))?))
     }
 
     /// Generic fallible write with runtime bounds check.
@@ -991,10 +1019,10 @@ fn try_write<T, L>(self, location: L, value: T) -> Result
     where
         T: AsRepr,
         L: IoLoc<Self::Target, T>,
-        Self::Backend: IoCapable<<T as AsRepr>::Repr>,
+        Self::Backend: FallibleIoCapable<<T as AsRepr>::Repr>,
     {
-        io_write!(self, try: location, value);
-        Ok(())
+        let view = io_project!(self, try: location);
+        Self::Backend::io_try_write(io_view_as_repr(view), T::into_repr(value))
     }
 
     /// Generic fallible write of a fully-located register value.
@@ -1037,7 +1065,7 @@ fn try_write_reg<T, L, V>(self, value: V) -> Result
         T: AsRepr,
         L: IoLoc<Self::Target, T>,
         V: LocatedRegister<Self::Target, Location = L, Value = T>,
-        Self::Backend: IoCapable<<T as AsRepr>::Repr>,
+        Self::Backend: FallibleIoCapable<<T as AsRepr>::Repr>,
     {
         let (location, value) = value.into_io_op();
 
@@ -1071,12 +1099,12 @@ fn try_update<T, L, F>(self, location: L, f: F) -> Result
     where
         T: AsReprMut,
         L: IoLoc<Self::Target, T>,
-        Self::Backend: IoCapable<<T as AsRepr>::Repr>,
+        Self::Backend: FallibleIoCapable<<T as AsRepr>::Repr>,
         F: FnOnce(T) -> T,
     {
         let view = io_project!(self, try: location);
-        view.write_val(f(view.read_val()));
-        Ok(())
+        let value = T::from_repr(Self::Backend::io_try_read(io_view_as_repr(view))?);
+        Self::Backend::io_try_write(io_view_as_repr(view), T::into_repr(f(value)))
     }
 
     /// Generic infallible read with compile-time bounds check.

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.50.0

