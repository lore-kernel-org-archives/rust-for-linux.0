Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335864;
	b=LeDNt/8buSgZXKOsfYEqhQvEtWS0HqS1RDNdYd6sVrGTWwOgJRTEASHF6fyxm4maWMUr
	 3qoUGnol15l2vMCnoWXHud03xprqrlIApi0tKNFbJ1zYjIe6NTbKA5ZrqeGJdIrVYlrpd
	 YveBVJvKFjL+I1eHsO3iQNiJlDyZWme/KhhJWoF4Z3XPcOZp0HRTRkJvT9saWnLb/JRMU
	 V77N+MdxuWWRk9uB/gs/apVLNbT8+A7PRuoqgHYf0pcu5qLjoYlmBEDkW7m61wMwWl4Ig
	 ufzoo2w1B7Gd7a5MUNMr5S0n3XQDgOrOBy9ufxJ3RAhDJt3beIH04Vsnr+3GenY5kwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=BMAACJ65SnA4QqOOsOmxdfVd1NSm5hhH1670Pz9Byag=;
	b=xeA37nlhoQvw69j047Kc5Hr/L52SMCyK/j3t+LNoTqz2ECZvTea552yFN5w5UwiBa71l
	 K4SCRUhOGyRFKkff+UtXo3I3GtdDSc/4Igo+JDPATSV6+0UAoZkfGIW1jregnQN0KvYiZ
	 KXEHjcykdrpAxNWUntfHSWZDAi7q/lQScgu6OxPHPu5Qcr6xzt7R9ywvH9DOSKeVBk6Zn
	 jYcf4kKStv/i6hnoMkJ7Jm5dOUNaQefbhyGwYZLNJMh3NWFSkuixdfjfWMnRHvZdVBqzP
	 zDSwDbwtIffbd6y8PKwn4A9RioUSJPtgcjSOJI6Za0vPD86wRH7XMz65eczT0erNCYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jc5TDwSf;
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD97660A2611
	for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 11:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD97660A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jc5TDwSf
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c55c62103d8so73535466b.2
        for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 03:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797335862; x=1797940662; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BMAACJ65SnA4QqOOsOmxdfVd1NSm5hhH1670Pz9Byag=;
        b=Jc5TDwSf7pZdfV4iMaNyeBkiFeZU6uvHd8kx5ewsKU5iGBVEwVQb9647z9FH5ns/dw
         cEfKe4RQtBwq0I32Hx32XgXbzTRMd3lEPNH1wGMRDkg8Zy2Lw++vZnpTYHXhX5ync+P9
         7HfoCKiLDhcume4VHRGSoKJX5veYd1xzW7bqv8Hf+gbFyA9K8aFNX2eEJil7h4YZbFmk
         +tQzY73XopWspUserxFvZo4o4NspqmB41J1GG+nfqUqYyWG+3jZSZVyXRI+EZR0yGVYk
         M/a6KYql3RhelLwXGFabkhZEnHRPUQgTtcREjLqMJ7BxFDpL6N/SfnYwh0oCRX6KZFHF
         5hzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335862; x=1797940662;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BMAACJ65SnA4QqOOsOmxdfVd1NSm5hhH1670Pz9Byag=;
        b=J0quS2SxvflFDFVKJoQ4ZgsZY21nL3KtM7BBGFQP7LZTL05vNzErGEicnCB+DxVvtk
         cYid0470m6vngzJSZ+GjlBmi76L5sqKKVJGXwwfRcDQVEWmdu/1nuJ1q7oGvX5ZtJDZ1
         JhW7SfPLbA72QJwr9q5wi3WisZcG1zZk8SbW9JqsTRKOdEjwpDb+5zy8A6KoSD+FMTTV
         0sZYX7eg5BqHL9A2QM4Gafy8ktkbc4UQnaH/ENVTLoPMqq65xmR5Sqn9bAheC3B+PEfr
         Ccc/eIwVwZE3BdCVJSGmKTDoR7Bsbh17lIO94FuwTYjNRI3WNamQECL0nkbPE2eOzhSM
         yA+w==
X-Forwarded-Encrypted: i=1; AL+hErFl9IySvD5CDxJ36MeIX1LtpwoYoHRq8W1WADz5fLwis0XFDPrSVyMPrQ2X3KPasItGqqmP4b1FrbmbJM0lNw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/YnBCKef/ZJssPrwyToBpPzClvAI7RJ/sLURAPaIE0uoHB5VGu
	j+VHRt2IQzOMKP6d9kRp8OY46UXFmoffs3NDGZcxiLMaz4l6UUkprSfpt7nsD5BZZockF3vB9Oa
	VUq6n+Lw3OiTo2s7Mpw==
X-Received: from ejaw2.prod.google.com ([2002:a17:906:33c2:b0:c55:826f:ae06])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:e98b:b0:c50:475d:980e with SMTP id a640c23a62f3a-c55f39adf63mr624948966b.38.1797335861745;
 Tue, 15 Dec 2026 03:57:41 -0800 (PST)
Date: Tue, 15 Dec 2026 11:57:27 +0000
In-Reply-To: <20261215-rust-workqueue-v6-0-9143688862d7@google.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215-rust-workqueue-v6-0-9143688862d7@google.com>
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=20912; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=cePm9Uq6tqhxp2/WiI+KJAdPmSUUdHi5bmUeUZXN2OY=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrISsuS9ktdDpUV2aBnw6NpAlbonBV6ExBKt7Y4
 6CtAa9eiWyJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCayErLgAKCRAEWL7uWMY5
 RvueEACibt48a10/ruRb/NzwJHKKq+9PtvM7BOD1NAhniVyPsCZPnf1Vs/tJV7jGEmtgwbJI3c/
 tXdpZ0rS/saMPd05WMQ714oajVACjWx2dPUZfg5DcOSdgXjpoL5BYS+zflPCYtVaZIHYcsO5DVd
 5UERwdUnrj44UuNNYrd4QeL6SaZdiFWYEvd3C1twoeOG1PC1o1jTCMta3/76jVbKMgd2lW1m47V
 Ryh1wJTMBjSxUY/Hm6BY7PfGKH60aDwAGLjYKegQ5wGBJaAzlP5buD5mGLKeV0v0fE8wdEx3pex
 rUoTbL0/trdANgRAVUwBdHmbUpkAlkQZ927GE/SAVaOHmzxm82DIrsSvbBiCZG4Eu1dqzTdpnPu
 5sYzhAvsoZWVj/qQf7Ms8nE9LCxcm2S7Pe9xZD+4eeA03yQ/mkkorN0mvcIw1ZhdUUwoKlRS40o
 60y8FI/FJz+q93Seyc3nbC/Vr8Jb+IrIslIWyB715jXBnuR/HH0IbRokjr7MAGI2aagak7Hp4NW
 /CR2XUaegXY1aAPKvGQw7Ah5lpT8M4jZkP1EJZ2dAmszEDRKJGRNQhIHkn25j1rAYrRZZsYDMUS
 reIguWCQoNh3iY7WzHvB1vgYo9g/N/0yAmGFKad4YkvqgKjPZki3VP/41MTgHbz5qI0csZToh1j ezbnA+r4E8UqA7Q==
X-Mailer: b4 0.14.3
Message-ID: <20261215-rust-workqueue-v6-5-9143688862d7@google.com>
Subject: [PATCH v6 5/5] rust: workqueue: add ScopedWork for non-'static work items
From: Alice Ryhl <aliceryhl@google.com>
To: Tejun Heo <tj@kernel.org>, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Danilo Krummrich <dakr@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, 
	John Hubbard <jhubbard@nvidia.com>, Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
	Alice Ryhl <aliceryhl@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

From: Danilo Krummrich <dakr@kernel.org>

Add ScopedWork<T>, a work item wrapper whose destructor calls
cancel_work_sync(), allowing T to carry non-'static lifetimes. Ownership
of the data is not transferred to the workqueue; instead, the
synchronous cancellation on drop guarantees the work function is not
running when the data is freed.

The ScopedWork<T> abstraction must ensure that the non-reentrance
conditions documented in Documentation/core-api/workqueue.rst are
upheld, so that it can rely on cancel_work_sync() waiting for the work
to finish. This is done by tying each ScopedWork to a single workqueue.
There are a few ways to achieve that:

1. Refcount OwnedQueue and don't run its destructor until all
   ScopedWork<T> instances are gone. Not used because we require
   elsewhere that destroy_workqueue() waits for all work items.
2. Store a &Queue inside the ScopedWork<T>, and use it in enqueue(). Not
   used because it adds a lifetime parameter to Scopedwork<T>.
3. Refcount OwnedQueue and wait for refcount to hit zero in
   destroy_workqueue(). Inferior to approach 2 because most
   ScopedWork<T> use-cases will store both in the same struct, so if
   this approach works (i.e. doesn't deadlock), then approach 2 also
   works without C-side changes.
4. Store a *const Queue inside the ScopedWork<T>, and check it on
   enqueue(). Has the disadvantage that you can pass the wrong &Queue to
   enqueue(), but used in this patch to avoid the lifetime parameter
   from appraoch 2.

Reviewed-by: Onur =C3=96zkan <work@onurozkan.dev>
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
Co-developed-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 rust/kernel/workqueue/mod.rs    |  13 ++
 rust/kernel/workqueue/scoped.rs | 429 ++++++++++++++++++++++++++++++++++++=
++++
 2 files changed, 442 insertions(+)

diff --git a/rust/kernel/workqueue/mod.rs b/rust/kernel/workqueue/mod.rs
index 3277284a5453..113257009224 100644
--- a/rust/kernel/workqueue/mod.rs
+++ b/rust/kernel/workqueue/mod.rs
@@ -212,6 +212,13 @@
 mod builder;
 pub use self::builder::Builder;
=20
+mod scoped;
+pub use self::scoped::{
+    new_scoped_work,
+    ScopedWork,
+    ScopedWorkItem, //
+};
+
 /// Creates a [`Work`] initialiser with the given name and a newly-created=
 lock class.
 #[macro_export]
 macro_rules! new_work {
@@ -275,6 +282,12 @@ pub unsafe fn from_raw<'a>(ptr: *const bindings::workq=
ueue_struct) -> &'a Queue
         unsafe { &*ptr.cast::<Queue>() }
     }
=20
+    /// Obtain the raw `struct workqueue_struct` pointer.
+    #[inline]
+    pub fn as_raw(&self) -> *mut bindings::workqueue_struct {
+        self.0.get()
+    }
+
     /// Enqueues a work item.
     ///
     /// This may fail if the work item is already enqueued in a workqueue.
diff --git a/rust/kernel/workqueue/scoped.rs b/rust/kernel/workqueue/scoped=
.rs
new file mode 100644
index 000000000000..7f2b54cde28b
--- /dev/null
+++ b/rust/kernel/workqueue/scoped.rs
@@ -0,0 +1,429 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! Scoped work items.
+//!
+//! Provides [`ScopedWork`] for work items that may borrow data with some =
non-`'static` lifetime.
+//!
+//! Unlike [`Work`]-based items, ownership of a [`ScopedWork`] is not tran=
sferred to
+//! the workqueue. Instead, its destructor calls `cancel_work_sync()`, whi=
ch guarantees that the
+//! work function is not running (and will not run) once the destructor re=
turns. This is what
+//! allows the inner data to carry non-`'static` lifetimes.
+//!
+//! Creating a [`ScopedWork`] is `unsafe`, because the above guarantee onl=
y holds if the destructor
+//! runs before the memory it lives in is reused and before any lifetime i=
n the inner data expires
+//! (in particular, a `ScopedWork<T>` with non-`'static` `T` must not be l=
eaked). Once created, a
+//! [`ScopedWork`] can be enqueued onto its bound workqueue using the safe=
 [`ScopedWork::enqueue`].
+//!
+//! # Examples
+//!
+//! ```
+//! use kernel::workqueue::{
+//!     new_scoped_work,
+//!     Queue,
+//!     ScopedWork,
+//!     ScopedWorkItem,
+//! };
+//!
+//! struct MyWork<'a> {
+//!     value: &'a u32,
+//! }
+//!
+//! impl ScopedWorkItem for MyWork<'_> {
+//!     fn run(work: &ScopedWork<Self>) {
+//!         pr_info!("value =3D {}\n", work.value);
+//!     }
+//! }
+//!
+//! let queue =3D Queue::new_unbound().build(c"my-wq")?;
+//! let value =3D 42;
+//!
+//! // Define `my_work` outside the `unsafe` block.
+//! let my_work =3D MyWork { value: &value };
+//! let work =3D KBox::pin_init(
+//!     // SAFETY: `work` is not forgotten and is dropped before `value`.
+//!     unsafe { new_scoped_work!(&queue, my_work, "MyWork") },
+//!     GFP_KERNEL,
+//! )?;
+//!
+//! work.enqueue(&queue);
+//!
+//! // Dropping `work` calls `cancel_work_sync()`, ensuring the work item =
has finished or been
+//! // cancelled before `value` is dropped.
+//! drop(work);
+//! # Ok::<(), Error>(())
+//! ```
+
+use crate::{
+    bindings,
+    container_of,
+    prelude::*,
+    sync::LockClassKey,
+    types::Opaque, //
+};
+
+use super::Queue;
+#[cfg(doc)]
+use super::Work;
+
+use pin_init::Wrapper;
+
+use core::ops::Deref;
+
+/// Trait for types that can be used as scoped work items.
+///
+/// Implementers define the work function that executes when the item is d=
equeued by a workqueue
+/// thread. Because `&Self` is shared with the workqueue worker thread whi=
le the work item is
+/// executing, implementers must be [`Sync`].
+///
+/// The callback receives a reference to the containing [`ScopedWork`], wh=
ich provides access to
+/// the inner data via [`Deref`] and can be re-enqueued from within the wo=
rk function using
+/// [`ScopedWork::enqueue`].
+pub trait ScopedWorkItem: Sized + Sync {
+    /// Called when the work item is executed.
+    fn run(work: &ScopedWork<Self>);
+}
+
+/// The payload of a [`ScopedWork`].
+///
+/// # Invariants
+///
+/// - `queue` is the address of the [`Queue`] bound to the enclosing [`Sco=
pedWork`]. It is used
+///   only for pointer equality checks in [`ScopedWork::enqueue`] and is n=
ever dereferenced.
+/// - `work` is an initialized `work_struct` whose work function is [`Scop=
edWork::run`] and is only
+///   ever enqueued onto a [`Queue`] whose address equals `queue`.
+/// - An `Inner<T>` only ever exists inside a [`ScopedWork<T>`].
+#[pin_data]
+struct Inner<T: ScopedWorkItem> {
+    queue: *const Queue,
+    #[pin]
+    work: Opaque<bindings::work_struct>,
+    #[pin]
+    data: T,
+}
+
+/// A scoped work item that cancels synchronously on drop.
+///
+/// `ScopedWork<T>` is bound to a single [`Queue`] (identified by its addr=
ess) and contains a
+/// `work_struct` and the user data `T`. Its destructor calls `cancel_work=
_sync()`, guaranteeing
+/// the work function is not running when the data is dropped.
+///
+/// This allows `T` to carry non-`'static` lifetimes. Because `ScopedWork<=
T>` only stores the
+/// address of its bound [`Queue`] as a raw pointer and checks equality in=
 [`ScopedWork::enqueue`],
+/// it does not carry a workqueue lifetime parameter and does not require =
the [`Queue`] to outlive
+/// the `ScopedWork<T>`.
+///
+/// Construct via [`new_scoped_work!`], which returns an `impl PinInit` su=
itable for embedding
+/// in-place inside other pinned structs. Because the soundness of [`Scope=
dWork::enqueue`] relies
+/// on the destructor running before the memory is reused or any lifetime =
in `T` expires,
+/// [`ScopedWork::new`] is `unsafe`.
+///
+/// # Examples
+///
+/// Self-re-enqueueing from within the work function:
+///
+/// ```
+/// use kernel::sync::atomic::{Atomic, Relaxed};
+/// use kernel::sync::Completion;
+/// use kernel::workqueue::{new_scoped_work, Queue, ScopedWork, ScopedWork=
Item};
+///
+/// #[pin_data]
+/// struct RequeueWork<'a> {
+///     queue: &'a Queue,
+///     counter: &'a Atomic<u32>,
+///     #[pin]
+///     done: Completion,
+/// }
+///
+/// impl ScopedWorkItem for RequeueWork<'_> {
+///     fn run(work: &ScopedWork<Self>) {
+///         if work.counter.fetch_add(1, Relaxed) < 2 {
+///             work.enqueue(work.queue);
+///         } else {
+///             work.done.complete_all();
+///         }
+///     }
+/// }
+///
+/// let queue =3D Queue::new_ordered().build(c"requeue_wq")?;
+/// let queue_ref: &Queue =3D &queue;
+/// let counter =3D Atomic::new(0u32);
+/// let counter_ref =3D &counter;
+///
+/// // Define `requeue` outside the `unsafe` block.
+/// let requeue =3D pin_init!(RequeueWork {
+///     queue: queue_ref,
+///     counter: counter_ref,
+///     done <- Completion::new(),
+/// });
+/// let work =3D KBox::pin_init(
+///     // SAFETY: `work` is not forgotten and is dropped before `queue` a=
nd `counter`.
+///     unsafe { new_scoped_work!(&queue, requeue, "RequeueWork") },
+///     GFP_KERNEL,
+/// )?;
+///
+/// work.enqueue(&queue);
+/// work.done.wait_for_completion();
+/// drop(work);
+///
+/// assert_eq!(counter.load(Relaxed), 3);
+/// # Ok::<(), Error>(())
+/// ```
+#[pin_data(PinnedDrop)]
+#[repr(transparent)]
+pub struct ScopedWork<T: ScopedWorkItem> {
+    /// The whole payload is wrapped in [`Opaque`] on purpose: while the d=
estructor waits in
+    /// `cancel_work_sync()`, a worker thread may still be executing [`Sco=
pedWorkItem::run`] with a
+    /// shared reference to this value (and e.g. calling [`ScopedWork::enq=
ueue`]), concurrently with
+    /// the `&mut Self` held by `drop`. [`Opaque`] opts out of the uniquen=
ess guarantee of that
+    /// `&mut`. Wrapping individual fields would not be enough, since the =
`&mut Self` would still
+    /// claim exclusive access to `queue` and the padding bytes.
+    ///
+    /// # Invariants
+    ///
+    /// - `inner` is always initialized.
+    #[pin]
+    inner: Opaque<Inner<T>>,
+}
+
+// SAFETY: A `&ScopedWork<T>` only hands out `&T` (via `Deref`, where `T: =
Sync` via
+// `ScopedWorkItem`), compares `queue` for pointer equality without derefe=
rencing it, and accesses
+// the `work_struct` only through the thread-safe C workqueue API.
+unsafe impl<T: ScopedWorkItem> Sync for ScopedWork<T> {}
+
+// SAFETY: `queue` is an opaque address that is never dereferenced, and th=
e `work_struct` is only
+// ever accessed through the thread-safe C workqueue API. Moving `ScopedWo=
rk` transfers ownership of
+// `T` (so `T` may be dropped on the destination thread), which requires `=
T: Send`, while a worker
+// thread may concurrently access `&T` in `ScopedWork::run`, which is soun=
d because
+// `T: ScopedWorkItem` implies `T: Sync`.
+unsafe impl<T: ScopedWorkItem + Send> Send for ScopedWork<T> {}
+
+impl<T: ScopedWorkItem> Deref for ScopedWork<T> {
+    type Target =3D T;
+
+    #[inline]
+    fn deref(&self) -> &T {
+        // SAFETY: `inner` is always initialized (type invariant), and `da=
ta` is only ever accessed
+        // through shared references.
+        unsafe { &(*self.inner.get()).data }
+    }
+}
+
+impl<T: ScopedWorkItem> ScopedWork<T> {
+    /// Creates a pin-initializer for a new scoped work item bound to `que=
ue`.
+    ///
+    /// Use [`new_scoped_work!`] to automatically provide the lock class k=
ey.
+    ///
+    /// # Safety
+    ///
+    /// The caller must ensure that the destructor of the initialized `Sco=
pedWork<T>` runs
+    /// before the memory it lives in is reused and before any lifetime in=
 `T` expires.
+    /// In particular, when `T` is not `'static`, the value must not be le=
aked (e.g. via
+    /// [`core::mem::forget`] or by leaking the allocation that contains i=
t).
+    #[inline]
+    pub unsafe fn new<E>(
+        queue: &Queue,
+        init: impl PinInit<T, E>,
+        name: &'static CStr,
+        key: Pin<&'static LockClassKey>,
+    ) -> impl PinInit<Self, E> {
+        let queue_ptr =3D core::ptr::from_ref(queue);
+        // INVARIANT: `inner` is initialized with a legal value of type `I=
nner<T>`.
+        try_pin_init!(Self {
+            // INVARIANT:
+            // - `queue` stores the address of the `Queue` bound to this `=
ScopedWork` and is never
+            //   dereferenced.
+            // - `work` is initialized via `init_work_with_key` with `Self=
::run` as the work
+            //   function and is only ever enqueued onto a `Queue` whose a=
ddress equals `queue`.
+            // - This `Inner<T>` is constructed directly inside `ScopedWor=
k<T>`.
+            inner <- Opaque::pin_init(try_pin_init!(Inner::<T> {
+                queue: queue_ptr,
+                // Initialize `data` first so that `init_work_with_key` is=
 not called if `init`
+                // fails.
+                data <- init,
+                work <- Opaque::try_ffi_init(|slot| {
+                    // SAFETY: `slot` is a valid pointer to uninitialized =
memory for a
+                    // `work_struct`, and `Self::run` is a valid work func=
tion for a `work_struct`
+                    // embedded in an `Inner<T>` that is embedded in a `Sc=
opedWork<T>`.
+                    unsafe {
+                        bindings::init_work_with_key(
+                            slot,
+                            Some(Self::run),
+                            name.as_char_ptr(),
+                            key.as_ptr(),
+                        )
+                    };
+                    Ok::<(), E>(())
+                }),
+            }? E)),
+        }? E)
+    }
+
+    /// Enqueues this work item on its bound workqueue.
+    ///
+    /// `queue` must be the same [`Queue`] that was passed to [`ScopedWork=
::new`]. If a different
+    /// workqueue is passed, this emits a kernel warning and returns `fals=
e` without enqueueing the
+    /// work item.
+    ///
+    /// Returns `false` if the work item is already pending on the workque=
ue (or if `queue` does
+    /// not match the bound workqueue).
+    ///
+    /// The work item will be submitted using `WORK_CPU_UNBOUND`.
+    #[inline]
+    pub fn enqueue(&self, queue: &Queue) -> bool {
+        if crate::warn_on!(!core::ptr::eq(queue, self.raw_queue())) {
+            return false;
+        }
+
+        // SAFETY:
+        // - `queue.as_raw()` is a valid `workqueue_struct` pointer becaus=
e `queue` is a live
+        //   `&Queue`.
+        // - `self.raw_work()` is a valid `work_struct` initialized with `=
Self::run` (type
+        //   invariant).
+        // - `self` is only ever enqueued onto a `Queue` whose address equ=
als `self.raw_queue()`.
+        //   The address uniquely identifies the workqueue unless it is fr=
eed and a new one is
+        //   created at the same address, so `self` cannot be migrated acr=
oss live workqueues. If
+        //   the workqueue at that address is destroyed and a new one is l=
ater allocated at the
+        //   same address, `destroy_workqueue()` drains all pending and ru=
nning work items before
+        //   freeing the old workqueue; thus `self` cannot still be pendin=
g or executing on the
+        //   old workqueue when enqueued onto the new one. Therefore non-r=
eentrance holds,
+        //   `cancel_work_sync()` in `PinnedDrop::drop` is guaranteed to w=
ait for any running
+        //   execution of `Self::run` to complete before `drop` returns, a=
nd `ScopedWork::new`
+        //   guarantees `drop` runs before the backing memory is reused or=
 any lifetime in `T`
+        //   expires.
+        // - `T: ScopedWorkItem` guarantees `T: Sync`, so sharing `&T` wit=
h the worker thread is
+        //   sound.
+        unsafe {
+            bindings::queue_work_on(
+                bindings::wq_misc_consts_WORK_CPU_UNBOUND as ffi::c_int,
+                queue.as_raw(),
+                self.raw_work(),
+            )
+        }
+    }
+
+    /// Returns the raw pointer to the bound [`Queue`] (for pointer equali=
ty checks only).
+    #[inline]
+    fn raw_queue(&self) -> *const Queue {
+        // SAFETY: `inner` is always initialized (type invariant) and `que=
ue` is never mutated
+        // after initialization.
+        unsafe { (*self.inner.get()).queue }
+    }
+
+    /// Returns a raw pointer to the `work_struct`.
+    #[inline]
+    fn raw_work(&self) -> *mut bindings::work_struct {
+        // SAFETY: `inner` is always initialized (type invariant).
+        unsafe { Opaque::cast_into(&raw const (*self.inner.get()).work) }
+    }
+
+    /// The work function registered with the C workqueue.
+    ///
+    /// # Safety
+    ///
+    /// `ptr` must point to the `work` field of the `Inner<T>` of a live `=
ScopedWork<T>`.
+    unsafe extern "C" fn run(ptr: *mut bindings::work_struct) {
+        // SAFETY: `Opaque<T>` is `#[repr(transparent)]`, and by the safet=
y requirements `ptr`
+        // points to the `work` field of an `Inner<T>`.
+        let inner =3D
+            unsafe { container_of!(ptr.cast::<Opaque<bindings::work_struct=
>>(), Inner<T>, work) };
+
+        // SAFETY: `Inner<T>` only ever exists inside a `ScopedWork<T>` (t=
ype invariant), and
+        // both `Opaque` and `ScopedWork` are `#[repr(transparent)]`, so `=
inner` is also a valid
+        // pointer to the containing `ScopedWork<T>`. By the safety requir=
ements it is live;
+        // its destructor calls `cancel_work_sync()` before the memory is =
released, so it stays
+        // live for the duration of this call. Moreover, `Self: Sync` (fro=
m `T: ScopedWorkItem`),
+        // so passing `&Self` on the worker thread is sound.
+        T::run(unsafe { &*inner.cast::<Self>() });
+    }
+}
+
+#[pinned_drop]
+impl<T: ScopedWorkItem> PinnedDrop for ScopedWork<T> {
+    #[inline]
+    fn drop(self: Pin<&mut Self>) {
+        // SAFETY: `raw_work()` returns a valid `work_struct`. Because `wo=
rk` is never migrated
+        // across live workqueues (type invariant), `cancel_work_sync()` i=
s guaranteed to wait for
+        // any running execution of `Self::run` to complete before returni=
ng. If the bound
+        // `OwnedQueue` was already dropped, `destroy_workqueue()` already=
 drained `work` before
+        // freeing the workqueue, and `cancel_work_sync()` safely returns =
without accessing the
+        // freed `workqueue_struct`.
+        unsafe { bindings::cancel_work_sync(self.raw_work()) };
+
+        #[cfg(CONFIG_DEBUG_OBJECTS_WORK)]
+        // SAFETY: `raw_work()` returns a valid `work_struct` that has bee=
n cancelled and will not
+        // be used again.
+        unsafe {
+            bindings::destroy_work_on_stack(self.raw_work())
+        };
+
+        // SAFETY: `inner` is initialized (type invariant), no longer acce=
ssed by the work
+        // function, and never accessed again after this point. `Opaque` d=
oes not drop its
+        // contents, so we have to do it here.
+        unsafe { core::ptr::drop_in_place(self.inner.get()) };
+    }
+}
+
+/// Creates a [`ScopedWork`] pin-initializer with a new lock class.
+///
+/// This macro expands to a call to [`ScopedWork::new`], which is `unsafe`=
, so the invocation must
+/// be wrapped in an `unsafe` block.
+///
+/// # Safety
+///
+/// The caller must uphold the safety requirements of [`ScopedWork::new`]:=
 the destructor of the
+/// initialized `ScopedWork` must run before the memory it lives in is reu=
sed and before any
+/// lifetime in the inner type expires.
+///
+/// # Examples
+///
+/// ```
+/// use kernel::workqueue::{
+///     new_scoped_work,
+///     OwnedQueue,
+///     Queue,
+///     ScopedWork,
+///     ScopedWorkItem,
+/// };
+///
+/// struct MyWork {
+///     value: u32,
+/// }
+///
+/// impl ScopedWorkItem for MyWork {
+///     fn run(work: &ScopedWork<Self>) {
+///         pr_info!("value =3D {}\n", work.value);
+///     }
+/// }
+///
+/// #[pin_data]
+/// struct MyData {
+///     #[pin]
+///     work: ScopedWork<MyWork>,
+///     wq: OwnedQueue,
+/// }
+///
+/// fn init_data() -> impl PinInit<MyData, Error> {
+///     // Define `my_work` outside the `unsafe` block.
+///     let my_work =3D MyWork { value: 7 };
+///     try_pin_init!(MyData {
+///         wq: Queue::new_unbound().build(c"my-wq")?,
+///         // SAFETY: `MyData` is only ever pin-initialized, and `MyWork`=
 is `'static`.
+///         work <- unsafe { new_scoped_work!(wq, my_work) },
+///     })
+/// }
+/// # pin_init::stack_try_pin_init!(let data =3D? init_data());
+/// # data.work.enqueue(&data.wq);
+/// # Ok::<(), Error>(())
+/// ```
+#[macro_export]
+macro_rules! new_scoped_work {
+    ($queue:expr, $init:expr $(, $name:literal)? $(,)?) =3D> {
+        $crate::workqueue::ScopedWork::new(
+            $queue,
+            $init,
+            $crate::optional_name!($($name)?),
+            $crate::static_lock_class!(),
+        )
+    };
+}
+pub use new_scoped_work;

--=20
2.56.1.987.g2ec0ab4260-goog

