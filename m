Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564500;
	b=bYp+xCWubC12ZTvx6/zV7YFC3+F6snjk0Ho+vKRv9XTZjxSWTRq1FCpm/X0GN293XKHZ
	 4uBaoOq4KICANLiOYnvnu8uUxKrNxuuK4Q53jBG+SAgAn0aWn8ouR2XiGkhO/L/t6jbF1
	 YXiYY0U9GvrkIprvoXupGK4kXKAopyfSBbwSpF0TDklGUPVIiP1msVgJ4FfkiNWNGFUJn
	 WA4jPkH4MJJl90li/9meLLvUehRoxyqE0qUQA4xc4GHXDIXFqrsKepC7cdMSNceupMGKk
	 M35y2wn/bUMm+6rbhyR1N4P1acJJJThk2BmN/7SHHqxalMXbHOuGg0WMnoi3ckDp/ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564500;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=eiQJ2T1ZtIWO683RY1dw42KdyCaAjKhz8NLvm/ou74w=;
	b=wYaakKhE0arBc2++HDp5EHBFHHFujvtWaBRyARgDhTSVw1bAFUOEVttvl37kB4TFl2rV
	 sQz2Z4PumXzCEhOx5AJgJrUc07cq4XEnLMMURoHyniX9KHh0f1gbpVNgwyezxhEo1k139
	 bsBemNFNfckzA5vLhuzePFJ9D387hSBDC9EPky1WvoBM/cZHXUu6XDemNHYaOS1YpFVSh
	 yfu8s+lRbsZYZunyMsJufWdY4pnUt+BViOr6KLXSf6Zrx+Xo8Sx0zWn02+GIyifuen1Ew
	 FBK56+z9fE9/v1E1vL0mRPeTvtsp52AymIB41K9riOe8sWMTnN/ppK2fOIgN5s6oPVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C/9y2krH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EBF6606A31F;
	Tue, 29 Dec 2026 17:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C/9y2krH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 042A31F000D9;
	Tue, 29 Dec 2026 17:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798564499;
	bh=eiQJ2T1ZtIWO683RY1dw42KdyCaAjKhz8NLvm/ou74w=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=C/9y2krHllHfR/Bu+7NLfTLJjDm5xs21vSz3oEdnPZj/GpThcz5pySsvw97HyCdQW
	 bq6s/mX96e2FlaU0vFYnK6K/SKlTzuslLotSo3PB8TklGs/pSbKd3rhuopZbTRdtRN
	 Hm9bS4lMqc+Ff1GFeKawKEvUKPboUFS1GiwVqn0Qaaz6R4pPhMdu3tVSjXc3G2MuaK
	 JDokfdLP8tUajLVKnxE1ey3yDPNywouBKs2GQyV+GJux/3RJ7jloXD19Xm2MkFOIz4
	 rXEILKS+RnBg05hawSbwJr6mGTH4BGK8vJ3eCPjHFmJ0I8xI5EBxaCjoM5DnO3ERK+
	 0GJqYeR8v/Ijg==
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
From: Daniel Almeida <daniel.almeida@kernel.org>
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
Date: Tue, 29 Dec 2026 14:14:33 -0300
Message-Id: <179856447327.556170.10091851342283086419.b4-review@b4>
X-Mailer: b4 0.15.2

On Tue, 15 Dec 2026 11:57:27 +0000, Alice Ryhl <aliceryhl@google.com> wrote:
> diff --git a/rust/kernel/workqueue/scoped.rs b/rust/kernel/workqueue/scoped.rs
> new file mode 100644
> index 000000000000..7f2b54cde28b
> --- /dev/null
> +++ b/rust/kernel/workqueue/scoped.rs
> @@ -0,0 +1,429 @@
> [ ... skip 215 lines ... ]
> +    /// # Safety
> +    ///
> +    /// The caller must ensure that the destructor of the initialized `ScopedWork<T>` runs
> +    /// before the memory it lives in is reused and before any lifetime in `T` expires.
> +    /// In particular, when `T` is not `'static`, the value must not be leaked (e.g. via
> +    /// [`core::mem::forget`] or by leaking the allocation that contains it).

Dropping this from within its own run() will always deadlock, since
cancel_work_sync() waits for run() to return. We should probably document
that.

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

