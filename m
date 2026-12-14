Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797266981;
	b=lwrJY7TCJs55a10nWy+4CIB2oksYIBRo6PJfDGrHumN2Zk4LSEcXiVK5a9vdc02cNSNw
	 JX/oX1NvFzyyER9hSvEK2amTfk2F/d1bjReQjRuHHT3f3mZ7TfIprk/Ve0bwC6I4GYt+A
	 Zr+O/g2eFJWRM24hlu+nC39wVEI4s5Ph+YqiIHcugYRJddGrjHocKvfxV3Cyi6XddjFsL
	 tVNusE7ya2+dqXopLikPu9PlG7OiF0pgI9G6aFS7ER7J6gSJ2tJiUTvkby4ZACfLuoYCJ
	 8OeTTCTYS/LzKMl7CBHkhnWP8wtrBRAtitJHFDUaq0fwos21PL+f47sxVo0KorwNxfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2/jaEdybKeZXN9ia28NDKA3gkxUnag58no4gByhYbx8=;
	b=ikYh516MvaQCbC8J7qek3RzH11h3TDx80okJ41AO0A4o8/co2PW3nDRMdlBm3XtVIZER
	 x5crCpfTPGQ4zGc4KZpMGm4pQoNDeNwiiu41Tt2aVOy9rZb3LdM875VnB6TmL11imJklN
	 zKpvHSh1pVAVZgQvmYD4hlRXcjq+JK6NPXL9LyRx+5hqBb+CwlDTLeQlX31w3/gb/YXBp
	 g/fN8zP8vuSSTOe9Gbhln2nEs1Rv+9gQMSwm91IkM9Yk5UtYPUpRzTMdzkzQteO6/YSH7
	 Kw27bVj7o2AAl1eMyfJYduRgYICFd4Lggpwk1TUSm/xJ2H8ZGDO2DW9iajUT05qOZRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RiJjTZkN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA9C606A6A3
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 16:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DA9C606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RiJjTZkN
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so30982085e9.2
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 08:49:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797266978; cv=none;
        d=google.com; s=arc-20260327;
        b=GOQVnCrEhVc428NIhrbu5OYrOnvurDiPyu1+eW14tVgrP0TiHIno0yUltq1JI/yJll
         e9L9U9QLOCOi4V2AbAqhETc2KZusTuCgLbxg21ioGtpb7bI7P8WXo4XXb7kJS/DzMSxL
         //2vDMn9nzgSkg9DmiQ/Fns0AYnnZZBOdFNah2WLzZaa1WorHOEXPHVMhL96ee54FNO8
         1vWoMWJp1G2w9LVciXOESUSe3sx0PNlEhc1dhWUzLBWOjkDq/Ky8dsG7DGOlIyzqtCgl
         gMXDxzPLUxJ9HOjnEojCatS1DV/xGf2YS/fXVPFuWc3cXU9N9Qa/POT8kUuKYr7K4JOD
         5qmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2/jaEdybKeZXN9ia28NDKA3gkxUnag58no4gByhYbx8=;
        fh=qeIEpvx9YAjaQw0bNlq+AUz0UhUUJve/h7tRXhBswbU=;
        b=dk52DTnup0lwjlaf32RGKHb8xQAXIX4zMWPfJ7tYfDnMRUBuZpoLu1MGHNYXSiaP4J
         3zhXikzfpFVEI7Z8CEoQ0BTMZOK46JBV80bhowKpWLc5/QklmkDwfDr/a1KP3jPoENNO
         s9Up8esHym2OXBcvYm63LdVKrrGG4yZDjqf7O1WielXSo5NXTmqylthrSVYodUcVAMxl
         7feswr8ZfipnzdiB7jY57q1/V8BkwPdluhfM2L9OdDlobX9C3v2Pck34CJ3S6QZ6dilj
         oSWxyL05NDwEZZvS+YR/Bo4Lh4tFDItp0cEIv8qAgDYFvWoEMeMPmacn0Qu1riaPpBwk
         2Y0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797266978; x=1797871778; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2/jaEdybKeZXN9ia28NDKA3gkxUnag58no4gByhYbx8=;
        b=RiJjTZkNH4cMnOdbgMyqA6abLIcPRx7gv76iOlAwhAeeH3G4fJtAz+4RTzDDMymexW
         u7Wsfsg11p42ogpH1d3uLRRHc7lKh9+mAlF3eWN/pC5AR00yYNsz6xvOtAvMV5HafrI+
         G/sYtOfVgDc8Q4oP687WUg7IOjw3ZtQ0zP6DScN6sGYQLzU3rgdnz/MUEN/ydfVA8ebV
         0XCxl/8VY8UKv+Yn/5GN3WZGXOqby3R/hydQd4GuxfNCAurXcqmnqy597yFEJj/Uo+ax
         e7aWpijsZcve9iaoEmrcYP8H5HH6HQVF+Hfe4j75OXcRAK/30WsbIxm7356Ce4Lvde7s
         e42Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266978; x=1797871778;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2/jaEdybKeZXN9ia28NDKA3gkxUnag58no4gByhYbx8=;
        b=WtGqzqmC/pbFO+U6BhDNd0CEfwxub8Jm5dWTjhUAZ88b9fKaYEYaZDPcvAT1hj9V2J
         tIaTEx2kqGp5VKTfUmrv5nnfL/s0LXQrISUk7jwyyU+uZ50lfTWFM/LRv9VpcKG599Xn
         54k0S/cO0adnXsMmASVMPLaEqmg0pSVJ84SMw4qmPRuudmDSrbrx53lwZ3QVQJx7eH6H
         uzVysR8H+LjODbOlRs2TglM5kJemzLGSQkk5LVzAlIrvL9itBrIluE3nRwrL8PokcX//
         Kh+OMCahERIbeLby4DtN+YhJpBYg1n24bZOiFgPCegyPGCN7525ru+fdfFJyhP2crkcM
         in3g==
X-Forwarded-Encrypted: i=1; AL+hErGvzbEDh96Tgcr/c0/OD90dMccg3jtapDktYMnsGy2fEAuFFP8GWJTc6KdHgilc3kUp9ZY0nTzGJJvcbWhlLQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z89BJEOYjRF8Adhqq0NgignXe2BUMDpCxiKw6ChZElU4PQnedb5
	1ud118wkQb+8iuWYJCJm9WMFHLtbm29ST3iw38m5j7Nk4NA9o+MuP0FK5+DNRlYY75GFQrt+BfE
	ubwZKsDuFi+Cs4fnN0j8Cpp6njAwgZ0vJ2DKG5dd0
X-Gm-Gg: AZFdTZcS6Difatc8IItqHhS0xdoqDXOXvcqOn/Vja2KYb/VFBlmFqUhRL5VALKHC0zz
	kBhFhphenKkx0fcGkaqFwxPPukLdW/HeBktXEsZ8GmHCKCwSfpaHUlB5Tnq4GDdKu2HzGFLQIPp
	yG268tCMHjw30GT631TWG1J/zd1PqVUU53hmbbDwU95JKk9+5LUZrGpVequjP5Xh4D2uorMbPBP
	5hgH/wvgv2qJAt+HnbNZdi0eC5/ksjLZvgm//xvHB3aGS4FqYmCVcfezT6HODnswwqthk8G5hqD
	tweT889Uc6iJpS3SCV7sXPV0J3XFgKaVqV3oVxVivkUXbbZWS7oJdeZd8EfFJZUUAnAqh4Nml6m
	xa9H485j0op29+mWj4+yTC0nwVppZV5zbw3eOqfkNnAdQs24JPefGyX3hMACKsZduoaPh4P1Ryx
	OUmbSatiBk0D/qebXs49geIqcUDlMGQeJ7Wzk=
X-Received: by 2002:a05:600c:b8d:b0:4bb:aa4f:c01d with SMTP id
 5b1f17b1804b1-4bc36816e4amr134470265e9.1.1797266977298; Mon, 14 Dec 2026
 08:49:37 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113-page-volatile-io-v6-0-5603e527c919@kernel.org> <20261113-page-volatile-io-v6-2-5603e527c919@kernel.org>
In-Reply-To: <20261113-page-volatile-io-v6-2-5603e527c919@kernel.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Mon, 14 Dec 2026 17:49:24 +0100
X-Gm-Features: Aa3M54ol95TRAldS8qlAEgigigf7MrLjWLegGhCKpJsgIXN6hTPxiOfzNv2xLAA
Message-ID: <CAH5fLggy1YryUuZV7pvAgLB-D0wHx8-1Zcp55mskr94c0jbFdA@mail.gmail.com>
Subject: Re: [PATCH v6 2/4] rust: sync: atomic: add memcpy
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Mark Rutland <mark.rutland@arm.com>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Lyude Paul <lyude@redhat.com>, Abdiel Janulgue <abdiel.janulgue@gmail.com>, 
	Robin Murphy <robin.murphy@arm.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, linux-mm@kvack.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
	dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 13, 2026 at 2:15=E2=80=AFPM Andreas Hindborg <a.hindborg@kernel=
.org> wrote:
>
> Add a helper to copy `len` bytes from `src` to `dst` using byte-wise atom=
ic
> memory operations. This is the concurrent-safe counterpart of
> `core::ptr::copy_nonoverlapping()` (the equivalent of standard C's
> `memcpy()`). Because of the atomicity at byte level, when the copy races
> with another concurrent atomic access (or when a normal read races with a=
n
> atomic read), or with an external access (from DMA or userspace), the
> behavior of this function is defined: the memory is copied at (at least)
> byte granularity.
>
> The helper is the building block for higher-level copy operations that ne=
ed
> to remain defined under racing accesses, such as the `SysMem` I/O backend=
,
> which copies to and from memory that may be shared with hardware or user
> space.
>
> The implementation forwards to the kernel's `memcpy()`, which is
> implemented in a way that byte-wise atomic memory load/store instructions
> are used.
>
> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
> ---
>  rust/kernel/sync/atomic.rs | 36 ++++++++++++++++++++++++++++++++++++
>  1 file changed, 36 insertions(+)
>
> diff --git a/rust/kernel/sync/atomic.rs b/rust/kernel/sync/atomic.rs
> index 6d27898add42..d25627fa6557 100644
> --- a/rust/kernel/sync/atomic.rs
> +++ b/rust/kernel/sync/atomic.rs
> @@ -848,3 +848,39 @@ pub unsafe fn cmpxchg<T: AtomicType, Ordering: order=
ing::Ordering>(
>      // per LKMM.
>      unsafe { Atomic::from_ptr(ptr) }.cmpxchg(old, new, o)
>  }
> +
> +/// Copy `len` bytes from `src` to `dst` using byte-wise atomic operatio=
ns.
> +///
> +/// This is the concurrent-safe counterpart of `core::ptr::copy_nonoverl=
apping()` (the equivalent
> +/// of standard C's `memcpy()`). Because of the atomicity at byte level,=
 when racing with another
> +/// concurrent atomic access (or when a normal read races with an atomic=
 read), or with an external
> +/// access (from DMA or userspace), the behavior of this function is def=
ined: the memory is copied
> +/// at (at least) byte granularity.
> +///
> +/// Implementation note: this is currently implemented by the kernel's `=
memcpy()`, which is
> +/// implemented in a way such that byte-wise atomic memory load/store in=
structions are used.
> +///
> +/// # Safety
> +///
> +/// Callers must ensure that:
> +///
> +/// - `src` is valid for atomic reads for `len` bytes for the duration o=
f the call.
> +/// - `dst` is valid for atomic writes for `len` bytes for the duration =
of the call.
> +/// - The memory regions `src .. src + len` and `dst .. dst + len` do no=
t overlap.
> +#[inline]
> +pub unsafe fn memcpy(src: *const u8, dst: *mut u8, len: usize) {
> +    // SAFETY: By the safety requirements of this function, the followin=
g operation will not:
> +    //  - Trap.
> +    //  - Invalidate any reference invariants.
> +    //  - Race with any operation by the Rust AM, as `bindings::memcpy` =
is a byte-wise atomic
> +    //    operation and all operations by the Rust AM to the involved me=
mory areas use byte-wise
> +    //    atomic semantics.
> +    //  - Copy between overlapping regions, which `memcpy()` does not su=
pport.
> +    unsafe {
> +        bindings::memcpy(
> +            dst.cast::<kernel::ffi::c_void>(),
> +            src.cast::<kernel::ffi::c_void>(),
> +            len,
> +        )
> +    };

It was previously believed that bindings::memcpy is not treated
specially by LLVM, but it looks like that isn't the case (or if it
used to be, I don't think it is anymore). Should we ask Rust about
using the unstable volatile memcpy intrinsic instead?

Alice
