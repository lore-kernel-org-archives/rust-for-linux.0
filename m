Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433205;
	b=Rlolxe+sVGTmOObmwzUaYEnb9gUDtg4qfR1YPoh7OmDhK4OdVWVOI5zM0vbXbVxiU2Eu
	 iGyEA4yr0+tVq7mjYfdrrt8tTS0NUtw0P00QS/TLBKzRRmKgCHvxcL4dIcSsdVM81DgOv
	 mqrmQ5r3Ay04TbUTV3qZmBLJ3gIkhgo6sjlzTlRiL9R63dVbwuetyhWt6y0u+21Dailtu
	 IWXl7slNeZX1ZiT7G+eaQZW3XfjHBebXzaGQV2+FdfEtz6GQSuH0lY2vVQLwltsDP9aCE
	 XRmS//v/Nr3CHAuU8Pb2NfYbc3Z461ZfFUKU3+fw18nWv4rrcqhRDDfp8o7l0fT4+sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433205;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=GoSqRclEk9L975ouIwvgJe3R1NLyBGuuDgIXk3JlDg4=;
	b=s1hxJCDlmYdInIV3bAA/dwkrjMXBzOpp4NTZ/V+TT2NmyaWKOt2IrdML8nXp+lk46eZo
	 v/22Uu/JhfFEmP+rjVTq/OMGpQytoglVZocKStRDUVm9brcr8mQShw/0V/wCQF7r329PV
	 SgEfFmWAQX2FJVWc+75jyjTw0Z9hSUEp/3HD6Wre4VYR2E0E6G7zXzi6q5pNwIAQ68ikn
	 OMbD3L0SHEX4FTZ9RJR7uE9IYKTsagjK6j9CPz6qQlDLVKNH4mPK26TAqa/mbYTzAkdbD
	 fuXXDB3xm+0zshAqOY4P/RXeLDp2N8tY6R9Kq3gp8gWu8zhsQXeL7RszPbJ05+ynlvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKcPuTLT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBEE606A326;
	Wed, 16 Dec 2026 15:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKcPuTLT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11A401F01566;
	Wed, 16 Dec 2026 15:00:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433205;
	bh=GoSqRclEk9L975ouIwvgJe3R1NLyBGuuDgIXk3JlDg4=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=lKcPuTLTv9JIFBGfdBTaxGAQYdAkzMEzQunRH2ojRz1ZhU0c7N8QyA7k7jeDNxUat
	 LkBht+EoiP7PNc5TylLbFrtkJgWlc62MI4Jldp2vgrwzDvNg6eNunUk5HoOCo1YNFe
	 NmEQymHeXFXgpjqCnhpFfLIMcOSwmYC/uOL8okx9q8/3Rlz7cfPa5aVHBJt5YPcte1
	 nh/Rns3QX9s408aKKmRzsUt2newzsr1DuWWxlcfcbAAMb6Yb5wud+s4+Ji8hpYJVbD
	 I09vIENjmnn0Oi38aSJ/xOxFGMGSexbhZAKmOOfJKhbVk86Ak9rxSExUKex3gWoGIB
	 PvK7JYs00uXeg==
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 15:59:59 +0100
Message-Id: <DNM8W4HR1LD5.2ZMJL2C7XTJGH@kernel.org>
Subject: Re: [PATCH 6/7] rust: drm: add bridge producer abstractions
Cc: "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>,
 "Gary Guo" <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>,
 "Trevor Gross" <tmgross@umich.edu>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, "Rob Herring" <robh@kernel.org>, "Saravana Kannan"
 <saravanak@kernel.org>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "Igor Korotin" <igor.korotin@linux.dev>,
 <rust-for-linux@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <luca.ceresoli@bootlin.com>
To: "Albert Esteve" <aesteve@redhat.com>, "Maxime Ripard"
 <mripard@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
 <20261216-drm_bridge_bindings-v1-6-6d6239c260c0@redhat.com>
 <ayJZZTkXJJR-2kD1@houat>
In-Reply-To: <ayJZZTkXJJR-2kD1@houat>

On Wed Dec 16, 2026 at 10:55 AM CET, Maxime Ripard wrote:
>>  impl Bridge {
>> +    /// Allocates and initialises a new bridge, together with its drive=
r
>> +    /// data.
>> +    ///
>> +    /// The bridge is allocated with `devm_drm_bridge_alloc()` semantic=
s: the
>> +    /// initial reference count is dropped when `dev` is unbound, and `=
T` is
>> +    /// dropped at that point too. Use [`Registration::register`] to ad=
d the
>> +    /// bridge to the global bridge registry.
>> +    pub fn new<T: BridgeFuncs>(dev: &Device, data: T, type_: ConnectorT=
ype) -> Result<ARef<Self>> {
>> +        // SAFETY: `dev` is valid by its type invariants;
>> +        // `BridgeFuncsVTable::build()` returns a valid, static
>> +        // `drm_bridge_funcs` pointer.
>> +        let container =3D from_err_ptr(unsafe {
>> +            bindings::__devm_drm_bridge_alloc(
>> +                dev.as_raw(),
>> +                core::mem::size_of::<BridgeContainer<T>>(),
>> +                offset_of!(BridgeContainer<T>, bridge),
>> +                BridgeFuncsVTable::<T>::build(),
>> +            )
>> +        })? as *mut BridgeContainer<T>;
>> +
>> +        // SAFETY: `container` is a valid pointer to the block allocate=
d by
>> +        // `__devm_drm_bridge_alloc`, whose `data` field has not been
>> +        // initialised yet.
>> +        unsafe {
>> +            core::ptr::write(
>> +                core::ptr::addr_of_mut!((*container).data),
>> +                ManuallyDrop::new(data),
>> +            );
>> +        };
>> +
>> +        // SAFETY:
>> +        // - `dev.as_raw()` is a pointer to a valid and bound device.
>> +        // - `container.cast()` is a valid pointer to the initialised
>> +        //   `BridgeContainer<T>`.
>> +        to_result(unsafe {
>> +            // `devm_add_action_or_reset` calls `drop_bridge_data` on f=
ailure,
>> +            // so `data` is dropped even if this registration fails.
>> +            // Registering after `__devm_drm_bridge_alloc` ensures devr=
es LIFO
>> +            // order: `drop_bridge_data` runs before the initial bridge
>> +            // reference is dropped, and thus before the container is f=
reed.
>> +            bindings::devm_add_action_or_reset(
>> +                dev.as_raw(),
>> +                Some(drop_bridge_data::<T>),
>> +                container.cast(),
>> +            )
>> +        })?;
>
> I don't think that's correct. In their data, bridges might have two
> different types of data: the ones used related to their underlying
> device (clock, interrupts, etc.), and the ones to make the DRM driver
> work (things like mutexes, workqueues, timers, connectors possibly,
> etc.)
>
> The two kinds have different lifetimes. The device ones indeed need to
> be dropped when the device goes away and their access gated by
> drm_bridge_enter()/_exit(). But all the "framework" ones need to remain
> there and be dropped only when the last refcount to the bridge is
> dropped.

Yes, there's two lifetimes that need to be decoupled. The lifetime of the c=
ore
data structure and the lifetime of the associated private data of the drive=
r.

The core code should take care of this by synchronizing core callbacks that
provide access to the associated driver's private data, such that they can'=
t
reach the driver anymore after the bridge is removed.

As Maxime mentions, drm_bridge_{enter,exit}() and drm_bridge_unplug() shoul=
d be
used for this. Currently, the C code leaves this synchronization to individ=
ual
drivers, but eventually it should be done by the subsystem, as this is a co=
re
lifetime constraint of the kernel's driver model.

In terms of implementation details, please have a look at how the driver mo=
del
is implemented in Rust. I.e. we use Rust's native lifetime and ownership mo=
del
to represent the corresponding constraints given by the driver mode.

The implementation of the drm::Registration [1] should provide a good refer=
ence
for that. I also recommend my Kernel Recipes talk [2] from this year, where=
 I
also talk about how this compares to the options we have in C to express th=
is,
and the follow-up from LPC [3].

(Sorry for having to reference talks, I'm also working on a document to
summarize everything; I hope to get to it when things cool down a bit towar=
ds
the end of the year.)

Thanks,
Danilo

[1] https://rust.docs.kernel.org/kernel/drm/driver/struct.Registration.html
[2] https://kernel-recipes.org/en/2026/schedule/enforcing-device-driver-lif=
ecycle-rules-at-compile-time/
[3] https://youtu.be/3A2vGbc_rxs?t=3D672
