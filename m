Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426939;
	b=y3d8iGjr68SuEVUn1NweZLNyhSjqHxmEWW1bwFlazSY36xJt3MZX2qr1Xc8a47OiK5A/
	 qNH2uyAsvK7c4zeAQdERVx4Fw5DD6f6zv+H0B6If3OBWxcYt57yfIvwUi5oEOupjVcjKm
	 E3pe5NlMbXRHDV0Y56qvWTwDf87X5MKNkLgP+DjLj0PIO0fH6JRNNJcbqhE2+RBjIWK11
	 RwoahcZa+7ZFL8wUcDxUsu/qKBwVjBUuW5Jkcmvv+dt5TlCH7vsmMMad5XbUUi3bU3cAR
	 V0ChdWpC4H8g9AQuwDQt+9qjOk4ZMna3E5wlCfcSnw9CaTdAOw7XgU8vFronyNNP+zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426939;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=krytKkj/fh88CAYdL7g2Ew0VLqVaQZYIcuk/CfFRrgc=;
	b=g63n/kKG53Grv3td4EJDUWFdfSHztRG66icYkDBtRtfpgzohdbx3euigUfrrZvmPGGns
	 C9vSlh/VU2d7NWIIRZxC4jWCJMXA6SlOjIe7pWehHuCzjxAY4H3tgULAmkZ8C21n5r1ce
	 xIiY5gqNIdgLTmgDGtw4OU2mNc0cf+qAfoNmbK02fuZTxJMu7hwJXgogUfCEEvwWUdtxz
	 SHZKVTTRowfTjFLhZyUEXD0Om8hOGRZO/jb/0vbPONaAGute0FjruPpINONSxWDB9ykLB
	 2rJGFJUfje/2znTC3lqizmGm3QQlT2q94tGb3eRiY2Qvh5M3WBeoaXH6GE8TFhN4QXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGMGh506;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CDFF606A31D;
	Wed, 16 Dec 2026 13:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGMGh506
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 315D41F0156C;
	Wed, 16 Dec 2026 13:15:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426939;
	bh=krytKkj/fh88CAYdL7g2Ew0VLqVaQZYIcuk/CfFRrgc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=PGMGh506Fpd2+MU1QyqO0xZ0xVkuTWaSZNTU/YFiXzTog1ScSZEKgRDkFDYkMjrSc
	 lfddyeIMDM22ijS2OwDYYL1kpHmOUlacmDdHW7P1q4IvZVYs2vXtExLvLZ1pxgvccA
	 d8kcJuh69qAzx3wZJGPn7c0I8tiICw8FlwAlkIlYFKxEh0K+BuToOZlbBfRNCz/dNk
	 T7E/Zsp4WYNst68E+vDj3EpTlhyOWYcv3fmSn0WnW4mSQCrEs4hxW82RcHSBTi56pQ
	 MFw4ZbMuZj+EwXTcO2jxiz1FudJLQItObxKw6DjNkn2ftfv586XndOFE7xXGm46Oqy
	 gewQ+kOfz7k2A==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 5/5] rust: workqueue: add ScopedWork for non-'static
 work items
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
In-Reply-To: <20261215-rust-workqueue-v6-5-9143688862d7@google.com>
References: <20261215-rust-workqueue-v6-0-9143688862d7@google.com>
 <20261215-rust-workqueue-v6-5-9143688862d7@google.com>
Date: Wed, 16 Dec 2026 14:12:39 +0100
Message-Id: <179742675993.1459736.14654694143874705708.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3310; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=tgshEindcpxPgVElPWQ8edvHioZ+ONxEU71qGHsc6ls=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrIo59q9vc7H7c1rLKHyucETuPitdKFyLp3pNtn
 S6MSgMFGfaJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayKOfQAKCRD6UCkIqsW9
 0EQuD/0atJslPnKYie+xTT/Q3QPiZlbUENZPSmgYv4MYdEBsYZjqErDgdF3nt3QmzzOJRD5Yc2u
 xiktcQa/EjWOzos4X2G3m4eWrxcI1oBRNGj3EFfS3bs+LBBJ5qwrNPyM66GUzWK1icduW6l/PlE
 7lNrQhZwG/cTTAhKY48zsyhzq+g7qFbsuryHz7cmXMzb+GFW1ffd4z2jC7Y/BLRTSpLXPctZHeG
 6fDpiE//n+fM0psku3fbk6n7EINR9eYfxaaR/XVVlTGCJE7g9kubNYc9ViEKdKXuqT45yE871PM
 bnGB0qmEv2aPfIxaoy47nrrp0HIWWWPXl6ya1YIsagTFlTaFtKC1L9A4pW7dv6SZpzYE1WMytwL
 63qM75kk9CMTOtmFbYKDkvRK4Z1nxG4U/lxiiSMm5mjzzdCYGgJ46RqpMF3uVX4mogfhqJqj//9
 5T/nLcVZYEeaLmOgyuWWg9dc9Syayml8vidi9j6PwhKJa7/E5XT8ItovdcdBbQp8Oj1wkCj0GuH
 KisvG8rwMxH02TukSd32ogsQQEdRJMBAPIJnC0ttgf60ZaN1IA9HBsjcpk7ZdCQAeR9kW/37PVw
 WqgYFEOkmjJhTGefyJ70zufWWEcGYutT/q/HlcjT6Yu5BFWsnQjIjBbokUMq/9Fpxpl/j+Oav5G
 YSG4ejweGMedneQ==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

> Add ScopedWork<T>, a work item wrapper whose destructor calls
> cancel_work_sync(), allowing T to carry non-'static lifetimes. Ownership
> of the data is not transferred to the workqueue; instead, the
> synchronous cancellation on drop guarantees the work function is not
> running when the data is freed.
> 
> The ScopedWork<T> abstraction must ensure that the non-reentrance
> conditions documented in Documentation/core-api/workqueue.rst are
> upheld, so that it can rely on cancel_work_sync() waiting for the work
> to finish. This is done by tying each ScopedWork to a single workqueue.
> There are a few ways to achieve that:
> 
> 1. Refcount OwnedQueue and don't run its destructor until all
>    ScopedWork<T> instances are gone. Not used because we require
>    elsewhere that destroy_workqueue() waits for all work items.
> 2. Store a &Queue inside the ScopedWork<T>, and use it in enqueue(). Not
>    used because it adds a lifetime parameter to Scopedwork<T>.

Type Scopedwork -> ScopedWork.

> 3. Refcount OwnedQueue and wait for refcount to hit zero in
>    destroy_workqueue(). Inferior to approach 2 because most
>    ScopedWork<T> use-cases will store both in the same struct, so if
>    this approach works (i.e. doesn't deadlock), then approach 2 also
>    works without C-side changes.
> 4. Store a *const Queue inside the ScopedWork<T>, and check it on
>    enqueue(). Has the disadvantage that you can pass the wrong &Queue to
>    enqueue(), but used in this patch to avoid the lifetime parameter
>    from appraoch 2.

Typo appraoch -> approach.

Could you elaborate why a closure based approach like used in HrTimer
`start_scoped` does not work here?

> [ ... 257 lines skipped ... ]
> +impl<T: ScopedWorkItem> ScopedWork<T> {
> +    /// Creates a pin-initializer for a new scoped work item bound to `queue`.
> +    ///
> +    /// Use [`new_scoped_work!`] to automatically provide the lock class key.
> +    ///
> +    /// # Safety
> +    ///
> +    /// The caller must ensure that the destructor of the initialized `ScopedWork<T>` runs

The first half of this requirement ("before the memory it lives in is reused")
is already guaranteed by the pinning drop guarantee: ScopedWork is !Unpin and
can only be created through a PinInit, so its memory cannot be reused without
the destructor running. The only thing the caller has to promise is that the
value is not leaked while T borrows something.

So for `T: 'static` the constructor has no safety requirement at all, which the
SAFETY comment in the new_scoped_work!() example already hints at ("`MyWork` is
`'static`"). Can we offer a safe constructor for that case, for example `fn
new_static(...) where T: static`. Or a separate macro arm, so that drivers that
embed a `ScopedWork` with owned data next to their OwnedQueue do not need an
unsafe block. Then we can narrow this safety section to the leak requirement.

> [ ... 121 lines skipped ... ]
> +#[pinned_drop]
> +impl<T: ScopedWorkItem> PinnedDrop for ScopedWork<T> {

cancel_work_sync() may sleep, so a ScopedWork must not be dropped in
atomic context, including when it is embedded in a structure that is
dropped under a spinlock.

Best regards,
Andreas

-- 
Andreas Hindborg <a.hindborg@kernel.org>

