Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426935;
	b=nv2OGoKszHjSRcZmQxcvlMlSS2xrd+4yC7AEM04yZ+wD0yC2kfcmKlkT75bSoiqyPZEj
	 kRa0+kuZ6jLIPdxswD5nV5wJewCznZ+MNcHiXvIdy8R2AZOTwztU7L+wy3SGsw1mNnJnQ
	 QOVAzg4HnKLAY3YAyipDmCQk8bEVSnzh/BP8HqbdVc7BsFiWYjSF99/ZDOAv4egpjOAwn
	 nxPKgOw/PiINbJKaKPEkCwG35PBxeD1NBU/ziLBmzkAvgxYcgp6FdSGFtC3CaB8klOGKD
	 xTb9sv9GifGwfRSBoHKyd45u2j0uje0L3isakW/aSTac0K6sRkQQf1iQdjxm4VYrvig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426935;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WHRJsdKUTdqp/ZYM5+BKR3izehMk61joSljXbjK0EkU=;
	b=qryGqaMbiw9/t3Rv+IKczjmIa52DLEJSe/TyxypINidqqIWCMuZB9r8478+kv38ZDs2E
	 HGMOaGMKdpddvZzsEDz6LkbHK8J9ctCoZIzx3xdiHj822w4rHmfuykEQo0UsXGtZY30Q5
	 DDvzFzDTE+KJU83vQkCbO/4Y+UXcFMIBMe2WujpdwVRaRwmD+NMPTKBdzkARucdgD1YzC
	 5uTAq9rJS3F7HB0Y0M5dLrUEluEPGE/uLzxfGsJBIpHfBUtzIhCjQHyQuuc/yelP6s/ea
	 nXVaiCxGykrv/8gK4BS6hFvJD/fWVmxV2ZSlg8DVxhQtvcxE6YDaykWTFrtven/fuZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWCxBzBN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDAB6606A31D;
	Wed, 16 Dec 2026 13:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWCxBzBN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CFEC1F01567;
	Wed, 16 Dec 2026 13:15:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426934;
	bh=WHRJsdKUTdqp/ZYM5+BKR3izehMk61joSljXbjK0EkU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=WWCxBzBNal3a33dBjZXTdb/QwaWzeQPcN9+6kdbn6QDAAITBgskDg2U7VxDDjpcYZ
	 NTk4Fa4qNcmb29CbwMjM9NCQBuB9NlxRUtc7dpWyjlb+eLvL/QtgDQjgaMBw7TfhcH
	 aK/6QW0KHJ7sGzQ15Aiw5WJN68o1cUlgRJWNPS20fivHrS7fw1FzzKk4dqHJJBpqxR
	 DAFTzmPvY9uXiW75tdCRJqK2wqdVkynqariMxEmkQGIySL4cmKg+VfA1lgQqJeAyQ5
	 4AMTzvMUhglSYy7aefq9r4t909tEqz/0L4nHkDnUM9/adFBxWp8h4D84nyw6JSQ1zS
	 uQXn4aXWDTjaw==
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v6 4/5] rust: workqueue: add creation of workqueues
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Tejun Heo <tj@kernel.org>, Lai Jiangshan <jiangshanlai@gmail.com>, 
 Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Philipp Stanner <phasta@kernel.org>, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 driver-core@lists.linux.dev
In-Reply-To: <20261215-rust-workqueue-v6-4-9143688862d7@google.com>
References: <20261215-rust-workqueue-v6-0-9143688862d7@google.com>
 <20261215-rust-workqueue-v6-4-9143688862d7@google.com>
Date: Wed, 16 Dec 2026 14:12:39 +0100
Message-Id: <179742675993.1459736.16580568430297953761.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=7278; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=f0zPSs925AhMl0Pz4HKV/IGIL2iykALdxpsAn1Agr18=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrIo587skYiQqoRCfla7xRfbISjgVeEZMVCY/7O
 SwBJAbxoaKJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayKOfAAKCRD6UCkIqsW9
 0ExFD/4tCphCdMavEPEjzUiPoY0HDnou68WRxu0v+ECj60F/JTZSG67SvUwGvVhModMipgnk2db
 S7SZQPIZ5gzvlu1heAYMCpYb/rsB+2Hib3W/ZPncf3puVnkMW6bDG9vBfC482cr7WzTRmmHpsyx
 fDlsxz+nwieU7bTRApEtXz6+bDwQSZAxnEm9zb/R3sq9Zs3O2R1wOX8KKH12SGTT8hJH/oz6gXi
 XI5WVyAqpBPMbc1lcAMDTpRSK9N1k/0I5MnipjAO8TQGUvOdOxjhruMp3eYwMQ7Lqu3DGG8WoMb
 EJtFv2l9IZE3N6qs4B3nu6lNNqFaK4ZuBpBs0sDStcsADFQkg0NnPEbVM3EaZAgBekTfH9sYegC
 GT22qaHbFgReY3n6ry6HO2Q+K1cDO4rhlozSg0QWwX+sgBBArWOVW93gNRZJWyqPe/9WSB7FNSo
 UQLWKe1ziTU/OUC9ZphPwpgN3UdTeQU5F6AjKuhNR4vmywV42uzxEv5bbwH/vxmPbgi5xO/rYhQ
 xf86IKVXSM2czJTcxtvVm0DFA1qfpA6EIw7Yqv8jqdzLz4cvmwXy2ZunmnEE3ov13cIjp+UQaQv
 /W+0Rz1hyPXSHz+paESpmRauiEEC7TbhaQ7F3/CRJvdtTySvN5+MRSj6CPPZKjG93NP+m3KfjI6
 /pBK9a4h2WLKgjA==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

> Creating workqueues is needed by various GPU drivers. Not only does it
> give you better control over execution, it also allows devices to ensure
> that all tasks have exited before the device is unbound (or similar) by
> running the workqueue destructor.
> 
> Reviewed-by: Andreas Hindborg <a.hindborg@kernel.org>
> Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
> Reviewed-by: Gary Guo <gary@garyguo.net>
> Reviewed-by: Onur Özkan <work@onurozkan.dev>
> Co-developed-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> ---
>  rust/helpers/workqueue.c         |  14 ++
>  rust/kernel/workqueue/builder.rs | 371 +++++++++++++++++++++++++++++++++++++++
>  rust/kernel/workqueue/mod.rs     |  51 +++++-
>  3 files changed, 433 insertions(+), 3 deletions(-)
>
> diff --git a/rust/helpers/workqueue.c b/rust/helpers/workqueue.c
> index c8ac65a2aa06..8457e11d4834 100644
> --- a/rust/helpers/workqueue.c
> +++ b/rust/helpers/workqueue.c
> @@ -15,3 +15,17 @@ __rust_helper void rust_helper_init_work_with_key(struct work_struct *work,
>  	INIT_LIST_HEAD(&work->entry);
>  	work->func = func;
>  }
> +
> +__rust_helper
> +struct workqueue_struct *rust_helper_alloc_workqueue_str(unsigned int flags, int max_active,
> +							 const char *name)
> +{
> +	return alloc_workqueue("%s", flags, max_active, name);
> +}
> +
> +__rust_helper
> +struct workqueue_struct *rust_helper_alloc_workqueue_fmt(unsigned int flags, int max_active,
> +							 const void *fmt_args)
> +{
> +	return alloc_workqueue("%pA", flags, max_active, fmt_args);
> +}
> diff --git a/rust/kernel/workqueue/builder.rs b/rust/kernel/workqueue/builder.rs
> new file mode 100644
> index 000000000000..71865f2b58f7
> --- /dev/null
> +++ b/rust/kernel/workqueue/builder.rs
> @@ -0,0 +1,371 @@
> +// SPDX-License-Identifier: GPL-2.0
> +
> +//! Workqueue builders.
> +
> +use kernel::{
> +    alloc::AllocError,
> +    prelude::*,
> +    workqueue::{
> +        OwnedQueue, //
> +        Queue,
> +    }, //
> +};
> +
> +use core::{
> +    marker::PhantomData,
> +    ptr::{
> +        self,
> +        NonNull, //
> +    },
> +};
> +
> +/// Workqueue builder.
> +///
> +/// A valid combination of workqueue flags contains one of the base flags (`WQ_UNBOUND`, `WQ_BH`,
> +/// or `WQ_PERCPU`) and a combination of modifier flags that are compatible with the selected base
> +/// flag.
> +///
> +/// For details, please refer to `Documentation/core-api/workqueue.rst`.
> +pub struct Builder<Kind> {
> +    flags: bindings::wq_flags,
> +    max_active: i32,
> +    _kind: PhantomData<Kind>,
> +}
> +
> +pub enum TypeUnbound {}
> +pub enum TypePercpu {}
> +pub enum TypePowerEfficient {}
> +pub enum TypeBH {}
> +pub enum TypeOrdered {}

The marker types, and the marker traits `TypeThreaded`, `TypePercpuPool` and
`TypeNormal` further down, live in the private module `builder`, and only
`Builder` is re-exported from workqueue/mod.rs. They are reachable through
the return types of `Queue::new_*`, but users cannot name them. A driver
can therefore not write `fn my_builder() -> Builder<TypeUnbound>` or a
helper generic over `Kind: TypeNormal`, and rustdoc will not render the
bounds on the impl blocks as links. Consider making the module `pub mod
builder` (or re-exporting the types and traits) and adding doc comments to
the enums.

> [ ... 91 lines skipped ... ]
> +    /// Build a workqueue that executes in bottom-half (softirq) context.
> +    ///
> +    /// # Examples
> +    ///
> +    /// ```
> +    /// use kernel::workqueue::Queue;
> +    ///
> +    /// let wq = Queue::new_bh().build(c"my-wq")?;
> +    /// wq.try_spawn(GFP_KERNEL, || pr_info!("Hello from BH wq\n"))?;
> +    /// # Ok::<(), Error>(())
> +    /// ```
> +    #[inline]
> +    #[doc(alias = "WQ_BH")]
> +    pub fn new_bh() -> Builder<TypeBH> {
> +        Builder {
> +            flags: bindings::wq_flags_WQ_PERCPU | bindings::wq_flags_WQ_BH,

Should docs state that items queued on this workqueue are also tied to the cpu?
I assume that is what the flag does?

> +            max_active: 0,
> +            _kind: PhantomData,
> +        }
> +    }
> +}
> +
> +/// Options that may be used with all workqueue types.
> +impl<Kind> Builder<Kind> {
> +    /// Mark this workqueue high priority.
> +    ///
> +    /// # Examples
> +    ///
> +    /// ```
> +    /// use kernel::workqueue::Queue;
> +    ///
> +    /// let wq = Queue::new_unbound().highpri().build(c"my-wq")?;
> +    /// wq.try_spawn(GFP_KERNEL, || pr_info!("Hello from highpri wq\n"))?;
> +    /// # Ok::<(), Error>(())
> +    /// ```
> +    #[inline]
> +    #[doc(alias = "WQ_HIGHPRI")]
> +    pub fn highpri(mut self) -> Self {
> +        self.flags |= bindings::wq_flags_WQ_HIGHPRI;
> +        self
> +    }
> +
> +    /// Creates the workqueue.
> +    ///
> +    /// The provided name is used verbatim as the workqueue name.

This ends in `__alloc_workqueue` that formats into a WQ_NAME_LEN (32) byte
buffer and truncates longer names with a `pr_warn_once`. Worth mentioning here
and on `build_fmt`. The name is also the sysfs device name when `.sysfs()` is
used, so it will not be as expected if too long.

> +    ///
> +    /// # Examples
> +    ///
> +    /// ```
> +    /// use kernel::workqueue::Queue;
> +    ///
> +    /// // create an unbound workqueue registered with sysfs
> +    /// let wq = Queue::new_unbound().sysfs().build(c"my-wq")?;
> +    ///
> +    /// // spawn a work item on it
> +    /// wq.try_spawn(
> +    ///     GFP_KERNEL,
> +    ///     || pr_warn!("Printing from my-wq\n"),
> +    /// )?;
> +    /// # Ok::<(), Error>(())
> +    /// ```
> +    #[inline]
> +    #[doc(alias = "alloc_workqueue")]
> +    pub fn build(self, name: &CStr) -> Result<OwnedQueue, AllocError> {
> +        // SAFETY:
> +        // * `name` is a valid C string for the duration of this call.
> +        // * the builder only permits valid flag combinations
> +        let ptr = unsafe {
> +            bindings::alloc_workqueue_str(self.flags, self.max_active, name.as_char_ptr())
> +        };
> +
> +        // INVARIANT: We successfully created the workqueue, so we can return ownership to the
> +        // caller.
> +        Ok(OwnedQueue {

`alloc_workqueue` returns NULL for more than allocation failure. With
`.sysfs()`, `workqueue_sysfs_register` fails if a device with the same name
already exists under /sys/bus/workqueue/devices. This surface as `AllocError`,
that is `ENOMEM`. Probably acceptable since the C API does not give more detail,
but a sentence in the doc ("returns an error if the workqueue could not be
created, for example ...") would avoid surprising users who build two
sysfs-visible queues with the same name.

Same for `build_fmt`.

> [ ... 212 lines skipped ... ]
> +/// An owned kernel work queue.
> +///
> +/// Dropping a workqueue blocks on all pending work.

So dropping an OwnedQueue from a work item that runs on that same queue
deadlocks. Might be obvious but maybe document anyway?

-- 
Andreas Hindborg <a.hindborg@kernel.org>

