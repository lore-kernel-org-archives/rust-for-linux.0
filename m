Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144129;
	b=jnudpnTrN1RbeittZcG1W8v/6eT0XSTELCbMdpGnN1Ti67ZRl2iX0DJzV986qMqH5CsC
	 cTzetAD2lAX8nArQNMviFkL7ZaqgvH41EX4BpDnYuPLTxrxAFuZxF+bV+gvSwg8j9OnWA
	 agQF0MaXEiS7if8jj5PnOpCpiKXI5PhkLgKIY3xb1QphNtgiPIZrdlumIwmi0jJnkGBy5
	 8yw2XijhdTMnXRw1H8DKZl4CbFqWte4jbhagZOO4bU8XP/yq745DoSQYAsKyzsbehcxLJ
	 2sxdqul5Bl32qy2My7UE9y9iz0+G8riSPAfbXHNO2gX+O7ytTwBKUfEzy2V6qgmjfHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1TM4I69yvvmWjCJqZLD5ta5VdIAfZbpVKAEW1xg3N4w=;
	b=kHpEdVlEIiLhGJ+5trdxQWlQOVXXNcijTJ3pTmJHXBC+T+V7D1Hriqd5nIrEXDHykmfu
	 Z5O7546pW4bIsmjZFr3rgvYZaD11ujo/EnbVJwGPr5STDfpb9YBHCNcyc1xvMy9favFou
	 /yP/7cRLAr9E5xooCzmp5xut5oR+EiPkrNe21C974QF3kFWpHQ0EIVtXp1+nu/xPDpQmR
	 DppmtqgZnrcs6r7C3YaZmsadjoKWGG9we9y1/aalwNSRqNjg/vulPOgk2rPQXIEDw3xUc
	 MmfdTJySeKQMvxznF1vt7guGVlloU4QHrl8PrEmOEo8Bed84MOnRQOJ77kxZKcZUE9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T8M8z6nC;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70443606A331
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 16:55:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70443606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T8M8z6nC
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cdb684859cbso6959030a12.1
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 08:55:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144129; x=1796748929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1TM4I69yvvmWjCJqZLD5ta5VdIAfZbpVKAEW1xg3N4w=;
        b=T8M8z6nCmk0ZOed8Rt9GgsGzNyZeCYO9L/en0VIU0vgi1RtGdbMJAEtPGHfuKQKWZG
         SCpquRLij7579P/rCYXx58IZaVK9ESLhWXJom+KWjuSq01Uzv4a7tq0qM1x4tKmOcXxB
         JrAMIewFfne/C4PUoihkpLpX8y/M7a2ha9DSgsVfO/kQcj3XmmfRN4tQ7IwiUoTObdlS
         XcrATv2PYhwe4z82B3tZs/wzWYolqrmbjp5wD47Vh9zqXoJs+ET6pZa1MuQOgi80ajZ/
         C7dtdrZNTBQ5c3kaK3vFH6lH75KDyajynzzebjs2QF/Us1WqnKRU9trA5laknl+q/ZWn
         37VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144129; x=1796748929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1TM4I69yvvmWjCJqZLD5ta5VdIAfZbpVKAEW1xg3N4w=;
        b=LD7f9fBm7FUXBzzmPHM2k0eD6+BxfK2s7KdcBGha3TbWrSnPNyGTePItxykrRGTyiD
         KZcwIaVYY6KwJAhoRIcZq3fIYnDEvAi6vxIIUDipq5CsLpTQVff8D7IHCgxohSlFqS8H
         5OZE8fqfY3ucDykM3DZwhR0/ZTwQ1Y/UpZfOhBu8t6G1DlLjdAUz7GD93yxuchpldG9t
         C+JkWoa+snT3+xjGSX/h5jMAxWs8zt6CePLLUq9/Rb72aAMVBSCpn6lwP12A5uvkALYy
         NinB9btwyn9AzOMoX6hTSWc+QaE/MIrs+EU57vi/Hh9ti9vErQBM64b2acxT/l6WIm7o
         vApA==
X-Forwarded-Encrypted: i=1; AL+hErE3OHs83hV7w5ATPZPANzyN+pk4SbUcZS4eDP48WOnibQ6u2yM1iaUufdBFQ2y7Qf+YPi4kAEKU4O+JlyKxSw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9SZoiPF2Uu+AaXht08wZlvamJXRl8vskAKalGmVexncirLO7JF
	Yre043qwbQZZujlf6iNeStCIhzfP20sNtN/G84FZT7MlUFFQEmGaua8e
X-Gm-Gg: AZFdTZeQ42h/EIioDC98urt+TCdZPTeGy+qtV6lqFVa2w1xtqdSGgZnM9WWKznC9nSD
	DdKkhf9HHMH1FZreViAo0O1c2GlG4YjV/XWD4dwCe5LjJheO/6VJES7DpXgha8GAP0Y8camR2xF
	0DJdFnx3/ep0kza1HJKyBMWk3bXNR7nBVMdV1vvhaa05oYIH2uyQ7yh2BpXue/ElrEWTgHhys6p
	fZMmpFkGVeFkUDKYBIa0pBNy3rlbsHwuBlwuCZOTL5wKaSc01Yn+/I7EXzgqfHp6HIcZy4EUXyP
	Sx3TbMWxcTJGlCDrZ7zx3+nmtZYLMhuIdU/DK3bGGyW6YrXsroXZJeEmhCecjoLZ36LpcQ7XWjm
	yE2vZV3CoNBK43X4796PSlNKlcQBlZsGKrrGcWwzgw3tpP4vXI0hTDMQxTPT3TWMr9LCtMwc19w
	zogTjleqxhe4i3ITgkV3uryEopoBLPZxv5j9SuLU6IItTnJ4cc7RH+aX3UA1qqiNyO/dd7qh/oL
	EG8FWBVyHBBbljNb6vH2st/ho3MtkGaZDZoDN9N+fWpLP5dQyHOUIBQVug/jbOoV/tKvCtDkhkz
	L4h6Hz1BOIaBHxl1tC43yeq4Ov06TEMwCmVYriSm1MvcwrXeUQGFET8v4fLcEt30mY5x
X-Received: by 2002:a17:90b:4c07:b0:3b4:f92:ade7 with SMTP id 98e67ed59e1d1-3b41cb20eb8mr39928047a91.52.1796144128512;
        Tue, 01 Dec 2026 08:55:28 -0800 (PST)
Received: from localhost.localdomain ([36.68.98.203])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b73b2b3sm29159174a91.2.2026.12.01.08.55.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 08:55:27 -0800 (PST)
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
	Markus Probst <markus.probst@posteo.de>,
	Shuai Liu <847807867@qq.com>,
	linux-iio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v8 2/4] i2c: rust: implement SMBus access via IoBackend
Date: Tue,  1 Dec 2026 23:55:06 +0700
Message-ID: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com>
X-Mailer: git-send-email 2.50.0
In-Reply-To: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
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

Implement fallible SMBus byte and word access for bound I2C clients
using the generic I/O backend infrastructure.

I2C transactions may fail due to NACK, arbitration loss, or timeout, so
use FallibleIoCapable rather than the infallible IoCapable interface.
Propagate errors returned by the I2C core to callers.

Provide smbus_io() for byte-addressed register access and standalone
word helpers for layouts not represented by the Region-based view.
Also provide smbus_read_word_swapped() for devices that transmit the
high byte of a multi-byte value first.

Restrict these operations to I2cClient<Bound>, ensuring that bus I/O is
only available while the client remains bound, and implement Sync for
I2cClient<Bound> since its exposed SMBus operations serialize through the
I2C core bus lock.

Suggested-by: Shuai Liu <847807867@qq.com>
Link: https://lore.kernel.org/all/tencent_173B7731E90B9624F9F82613DC3031B70907@qq.com/
Suggested-by: Markus Probst <markus.probst@posteo.de>
Link: https://lore.kernel.org/all/947615fd284c416891ac6de5d16cdd00ec5267ab.camel@posteo.de/
Signed-off-by: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
---
Igor reviewed this patch in v7, but since I added `Sync` on
`I2cClient<device::Bound>` and updated some docs afterward, I did not
carry his `Reviewed-by:` tag forward. Another review would be
appreciated.

 rust/kernel/i2c.rs | 243 ++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 242 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/i2c.rs b/rust/kernel/i2c.rs
index b4ff25c830fc..25a8fa2f6329 100644
--- a/rust/kernel/i2c.rs
+++ b/rust/kernel/i2c.rs
@@ -13,8 +13,15 @@
     devres::Devres,
     driver,
     error::*,
+    io::{
+        FallibleIoCapable,
+        IoBackend,
+        IoBase,
+        Region, //
+    },
     of,
     prelude::*,
+    ptr::KnownSize,
     sync::aref::{
         ARef,
         AlwaysRefCounted, //
@@ -520,9 +527,15 @@ fn as_ref(&self) -> &device::Device<Ctx> {
 unsafe impl Send for I2cClient {}
 
 // SAFETY: `I2cClient` can be shared among threads because all methods of `I2cClient`
-// (i.e. `I2cClient<Normal>) are thread safe.
+// (i.e. `I2cClient<Normal>`) are thread safe.
 unsafe impl Sync for I2cClient {}
 
+// SAFETY: `I2cClient<Bound>` exposes only thread-safe `&self` operations:
+// SMBus transfers serialize via the I2C core bus lock and read only immutable
+// client fields (`adapter`, `addr`, `flags`), and dereferencing to
+// `I2cClient<Normal>` or `AsRef<Device<Bound>>` inherits their `Sync` impls.
+unsafe impl Sync for I2cClient<device::Bound> {}
+
 /// The registration of an i2c client device.
 ///
 /// This type represents the registration of a [`struct i2c_client`]. When an instance of this
@@ -573,3 +586,231 @@ unsafe impl Send for Registration {}
 // SAFETY: `Registration` offers no interior mutability (no mutation through &self
 // and no mutable access is exposed)
 unsafe impl Sync for Registration {}
+
+/// I/O backend for SMBus register access via I2C.
+///
+/// This backend implements only [`FallibleIoCapable`] and not
+/// [`crate::io::IoCapable`], because I2C/SMBus transactions can fail
+/// regardless of address validity. The infallible [`crate::io::Io::read`],
+/// [`crate::io::Io::write`], and [`crate::io::Io::update`] methods are
+/// therefore unavailable for this backend.
+pub struct I2cBackend;
+
+/// An SMBus view associated with a bound I2C client.
+///
+/// The pointer encodes a command offset and is never dereferenced as
+/// memory. Its type and, for dynamically sized targets, metadata describe
+/// the extent of the view.
+///
+/// # Invariants
+///
+/// The view is derived from the client's SMBus command region.
+/// Projections preserve the bounds of the source view.
+/// `client` remains valid and bound for the lifetime of the view.
+pub struct I2cView<'a, T: ?Sized> {
+    client: &'a I2cClient<device::Bound>,
+    ptr: *mut T,
+}
+
+impl<T: ?Sized> Copy for I2cView<'_, T> {}
+
+impl<T: ?Sized> Clone for I2cView<'_, T> {
+    #[inline]
+    fn clone(&self) -> Self {
+        *self
+    }
+}
+
+impl IoBackend for I2cBackend {
+    type View<'a, T: ?Sized + KnownSize> = I2cView<'a, T>;
+
+    #[inline]
+    fn as_ptr<'a, T: ?Sized + KnownSize>(view: Self::View<'a, T>) -> *mut T {
+        view.ptr
+    }
+
+    #[inline]
+    unsafe fn project_view<'a, T: ?Sized + KnownSize, U: ?Sized + KnownSize>(
+        view: Self::View<'a, T>,
+        ptr: *mut U,
+    ) -> Self::View<'a, U> {
+        // INVARIANT: Per safety requirement.
+        I2cView {
+            client: view.client,
+            ptr,
+        }
+    }
+}
+
+impl FallibleIoCapable<u8> for I2cBackend {
+    #[inline]
+    fn io_try_read<'a>(view: I2cView<'a, u8>) -> Result<u8> {
+        // By `I2cView`'s invariant, `addr() + 1 <= 256`, so `addr()` is at most
+        // 255 and the `as u8` cast is lossless.
+        let reg = Self::as_ptr(view).addr() as u8;
+        view.client.smbus_read_byte(reg)
+    }
+
+    #[inline]
+    fn io_try_write<'a>(view: I2cView<'a, u8>, value: u8) -> Result {
+        // By `I2cView`'s invariant, `addr() + 1 <= 256`, so `addr()` is at most
+        // 255 and the `as u8` cast is lossless.
+        let reg = Self::as_ptr(view).addr() as u8;
+        view.client.smbus_write_byte(reg, value)
+    }
+}
+
+/// The `Region<256>` view is byte-addressed. Consequently, its generic
+/// 16-bit operations reject odd command bytes and command byte `0xFF`.
+/// Devices whose command bytes each select an independent 16-bit register
+/// should use [`I2cClient::smbus_read_word`] or
+/// [`I2cClient::smbus_read_word_swapped`] directly.
+impl FallibleIoCapable<u16> for I2cBackend {
+    #[inline]
+    fn io_try_read<'a>(view: I2cView<'a, u16>) -> Result<u16> {
+        // By `I2cView`'s invariant, `addr() + 2 <= 256`, so `addr()` is at most
+        // 254 and the `as u8` cast is lossless.
+        let reg = Self::as_ptr(view).addr() as u8;
+        view.client.smbus_read_word(reg)
+    }
+
+    #[inline]
+    fn io_try_write<'a>(view: I2cView<'a, u16>, value: u16) -> Result {
+        // By `I2cView`'s invariant, `addr() + 2 <= 256`, so `addr()` is at most
+        // 254 and the `as u8` cast is lossless.
+        let reg = Self::as_ptr(view).addr() as u8;
+        view.client.smbus_write_word(reg, value)
+    }
+}
+
+impl<'a, T: ?Sized + KnownSize> IoBase<'a> for I2cView<'a, T> {
+    type Backend = I2cBackend;
+    type Target = T;
+
+    #[inline]
+    fn as_view(self) -> I2cView<'a, T> {
+        self
+    }
+}
+
+// SAFETY: The bound client borrow remains valid when the view is moved
+// between threads. The view exposes only SMBus transactions, which use
+// the I2C core's bus locking, and pointer projections that never
+// dereference the encoded address as memory. `T: Sync` preserves the
+// shared-view restriction.
+unsafe impl<T: ?Sized + Sync> Send for I2cView<'_, T> {}
+
+// SAFETY: Sharing a view permits concurrent SMBus transactions, which
+// use the I2C core's bus locking. The bound client remains valid for
+// the view's lifetime, and the encoded pointer is never dereferenced
+// as memory. `T: Sync` preserves the shared-view restriction.
+unsafe impl<T: ?Sized + Sync> Sync for I2cView<'_, T> {}
+
+impl I2cClient<device::Bound> {
+    /// Returns an I/O handle for SMBus register access on this I2C client.
+    ///
+    /// The returned handle provides fallible read and write methods for the
+    /// SMBus command byte range (`0x00..=0xFF`). A command byte is a data byte which
+    /// often selects a register on the device. The 7-bit device address is handled
+    /// separately by the I2C core.
+    ///
+    /// [`crate::io::Io::try_read16`] and
+    /// [`crate::io::Io::try_write16`] on the returned handle reject
+    /// odd offsets because the [`Region`]-based bounds check requires
+    /// `offset % 2 == 0`. This model does not cover every SMBus register layout,
+    /// including layouts where auto-increment or auto-decrement results in command
+    /// bytes that appear unaligned. Use [`Self::smbus_read_word`] or
+    /// [`Self::smbus_read_word_swapped`] for word access at an odd command byte.
+    #[inline]
+    pub fn smbus_io(&self) -> I2cView<'_, Region<256>> {
+        // INVARIANT: The view borrows this bound client and covers the 256-byte
+        // SMBus command region.
+        //
+        // The provenance-free pointer encodes a command offset rather than a
+        // memory address. Its initial address is zero, and the region metadata
+        // supplies the length used for bounds checks. Projections select command
+        // offsets; SMBus accessors extract those offsets without dereferencing
+        // the pointer.
+        I2cView {
+            client: self,
+            ptr: Region::<256>::ptr_from_raw_parts_mut(core::ptr::without_provenance_mut(0), 256),
+        }
+    }
+
+    #[inline]
+    fn smbus_read_byte(&self, reg: u8) -> Result<u8> {
+        // SAFETY: `self.as_raw()` returns a valid `*mut struct i2c_client`
+        // pointer as guaranteed by the type invariant of `I2cClient`.
+        // `i2c_smbus_read_byte_data` accepts any u8 command byte.
+        let ret = unsafe { bindings::i2c_smbus_read_byte_data(self.as_raw(), reg) };
+        to_result(ret)?;
+        Ok(ret as u8)
+    }
+
+    #[inline]
+    fn smbus_write_byte(&self, reg: u8, value: u8) -> Result {
+        // SAFETY: `self.as_raw()` returns a valid `*mut struct i2c_client`
+        // pointer as guaranteed by the type invariant of `I2cClient`.
+        // `i2c_smbus_write_byte_data` accepts any u8 command byte and value.
+        let ret = unsafe { bindings::i2c_smbus_write_byte_data(self.as_raw(), reg, value) };
+        to_result(ret)
+    }
+
+    /// Reads the 16-bit SMBus word value returned for a command.
+    ///
+    /// Wraps `i2c_smbus_read_word_data`. The `reg` parameter is the SMBus
+    /// command byte (`0x00..=0xFF`), a data byte which often selects a register on
+    /// the device. SMBus transmits the low byte first.
+    ///
+    /// Use [`Self::smbus_read_word_swapped`] for devices that transmit the
+    /// high byte of a multi-byte value first.
+    ///
+    /// Returns `Err` if the bus transaction fails, for example because of a
+    /// NACK, arbitration loss, or timeout.
+    #[inline]
+    pub fn smbus_read_word(&self, reg: u8) -> Result<u16> {
+        // SAFETY: `self.as_raw()` returns a valid `*mut struct i2c_client`
+        // pointer as guaranteed by the type invariant of `I2cClient`.
+        // `i2c_smbus_read_word_data` is safe to call with any valid client
+        // pointer and any u8 command byte.
+        let ret = unsafe { bindings::i2c_smbus_read_word_data(self.as_raw(), reg) };
+        to_result(ret)?;
+        Ok(ret as u16)
+    }
+
+    #[inline]
+    fn smbus_write_word(&self, reg: u8, value: u16) -> Result {
+        // SAFETY: `self.as_raw()` returns a valid `*mut struct i2c_client`
+        // pointer as guaranteed by the type invariant of `I2cClient`.
+        // `i2c_smbus_write_word_data` accepts any u8 command byte and u16 value.
+        let ret = unsafe { bindings::i2c_smbus_write_word_data(self.as_raw(), reg, value) };
+        to_result(ret)
+    }
+
+    /// Reads a 16-bit word from an SMBus command and swaps its two bytes.
+    ///
+    /// Wraps `i2c_smbus_read_word_data` and applies [`u16::swap_bytes`] to the
+    /// result. The `reg` parameter is the SMBus command byte (`0x00..=0xFF`), a data
+    /// byte which often selects a register on the device.
+    ///
+    /// SMBus transmits the low byte first. This method swaps the returned bytes
+    /// for devices that transmit the high byte of a multi-byte value first.
+    ///
+    /// Returns `Err` if the bus transaction fails, for example because of a
+    /// NACK, arbitration loss, or timeout.
+    ///
+    /// # Examples
+    ///
+    /// ```no_run
+    /// use kernel::{device::Bound, i2c::I2cClient, prelude::*};
+    ///
+    /// # fn test(client: &I2cClient<Bound>) -> Result<u16> {
+    /// // Read a word from a device that transmits its high byte first.
+    /// client.smbus_read_word_swapped(0x0c)
+    /// # }
+    /// ```
+    #[inline]
+    pub fn smbus_read_word_swapped(&self, reg: u8) -> Result<u16> {
+        self.smbus_read_word(reg).map(u16::swap_bytes)
+    }
+}
-- 
2.50.0

