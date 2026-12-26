Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308355;
	b=fFlz4yWW/KkDxDX+f2Nr5qxwwGIBle06gUiHhYp91e6kYDMhCrLpATY6mXQVIvIsOJTe
	 Q8Z9gN4wAhqq1Mv5FE0wkIu4bi63ibal3a0q3vEre/GaQy6iTnhakNv9YaLGho33QfU3c
	 Hye6dLXGrqMnQIdiBmcL05M24KVo3tJ8YyTaapwamhYGBpIrSX15+TizYrbsSPDeiYc4J
	 DXR/E8MwofJZ1AQInQwzbwvpLYDt1kMEke8knvRWy4CXsomwZEQRVt/vjy46TCboHX6CR
	 o2xcXCahGvvmIOOVpY1alYjeBlag1FUnL6pbxgQI9J4H1u1hd9eeZ/UDxJr9Oo7UEoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IwyKy7tdNyE0rw/iQOja1L0ykCir/8eaK/GTudTtQgM=;
	b=N6GwoC0SkW8gAFjLlNaP/g0Zy0TWukupGoxbdY91eq9bSIVgaKio4m2JhJgNCgAmKgCZ
	 bzFRXCmB5+HP78h5pU1dEvNaTIIQKfBKYE1NnU0a0VClEEvITkM9Ck5QkGHFuZ2RvW8zq
	 /TDa23X8FPPGkJ8sBTF5mEXRpqquX/IjeTAn8nDdVlL/s8cbzBynTWQFIEto1O9z23vcH
	 RxIuwLIGhXl9LMYkesUw9dVHyEGVzFyzk/3/gTWAj/mb8KpwnuwUYU7A0uUjW6vKJZTNU
	 JsGey8M6d1ZKKsBIgmQr3uWM9xik1ZQsfVnxcx7tWbqyBwyrTpNuxMLNLrspkRE5jCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pce0+9s/";
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615DD606A333
	for <rust-for-linux@vger.kernel.org>; Sat, 26 Dec 2026 18:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 615DD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pce0+9s/
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-92651848f35so21524466d6.0
        for <rust-for-linux@vger.kernel.org>; Sat, 26 Dec 2026 10:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798308353; x=1798913153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IwyKy7tdNyE0rw/iQOja1L0ykCir/8eaK/GTudTtQgM=;
        b=pce0+9s/IJkg8MFwqy76Njlr2dcEbKJ4YXfdleVn8dzNZ2oNPMwWqFOOOSs0UBKbRk
         JhdZcX/HBI+YMg+gbmpemEOx3bczKjf9H/L9ExBoQHtLp1TRxL4NpXDe5jKrTcN1nCjj
         Oesk0R1zLgLFBi26yeBnkDgyQ50N/UHm7LsxmkKDnu749/zOye8d4J9srTROrXLX9X8C
         CBzNeOZ3i8lja7kFpQhf13Wjb0HBcav6WVgFtm8Iq1btBnq+g4kuxY4ODElAhNcmVHT9
         PpHED28a8Pgi7wYKayR0R0q0O63xtD6EnW8suqSkL3nmfD5j8XBMQJiZl5HHiXljUEqW
         f7Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308353; x=1798913153;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IwyKy7tdNyE0rw/iQOja1L0ykCir/8eaK/GTudTtQgM=;
        b=SFpCyI1zCM3/0KBtF+YMvvr1w+XTdLPHayLjSRCROMyk5WUnlGwBpovSnuJSKmt56B
         cbKH5/R5MLDgO8KdlYEJwzW4xnvE+H12gFprUncC6zRYc5VL/2zuaNYpxU0f/kRRaGUh
         KHMWDJG6Mo5aTBxK+FmokVdwsag/Df7pnVWucsRFXgZcHBVmIjtjXxa25ZW5mC0giv0F
         AZ0riSvUBB9d31jL/Roy/uQFlE0EnZ+tU90nmJAU4KCaDsVrhwB4BVF/MkcwEQ6TRUQP
         VB7CxaHYYZnKBT08kIGRkD+hdFMk3V1ujaXEc2+qOD9SvU2SG7oCVX58XzYOowZNTjjM
         NRtQ==
X-Forwarded-Encrypted: i=1; AL+hErHEfgQ0vdqoZ4+6vt+Ewyg1RVGn0B00hNubiTRQgFLxiyIVahuAdIOGJd5/P6m1GDt5jMcL4h1wPbEptIE7AA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGa25R7tVQ1WoggGgHGStWAhcDl1HyW2wnv1LwHZXBUzcYDswEY
	aAgpk+V4V1RsS6wYavlnNFOC7nimaxt61nX/idvJhzMWv0sqesXueP5r
X-Gm-Gg: AZFdTZeU8eMY4AN3lUHstbp4UI4/59NC7lWIJSZHKSeZ5BR9UdU+W2TB8QrDshZEDn3
	R6wqaqMQ2wa43aI3WoUZcL+yS8HIbmseQS5kCaJDHsupZXQXtUEWZLDPg/NiIy/oOAk7UMARiWU
	uzrQePNRy9NYhfmTgHM4Hw/wE3v0mnWMDKvRobfCLUoZlCZRdvw8DYV0Vg6Ogaf/CiBuKM6Sqav
	UzlgDATBbSQgnWB1FXW1Xfs0WwjEuxnwK6MCVhWMpdwd5hZCPp4PE7cUM3CPveRf57jJJK7xZ8g
	d0GqF01zHpC0Al/sxf1TSMx+Y63QSUShrhaUs+7jfyWmyHNJKlHuqxsmkiPrXFC/wZfyRpBgVBN
	V0dkrgL5nndgKJlFQZk1Te+AZ0e/5oXPfS6QmghXGpolhl7A0jXp+fg8GdjH62JreC1BkgpixKn
	1ldSz+kCcSTJkc/NA/LAQ+LQdes4VVhhpyUDRnpxNuKnsY0VDGL3wwQ89Kj+YkODMFFuUqCLV+X
	c0/9lG5SdEj9bUJ34a687veTFzB8NYpswvzjNtfnsGUW0L6lQNas0Q5dSi7dUpUWS4+iNkzzaUW
	wh1nbtJOpI1O4g5kJ/V3mVJsAKeC7u5SohMmfzjdkWrRumVMUZzy/L64FSmqEx3zoCrn6MWE
X-Received: by 2002:a05:6214:3201:b0:921:b8ca:a064 with SMTP id 6a1803df08f44-9249fe84831mr277938536d6.47.1798308353194;
        Sat, 26 Dec 2026 10:05:53 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92478e771dbsm184088376d6.14.2026.12.26.10.05.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:05:52 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	ojeda@kernel.org,
	dave.jiang@intel.com,
	jgg@ziepe.ca,
	saeedm@nvidia.com,
	zhiw@nvidia.com,
	m.wilczynski@samsung.com
Cc: david.m.ertman@intel.com,
	ira.weiny@kernel.org,
	leon@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	jic23@kernel.org,
	driver-core@lists.linux.dev,
	rust-for-linux@vger.kernel.org,
	linux-pwm@vger.kernel.org,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Subject: [PATCH] rust: device: fix parent device lifetime assumption
Date: Sat, 26 Dec 2026 13:03:15 -0500
Message-ID: <20261226180315.879739-1-georgeandrout13@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Device::parent() assumes that a device holds a reference to its
parent for its entire lifetime. However, device_del() drops this
reference without clearing the parent pointer, while the device
itself may remain alive.

This allows safe Rust code to access a freed parent device through
an ARef to an unregistered auxiliary device, resulting in a KASAN
use-after-free.

Replace Device::parent() with a raw pointer accessor and restrict
auxiliary::Device::parent() to the Bound device context, since a
bound auxiliary device is guaranteed to have a bound parent.

Adapt the PWM abstraction accordingly and introduce is_child_of(),
as suggested in [1], to allow fwctl to compare parent pointers
without creating unnecessary references.

Fixes: a4c9f71e3440 ("rust: device: implement Device::parent()")

[1] https://lore.kernel.org/DNMH4MMTL3GP.3I8DRY2DIWP24@kernel.org

Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
 rust/kernel/auxiliary.rs | 10 +---------
 rust/kernel/device.rs    | 36 +++++++++++++++++++++---------------
 rust/kernel/fwctl.rs     |  4 +---
 rust/kernel/pwm.rs       |  8 ++------
 4 files changed, 25 insertions(+), 33 deletions(-)

diff --git a/rust/kernel/auxiliary.rs b/rust/kernel/auxiliary.rs
index 9d3de109b381..901a06c55c30 100644
--- a/rust/kernel/auxiliary.rs
+++ b/rust/kernel/auxiliary.rs
@@ -265,10 +265,8 @@ pub fn id(&self) -> u32 {
 impl Device<device::Bound> {
     /// Returns a bound reference to the parent [`device::Device`].
     pub fn parent(&self) -> &device::Device<device::Bound> {
-        let parent = (**self).parent();
-
         // SAFETY: A bound auxiliary device always has a bound parent device.
-        unsafe { parent.as_bound() }
+        unsafe { device::Device::from_raw(self.as_ref().parent_raw()) }
     }
 
     /// Returns the stored registration data as a pinned reference.
@@ -360,12 +358,6 @@ pub fn registration_data<F: CovariantForLt + 'static>(&self) -> Result<Pin<&F::O
 }
 
 impl Device {
-    /// Returns a reference to the parent [`device::Device`].
-    pub fn parent(&self) -> &device::Device {
-        // SAFETY: A `struct auxiliary_device` always has a parent.
-        unsafe { self.as_ref().parent().unwrap_unchecked() }
-    }
-
     extern "C" fn release(dev: *mut bindings::device) {
         // SAFETY: By the type invariant `self.0.as_raw` is a pointer to the `struct device`
         // embedded in `struct auxiliary_device`.
diff --git a/rust/kernel/device.rs b/rust/kernel/device.rs
index 2291d85b6849..e688245c8dc3 100644
--- a/rust/kernel/device.rs
+++ b/rust/kernel/device.rs
@@ -266,23 +266,29 @@ pub(crate) fn as_raw(&self) -> *mut bindings::device {
         self.0.get()
     }
 
-    /// Returns a reference to the parent device, if any.
-    #[cfg_attr(not(CONFIG_AUXILIARY_BUS), expect(dead_code))]
-    pub(crate) fn parent(&self) -> Option<&Device> {
+    /// Returns a raw pointer to the parent device, if any.
+    ///
+    /// The pointer may be null or dangling.
+    #[cfg_attr(
+        not(any(
+            CONFIG_AUXILIARY_BUS,
+            CONFIG_RUST_FWCTL_ABSTRACTIONS,
+            CONFIG_RUST_PWM_ABSTRACTIONS
+        )),
+        expect(dead_code)
+    )]
+    pub(crate) fn parent_raw(&self) -> *mut bindings::device {
         // SAFETY:
         // - By the type invariant `self.as_raw()` is always valid.
-        // - The parent device is only ever set at device creation.
-        let parent = unsafe { (*self.as_raw()).parent };
-
-        if parent.is_null() {
-            None
-        } else {
-            // SAFETY:
-            // - Since `parent` is not NULL, it must be a valid pointer to a `struct device`.
-            // - `parent` is valid for the lifetime of `self`, since a `struct device` holds a
-            //   reference count of its parent.
-            Some(unsafe { Device::from_raw(parent) })
-        }
+        // - For the device types using this method, the parent pointer is not
+        //   modified after initialization.
+        unsafe { (*self.as_raw()).parent }
+    }
+
+    /// Returns whether the stored parent pointer matches `parent`.
+    #[cfg_attr(not(CONFIG_RUST_FWCTL_ABSTRACTIONS), expect(dead_code))]
+    pub(crate) fn is_child_of(&self, parent: &Device) -> bool {
+        core::ptr::eq(self.parent_raw(), parent.as_raw())
     }
 
     /// Convert a raw C `struct device` pointer to a `&'a Device`.
diff --git a/rust/kernel/fwctl.rs b/rust/kernel/fwctl.rs
index b7778e4d5ee0..e3a075f078b1 100644
--- a/rust/kernel/fwctl.rs
+++ b/rust/kernel/fwctl.rs
@@ -314,9 +314,7 @@ pub unsafe fn new(
         dev: &Device<T>,
         reg_data: impl PinInit<T::RegistrationData<'a>, Error>,
     ) -> Result<Self> {
-        let actual_parent = dev.as_ref().parent().ok_or(EINVAL)?;
-        let parent_device: &device::Device = parent;
-        if !core::ptr::eq(actual_parent, parent_device) {
+        if !dev.as_ref().is_child_of(parent) {
             return Err(EINVAL);
         }
 
diff --git a/rust/kernel/pwm.rs b/rust/kernel/pwm.rs
index 8aa47304bec3..2be6f47248cc 100644
--- a/rust/kernel/pwm.rs
+++ b/rust/kernel/pwm.rs
@@ -568,12 +568,8 @@ pub fn drvdata(&self) -> &T {
     /// The caller must guarantee that the parent device exists and is bound.
     /// This is guaranteed by the PWM core during `PwmOps` callbacks.
     unsafe fn bound_parent_device(&self) -> &device::Device<Bound> {
-        // SAFETY: Per the function's safety contract, the parent device exists.
-        let parent = unsafe { self.device().parent().unwrap_unchecked() };
-
-        // SAFETY: Per the function's safety contract, the parent device is bound.
-        // This is guaranteed by the PWM core during `PwmOps` callbacks.
-        unsafe { parent.as_bound() }
+        // SAFETY: Per the function's safety contract, the parent device exists and is bound.
+        unsafe { device::Device::from_raw(self.device().parent_raw()) }
     }
 
     /// Allocates and wraps a PWM chip using `bindings::pwmchip_alloc`.
-- 
2.47.3

