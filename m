Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736372;
	b=XuAwG0okE/GMKeuO6d4RMMDZA6xVhPYmC3nYiH57Xz2pEeaJfUNLf9rPMx4ihLtyo34b
	 4rGwiMNwUz+hMcdji5Vctizj6PiKFR+8hrOUa5AJl5BGWOx7+9ZJHVPnK3JSApUJzla7w
	 DyilIzdeWdqLGQkZYB5dDghOBgLEL7x0JkxnU26a+/VLZONYbBA3DDJOVH06czoAIkQAt
	 Y3/7JcAToujSb9r1RFPwtzDHtQs08/YYMDQDRf+r1Aex8Gzso59zcbFrtBRZ1iALyZpFc
	 eT9c/2UJWWvXIJ8K5EUfdldKJg4ij+/bL8tY1OHydNgvHWcAiDs0f2Xd5+z7eSdJ9sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736372;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:To:From:Subject:References:
	 In-Reply-To;
	bh=6xeYxqH6x7PxK2u9DlCHN8qdnhEiKDM4MMzhbEQPhf4=;
	b=dl8IpRoTC2K14gROi2FpARQWXIFSZVDxB8vRAhRYrTnAC+CIOI7aKD2ZuuPXb7aTNzGA
	 VnTlxpd+6DjlyqnNfCRpw2pU+WTTP6ddFmd+OwMNXp4izRsWYtpvTVAw5iFANj4gERrAd
	 UL/QDI6vWNDbEFoMPw4yYxaBI28wabYltBlwC8KYLlGEhX+7wTsxbax29MnuchSZMOj3r
	 FwyKQVhkR2Cd9KICTawe/qZUo91d+8Z0sOSAEQQ33zMNYX2p6nrbY9Bj2yNCB++UvGz5V
	 /UGKZksB2430rVyjSppvjZOuoG8WD9TtdmFnxv5ZMPcLf6gr0DgW+AfFu5/UYHa+8LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4LHLSlf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E5DA606A31F;
	Thu, 31 Dec 2026 16:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4LHLSlf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B17E1F000C4;
	Thu, 31 Dec 2026 16:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798736372;
	bh=6xeYxqH6x7PxK2u9DlCHN8qdnhEiKDM4MMzhbEQPhf4=;
	h=Date:Cc:To:From:Subject:References:In-Reply-To;
	b=W4LHLSlfR1NLqxOcGKQd+BPYPl9mn7SYuir4lfASLQ1nhy70+WUHu8cZQGqto9pDe
	 j3DIPksINqjD3RmJY8iNt9qKEqcXL41YmV7v7WAgDtMJsCxvbJbbEpAz9RMs04PQPb
	 p1FjJOcNJmaHW4+dws5COD7sZcbxRThdpq0KjjNdFmGMa3JnMgfIXtqkXjvW25yVcX
	 WGCYAz9hsXzJLAnm4qVvo6cZtOJ+9HTe3BkFkLbW3kinvELEnrS3WabeZLYMlOC59g
	 FUizbvaGfBnoLr/7ZmCwXL8tv+9z98aPxXXact68hOiTzR7SmAn3l20Uf/oKZtJICx
	 vlyNVGtREH4RA==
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
Date: Thu, 31 Dec 2026 17:59:27 +0100
Message-Id: <DNZ2TRGD4JKN.1428FDBJNSGSX@kernel.org>
Cc: "Matthew Brost" <matthew.brost@intel.com>,
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 "Alice Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>,
 "Simona Vetter" <simona@ffwll.ch>, "Miguel Ojeda" <ojeda@kernel.org>,
 "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Trevor
 Gross" <tmgross@umich.edu>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, <dri-devel@lists.freedesktop.org>,
 <rust-for-linux@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Matthew
 Leach" <matthew.leach@collabora.com>, "Deborah Brouwer"
 <deborah.brouwer@collabora.com>
To: "Daniel Almeida" <daniel.almeida@collabora.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH] rust: drm: gpuvm: store the driver data in
 UniqueRefGpuVm
References: <20261126-gpuvm-data-in-handle-v1-1-47b1e9928f20@collabora.com>
In-Reply-To: <20261126-gpuvm-data-in-handle-v1-1-47b1e9928f20@collabora.com>

On Thu Nov 26, 2026 at 9:44 PM CET, Daniel Almeida wrote:
> GpuVm<T> keeps the driver data in an UnsafeCell<T> inside the
> refcounted allocation, and UniqueRefGpuVm hands it out through unsafe
> accessors. Only UniqueRefGpuVm accesses the data, so it does not need
> to live in the shared allocation.
>
> Move the data into UniqueRefGpuVm, which turns data() and data_mut()
> into plain field accesses. GpuVm<T> keeps a PhantomData<*mut T> so that
> it stays invariant in T without the UnsafeCell.
>
> The data is now dropped with UniqueRefGpuVm rather than when the last
> reference to the GpuVm goes away, and UniqueRefGpuVm is Unpin only if T
> is.
>
> Suggested-by: Matthew Leach <matthew.leach@collabora.com>

Please add a corresponding Link: tag if available.

>  #[pin_data]
>  pub struct GpuVm<T: DriverGpuVm> {
>      #[pin]
>      vm: Opaque<bindings::drm_gpuvm>,
> -    /// Accessed only through the [`UniqueRefGpuVm`] reference.
> -    data: UnsafeCell<T>,
> +    _invariant: PhantomData<*mut T>,

Can't we use PhantomData<fn(T) -> T> for this? I generally prefer this as i=
t
doesn't suppress autimatic Send and Sync implementations.

I think it would also make sense to add a PhantomInvariant type, as this is=
 a
repeating pattern.

Please also add a brief comment why we have to require invariance.

Thanks,
Danilo
