Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995663;
	b=Ad7risYMG3K2Yn3j9Dvv8CwCBk1mdBMezSqbgRZFWWk6aKU8Inx2b6j9XgVXx0l58fH1
	 ivhDxHZqCqiqCGbou7H5R1H86E1jzp7JuEO2gZ7KbAikatiFFAKUbCEYVRh190xYPbwkv
	 ppRdPbHiW/LkOFZA+5omZieqg2Cac4CGWSsVjnr1t7tk+w6Ctva9IcUBBdOVPrqp76Ipc
	 ek3by7qwWPKLCwIz9kBr4c2K7sjEUXuN2QxPvieXD8BioSC1+0GRf7b4tQA2sk8GvGNCP
	 CtT8vvWru7yq3HTF3AUAf0LxEgvh5vTtu9AOQrovN3Ifcxct0+/0ZFCkqYKGvq4dQhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=nqS39Y29aNeH7UG7/VwmB0cT92ooOssSPqVv2YEmpU8=;
	b=pWd6lQayKR5xA4lx8aTArDn8vBheuWmnEOvb3YUyCpC4QzaprRq+fjNL03UvwLsudzq2
	 0JPzT0eX2eFpuTpXJlkhzKK13TffPYl3yKpo2MXZ/Td9jdRbjNXUJW41JaU2pve+pM6jh
	 rPRUhjFDS5ki0LKtWzU9tPPWEi9pvJcwPDYPFr5uYa6e5cHuQUEg0bgNJfRBeIwBR13wd
	 sIIPU/bin4ZvExpooHoy5SysHJS5nt8Y43qh9SKyYzc5uULsKIJf9XQkQ3qQcsfeb3cQ8
	 vW2VunF2UhIOxmDIQqd3x3cNdG44GaK4mWAMd+pDic3u7Zvn/+vO0FoQRxtfx0o3pMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VmWUCjDz;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EED760A2608
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 13:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EED760A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VmWUCjDz
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc1194a728so7093455e9.1
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 05:27:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796995658; x=1797600458; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nqS39Y29aNeH7UG7/VwmB0cT92ooOssSPqVv2YEmpU8=;
        b=VmWUCjDztY6dBz2dH8U6NUlTW2fBcFJZ5/gIezLgoU4VGJ8xR5DthzRDu/fArbnkxM
         ysTbcDEOQXxvA4czLLFttSa7QRUaTcUcjmvwAH8BHW0GC0gZlv0ot6kq16fPJksHTSnZ
         recNQzuEBk6/GePYDWsKcMhyv2oMTVQBn4MkZcFLO4Xy6KfQut+1ENHZ8CTCfW80wNMm
         tnGhw7QOW4RbyXKU4RAgRpNgGlyn5L/FyxW+9KWNeX5fOpSIFgoWPAl4M+IpZ37GVWjE
         tb+qbOwsWG5yoT3zZ0NYESao/qyvRtSKovWzuXayZsmBYex3ZkUduB6C5G3NrBfA/nbS
         rZQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995658; x=1797600458;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nqS39Y29aNeH7UG7/VwmB0cT92ooOssSPqVv2YEmpU8=;
        b=CU8EUWWCgWyyYjAMD9vfelq4YCSFriFIjRW2L8IJwR4PXSer5uDR9qTLxa5lJohaUT
         LanyR7f8j1iRwwI2E5JlBd5cgAWNxwhZCScDEINPp84rFRpzuvRUEM1jEUhqLk2mgWCf
         1tB6DU4BLTy4FgyHI/kBdBKx0IASUd03wp+vhVljQbGf7acUb+BXlGvIdeETJvx+8FEH
         Z/Q9j0FS+JE4GYdo63H3BaVXzilssPikDs8+y6cjheS/cP7yk59R7sHQKmC7WYbws2lq
         paZh/sR7EG0wIjBCZN8LZxtX+H2wWJaLSZzezI8XSP9ww8cfY7NMiHM09CWcopcNWfef
         A2Hg==
X-Forwarded-Encrypted: i=1; AL+hErGgvsTdwen7L7Dgg0m5ydtzLRsANsxURnAa/hTrNttoGexGTJ+XUqXNgLpOAN4wmb4iKNXAWwytH+9C/nF4WQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8JNpFmitfBQ3QDiA6HsBWqWiPyAqNBbaEWUUCFF4hA/1aXRT3G
	D4IlP5CDGN9GVzWTLMwcllDPwkKH5Ku2omZ207NDcSFiuadx/I3RAkGGPIpAojMoj41sbEls7Pq
	mAYfZld1D9MLWTMo30A==
X-Received: from wrsx18.prod.google.com ([2002:adf:ffd2:0:b0:48d:eeb1:b11])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:1d29:b0:4bb:e7b4:31f0 with SMTP id 5b1f17b1804b1-4bc277eeeb8mr51929585e9.0.1796995657839;
 Fri, 11 Dec 2026 05:27:37 -0800 (PST)
Date: Fri, 11 Dec 2026 13:27:23 +0000
In-Reply-To: <20261211-rust-workqueue-v5-0-c9f03cb01d5b@google.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211-rust-workqueue-v5-0-c9f03cb01d5b@google.com>
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=20788; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=c77pRy222wdDQmAxikHtjyMl+cCWeqgWYAlX+5Biit8=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrG/pBbMxFLktjdWSFOTHs8H2ghqKT+uWMdc5TQ
 SdgACEsrBmJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCaxv6QQAKCRAEWL7uWMY5
 RsbFD/9SQCYs4D4yVUWkNcBvW/IM3xkssqras7KITrZfs8e0XJ7bsBlBzcSx4ZWTuSSHylqIXN/
 s8qYds16QMwE+P/ExN/EM3lkMb+gYBZjnct1BZh/p/ZknfTxj0uMYgmaYf3poMLh8i/uQvfJGLy
 29i1lWS3/CWZS5QehU9k+cdef0wkE+94hdV+9fKQfDD6BUIEm/ulvC+dr1G4WDNIE35dob/TXUx
 S/MvWFFZ/rqNMgTa0n7n/5cwfjtXoLcS/BLRFsziiG2kFydfYEWXJKh9aCOrLK8kevGB7VMIBcv
 jURhvsTesqBh7y1AqT6E4m7oCU8+0ukaXxwkGhT3jMxB1+X7lBNNMoPVHQydBfvtDtw7ZpSv12s
 BrkJThpFiHh19/sLZ+yw/xQbkGFCV1HMRTU9MGBBTSHluitqRpAN62SfhL1M5nd0ZHgPyiIu2dM
 t9JxR0bK9BQXIz4Ex6g+hR5t0UxLYyLK3T8wwE1Gnq7Kf9dv3qkJ0O/eLwPZQnWGQWz51awaNCB
 xxocSbUB+a1AVeybI9Hyw7+9AEhGUOo0qDZbQe05ES5wVYCwPuP9OHgvVTuHEHvk4sj1etFaYnX
 TDSLynG6ZrnnQwkE/ZuDHsgZG9TOYJrBDFuuG5KTExeFKUo4/J36qM3BT6w/nMRUF9seT++H2Te gRSatGP+MFbRALw==
X-Mailer: b4 0.14.3
Message-ID: <20261211-rust-workqueue-v5-5-c9f03cb01d5b@google.com>
Subject: [PATCH v5 5/5] rust: workqueue: add ScopedWork for non-'static work items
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

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
Co-developed-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 rust/kernel/workqueue/mod.rs    |  13 ++
 rust/kernel/workqueue/scoped.rs | 429 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 442 insertions(+)

diff --git a/rust/kernel/workqueue/mod.rs b/rust/kernel/workqueue/mod.rs
index 3277284a5453..113257009224 100644
--- a/rust/kernel/workqueue/mod.rs
+++ b/rust/kernel/workqueue/mod.rs
@@ -212,6 +212,13 @@
 mod builder;
 pub use self::builder::Builder;
 
+mod scoped;
+pub use self::scoped::{
+    new_scoped_work,
+    ScopedWork,
+    ScopedWorkItem, //
+};
+
 /// Creates a [`Work`] initialiser with the given name and a newly-created lock class.
 #[macro_export]
 macro_rules! new_work {
@@ -275,6 +282,12 @@ pub unsafe fn from_raw<'a>(ptr: *const bindings::workqueue_struct) -> &'a Queue
         unsafe { &*ptr.cast::<Queue>() }
     }
 
+    /// Obtain the raw `struct workqueue_struct` pointer.
+    #[inline]
+    pub fn as_raw(&self) -> *mut bindings::workqueue_struct {
+        self.0.get()
+    }
+
     /// Enqueues a work item.
     ///
     /// This may fail if the work item is already enqueued in a workqueue.
diff --git a/rust/kernel/workqueue/scoped.rs b/rust/kernel/workqueue/scoped.rs
new file mode 100644
index 000000000000..ec8b15bf7941
--- /dev/null
+++ b/rust/kernel/workqueue/scoped.rs
@@ -0,0 +1,429 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! Scoped work items.
+//!
+//! Provides [`ScopedWork`] for work items that may borrow data with some non-`'static` lifetime.
+//!
+//! Unlike [`Work`]-based items, ownership of a [`ScopedWork`] is not transferred to
+//! the workqueue. Instead, its destructor calls `cancel_work_sync()`, which guarantees that the
+//! work function is not running (and will not run) once the destructor returns. This is what
+//! allows the inner data to carry non-`'static` lifetimes.
+//!
+//! Creating a [`ScopedWork`] is `unsafe`, because the above guarantee only holds if the destructor
+//! actually runs: the value must not be forgotten, and must be dropped before any lifetime in the
+//! inner data expires. Once created, a [`ScopedWork`] can be enqueued onto its bound workqueue
+//! using the safe [`ScopedWork::enqueue`].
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
+//!         pr_info!("value = {}\n", work.value);
+//!     }
+//! }
+//!
+//! let queue = Queue::new_unbound().build(c"my-wq")?;
+//! let value = 42;
+//!
+//! // Define `my_work` outside the `unsafe` block.
+//! let my_work = MyWork { value: &value };
+//! let work = KBox::pin_init(
+//!     // SAFETY: `work` is not forgotten and is dropped before `value`.
+//!     unsafe { new_scoped_work!(&queue, "MyWork", my_work) },
+//!     GFP_KERNEL,
+//! )?;
+//!
+//! work.enqueue(&queue);
+//!
+//! // Dropping `work` calls `cancel_work_sync()`, ensuring the work item has finished or been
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
+/// Implementers define the work function that executes when the item is dequeued by a workqueue
+/// thread. Because `&Self` is shared with the workqueue worker thread while the work item is
+/// executing, implementers must be [`Sync`].
+///
+/// The callback receives a reference to the containing [`ScopedWork`], which provides access to
+/// the inner data via [`Deref`] and can be re-enqueued from within the work function using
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
+/// - `queue` is the address of the [`Queue`] bound to the enclosing [`ScopedWork`]. It is used
+///   only for pointer equality checks in [`ScopedWork::enqueue`] and is never dereferenced.
+/// - `work` is an initialized `work_struct` whose work function is [`ScopedWork::run`] and is only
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
+/// `ScopedWork<T>` is bound to a single [`Queue`] (identified by its address) and contains a
+/// `work_struct` and the user data `T`. Its destructor calls `cancel_work_sync()`, guaranteeing
+/// the work function is not running when the data is dropped.
+///
+/// This allows `T` to carry non-`'static` lifetimes. Because `ScopedWork<T>` only stores the
+/// address of its bound [`Queue`] as a raw pointer and checks equality in [`ScopedWork::enqueue`],
+/// it does not carry a workqueue lifetime parameter and does not require the [`Queue`] to outlive
+/// the `ScopedWork<T>`.
+///
+/// Construct via [`new_scoped_work!`], which returns an `impl PinInit` suitable for embedding
+/// in-place inside other pinned structs. Because the soundness of [`ScopedWork::enqueue`] relies
+/// on the destructor running before the memory is reused or any lifetime in `T` expires,
+/// [`ScopedWork::new`] is `unsafe`.
+///
+/// # Examples
+///
+/// Self-re-enqueueing from within the work function:
+///
+/// ```
+/// use kernel::sync::atomic::{Atomic, Relaxed};
+/// use kernel::sync::Completion;
+/// use kernel::workqueue::{new_scoped_work, Queue, ScopedWork, ScopedWorkItem};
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
+/// let queue = Queue::new_ordered().build(c"requeue_wq")?;
+/// let queue_ref: &Queue = &queue;
+/// let counter = Atomic::new(0u32);
+/// let counter_ref = &counter;
+///
+/// // Define `requeue` outside the `unsafe` block.
+/// let requeue = pin_init!(RequeueWork {
+///     queue: queue_ref,
+///     counter: counter_ref,
+///     done <- Completion::new(),
+/// });
+/// let work = KBox::pin_init(
+///     // SAFETY: `work` is not forgotten and is dropped before `queue` and `counter`.
+///     unsafe { new_scoped_work!(&queue, "RequeueWork", requeue) },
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
+    /// The whole payload is wrapped in [`Opaque`] on purpose: while the destructor waits in
+    /// `cancel_work_sync()`, a worker thread may still be executing [`ScopedWorkItem::run`] with a
+    /// shared reference to this value (and e.g. calling [`ScopedWork::enqueue`]), concurrently with
+    /// the `&mut Self` held by `drop`. [`Opaque`] opts out of the uniqueness guarantee of that
+    /// `&mut`. Wrapping individual fields would not be enough, since the `&mut Self` would still
+    /// claim exclusive access to `queue` and the padding bytes.
+    ///
+    /// # Invariants
+    ///
+    /// - `inner` is always initialized.
+    #[pin]
+    inner: Opaque<Inner<T>>,
+}
+
+// SAFETY: A `&ScopedWork<T>` only hands out `&T` (via `Deref`, where `T: Sync` via
+// `ScopedWorkItem`), compares `queue` for pointer equality without dereferencing it, and accesses
+// the `work_struct` only through the thread-safe C workqueue API.
+unsafe impl<T: ScopedWorkItem> Sync for ScopedWork<T> {}
+
+// SAFETY: `queue` is an opaque address that is never dereferenced, and the `work_struct` is only
+// ever accessed through the thread-safe C workqueue API. Moving `ScopedWork` transfers ownership of
+// `T` (so `T` may be dropped on the destination thread), which requires `T: Send`, while a worker
+// thread may concurrently access `&T` in `ScopedWork::run`, which is sound because
+// `T: ScopedWorkItem` implies `T: Sync`.
+unsafe impl<T: ScopedWorkItem + Send> Send for ScopedWork<T> {}
+
+impl<T: ScopedWorkItem> Deref for ScopedWork<T> {
+    type Target = T;
+
+    #[inline]
+    fn deref(&self) -> &T {
+        // SAFETY: `inner` is always initialized (type invariant), and `data` is only ever accessed
+        // through shared references.
+        unsafe { &(*self.inner.get()).data }
+    }
+}
+
+impl<T: ScopedWorkItem> ScopedWork<T> {
+    /// Creates a pin-initializer for a new scoped work item bound to `queue`.
+    ///
+    /// Use [`new_scoped_work!`] to automatically provide the lock class key.
+    ///
+    /// # Safety
+    ///
+    /// The caller must ensure that the destructor of the initialized `ScopedWork<T>` runs
+    /// before the memory it lives in is reused and before any lifetime in `T` expires.
+    /// In particular, the value must not be leaked, e.g. via [`core::mem::forget`] or by leaking
+    /// the allocation that contains it.
+    #[inline]
+    pub unsafe fn new<E>(
+        queue: &Queue,
+        name: &'static CStr,
+        key: Pin<&'static LockClassKey>,
+        init: impl PinInit<T, E>,
+    ) -> impl PinInit<Self, E> {
+        let queue_ptr = core::ptr::from_ref(queue);
+        // INVARIANT: `inner` is initialized with a legal value of type `Inner<T>`.
+        try_pin_init!(Self {
+            // INVARIANT:
+            // - `queue` stores the address of the `Queue` bound to this `ScopedWork` and is never
+            //   dereferenced.
+            // - `work` is initialized via `init_work_with_key` with `Self::run` as the work
+            //   function and is only ever enqueued onto a `Queue` whose address equals `queue`.
+            // - This `Inner<T>` is constructed directly inside `ScopedWork<T>`.
+            inner <- Opaque::pin_init(try_pin_init!(Inner::<T> {
+                queue: queue_ptr,
+                // Initialize `data` first so that `init_work_with_key` is not called if `init`
+                // fails.
+                data <- init,
+                work <- Opaque::try_ffi_init(|slot| {
+                    // SAFETY: `slot` is a valid pointer to uninitialized memory for a
+                    // `work_struct`, and `Self::run` is a valid work function for a `work_struct`
+                    // embedded in an `Inner<T>` that is embedded in a `ScopedWork<T>`.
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
+    /// `queue` must be the same [`Queue`] that was passed to [`ScopedWork::new`]. If a different
+    /// workqueue is passed, this emits a kernel warning and returns `false` without enqueueing the
+    /// work item.
+    ///
+    /// Returns `false` if the work item is already pending on the workqueue (or if `queue` does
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
+        // - `queue.as_raw()` is a valid `workqueue_struct` pointer because `queue` is a live
+        //   `&Queue`.
+        // - `self.raw_work()` is a valid `work_struct` initialized with `Self::run` (type
+        //   invariant).
+        // - `self` is only ever enqueued onto a `Queue` whose address equals `self.raw_queue()`.
+        //   Since `Queue` is non-ZST, two simultaneously live `Queue`s have distinct addresses, so
+        //   `self` cannot be migrated across live workqueues. If an `OwnedQueue` at that address
+        //   is dropped and a new `OwnedQueue` is later allocated at the same address,
+        //   `OwnedQueue::drop()` calls `destroy_workqueue()`, which drains all pending and running
+        //   work items before freeing the old workqueue; thus `self` cannot still be pending or
+        //   executing on the old workqueue when enqueued onto the new one. Therefore non-reentrance
+        //   holds, `cancel_work_sync()` in `PinnedDrop::drop` is guaranteed to wait for any
+        //   running execution of `Self::run` to complete before `drop` returns, and
+        //   `ScopedWork::new` guarantees `drop` runs before the backing memory is reused or any
+        //   lifetime in `T` expires.
+        // - `T: ScopedWorkItem` guarantees `T: Sync`, so sharing `&T` with the worker thread is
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
+    /// Returns the raw pointer to the bound [`Queue`] (for pointer equality checks only).
+    #[inline]
+    fn raw_queue(&self) -> *const Queue {
+        // SAFETY: `inner` is always initialized (type invariant) and `queue` is never mutated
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
+    /// `ptr` must point to the `work` field of the `Inner<T>` of a live `ScopedWork<T>`.
+    unsafe extern "C" fn run(ptr: *mut bindings::work_struct) {
+        // SAFETY: `Opaque<T>` is `#[repr(transparent)]`, and by the safety requirements `ptr`
+        // points to the `work` field of an `Inner<T>`.
+        let inner =
+            unsafe { container_of!(ptr.cast::<Opaque<bindings::work_struct>>(), Inner<T>, work) };
+
+        // SAFETY: `Inner<T>` only ever exists inside a `ScopedWork<T>` (type invariant), and
+        // both `Opaque` and `ScopedWork` are `#[repr(transparent)]`, so `inner` is also a valid
+        // pointer to the containing `ScopedWork<T>`. By the safety requirements it is live;
+        // its destructor calls `cancel_work_sync()` before the memory is released, so it stays
+        // live for the duration of this call. Moreover, `Self: Sync` (from `T: ScopedWorkItem`),
+        // so passing `&Self` on the worker thread is sound.
+        T::run(unsafe { &*inner.cast::<Self>() });
+    }
+}
+
+#[pinned_drop]
+impl<T: ScopedWorkItem> PinnedDrop for ScopedWork<T> {
+    #[inline]
+    fn drop(self: Pin<&mut Self>) {
+        // SAFETY: `raw_work()` returns a valid `work_struct`. Because `work` is never migrated
+        // across live workqueues (type invariant), `cancel_work_sync()` is guaranteed to wait for
+        // any running execution of `Self::run` to complete before returning. If the bound
+        // `OwnedQueue` was already dropped, `destroy_workqueue()` already drained `work` before
+        // freeing the workqueue, and `cancel_work_sync()` safely returns without accessing the
+        // freed `workqueue_struct`.
+        unsafe { bindings::cancel_work_sync(self.raw_work()) };
+
+        #[cfg(CONFIG_DEBUG_OBJECTS_WORK)]
+        // SAFETY: `raw_work()` returns a valid `work_struct` that has been cancelled and will not
+        // be used again.
+        unsafe {
+            bindings::destroy_work_on_stack(self.raw_work())
+        };
+
+        // SAFETY: `inner` is initialized (type invariant), no longer accessed by the work
+        // function, and never accessed again after this point. `Opaque` does not drop its
+        // contents, so we have to do it here.
+        unsafe { core::ptr::drop_in_place(self.inner.get()) };
+    }
+}
+
+/// Creates a [`ScopedWork`] pin-initializer with a new lock class.
+///
+/// This macro expands to a call to [`ScopedWork::new`], which is `unsafe`, so the invocation must
+/// be wrapped in an `unsafe` block.
+///
+/// # Safety
+///
+/// The caller must uphold the safety requirements of [`ScopedWork::new`]: the destructor of the
+/// initialized `ScopedWork` must run before the memory it lives in is reused and before any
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
+///         pr_info!("value = {}\n", work.value);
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
+///     let my_work = MyWork { value: 7 };
+///     try_pin_init!(MyData {
+///         wq: Queue::new_unbound().build(c"my-wq")?,
+///         // SAFETY: `MyData` is only ever pin-initialized, and `MyWork` is `'static`.
+///         work <- unsafe { new_scoped_work!(wq, "MyWork", my_work) },
+///     })
+/// }
+/// # pin_init::stack_try_pin_init!(let data =? init_data());
+/// # data.work.enqueue(&data.wq);
+/// # Ok::<(), Error>(())
+/// ```
+#[macro_export]
+macro_rules! new_scoped_work {
+    ($queue:expr, $name:literal, $init:expr $(,)?) => {
+        $crate::workqueue::ScopedWork::new(
+            $queue,
+            $crate::c_str!($name),
+            $crate::static_lock_class!(),
+            $init,
+        )
+    };
+}
+pub use new_scoped_work;

-- 
2.56.1.987.g2ec0ab4260-goog

