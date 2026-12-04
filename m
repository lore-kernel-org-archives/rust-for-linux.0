Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796394112;
	b=p+tZQAbrSUTYs9PT3m3AgiB0st1WtzSmTj1vUwTt97qlGcp3yZzjBpcecOtynHFihqz8
	 uc5YyRw/b/a2G0fcQBLyghV4q2wiCwak0ncyJAVqNyHWnXqnQrf5v8jZwPxOqDg/FZyDA
	 HdMPRrr2X/kCRMQMOt5UXyZi+jNM69cFueE91V6Z+CzXZmcXOUIKMfY+MyBcwd7Q0fKp0
	 E5psu1TiHIO0PAcztZ7mxIR+RMU7F9tHy/ghn1sEBNChko7YWMUF7P0Fazd6kO1I1ztm0
	 85HnzIsViojtgP9/fK0S7Pjt0mgAlYOmagpuximtA6kAJV+BoPe7sE3lgIq97N3/nzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZJnNEA8B7j3U7qRhGjylwa4C96/pUoSdPsDqc7fsOkI=;
	b=WfDV1nv6Xxqk0KvE31ewW4A4UgriBGaiKTzbPxKtWyeXDYvgROcty0dgLPT7ek3OOa3/
	 mLSRnPl2P9zXg6I054YUilZzkmkcRWStyVC0f/cXmAQmyPVThCrBzUT+MwAUgzycqQ+0H
	 bmljv8dttqqZpU5S9Cb2FglT+QBa/HKXhXcVxENXwWbs1VQbLbKotxwaA8snsX3qheGCg
	 F6RAAU6S7yVdD+1CVsJXLvaNcUbYnkFbgaPG+Xw/7dRPrdz+fFHXn0WnWyQd3USR8hD3x
	 vQfbb0tDghr6c4zH7UGCgZ0NfV/eTvE5l+ALOQP/pydoxT1CDtzNVCk4r3svjfCBu3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DACQTEHg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80767606A32D
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 14:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80767606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DACQTEHg
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso8941095e9.1
        for <rust-for-linux@vger.kernel.org>; Fri, 04 Dec 2026 06:21:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796394111; cv=none;
        d=google.com; s=arc-20260327;
        b=e5P+7/q4AZqK/kZe3xBqYG15xsdtnAEGrnr6dZfJoE9IeMvcYc62ThuCKOpF+MQcWL
         I5DzxaTQzlxNVdHlv6au1bmiZ0PKgfuZ8NBR2+Ui83XrBLRg/otoa9Aw6sUGcRmvYLSM
         w5tTT/03ey1lUJQfGVZwq2idrhTRCDKK/ZMoHN93AV3g5TjhHc1IenFMAG/L/0cD2vRZ
         F8qbZQ1t5LHNEYWh60BAOOxMqIMHtCbhcUxVTaM7ay1KC0f3t9mLtadbIb+5FQL5C02r
         70AMe2hpZ7e2kgbMZuO3qUQMRv4R8dO8m0wdotZRZhIq6zw9PY9JxHgr8zSnizB+mtLL
         Ubxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZJnNEA8B7j3U7qRhGjylwa4C96/pUoSdPsDqc7fsOkI=;
        fh=uZXGPLdV+vgDpar/zpD2rxX5L6G9fJGuLiymHmrE1Ac=;
        b=WeL3OVP0+iu1bo1AHIy/ZOOMOX5wEd2U8NOHkksErqpFpJESpn8eta+d49KT8ly7w/
         1vDAGOhwazd5eEDJ1pEdBBOKskeEgpEGSG3XfTY/BNrek/6mnOS3bg9Dpefcf/oj2k9f
         R2xR5xIhbDgJV21ZkZKe0z1gj/6ncuaI+sSE3gZZpkCF/3BAgZ53MIY9DIJ7l1kag3Tp
         k7WRFuRLmblE4wPPSUnsMoFGqM5TxZnnuUYHaNKKOJh7ZmTUDiOtg6CRuIUR8jXPHHwk
         Kk8dKnO1gy+7AKTMC5QRm9Ijt2O+Mz4Hf79Qglexw5Q6JQYWBH5Ld9hxCfUL3VUa5aMI
         k2OQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796394111; x=1796998911; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZJnNEA8B7j3U7qRhGjylwa4C96/pUoSdPsDqc7fsOkI=;
        b=DACQTEHgQWd7o98Gu7vC6WIWx72Q6QY+wVZojmIqN+ia7/LzfOx8pBOE/d/JxuOh7T
         yGoZ66vdZLeWWrr/bvZKScdxDZ5tF5DMHTJBdJwrjgXaCvM9XIeywlVhpvcmccIyt9WK
         j/vtp9RjHX9FJ+OSmhQAU177Bt8iozSd0gBgh9dUaU2NzqNTIvL8a3yLPJpurZ91jo1v
         UubVkPYEMEakSyYgwYguoHA/xK4FzXhf5ttVUBwS8u1yhZ3IFiTdyS6ys7+VSmP8cB0m
         YZ5F6WdlN7+socFRlZ4lCTWjCADzP3w+8+TWBxwcpmy2c97WIozbFax4GZmfCoROlwgx
         QbyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394111; x=1796998911;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZJnNEA8B7j3U7qRhGjylwa4C96/pUoSdPsDqc7fsOkI=;
        b=hRxWJF1NpRZ+RDjA/BCWE/D7niFmLG4EX3SVFOOmoHdh8J1iILwi1/xpYVngo6fIgP
         Zx7DFQpRLp7O38fGkI/RAQcgsb5ELgGBCMmmF5c5co0AvSdRlPNcCLw5c64IZ6vnkpNh
         hLE3Pp5q/lH5IjRZpxm3qdqByuWB3wDWts5xolB4MNQ0Jo7D2wv2C/HaJUvzdeSkhAnA
         /znnwYvjU2bwVANQBf5L5hIgnEMqTNgLdwx0McxyUTXY+5XB5yOzoZFzjTM2bh+sJSJo
         9SuNvSmEpJRLihNabJSj4DxvE1zVVsikAKJxf3VkZmW6STuTrgsEXCUQ/bop+22oM9+r
         zWaQ==
X-Forwarded-Encrypted: i=1; AL+hErFfTbsHzstZBNaUArgLLwJ8ucwhrp7X59HQY8vodiczpowvEx63paSixllK5tYIzUGuQuVxmIvpjdyWtEmJGw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+T9Py0m/78y4SzBya5KMpkQUYP5ZaeUChshoMf4Zpt4zOna5db
	3jZlm97clIuairthDQyELAQ24rpd8m5MK+VFQ9PX5y3ICIe3Cf6CWj5npGalbTZ5OiJ3BkhWmH3
	dRPRLVOYSrBFJbswB8LBgQ64s4xXj4TBOG2IoEKVn
X-Gm-Gg: AZFdTZcr6036rtFS+XX4ViM2WInn/dhqwFlLJWQp34qrnE6cRAnHJujpOHUhjiXIPww
	v2v5wfny3qpqs66SzJ4v5/j++LzzpyI7Gk2G6jF3mWW5kyWcHA7yAeQUzzn4OAYTKEhXLUWNBpb
	N/JF6U4LsdYJikeN/gz4C1dsjWhlyy+6ynlvk+MDkpOt3ozZFFndHXgCVxt9QKKw5C11jYOTl3P
	eCQo1KL+W+zNS+p3gfYve6jivblFgwlB2aa1zeaWjhJz/xbZv8qQ4/ycLbv1QyXpqyyhx5tsbye
	R9LHp/sRwhiz99PhLoCMIymuaJyS/oaw1yCnZt2apSa4CeEbmHBkwEpdu4k1AurjfwgKMEt7+gN
	1FnMfxvieVumQJIi568oqS/PweKsi/ghUI01bIqCSkbFzOLNSIRYL8RR1OunNvdVEqfFNd/M9Lq
	WR6zqGOqon1L1oeHd2mGxo4BqAlXxRXjJXzFu6CbSpW2c=
X-Received: by 2002:a05:600c:800e:b0:4ba:6d8:dfad with SMTP id
 5b1f17b1804b1-4bbeb8cb08emr39599935e9.14.1796394110211; Fri, 04 Dec 2026
 06:21:50 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
 <20261203-rust-drm-gem-shmem-imported-sgt-v3-5-8ca393e83e20@jannau.net>
 <20261204114914.2151379-1-aliceryhl@google.com> <20261204135108.GB6047@robin.jannau.net>
In-Reply-To: <20261204135108.GB6047@robin.jannau.net>
From: Alice Ryhl <aliceryhl@google.com>
Date: Fri, 4 Dec 2026 15:21:36 +0100
X-Gm-Features: Aa3M54qfrxRl2xKeEciQPPGgdkLyfNfyb560x4_qLht08bDrXKd3X2DXzFA7a-U
Message-ID: <CAH5fLghyVRNdR2eTVYKt+YPnPHK416pytfLSGSdF2NUYd4GmLQ@mail.gmail.com>
Subject: Re: [PATCH v3 5/5] rust: drm: gem: shmem: Do not free SG table of
 imported objects
To: Janne Grunau <j@jannau.net>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Deborah Brouwer <deborah.brouwer@collabora.com>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev, 
	stable+noautosel@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 2:51=E2=80=AFPM Janne Grunau <j@jannau.net> wrote:
>
> On Fri, Dec 04, 2026 at 11:49:14AM +0000, Alice Ryhl wrote:
> > On Thu, Dec 03, 2026 at 11:14:09AM +0100, Janne Grunau wrote:
> > > GEM shmem objects imported through gem_prime_import_sg_table wrapping
> > > drm_gem_shmem_prime_import_sg_table() do not own their SG table.
> > > SGTableMap::drop() must not free it since it will be freed on exporte=
r
> > > side once the DMAbuf is not used anymore.
> > >
> > > Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> > > Fixes: 616c229ab010 ("rust: drm: gem: Introduce shmem::Object::sg_tab=
le()")
> > > Cc: stable+noautosel@kernel.org # no in-tree users
> > > Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
> > > Signed-off-by: Janne Grunau <j@jannau.net>
> >
> > The code change itself looks good to me. Could we also update the
> > `# Invariants` and doc comments on `Object<T>` and `SGTableMap<T>` to
> > document imported objects? Something along the lines of:
>
> yes, thanks for the suggested changes.
>
> > diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.r=
s
> > --- a/rust/kernel/drm/gem/shmem.rs
> > +++ b/rust/kernel/drm/gem/shmem.rs
> > @@ -98,6 +98,11 @@
> >  ///
> >  /// - `obj` contains a valid initialized `struct drm_gem_shmem_object`=
 for the lifetime of this
> >  ///   object.
> > +/// - If `self.is_imported()` is true, `(*self.obj.get()).sgt` was ini=
tialized at import time to a
> > +///   valid, pinned, DMA-mapped `struct sg_table` that remains valid a=
nd unmodified until
> > +///   `drm_gem_shmem_release()` tears down the `dma_buf` attachment in=
 `free_callback`.
> > +/// - If `self.is_imported()` is false, `(*self.obj.get()).sgt` is own=
ed by `sgt_res` (initialized
> > +///   at most once by `SGTableMap::new()` and unmapped/freed when `SGT=
ableMap` is dropped).
> >  #[repr(C)]
> >  #[pin_data]
> >  pub struct Object<T: DriverObject> {
> > @@ -105,7 +110,8 @@
> >      obj: Opaque<bindings::drm_gem_shmem_object>,
> >      /// Parent object that owns this object's DMA reservation object.
> >      parent_resv_obj: Option<ARef<Object<T>>>,
> > -    /// Devres object for unmapping any SGTable on driver-unbind.
> > +    /// Devres object revoking SGTable access on driver-unbind (and un=
mapping it for non-imported
> > +    /// objects).
> >      sgt_res: ManuallyDrop<SetOnce<Devres<SGTableMap<T>>>>,
> >      #[pin]
> >      /// Lock for protecting initialization of `sgt_res`.
> > @@ -582,14 +588,18 @@
> >
> >  /// A reference to a GEM object that is known to have a mapped [`SGTab=
le`].
> >  ///
> > -/// This is used by the Rust bindings with [`Devres`] in order to ensu=
re that mappings for SGTables
> > -/// on GEM shmem objects are revoked on driver-unbind.
> > +/// This is used by the Rust bindings with [`Devres`] to revoke Rust a=
ccess to a GEM shmem object's
> > +/// [`SGTable`] on driver-unbind. For non-imported objects, dropping t=
his value also unmaps and
> > +/// frees the underlying `struct sg_table`; for PRIME-imported objects=
, the `dma_buf` attachment
> > +/// mapping is torn down by `drm_prime_gem_destroy()` when the GEM obj=
ect is freed.
> >  ///
> >  /// # Invariants
> >  ///
> > -/// - `self.obj` always points to a valid GEM object.
> > -/// - This object is proof that `self.obj.owner.sgt_res` has an initia=
lized and valid pointer to an
> > -///   [`SGTable`].
> > +/// - `self.obj` always points to a valid [`Object`] for the lifetime =
of `self`.
> > +/// - `(*self.obj.as_ref().as_raw_shmem()).sgt` points to an initializ=
ed, valid `struct sg_table`
> > +///   that is not modified or freed for the lifetime of `self`.
> > +/// - If `!self.obj.as_ref().is_imported()`, `self` owns `(*self.obj.a=
s_ref().as_raw_shmem()).sgt`
> > +///   and is responsible for unmapping and freeing it on drop.
> >  ///
> >  /// [`SGTable`]: scatterlist::SGTable
> >  pub struct SGTableMap<T: DriverObject> {
> > @@ -616,21 +626,27 @@
> >          }
> >          let _lock =3D DmaResvGuard::new(obj);
> >
> > -        // SAFETY: We acquired the lock needed for calling this functi=
on above
> > -        // and the GEM object is not imported.
> > +        // SAFETY:
> > +        // - We acquired the `dma_resv` lock above.
> > +        // - Per our type invariants, since `!obj.is_imported()`, `sel=
f` owns `shmem->sgt` and it
> > +        //   is valid and initialized.
> >          unsafe { bindings::__drm_gem_shmem_free_sgt_locked(obj.as_raw_=
shmem()) };
> >      }
> >  }
> >
> >  impl<T: DriverObject> SGTableMap<T> {
> >      fn new(obj: &Object<T>) -> impl Init<Self, Error> {
> > -        // INVARIANT:
> > -        // - We call drm_gem_shmem_get_pages_sgt below and check wheth=
er or not it succeeds,
> > -        //   fulfilling the invariant of SGTableMap that the object's =
`sgt` field is initialized.
> >          // SAFETY:
> >          // - `obj` is fully initialized, making this function safe to =
call.
> >          from_err_ptr(unsafe { bindings::drm_gem_shmem_get_pages_sgt(ob=
j.as_raw_shmem()) })?;
> >
> > +        // INVARIANT:
> > +        // - `SGTableMap` is only stored in `obj.sgt_res` (initialized=
 at most once under
> > +        //   `obj.sgt_lock` and dropped in `free_callback` before `obj=
` is released), so
> > +        //   `self.obj` remains valid for the lifetime of `self`.
> > +        // - `drm_gem_shmem_get_pages_sgt()` succeeded above: for impo=
rted objects this reuses
> > +        //   the pre-populated `sgt` (valid until `drm_gem_shmem_relea=
se()`); for non-imported
> > +        //   objects it allocates and DMA-maps `sgt` exclusively for `=
self`.
> >          Ok(Self { obj: obj.into() })
> >      }
> >  }
>
> The changes look good. If you want to apply them as separate commit:
>
> Reviewed-by: Janne Grunau <j@jannau.net>
>
> or I can fold them into the relevant changes and send a new version.

I think it's a bit big of a change to make on apply, so I'd appreciate
a new version.

Alice
