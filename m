Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798043309;
	b=xy6YU2ZU1BF8NoLSLgi3oNGgcz4jw6enJqs5Z1wn3ZKvYhf5Cfth2+sLhWOr4xIYQLv6
	 cNtZCMnfgr23akwK8nJN9KNzg02HN5YfVU9i/cTh5znNtO1oWUXMcJUc5QFY8YRH4v6v1
	 2I22ea3SDC8fUyic0wOFtmxuFfo5avlB2ryNzQ0se9iX5pa4clsGqT1eS882H0izLQF33
	 MGNw9hkEFWz2cTTlbl0aqIiEKfdF1hbzCVMQ/TQ/3HvFsVAwf3BgQ2b+gy+Bd4CgKNRfK
	 tv1q4KTdmm+X3OplcQsdzFgQjgdwbQJ1szDvudvKu3Wlk+SH+cjO1LF1qBiSQDO6kPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0OagLymZNZwRBQrxtpmolnCUTIT+0kWUeSKz+mf5Fpg=;
	b=mJv5ql6U7bsd8z5rNAPwnIBFcSAelFzE0CVWtxMkM4vxfa3eeYA3dMbEQWkiOeXr5qBJ
	 OBWtwWyGivQ69ldMD7CYJvXCmftBmB1eoVfgNONgwTejKCqoI5kifFVAjmvkNS9iJArJy
	 lzsDQSSuD+Zrr1dAGk7p7StC7TyFwEhbFrmrYBYbPb09XGAc/71a4SJHP9lJ5KAE9FTOw
	 S+L3Q7lnWZJ2K/vwuSJvo3ibYPzCIusTJT+wRsXCH00cgYiPfnstmTPtZ3XqVEqAL0zAf
	 1uqVmzxl/M/A1pSvxbUozZU2t+uy6BllSYPNSM8EzPEUyHR4IFX5mgHUvdzuFwnlmBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BSIIbsWv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2B3606A333
	for <rust-for-linux@vger.kernel.org>; Wed, 23 Dec 2026 16:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE2B3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BSIIbsWv
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3bf6c16c956so16234241fa.2
        for <rust-for-linux@vger.kernel.org>; Wed, 23 Dec 2026 08:28:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798043307; cv=none;
        d=google.com; s=arc-20260327;
        b=NXzlfjp+kghkOv0bVLXdtaSbxUSflcOe33/c15CnIR4lQWwgnU2VjNlCUBFAiaz6sA
         5WHAZbp+VolYtgdmqTZaf3hCsZQyHF08fdIFtui2JZHdzYgTrsiLnEAI76YhHmkLjJkn
         sKGDkzeq+PJ1YVEyeWXEXbsDIHu4ix6e4pEJQEEL1xB2Vb9imrEhsEw5Ns/1wvonBCyo
         eY9fYlnRSa4W8BMiSTtPsKilxvbZc8wr2eTIWCb1a9HCnCrmoXWk3YVDzyj2YiQU6UcV
         nLIkbMvGOed0PJO/AWapcy9pNlLWG3pJpO6xCxq0utYMpToDxAI/8ESZ1QWea03jzhMJ
         q6yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0OagLymZNZwRBQrxtpmolnCUTIT+0kWUeSKz+mf5Fpg=;
        fh=nKFvII6yp4ccOUApiMitAD0SkK8N95IC897gpbq06YM=;
        b=aPKIlUNfdRRci89KvzU9Gjk0dRziLabMfCsIa8O7KzbzzHXRW3h7g04dsb8x4pDybL
         UDIjon5nIK6vJeAI8+uyphzDLdyU9dJI4Jk7kSUz8mfs0gP5GNYYgrD5vWQ1k7LO0UQ/
         H2FEg1Nqb9p+bxYl0mL3sfEOPing2FLCnCvbjMFKgzGKMSyJQYtxO1CxcLLlGixDzx6D
         oA1Yo05iWPh2YLvjFW3zZmdyhWtoSIPjAsJp0AEmR26Y1Ail8uib7yVWK8Je0v0qtm0L
         P7WeayvHGBeE77kaOEQ3X0DLnUPbtydOCYl+xIpnXT+2s2ftXFkJSPlOE6Vj0nMWh9ti
         5rsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043307; x=1798648107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0OagLymZNZwRBQrxtpmolnCUTIT+0kWUeSKz+mf5Fpg=;
        b=BSIIbsWvyb2SJ/YNvm3rkcldBMxuZy/fZEjL2Q4EYL2gn040Min/Vh+76FnufOLedS
         wP4VBsoZZ40p7wOvI59+ZQp0iVM1cwT9Abg5ubKp8/Y6b8W8Wyd2g8Naaz+B/MwagoRA
         f6QFm0P3Fe/fOmPrta50MVUtCqz+ZpJzlmeDqKZzPPmhWy3dlI/ZIq1hLS8J7YP+hhjQ
         AhUIRVOedkeMVWpE2Q9J19mKCBEimXC9xJcL8XTaIP1ijouEb8ulgS99NMbhIKtHRi7q
         tA9zAqY4cJzMf9Kj1OI0/bjxjuLk7DxHwUQHxrZcjjbesBFOFVanKRCLDGzoioDMku79
         InFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043307; x=1798648107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0OagLymZNZwRBQrxtpmolnCUTIT+0kWUeSKz+mf5Fpg=;
        b=uX/ZTHTBEtkA3eMRCduiU+Mo3mBounD15Lgtr1WdKnHCKEvmme/ttFwOd1mbQtle4Y
         e0Tt3d8AtZQpQYecBGor+axCUxyKtLTtrUzfpm/u9bTg1jx2WfVssUOa4VKJFgxptW0t
         jFRro7BlfzBMW/DNaRptqOyZosfgj2sVb1qmnyvQDgun/CrUHAxZFqFIjW7K5Qd973no
         fAui6popZ47/QyKJDqduJJqv6ltC4S+jH3OPLosyKQdNYDS83e8dQqEkpulEw+Pj6Jbg
         PRYEculzbYDosAxd3rK6Ww9+z1k+B+NOhBMn74MrsK2KBo9BjM2JgUoTDa342iqAGvJo
         8c1Q==
X-Forwarded-Encrypted: i=1; AL+hErEvs5g8xZj+MKqNpPaERevWLLAAjUaA432niq8kAOU/pEUQDUPxaxl/UxNhsbYnoi/c96pROctmZd6Smkwq/g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGrsziU5mBzY16NLJnqgDlIxzec2zBarxOHEOxsDPOhD5ehypIh
	bjP8I4d2oaI2vgEVqhQUMls4I5MFsomJji/pSqnOMO96+uaCIsdmWnIQ+BbIPXRObhGgM1R/7b+
	mt6FI/+0MNEmCv14ZzBj1T2WRmK1eBYw=
X-Gm-Gg: AZFdTZelfBkDy7VjO1fsva8Ev2ZbTyhUyg+wOPWFlbLCHiM23CkkRdZNDqFaQoLOF1I
	Qc0GZ1ahHhb1f4bgPaVRUKLp0zfIrhA5FTTh/LHe6pPdgtqfTeDz3xpnIJ4wT1smAxn9aRVFXY2
	wqQPsJuYGf/67iu8xxYlRbD2+qoJnuw8PY4C9T81bACWkhlRmGRvGM7fV2X9IREmBDUq0nZGOIM
	EwIuYIt6rDZiwrtxemCaATDBRoQ6zFTKX+qM7tLtYW8AC7VpLJk3ppHEfip/5X2rhQHcVQP1N4F
	lzVXcVRzyuvUdHnRL8wQ+baGX7CfJPewL7CN6ZARPjW4ZqmLZQti1WEsUsvEJWWlewF/P9yOAEl
	B7Wdxc5dtdfFkuVSEuj1VWWHormIJIlXosY+o0N9MLLE4muBix9MVM9Udr11BkC+HU8xMGfOTnm
	+1tEWWUcNIWobICgRe
X-Received: by 2002:a2e:bcc8:0:b0:3c3:bebd:895e with SMTP id
 38308e7fff4ca-3c3bebd94c6mr6838091fa.27.1798043306654; Wed, 23 Dec 2026
 08:28:26 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222204515.1711593-1-georgeandrout13@gmail.com> <DNS3S6HXOLH4.SK20OF4SPSN2@nvidia.com>
In-Reply-To: <DNS3S6HXOLH4.SK20OF4SPSN2@nvidia.com>
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Date: Wed, 23 Dec 2026 11:28:15 -0500
X-Gm-Features: Aa3M54p0JM1YKnG2ujaL4eDISC4w1fOhTtx8BqZhw8PJjIUhXYcOBhccTUAY13o
Message-ID: <CAESH5ocMWm5Vmnt7S4SNXhtFkyztMXgwtDhOsMjDE0BS37nzNw@mail.gmail.com>
Subject: Re: [PATCH v2] rust: io: restrict resource request flags
To: Alexandre Courbot <acourbot@nvidia.com>
Cc: dakr@kernel.org, aliceryhl@google.com, daniel.almeida@collabora.com, 
	ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net, 
	bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, 
	tmgross@umich.edu, tamird@kernel.org, work@onurozkan.dev, 
	driver-core@lists.linux.dev, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 7:15=E2=80=AFAM Alexandre Courbot <acourbot@nvidia.=
com> wrote:
>
> On Wed Dec 23, 2026 at 5:44 AM JST, Georgios Androutsopoulos wrote:
> > Resource::request_region() passes arbitrary resource flags to
> > __request_region(). This allows safe Rust code to incorrectly mark
> > non-RAM resources as System RAM.
> >
> > Consequently, memremap() can return an invalid direct-map address.
> >
> > Introduce a dedicated RequestFlags type using impl_flags! that only
> > allows IORESOURCE_MUXED and IORESOURCE_EXCLUSIVE. This prevents
> > callers from overriding the resource type at compile time.
> >
> > Update ExclusiveIoMem::ioremap() to request the region without
> > additional flags, since the resource type is inherited from the
> > parent.
> >
> > Fixes: 493fc33ec252 ("rust: io: add resource abstraction")
> > Suggested-by: Alexandre Courbot <acourbot@nvidia.com>
> > Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
>
> Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
>
> That's nice, and actually I think we can use this as a base to further
> split `Flags` into its constituents. I might submit a few patches on top
> of this one.

There are two related issues I have reported but haven't had time to
address yet:

- dma::Attrs::not() can reintroduce DMA_ATTR_NO_KERNEL_MAPPING [1].
- alloc::Flags::not() can produce invalid GFP flag combinations [2].

> One nit below.
>
> > diff --git a/rust/kernel/io/resource.rs b/rust/kernel/io/resource.rs
> > index 29771355cfce..eddb6ad2c80c 100644
> > --- a/rust/kernel/io/resource.rs
> > +++ b/rust/kernel/io/resource.rs
> > @@ -98,12 +98,14 @@ impl Resource {
> >      /// Exclusive access will be given and the region will be marked a=
s busy.
> >      /// Further calls to [`Self::request_region`] will return [`None`]=
 if
> >      /// the region, or a part of it, is already in use.
> > +    ///
> > +    /// The resource type is inherited from the parent.
> >      pub fn request_region(
> >          &self,
> >          start: PhysAddr,
> >          size: ResourceSize,
> >          name: CString,
> > -        flags: Flags,
> > +        flags: RequestFlags,
> >      ) -> Option<Region> {
> >          // SAFETY:
> >          // - Safe as per the invariant of `Resource`.
> > @@ -176,6 +178,22 @@ unsafe impl Send for Resource {}
> >  // to which are safe to be used from any thread.
> >  unsafe impl Sync for Resource {}
> >
> > +crate::impl_flags!(
> > +    /// Flags for requesting a resource region.
> > +    #[derive(Debug, Clone, Copy, PartialEq, Eq)]
> > +    pub struct RequestFlags(u32);
> > +
> > +    /// Modifiers for requesting a resource region.
> > +    #[derive(Debug, Clone, Copy, PartialEq, Eq)]
> > +    pub enum RequestFlag {
> > +        /// Resource is software muxed.
> > +        Muxed =3D bindings::IORESOURCE_MUXED,
> > +
> > +        /// Resource is exclusive.
>
> Let's copy the C comment verbatim ("Userland may not map this
> resource"), because the comment for `request_region` says "Exclusive
> access will be given" so this is quite ambiguous.

I'll update the comment in v3.

[1] https://lore.kernel.org/rust-for-linux/CAESH5odB_YXo5wsY5b94=3DnXVyUk6R=
4xtSSaN-_xpZauMTPPs2g@mail.gmail.com/
[2] https://github.com/Rust-for-Linux/linux/issues/1253

Best,
Georgios
