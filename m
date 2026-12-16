Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426920;
	b=Uk9FDJ5llNI1fCWyMFT2O+S/zZQKwzCdB/hyM5CF9WADa/idTjsp9N912/5Y+qfd8WBx
	 rJHDAz3kL9W20N1BfLiq3Jefgxn8PWNWtxdELkv/3PnFGYaAC/VxZX/rIPsPa+lTSEYxy
	 zN9B14dMtIIq6+7g2Re5+0Mfvuc3hgfwzLNepO8kkGjNyq2Z9/t4j6j0V+h8hfiTt/tjL
	 bR33T1LA6FNQIO/keR1KE8xzNnxLC8M6I87VJYqS6ExpvjDZLXkPmbFYOlA1ScNQjPVZr
	 Cxc1WgbwIwZA/ACu9Pi7LPWvjSmci/bH604Hdz6Bdyzr5yA8LwXNNcwm7nnEuSGsRZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426920;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=06hztSSHui7lfzkd9OXUg2efFIvDM8SF9dtdRnR4xqg=;
	b=xERgBPnRJeYGJQaS0EQ6foPIiHSpL84bWG7GiIgmNp+tzxegH0d3KEl73BbkzOr6pvRB
	 t3yEDlawkQ5c40V0igs46UWFg6xKhnK68mLpSVPxQ9uQo5mJBXoY5eAKFRXI5AdOKEs5Z
	 kQQJl+Ty7JuzaLuRsEydsg0t6qIQdS0EeGhC2p9qZHsSuro/QqXqFhVCSk59S3tfQm/Q0
	 jq/Jbi+8GjNQeePAK1NW+Hx5QLbSnTL6jFTOW/oobepSvQckSh8q1VIYykJY+zi20VRvJ
	 Vnq6Pgw0muou7ag17XXRmdjTv1EmY59Q+DQ15OtPvQjQBYsvyoEPEfeu/pJhZZKL20A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJ15Ns7J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E415606A338;
	Wed, 16 Dec 2026 13:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJ15Ns7J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24F891F01562;
	Wed, 16 Dec 2026 13:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426920;
	bh=06hztSSHui7lfzkd9OXUg2efFIvDM8SF9dtdRnR4xqg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=lJ15Ns7JeQIwHM723subf1OSPKftYdxHil5KvnKL5NUe2oh+9Rt4SWPKKr8f4upHM
	 a/h0TgFDausebeyT1RVVidrCim+6U571RuStELz4wqbcrjdfArwxfLhPeylcLrE3S9
	 81DZJQpud1jkzEQPTdSb4PVYVU5FgMFOKk7IEqP+CN7DgRVG5vysdxIQggor2u8ObT
	 qdGaqHjJEAd6zC20DI2UQscoKRE4vrC9Qp9GJzwXmXxp6ZIGudXJyxE0gd0MQXBUht
	 RZEWmPOQ0NHeXWT7hSeVhLw/LjxW+tJJk1RFUQ8kMLYIM6YgKKmVEVp1C0zuA+sBA0
	 JeSczV9I9HnHA==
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
Subject: Re: [PATCH v6 1/5] rust: workqueue: support stack-allocated work
 items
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
In-Reply-To: <20261215-rust-workqueue-v6-1-9143688862d7@google.com>
References: <20261215-rust-workqueue-v6-0-9143688862d7@google.com>
 <20261215-rust-workqueue-v6-1-9143688862d7@google.com>
Date: Wed, 16 Dec 2026 14:12:39 +0100
Message-Id: <179742675991.1459736.8500369174771167972.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3889; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=F9ewx/XSd3wRlGzro28+rbp4u4f2MnGo1mKom638LZs=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrIo5QWdEVJF9wJw/FBaN3/WXK1P3N5mYzsexLa
 aW/Jta8bwOJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayKOUAAKCRD6UCkIqsW9
 0IDcD/9jAib/8Rg7y3ZKu1hrDbTu3ZXzqyKLn7q6VIDPlYnyRLtcKfRSVdpPHXV1BFxpCU6YrhF
 BBzjYhhsCEEyN9oHeudJthQZWLZawGwBbyFQOgbGbBxGQlqPp63tV3Vkp48OSrnXBPLAgcAZBbH
 a6KdStULCASPL8bxf99HgPqskHiscXnnbSebDHtspBMeBIZJIeGGA6+itHi33ByYdA3FK9ugFjw
 F5ExXcCILcBnDD6bVA1jfAL5qb1JL4QrkdjXdmMB8SyIuImixHlyy3KdArGPRj3AKGLLdxDxzY2
 rwwu/LSELT1xleLHsPMzmmcEYPZPn8+kD8WgsOJ9DoZrIBOC4n8sCKVLjCw8+sgIH9pUs94cmXF
 IfycegXUsLeyY9x+EQ5+5jlHKewxH7OtbgKqpHAvW2EDiIrRAEgOrpYfqEEHAblSlTarir0Po8Q
 vurR1ytyqudDVALPdFBoCZaG6WDTe/WlXXBtoYwafNPUv10RIhbGyshkhHlniGzFmbP6O1m9jpM
 bPDHLzOzUdPogx4jl5u/+sucOCdq2hxxjC5XqYQ9zh1YpF6Pci8/AkeVWNulXTAE0Gm/tUnfa1J
 4bHcaKj40cvJY2iGBwlzAhBzrV4gnWJPW4lQUtOMqYNqm7ybPBGvUP5Z2HsrHnSDTQx0plheMTp
 u4yNGNo3OngmwJQ==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

> Pass `object_is_on_stack(work)` to `__init_work()` in
> `rust_helper_init_work_with_key()` instead of taking an explicit
> `onstack` parameter, and call `destroy_work_on_stack()` when `Work` is
> dropped. This ensures `CONFIG_DEBUG_OBJECTS_WORK` properly tracks and
> cleans up stack-allocated work items without requiring separate
> constructors.
> 
> Fixes: 7324b88975c5 ("rust: workqueue: add helper for defining work_struct fields")
> Reviewed-by: Gary Guo <gary@garyguo.net>
> Reviewed-by: Onur Özkan <work@onurozkan.dev>
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> ---
>  rust/helpers/workqueue.c |  5 +++--
>  rust/kernel/workqueue.rs | 17 ++++++++++++++---
>  2 files changed, 17 insertions(+), 5 deletions(-)
>
> diff --git a/rust/helpers/workqueue.c b/rust/helpers/workqueue.c
> index ce1c3a5b2150..c8ac65a2aa06 100644
> --- a/rust/helpers/workqueue.c
> +++ b/rust/helpers/workqueue.c
> @@ -1,14 +1,15 @@
>  // SPDX-License-Identifier: GPL-2.0
>  
> +#include <linux/sched/task_stack.h>
>  #include <linux/workqueue.h>
>  
>  __rust_helper void rust_helper_init_work_with_key(struct work_struct *work,
>  						  work_func_t func,
> -						  bool onstack,
>  						  const char *name,
>  						  struct lock_class_key *key)
>  {
> -	__init_work(work, onstack);
> +	if (IS_ENABLED(CONFIG_DEBUG_OBJECTS_WORK))
> +		__init_work(work, object_is_on_stack(work));
>  	work->data = (atomic_long_t)WORK_DATA_INIT();
>  	lockdep_init_map(&work->lockdep_map, name, key, 0);
>  	INIT_LIST_HEAD(&work->entry);
> diff --git a/rust/kernel/workqueue.rs b/rust/kernel/workqueue.rs
> index a872f9fffb90..f7072dbbdf81 100644
> --- a/rust/kernel/workqueue.rs
> +++ b/rust/kernel/workqueue.rs
> @@ -481,7 +481,7 @@ pub trait WorkItem<const ID: u64 = 0> {
>  /// This is a helper type used to associate a `work_struct` with the [`WorkItem`] that uses it.
>  ///
>  /// [`run`]: WorkItemPointer::run
> -#[pin_data]
> +#[pin_data(PinnedDrop)]
>  #[repr(transparent)]
>  pub struct Work<T: ?Sized, const ID: u64 = 0> {
>      #[pin]
> @@ -513,7 +513,6 @@ pub fn new(name: &'static CStr, key: Pin<&'static LockClassKey>) -> impl PinInit
>                      bindings::init_work_with_key(
>                          slot,
>                          Some(T::Pointer::run),
> -                        false,
>                          name.as_char_ptr(),
>                          key.as_ptr(),
>                      )
> @@ -539,6 +538,19 @@ pub unsafe fn raw_get(ptr: *const Self) -> *mut bindings::work_struct {
>      }
>  }
>  
> +#[pinned_drop]
> +impl<T: ?Sized, const ID: u64> PinnedDrop for Work<T, ID> {
> +    #[inline]
> +    fn drop(self: Pin<&mut Self>) {
> +        #[cfg(CONFIG_DEBUG_OBJECTS_WORK)]
> +        // SAFETY: `self.work.get()` points to a valid `work_struct` initialized in `Work::new`,
> +        // and the work item is not currently queued because `Self` is being dropped.
> +        unsafe {
> +            bindings::destroy_work_on_stack(self.work.get())

Do we know that `destroy_work_on_stack` will always in the future be fine for work that is not on stack?

> +        }
> +    }
> +}
> +
>  /// Declares that a type contains a [`Work<T, ID>`].
>  ///
>  /// The intended way of using this trait is via the [`impl_has_work!`] macro. You can use the macro
> @@ -686,7 +698,6 @@ pub fn new(
>                      bindings::init_work_with_key(
>                          core::ptr::addr_of_mut!((*slot).work),
>                          Some(T::Pointer::run),
> -                        false,
>                          work_name.as_char_ptr(),

`DelayedWork` calls the same initializer as `Work` but does not get a drop
implementation. Is this intentional? If so, state in commit message.

Best regards,
Andreas

-- 
Andreas Hindborg <a.hindborg@kernel.org>

