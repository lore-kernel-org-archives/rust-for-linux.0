Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554152;
	b=oPd12Ulr8kA436Ro+jmbu7ncYk2ab1ZsefTs/f33tdRgiA377vbUUwPHs3em1mZromi+
	 OuuAzXl8OMcQ8hU4VEmnvJ2UyCswtmvTbB58Q8OOcQ1PF6DpTuNiGGaWsXbl0auzG5GF2
	 b8BvXk+XlctZhsu7NZQTxGnxXOzXxSRUSlMiyskcT6MrLjhRo3IQPAO0w20FR7q6FzX6A
	 u+pZIlTylJUG2j1UAqiCXs5KJ4JyDSRuqsGppsD9t4bnpsgMPA6uarql6d4H7X35Isj+P
	 CQ7aQgi2lB+PzJ6eY5BA7jYSBbiIMzyU8PyfRKEHJK0AbgmYC8w90UQyfExFAduk/kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554152;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=mosXnIfBqAWz7aPLrRAhCrJy34njL3zZXfX+EaNcePc=;
	b=Ue0FVVv04btKhFvpFcdFTTpO689kVJHAriyXk9k2TBGtxreWrVvnU3GSSrp9yMY4W6Lh
	 t8/sw28kW7pCSgw03WYrmXGEhxwS0AGjtUaz+UmUAkVrEL4nALQTNaXazh5QKSogFQ7Ah
	 yAOWoMG8i5zuZmSJXTxa9UE4TNgFti2E1vKzwgv0bjxhkXZhWLLiTqcBXlzLx+yRK1q5u
	 9G3lK1attbdgusD5HRAEQFTT1TPB3nWCDPfL7wyTsZdU9w8TAT8viOacES6lFWofIQFAV
	 6s5qCMxuyp9VBEbsLES9Ij5gtLpYLppfnobvKow4STfZGTjoXkE61kFgWQZ6SyLDfqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKqBGJTm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A84A8606A31F;
	Tue, 29 Dec 2026 14:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKqBGJTm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE7BB1F000DC;
	Tue, 29 Dec 2026 14:22:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798554152;
	bh=mosXnIfBqAWz7aPLrRAhCrJy34njL3zZXfX+EaNcePc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=eKqBGJTmJ4Ia3o11EhkFx5DTpA6Q5LW6uUmmTsqaeI044sLp/AgcBV60J3bB2sIpA
	 A75kto4Lepb0KSby/ICyJplH/d5HcoioaBeNrRneQayhchlvnz7yUu6ZB3VT9WIzsR
	 l4lPrUX65fCguve047EgdoW9bPIayM/FNuVIi/lzpFNZ9EE650jKeGS6ts8mLJPRP1
	 bJ/H/icOaAzjJjJpZE3qDlilyaexsCPZRLbIrahNdXgSV1cIFzzklrg5nonuoWsDmi
	 SroGVTdmJTwBSvIkvMTxEaojdrshzq4OvP28hWDYqXNxTt46GG+u1WoXfR8TazH28L
	 ED4pSR0PXk6yw==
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
Subject: Re: [PATCH 2/3] rust: drm: gem: shmem: add mmap_callback()
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ke Sun <sunke@kylinos.cn>, 
 Alvin Sun <alvin.sun@linux.dev>, Sami Tolvanen <samitolvanen@google.com>
In-Reply-To: <20261223-b4-mmap_callback-v1-2-b20e6c9e5943@collabora.com>
References: <20261223-b4-mmap_callback-v1-0-b20e6c9e5943@collabora.com>
 <20261223-b4-mmap_callback-v1-2-b20e6c9e5943@collabora.com>
Date: Tue, 29 Dec 2026 11:21:55 -0300
Message-Id: <179855411592.399687.14155929329104205705.b4-review@b4>
X-Mailer: b4 0.15.2

On Wed, 23 Dec 2026 17:28:49 -0700, Deborah Brouwer <deborah.brouwer@collabora.com> wrote:
> diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
> index 4c3943d9af7f..b534ac37f8ed 100644
> --- a/rust/kernel/drm/gem/shmem.rs
> +++ b/rust/kernel/drm/gem/shmem.rs
> @@ -160,6 +160,28 @@ pub fn dev(&self) -> &Device<T::Driver> {
>          unsafe { Device::from_raw((*self.as_raw()).dev) }
>      }
>  
> +    extern "C" fn mmap_callback(
> +        obj: *mut bindings::drm_gem_object,
> +        vma: *mut bindings::vm_area_struct,
> +    ) -> core::ffi::c_int {

c_int is in the prelude. Please use it directly.

-- 
Best,
Daniel

