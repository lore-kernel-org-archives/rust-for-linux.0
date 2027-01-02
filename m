Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798915004;
	b=CqO40/xrptpW8EDUOujqU69LaqDFUjHkxSdzDSlLIq8eankrZc+cBeegPMKhNFwslafd
	 /BOD+ug3gS2P5Dzu4C54QGe2LCr9d3jITsvUOHT0xoItqqZUJ4WWOhTxxidz/nRBa3WtN
	 bBI6syhsynJTCPV1uXbwUtBo+3Nd0LB6c3oYWPAVrENl91a0lW87oH+vJ9d3IVZ1GD2EH
	 zgOTGT2XrV6FvuJqYKsP7wy+jkNX98ZBti+BNnL52fVJC2ld8w8c5ifPTjHSdfCYQQ8yS
	 DyPXF3SUO4nx5k2PXaz42j6KU1NtG0F60gdY64h94nIzyvB34vVc+bRKcT/SYN0Rsqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798915004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3Z+oBZdFS7aO/IVkAotiFuk7afJdOGwx+EbXvFTZORU=;
	b=cwPI4SD+23Hemko16VzJvW2dLcYP2khB8OPlaH2Kz3dgE/Lj8uWw4VRNATu0rMQCmMS8
	 o/LlwuLvdlgZ5JrC374mxQF38etvfcLrk5CByGC3jiZe+EAxQYr95R0Zmi1EKG05Cei48
	 iE550qW1VcIBOIWE/Hmavdq+unXimcoIt4hxRsRvfJucC83AY9vfU4K6fJLZFieLDuLVo
	 L2m7z+asuU9ARgw48m2RN8kq3vfqVQYUSLqmE2Zm9GxpTNKNOVGGH+XgIVInk3oWCWu/U
	 tnPcnznnL8zf1o+CMvGay6dgEMsaNXRWK7Sir5bif+OFY1u+6gQT/JQmbt27pdtJvmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4uk7BHI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC84606A31F
	for <rust-for-linux@vger.kernel.org>; Sat,  2 Jan 2027 18:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DC84606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4uk7BHI
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8babd8341ccso1075927b3.0
        for <rust-for-linux@vger.kernel.org>; Sat, 02 Jan 2027 10:36:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798915002; cv=none;
        d=google.com; s=arc-20260327;
        b=QmL7QfZKoH3NOLbO87S0oH2E+CMU499AprXJ5hSUrbufBXaUfy7mm2+UQ17NuQIoen
         j5YcOCa4QmqvxTQi+ZVEWNuYJw+9IBM3p0XnCOiYyuA/ePq45SK5bV9mplA+wxMPU/yW
         yCMKiOVoZq50efwrpT9n1bBW9bLe8K+fWQWW8hsVPY92XHDzv1z1DZppkJuw8VDfoMQH
         Bl2ontKA5lLr651M2xIdVM9BwVUDxvboh2r4U0CzwA5lR7JpF3KbCqMQxsmrYeTJZ/UK
         YR4V+Wn7UpV5rrg8hvbW9RGE0FzTB6hIN4G0hZxZ9MYuPXa2/IU5/4JQGkzG/I+t7P4e
         VMGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3Z+oBZdFS7aO/IVkAotiFuk7afJdOGwx+EbXvFTZORU=;
        fh=E8Bx/tj+Fa3vob2L4z9+MBcKGpHcS/c+3Hl0zCdi50g=;
        b=PRS2nN5/IsY+WyU9jmCk3iCJQFj2it54Tb3j8RH0lb6lkDxHMLNTH+jpXj07A7Tc9b
         5nQjyKIwEWWnWXeNXQRTuN32UjlPeNXp2cApUxv7wKtRmTrU87Olo8lkQP67El/W8kUy
         vFIV/EYn1roCfnFbbUIKVT7nkTwQIJzQpHszXJPeiUcVxd8jUMFyyTHJA4CDMU2hTgkO
         Ofb0T0KduREZm4bF2/HRQLXvmP2JDjZ0CRPZiK7nVWZvW0/M5MjpiCPmb/2FcLdpopWd
         ixDI7+RBSn7UMWIfsKUTJeszmWOJyy9YxiIjmC4u0NIl8GVhBlCbFe5vOuu2LrIfdXjw
         ChRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798915002; x=1799519802; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Z+oBZdFS7aO/IVkAotiFuk7afJdOGwx+EbXvFTZORU=;
        b=r4uk7BHInhvJYeSev44lpHYlCfzX02YOLWE9H+7E5I9NwGlDOiR4Avo0cDW92wsswm
         igFxff5sk+wdG6iEnqZ46Uz0zwlsZJgcmDLBNXnqgH4ZpOBPVjXAurm1fMygg9GrVi8l
         MfXV1t/RVTU4IwWoY0VGEeM1L7dDclkJ+wcQcpBLFCZsBJv3rXzlzTAocW8tLE3plBdf
         RTAleSPchEw0zmwAXkVzIAKElyEFsuO8AZzb3rk/cFDTWW8OmCDFX6Vs6XjbL69iq6vy
         33yuhJtZcT+QNpPIy4p/n+OKS1GV1GaxC9My5Y6b96fjHVwRi9n7Ou62VkaK//DZb18s
         /Cyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798915002; x=1799519802;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3Z+oBZdFS7aO/IVkAotiFuk7afJdOGwx+EbXvFTZORU=;
        b=N4MuBnIw6+1HixEPj8l4j2UcFmRfLwZktXeuLJ9TnSKy0Lt1jGrdUHcajF/5qhHoRe
         aJ5bjdZXqG3BB8nHtwbtmPbiNvdjm41eLMB6NU//f4tWxp9VI9aFIZUI1Lt/pu/319Da
         DuF+2MgzQQsm2NdACH3RkLpK0xvQLAvb9twXdZDz9ft6zGfViaS6FAzYk9lv11UrWWMp
         hmaB1tPJCY26cIwe4cwsz7ZcQq3E2xEIH5ywQ95FY7y4BswiXScTxQ8DNGNIf8Q0keQw
         ORn4ktQ90ENTNBa+94qS56iUDpGNVobeoXDQ9RyiG8ZPzo3OvRUSVGN1VhDKk4Em1J3w
         UNrQ==
X-Forwarded-Encrypted: i=1; AL+hErGeS5yTFThz5Mf7dI+IJsRnA0NT88IYzNz8O1s44qQ7+m7PUvZ9yyq2rtVQ9NvxM/6wLky4zQ3TzjkF357paw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGljgL/D+Eo6leUICC1GuW0Qeyg53FmgMRXq0p7ltRGF9tYPkQT
	sRRbGbohQ6O1vjly3dgPHmvjxYUh505/vNl4FADGlNy+Zz71tUbqaJf2htuAelDkXZUJdQfqlkJ
	LsQoFMr6Kr3mYcNqv4Y82i2E7bNixMLs=
X-Gm-Gg: AZFdTZc5y00C9ND7ROEsYfZBm0XiUbZ8RMzdd4szZASxhF2brXA7587AIsknbLY7v1l
	x9rD6sBo0cb/SGYGV5KOrColKV8UXD0W4YQjktsfkdeC2Jh+Z5rTIJOVoSa9bSZYK92C7ZxP/ln
	/E/qiQsXOof+Iu3IMHR0YPDDq/WYHMJ2uhou302NJZD91J+C68bvCmgjtP/Ql/fDCPVAAAf9ku/
	cTHJSX6OLJnrz/F3rzxv+gVm9dl+Gk1DswhYnyI+K6Dw0NJIvIc7mmJBpLg2Ta6ZPaEPCj4u6dk
	Vh5W31Kbf0McwN3gCn4KuP7NFZwZ0IZvJt5rUQKFwCmVkhXWvKoGrdqZ+9EAHC+DQzDknAVE8W8
	ZL6GFqh5Fb4vbMeJB6X8DWOG6fDf8GJ8Y/KYDpds1gl7bnMocY9Gt9QU=
X-Received: by 2002:a05:690e:11cb:b0:67c:cd5:f5aa with SMTP id
 956f58d0204a3-6820eb8fe56mr9590981d50.122.1798915001898; Sat, 02 Jan 2027
 10:36:41 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221172358.4635-1-muchamadcoirulanwar@gmail.com>
 <20261221172358.4635-4-muchamadcoirulanwar@gmail.com> <20261231183309.7008d6ab@jic23-hlaptop>
In-Reply-To: <20261231183309.7008d6ab@jic23-hlaptop>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Sun, 3 Jan 2027 01:36:30 +0700
X-Gm-Features: Aa3M54oJeVgp_DoEg0H2IHqEep0MnqoaHrs92k8N54H2KnYJdff1r5GD0FGsVw8
Message-ID: <CAO26r3TNz3XL1MUvn=FNUSKRaFXrk8n-mL=hLig0uUzHCYs84A@mail.gmail.com>
Subject: Re: [RFC PATCH v9 3/4] rust: add minimal IIO subsystem abstractions
To: Jonathan Cameron <jic23@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Igor Korotin <igor.korotin@linux.dev>, 
	Danilo Krummrich <dakr@kernel.org>, David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Markus Probst <markus.probst@posteo.de>, 
	Bruce Robertson <brucer42@gmail.com>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 1 Jan 2027 at 01:33, Jonathan Cameron <jic23@kernel.org> wrote:
> Anyhow can't see that changing soon so I'll be relying on some tags from
> the Rust community before I merge this.

Understood

> My main comment is I'd like to merge the c header change independently
> as it seems like a good bit of docs improvement.
>
> The other one is an esoteric bit of IIO that I'm not sure matter to
> rust drivers and definitely doesn't matter to I2C ones that aren't
> opting in to DMA safe buffers.
>
> >  IIO CORE KUNIT TESTS
> > diff --git a/include/linux/iio/iio.h b/include/linux/iio/iio.h
> > index 9b63785d5aec..e2ffb2b35126 100644
> > --- a/include/linux/iio/iio.h
> > +++ b/include/linux/iio/iio.h
> > @@ -450,8 +450,10 @@ struct iio_trigger; /* forward declaration */
> >   * @read_raw:                function to request a value from the device.
> >   *                   mask specifies which value. Note 0 means a reading of
> >   *                   the channel in question.  Return value will specify the
> > - *                   type of value returned by the device. val and val2 will
> > - *                   contain the elements making up the returned value.
> > + *                   type of value returned by the device. val and val2
> > + *                   point to writable integer storage valid for the
> > + *                   duration of the callback. The return value determines
> > + *                   which outputs contain meaningful data.
>
> If you end up doing a v10, please pull this out as a separate patch. It is a good
> clarification of what is going on.

Ack, I'll send the iio.h change as a separate patch so you can
merge it independently, as I'll likely need some time to update the
remaining patches for v10.


> > +        // SAFETY: `indio_dev` is non-null and was allocated by
> > +        // `iio_device_alloc` with `priv_size > 0`, so `iio_priv()` returns a
> > +        // non-null pointer to zeroed memory (`kzalloc`) sized for `T`.
> > +        let priv_ptr = unsafe { iio_priv(indio_dev).cast::<T>() };
> > +        if !priv_ptr.is_aligned() {
> > +            // SAFETY: `indio_dev` was allocated by `iio_device_alloc` and `priv_`
> > +            // has not been initialized, so no destructor needs to run.
> > +            unsafe { iio_device_free(indio_dev) };
> > +            return Err(EINVAL);
> > +        }
> > +
> > +        // SAFETY: `priv_ptr` is aligned and points to exclusively owned storage
>
> Perhaps say how it is aligned. Key is it's aligned to ARCH_DMA_MINALIGN.
> Maybe that doesn't matter for how the rust use of buses will occur but it is how
> we deal with embedding DMA safe buffers in there.  I'm going to guess that might
> never be relevant for rust divers but maybe it is?

I'm not sure yet how future Rust IIO drivers will handle
DMA buffers, so noting `IIO_DMA_MINALIGN` here makes sense. I'll update
the SAFETY comment in v10 to:

        // SAFETY: `iio_device_alloc()` aligns `iio_priv()` to
        // `IIO_DMA_MINALIGN` (`MAX(ARCH_DMA_MINALIGN, sizeof(s64))`), and
        // `priv_ptr.is_aligned()` above verifies that it satisfies
        // `align_of::<T>()`. `priv_ptr` points to valid, writable,
        // exclusively owned storage for `T` that remains at a fixed
        // address in the separate IIO allocation until `T` is dropped in
        // place. On initialization failure, the error path only frees the
        // allocation.

Thanks,
Coirul
