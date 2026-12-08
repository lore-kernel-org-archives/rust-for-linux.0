Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746264;
	b=IiHNYQtEXhtcr9r5now0SOZmJHh1k5QnNbvJHg7Fr8Q6mS7ffE8qw4W13GhLHeOhi4yX
	 yfzQhukfBg+Y3CHsb8kqsUSvFVj4/jD2ZmMPumRT8dwgE8HV1ssO8WB3Zy2dpfXfqJBAp
	 aqe77vYMBVkNSj9YqmqWFy3iwpLIJzzCbqccy2L3bjyd9W3j0UjZkmxzrv14FAYjZvwKZ
	 ugLMkwdV70PU16TkjXuk9hyCJ53oeFH6JbvCNO84Tv21s2LNKIOGIyBSj4BTN47HPSV/X
	 Ui9rwgCrEQuMyHIHLFUj7cDlvg5xBr+I+ZtYuD9oBnvtgc2wltb1wc98G2YccxFMtAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TxfC1v5XFEw+oAflK/dInKXS79ZZWNb1T8GX1x/Xmvs=;
	b=tIQdPVScD1wkLuZu/isr55hZhOQqCbmJ0uJGgi5yBA53Lcs2rtCc+RUvrMkHhW4Yp7WI
	 f3+vBABSRuZx95DKGJNGq0x3DBnTVUb4PYOZKf2U12UZCp1WylHejr2yMjsI5TWlJGMwm
	 mI5K0XLmqYH1nJxdm7aoM4003j+HFIlVnJjnPhb4BXO1hb0eQElstd5W+GQGkEcrdYd0V
	 Fy9Hsz9jQvhSXVDfq9Tto7pEXuVa3V9HP4ra6TQcSRB1HIiz8wrMIhubZTzgcuAvP5x20
	 wZas0iPXM9J5h33KbPVJNyXR0VfCfsb4ggEWmtgBqzFBx8YF6l+FTjgDOXYTqCk94yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OzTSokoR;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A26606A32D
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 16:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34A26606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OzTSokoR
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so115253eec.0
        for <rust-for-linux@vger.kernel.org>; Tue, 08 Dec 2026 08:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746263; x=1797351063; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TxfC1v5XFEw+oAflK/dInKXS79ZZWNb1T8GX1x/Xmvs=;
        b=OzTSokoRtyvZccozqOGmSNB8pmteeVPGZ95KkTBJbrZeGFKapisvyNv8UiFjvXEnX5
         kRBfz59K4qwALLlv39sm7UM3yBPbkiJ9gF99BTlbOz0rlAPRyNskUAuDjgRIktw3Z0KG
         sNGfPhy1wCLcPla4KZI7i/qFke447QFejLST+dS6uGDJwOnFMw+MHymem/xHSp4ag/Mc
         WYedNft46wl77dqFSjeWZk6F+facK9oODCygasG106tVHAclyYjDi6ihdt5BXYe3osz6
         vz/2hHGKn+8F8XjXWI0WWdZsIjOSmrzu7XOa/25aVVtuLeTdNkUcG0ote7fM78qZzOlg
         l+cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746263; x=1797351063;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TxfC1v5XFEw+oAflK/dInKXS79ZZWNb1T8GX1x/Xmvs=;
        b=TZZheNjkmViswUdXriTgamJP44SptE02O4V3Dgs6SWvltVXmDoIRrLHFKOD7Lb8Zfy
         ErIVqrOPSI7ME0HTgtc33ktxhEoRom1DJxbITOGhVpeWNxeToUS4uK0fI9scG8d7oOZE
         tji8U53VshO8i64dRX9UARPQX9IDxvVi1HXuqoUdVyjgMU/LBSrOInKs59pVfhD1UdYc
         gO6MdyjK0yfv2nVHiD7Tn9ui2+lFAXRHLjLpYfV/97T6MGNWGEGDa7tIEQ0ApJhYp8Po
         VfIe6DT7mLKbNC53MGB6vy2cHUmDAxqI5CAUgIyAYY845aaIeYolmkVmB5ca0+WAAb/K
         9VrA==
X-Forwarded-Encrypted: i=1; AL+hErGOIeuA84ZwGCEOaC3mXmlV2UsFYq5xMdjUWzqP6AVcV95I+x2IVfl3cHtFa7d+9Aq2tQn56vXSEdwsyWi+ew==@vger.kernel.org
X-Gm-Message-State: AB4q+uFOrhuN5rU8ey1vkVs/Kfepac4HDsBhk1Qv6ZHqtjOFNf522xo4
	qxgEl3XDMjXvxggUvEfAad6w2/98LvcLri0bHVBhVSAcIf+R2zT3Xtg=
X-Gm-Gg: AZFdTZeZMl4syTEV1ZrI5bnrLUZiBvYyiUVhRaWUCA1mBH9WlMORSElXb+dnb9sFsxP
	P/sDpOaRrORsTfWcXYAbAM8tu+rSWdN25dDRN+GGuBXhxldmt0HGSrDj/0nw1o8mQ5+17Mjv79b
	01p38D+4DI8MgTxDceX8n5ik8CLDo8MlCSBeKE3n41N6R8KTdLX60w/F+xCA7QCEXY9C4Fb/kpY
	5sSzMzE3UkUEJBQhMJTiPx2JmLNu/qeAXG/J+mf8H+KMvY1Gky/iKldFJF4/F3M3ddItLAbLUcu
	kLo2RUnLWpgzioBXKM3sRITf7ydQ32AElDrfM/0eKDSnSxTmo7Yh0oHcukhHufwWFuY1hqzDpdq
	RLR2PfZpriV+p6bUDNH0MjgQFUbT9VdRbntaZZG963NH0Z1iaDgKIN1xS1cOBRib2to5FPna3Nt
	1h3HZNd21NaAnyFZ5uEDlaNqe3reVqB0KkCIVqLAVYyBbOjB+gfmTmUGZMvYovuM6KmL1CwnIG5
	reiB4foMBzeqn04Bez6wJoplhoFAy92D82/6q+Tr2a3iJ2knO7upRMZrwgD/ZViyWtPW5RZkfsC
	l7Qvt2EXE95HHQA/Rxa6L6fqg1fATvxMdNjC7XqS3KEQgd85e07hkEYlF8NC7rAjwRJj5/KrC+I
	JLRHjDUp5bjkxwlfKsERuhaZOTwCDs+4zysjN/ukT
X-Received: by 2002:a05:693c:415a:20b0:386:a0cc:b97d with SMTP id 5a478bee46e88-389bc2085famr48059eec.4.1796746263054;
        Tue, 08 Dec 2026 08:11:03 -0800 (PST)
Received: from localhost.localdomain ([186.158.238.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm56757916eec.4.2026.12.08.08.10.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:11:02 -0800 (PST)
From: =?UTF-8?q?Nicol=C3=A1s=20Antinori?= <nico.antinori.7@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: =?UTF-8?q?Nicol=C3=A1s=20Antinori?= <nico.antinori.7@gmail.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Benno Lossin <lossin@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Tamir Duberstein <tamird@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	k@chaosmail.tech,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: [RFC PATCH 1/2] rust: platform: add device registration abstraction
Date: Tue,  8 Dec 2026 13:09:23 -0300
Message-ID: <8337ed03fe779a6a17d170416b1b4331aac8cc99.1796745115.git.nico.antinori.7@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796745115.git.nico.antinori.7@gmail.com>
References: <cover.1796745115.git.nico.antinori.7@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a Rust abstraction for `platform_device_register_full()`, allowing
to register platform devices from Rust.

The device hierarchy is encoded in the type system, so mistakes such as
registering a child without a parent are not possible.

Signed-off-by: Nicolás Antinori <nico.antinori.7@gmail.com>
---
 rust/kernel/platform.rs | 198 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 196 insertions(+), 2 deletions(-)

diff --git a/rust/kernel/platform.rs b/rust/kernel/platform.rs
index ac0a012ae1bb..ffda0a207f50 100644
--- a/rust/kernel/platform.rs
+++ b/rust/kernel/platform.rs
@@ -7,13 +7,15 @@
 use crate::{
     acpi,
     bindings,
-    container_of,
+    container_of, //
     device::{
         self,
+        property::FwNode,
         Bound, //
     },
     driver,
     error::{
+        from_err_ptr,
         from_result,
         to_result, //
     },
@@ -33,9 +35,13 @@

 use core::{
     marker::PhantomData,
-    mem::offset_of,
+    mem::{
+        self,
+        offset_of, //
+    },
     ptr::{
         addr_of_mut,
+        from_ref,
         NonNull, //
     },
 };
@@ -587,3 +593,191 @@ unsafe impl Sync for Device {}
 // SAFETY: Same as `Device<Normal>` -- the underlying `struct platform_device` is the same;
 // `Bound` is a zero-sized type-state marker that does not affect thread safety.
 unsafe impl Sync for Device<device::Bound> {}
+
+mod private {
+    use crate::device;
+
+    pub trait Sealed {}
+    impl Sealed for super::Root {}
+    impl<Ctx: device::DeviceContext> Sealed for super::Child<'_, Ctx> {}
+}
+
+/// Trait to indicate if the device that will be registered with [`PlatformDeviceInfo`] is a child
+/// of another device.
+///
+/// The `struct platform_device_info` contains a `parent` field that points to the parent device of
+/// the platform device to be registered.
+pub trait DeviceHierarchy: private::Sealed {
+    /// Platform device parent device.
+    type Parent;
+}
+
+/// The [`Root`] device hierarchy is used to represent a platform device information with no
+/// parent device.
+pub struct Root;
+impl DeviceHierarchy for Root {
+    type Parent = ();
+}
+
+/// The [`Child`] device hierarchy is used to represent a platform device with a parent device.
+pub struct Child<'a, Ctx: device::DeviceContext>(PhantomData<&'a Ctx>);
+impl<'a, Ctx: device::DeviceContext> DeviceHierarchy for Child<'a, Ctx> {
+    type Parent = &'a device::Device<Ctx>;
+}
+
+/// Enum representation of platform device instance ID.
+pub enum PlatformDeviceId {
+    /// Use this variant if there is only one instance of the device.
+    None,
+    /// Use this variant to let the kernel automatically assign a unique instance ID.
+    Auto,
+    /// Use this variant to assign a custom ID.
+    Custom(i32),
+}
+
+impl PlatformDeviceId {
+    /// Gets the numerical representation of the ID.
+    pub fn id(&self) -> i32 {
+        match self {
+            Self::None => bindings::PLATFORM_DEVID_NONE,
+            Self::Auto => bindings::PLATFORM_DEVID_AUTO,
+            Self::Custom(id) => *id,
+        }
+    }
+}
+
+/// Abstraction for the platform device info structure ([`struct platform_device_info`]).
+///
+/// In the C API, the `struct platform_device_info` is used to hold information needed to create
+/// and register a platform device using `platform_device_register_full()`.
+pub struct PlatformDeviceInfo<'a, H: DeviceHierarchy = Root> {
+    device_info: bindings::platform_device_info,
+    _p: PhantomData<&'a FwNode>,
+    _parent: H::Parent,
+}
+
+impl<'a, T: DeviceHierarchy> PlatformDeviceInfo<'a, T> {
+    /// Sets device-specific data for this platform device.
+    pub fn set_data<D: Copy + 'static>(mut self, data: &'a D) -> Self {
+        self.device_info.data = from_ref(data).cast();
+        self.device_info.size_data = mem::size_of::<D>();
+        self
+    }
+
+    /// Sets the firmware node associated with the device.
+    pub fn set_fwnode(mut self, fwnode: &'a FwNode) -> Self {
+        let fwnode_ptr: *mut bindings::fwnode_handle = from_ref(fwnode).cast_mut().cast();
+        self.device_info.fwnode = fwnode_ptr;
+        self
+    }
+}
+
+impl<'a> PlatformDeviceInfo<'a, Root> {
+    /// Creates a new [`PlatformDeviceInfo`] struct containing the minimum information needed for
+    /// the creation of a [`Root`] platform device.
+    pub fn new(name: &'a CStr, id: PlatformDeviceId) -> PlatformDeviceInfo<'a, Root> {
+        let mut platform_device_info: bindings::platform_device_info = pin_init::zeroed();
+        platform_device_info.name = name.as_char_ptr();
+        platform_device_info.id = id.id();
+
+        PlatformDeviceInfo {
+            device_info: platform_device_info,
+            _parent: (),
+            _p: PhantomData,
+        }
+    }
+}
+
+impl<'a, 'b, Ctx: device::DeviceContext> PlatformDeviceInfo<'a, Child<'b, Ctx>> {
+    /// Creates a new [`PlatformDeviceInfo`] struct containing the minimum information needed for
+    /// the creation of a [`Child`] platform device.
+    pub fn new(
+        name: &'a CStr,
+        id: PlatformDeviceId,
+        parent: &'b device::Device<Ctx>,
+    ) -> PlatformDeviceInfo<'a, Child<'b, Ctx>> {
+        let mut platform_device_info: bindings::platform_device_info = pin_init::zeroed();
+        platform_device_info.name = name.as_char_ptr();
+        platform_device_info.id = id.id();
+        platform_device_info.parent = parent.as_raw();
+
+        PlatformDeviceInfo {
+            device_info: platform_device_info,
+            _parent: parent,
+            _p: PhantomData,
+        }
+    }
+}
+
+/// The registration of a platform device.
+///
+/// This type represents the registration of a [`struct platform_device`]. When an instance of this
+/// type is dropped, its respective platform device will be unregistered from the system.
+///
+/// To register the device, the `try_new_full` method can be used. This method will return a
+/// [`Registration`] struct.
+/// ```
+/// # use kernel::{
+/// #    device::Core,
+/// #    platform::{
+/// #        self,
+/// #        Child,
+/// #        PlatformDeviceId,
+/// #        PlatformDeviceInfo,
+/// #        Registration, //
+/// #    },
+/// # };
+/// struct ParentDriver {
+///     _children: KVec<platform::Registration>,
+/// }
+///
+/// impl platform::Driver for ParentDriver {
+///     type IdInfo = ();
+///     type Data<'bound> = Self;
+///
+///     fn probe<'bound>(
+///         pdev: &'bound platform::Device<Core<'_>>,
+///         _id_info: Option<&'bound Self::IdInfo>,
+///     ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
+///         let mut children = KVec::new();
+///         let info = PlatformDeviceInfo::<'_, Child<'_, _>>::new(
+///             c"child_subdevice",
+///             PlatformDeviceId::Auto,
+///             pdev.as_ref(),
+///         );
+///         children.push(Registration::try_new_full(info)?, GFP_KERNEL)?;
+///         Ok(ParentDriver { _children: children })
+///     }
+/// }
+/// ```
+#[repr(transparent)]
+pub struct Registration(NonNull<bindings::platform_device>);
+
+impl Registration {
+    /// Registers a platform device.
+    pub fn try_new_full<H: DeviceHierarchy>(pdev_info: PlatformDeviceInfo<'_, H>) -> Result<Self> {
+        // SAFETY: `pdev_info.device_info` is a fully initialized
+        // `bindings::platform_device_info` struct.
+        let pdev_ptr = from_err_ptr(unsafe {
+            bindings::platform_device_register_full(from_ref(&pdev_info.device_info))
+        })?;
+
+        Ok(Self(NonNull::new(pdev_ptr).ok_or(ENODEV)?))
+    }
+}
+
+impl Drop for Registration {
+    #[inline]
+    fn drop(&mut self) {
+        // SAFETY: `self.0` contains a valid pointer that comes from
+        // `platform_device_register_full` in the creation of the `Registration` struct instance.
+        unsafe { bindings::platform_device_unregister(self.0.as_ptr()) }
+    }
+}
+
+// SAFETY: A `Registration` of a `struct platform_device` can be released from any thread.
+unsafe impl Send for Registration {}
+
+// SAFETY: `Registration` offers no interior mutability (no mutation through &self
+// and no mutable access is exposed).
+unsafe impl Sync for Registration {}
--
2.47.3

