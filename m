Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796956251;
	b=fIGV01QoDedQRLuTgAUxLlj7c6bx59BBzX/7daHxgWaQg7ANuYyptp5uPfPkzrz+IKgQ
	 i+7j0hzmBVtM1Q/hiE+yA4pcuGGp2he5in6G9P1W2yUbD370Pe8REgGmUyU+iHXNZ358u
	 2NKimegR0sgAt5Ht7fgH3/tb5fxYwOJo1/xPuZJrcUC0xgucBkkulOePwlfWWqejupXrQ
	 CHf4JrkCvUbvwIovkX8K4V3GfxUyiqe8+Yk2uX2ETCXOUDn0+1vmeUUP4yXimXAxM2qq7
	 JLDl3+PmXTduM9zsS37nHfHxz9pMleR3KwDxVyejNNWFeBkozQnQ5aGAntn/L4z9y4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1S8nGIaFr164IZyCzMuY2CGq6MFQthAe12naxPRTeDY=;
	b=vJ3wa7HvYwieyHL5ZNmEZRrydrUtIRVQOWdjzs9ZXVDPnPzXe/f0SD5OWpXnBt60dPc1
	 629+8Q1wGO9VcrR90XVPhCd8TB+ZEJ1kCKAmNZHQYAKAxMncP67SgQrKsJZuVEgqFyd5e
	 SMvl3+tIxFNDFWLWsHh5K5J77eR6K+9YbliAwBCEU9dHTx5hpQqaGYcRpTJ4gPM3SbQet
	 jd3BJLVwL9yKNmJOAwlM+8U1Ta9lFF9dimZNca7Bxa59xgeXRGxuuSNdEA5/QOp/o6cY1
	 03KDwY/H/AY6MFHPa9a3Th80MFtSgTDGPhk+iMAJb++Z75U0YR6gGtCrJowJFrV8OgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CjQQQK7t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60AB4606A31A
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 02:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60AB4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CjQQQK7t
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a358881793so221442f8f.0
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 18:30:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796956250; cv=none;
        d=google.com; s=arc-20260327;
        b=BdHEhEMTXFOWNlbm40TKNX/DD5jmwjESzN3+iYSALRQ+IxuYuWgv4J3V2YpTuMQX/Y
         ZvBvZYc2negALPdVonOlP3cDQniY5jPtsSoOgtbv9vpHL/1YYIK2+7jwfiFSr+hBc8KN
         nmNUVGo+bwdOX9WRfEbOq0gunm4XyWWjiInIeW2wO7tJ7HrN2mwz3gXFeNDgs595JvCG
         e668xVjUkZ2zmBM6A4nE4aM47BY1w13rRuBo2Py4OBvLEZTkIwyvJJiFKMuskYSkb/xa
         tBE+V+0aVIrxuUbK645t6HiaTfCMQ+V2IlVRB+dw81XIMuToljK2diB88Hia+WWmRRIa
         +31g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1S8nGIaFr164IZyCzMuY2CGq6MFQthAe12naxPRTeDY=;
        fh=R+YGQSpproknWaQa/KzmkL7h/aYWO18ooL0t8Jsuu3A=;
        b=cc6ADW6b+KeZF4TNfHC4s4qV0itYwIKs9ci7PsQ+bn0yR5wzjyBd3QIiYI6d4zmDtY
         P0Ffm6lKziPiQRIoAZbg2fYULocyDCgH+b1WALlwIahHKTtUmHdYQsWFnDBAV8jrnrYW
         lmJ+W0rltY//wGl1WrEPWz/TQ1HwhSo8FsOJlypTDN0Zhg1PHf+m5b025HHFAzyNK8dk
         5ArWuSeaWZ8brbKswBViMYRGHFIyH+c1DAWqquMntmMpsL65dgA1DZJCDhgaxHqurG6V
         0ahhLpzyAijUucZL5TOC7pJVOtRu1EN3/WIDSCBQyeTbV2dIZEibXdI0/Ve2Uubf3KOD
         h7vA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796956250; x=1797561050; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1S8nGIaFr164IZyCzMuY2CGq6MFQthAe12naxPRTeDY=;
        b=CjQQQK7tplBvYxzutZZTUo6X4tJRzX+LyYyg/441jxXUd8gZy+nByQ/Dgk6UAVDZ6R
         y+/cullmcdp31yauUoK4XCyGfhrifTzJsQmHXsAYvL1BMgxEZSPRCrNJ7jCxopmQBW4v
         rmFjrJJo9w05b4rV315e03RP1fvfHFBmhRefd7zNZU3junGQDa2N39Tz5waH6wjAZOFO
         tYB6qXviHkhQmwpNSIkgv1JUfLE6cTvOmn4M8ghK+edc+oE0PNETbgJj91QSyHiO3xjL
         q0hNbQoijVxJP0V065TV3MCYrZzJFUxYQiflUI+cFYFSAcWjNDN41vxRLKSyFyqF78os
         zscw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956250; x=1797561050;
        h=content-transfer-encoding:content-type:cc:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1S8nGIaFr164IZyCzMuY2CGq6MFQthAe12naxPRTeDY=;
        b=mXgPMx1PXqipP3Sfa9hYpJ/rIBiZM5/7SmNfR6cNuKcaZ+GNsWRB0WMgD/rbw5l+vV
         CbOHhU4NFGP3gzMZoXi4opofhKuUh07OcAXno7GOX83EKi1FtjvMFAXgclqN89WM8AtO
         SaGPmsoxi/Mm5SG03789rajBmoRSLNrXiNUv/vUcfC6BsiqylaGT3Ip4ne2s4qbZmUdj
         9ie3+xkFeCAJ2yFn9QcELH/Jo+bG8tVwmPjSroJOnU1wHWD7qJ+1Jwo2iuhnTSXDgyIa
         7i4XcKR2SBg7EDHHEH/P/jNWy3AkFXvGCoXocBtnvTuHSq2e5Z16KX7Qza9dq+KxJ2FS
         tO0g==
X-Forwarded-Encrypted: i=1; AL+hErE0Xx4dO+OaAWa49TrfiPurW7VfOH3mv6WhFZltBc2FEuDF2WDFAFjqv8sQHxRNQVjl8ODOD6/Y12C+pS8I2Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uESC0kUIgZYhcH7Kuy7Qp+tU/QWfIzL/uN4R2I7ut96xH/fvEJa
	Ler7nEzG/Z7v+ebsrkE2Z1M65NPFNrBv6LpdtDmL2xboYa+75mIeMm4XYiLk4TD3IHFN4vwjfTJ
	SRnivLhTSra3qVao6oenhm/eJRQnirlNnUSKciaNOd/ZxE7A=
X-Gm-Gg: AZFdTZfap31kTS9K9Xioc4SHHJLU49ytBxu8zeOr8c/7vTmGWyWsJZ0Mp0D8bwYi92U
	JMfPokoIP0yhs5IkJbL48gBZavewCBW7Urf1SueQcFbOfvGcmiCHrnfKv0icnEKrhh5DMSIxfTv
	uI+GGUsBnPiXtkjr62eMTFEYkGC2ZFMSsbRWOOiYMJYg57ujNlpJk8l6wk3LcJS2WdHbDNSa0q3
	BYod/o/n3oArIzJKyv+HpyOa665BQN7gQNyI/DjzAcyNApk9BnZjqlOUWIUharJP9Gep6YdA3gw
	spcBb+BzaX9LrZDajmTB4kzr8jJZh9o3aThrRndvM62/yGUb51o6IWWYUPXVKLrybrcQkLudfJT
	Xm1oLbK7V8ScJo4HBc9Bn9PN3IDh1mboqtZgtHm75XxahXn5iygiIT8b5fTkO+cQ8USoqPXaDOY
	T8K86YSa0jCC3TQSdnm67n
X-Received: by 2002:a05:6000:45cd:b0:4a7:790c:4a34 with SMTP id
 ffacd0b85a97d-4e33e5a004cmt906979f8f.20.1796956249740; Thu, 10 Dec 2026
 18:30:49 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203134353.528455-1-poilandgginchi@gmail.com> <axsgfn4H0GmPvFC2@google.com>
In-Reply-To: <axsgfn4H0GmPvFC2@google.com>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Fri, 11 Dec 2026 10:30:37 +0800
X-Gm-Features: Aa3M54rTs5rI5vZjiv-4Efz-_NXnlHwvmJbcosWKZi_YLPL_YyOy5xIAAIjrr2I
Message-ID: <CAGdLfDdeh+6Vy-HzB2_ySmQDWERX_pF2u49LxnOdmJ9mxM_Y+g@mail.gmail.com>
Subject: Re: [PATCH v5] rust_binder: unregister shrinker if binderfs
 initialization fails
Cc: linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Carlos,

Thanks for the review. I'll add the stable Cc in the next revision.

Yes, I saw Greg's reply after I sent v5. Shengqiang Zeng is the pinyin
spelling of my Chinese name, and I'll use it in both the From and
Signed-off-by lines.

Thanks,
Shengqiang Zeng


Carlos Llamas <cmllamas@google.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8811=E6=
=97=A5=E5=91=A8=E4=BA=94 05:58=E5=86=99=E9=81=93=EF=BC=9A
>
> On Thu, Dec 03, 2026 at 09:43:53PM +0800, Shengqiang Zeng wrote:
> > BinderModule::init() registers the Binder shrinker before initializing
> > binderfs. If init_rust_binderfs() fails, the driver returns an error
> > but leaves the shrinker registered and its list_lru allocated.
> >
> > Unregister the shrinker on this error path before destroying its
> > list_lru so that active reclaim callbacks finish before teardown.
> > Return the original binderfs error.
> >
> > Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
>
> I'm not sure what the rules these days are but if you have a Fixes: you
> may want to add the Cc: stable@vger.kernel.org too?
>
> > Reviewed-by: Shuai Liu <847807867@qq.com>
> > Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> > ---
> > Changes in v5:
> > - Use Shengqiang Zeng in From and Signed-off-by, as requested by Greg.
>
> Did you see Greg's:
> https://lore.kernel.org/all/2026120427-suing-railroad-b0d7@gregkh/
>
> > - Alice suggested extending the safety contract on Shrinker::new() or
> >   making unregister() unsafe. I chose the latter: only the caller knows
> >   whether a Binder page range can still use the LRU.
> > - Document the preconditions on unregister() and explain why the
> >   binderfs init failure path satisfies them. This follows
> >   ShrinkablePageRange::fill_zero() in drivers/android/binder/page_range=
.rs,
> >   which also leaves a page-lifetime check to the caller.
> >
> > Review: https://lore.kernel.org/r/CAH5fLgjDuAi6-QQ9q9X20oKZdOPr_j71Ncnz=
pyzmk+dY2jhbxQ@mail.gmail.com/
> > Rust safety documentation: https://docs.kernel.org/rust/coding-guidelin=
es.html
> >
> > Changes in v4:
> > - Resend with git send-email to preserve the diff headers.
> >
> > Changes in v3:
> > - Match the From and Signed-off-by names.
> > - Use Error::from_errno() via the prelude (Alice).
> >
> > Previous revision: build-tested the Rust Binder object on x86_64 at
> > 89a312991dc6 with CONFIG_ANDROID_BINDER_IPC_RUST=3Dy and checked the
> > failure path by source inspection on v7.4-rc5 (fe6ff8d5d675).
> >
> >  drivers/android/binder/page_range.rs       |   20 ++++++++++++++++++++
> >  drivers/android/binder/rust_binder_main.rs |    9 ++++++++-
> >  2 files changed, 28 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/android/binder/page_range.rs b/drivers/android/bin=
der/page_range.rs
> > --- a/drivers/android/binder/page_range.rs
> > +++ b/drivers/android/binder/page_range.rs
> > @@ -103,6 +103,26 @@ impl Shrinker {
> >
> >          Ok(())
> >      }
> > +
> > +    /// Unregister this shrinker and destroy its LRU.
> > +    ///
> > +    /// # Safety
> > +    ///
> > +    /// The shrinker must be registered. The caller must ensure it is
> > +    /// unregistered only once and that no `ShrinkablePageRange` can u=
se it
> > +    /// during or after this call.
> > +    pub(crate) unsafe fn unregister(&'static self) {
> > +        // SAFETY: A successful register initialized list_lru and
> > +        // stored the registered shrinker in inner.
> > +        unsafe {
> > +            let shrinker =3D *self.inner.get();
> > +            if !shrinker.is_null() {
> > +                bindings::shrinker_free(shrinker);
> > +                self.inner.get().write(ptr::null_mut());
> > +            }
> > +            bindings::list_lru_destroy(self.list_lru.get());
> > +        }
> > +    }
> >  }
> >
> >  /// A container that manages a page range in a vma.
> > diff --git a/drivers/android/binder/rust_binder_main.rs b/drivers/andro=
id/binder/rust_binder_main.rs
> > --- a/drivers/android/binder/rust_binder_main.rs
> > +++ b/drivers/android/binder/rust_binder_main.rs
> > @@ -309,7 +309,14 @@ impl kernel::Module for BinderModule {
> >          BINDER_SHRINKER.register(c"android-binder")?;
> >
> >          // SAFETY: The module is being loaded, so we can initialize bi=
nderfs.
> > -        unsafe { kernel::error::to_result(binderfs::init_rust_binderfs=
())? };
> > +        let ret =3D unsafe { binderfs::init_rust_binderfs() };
> > +        if ret !=3D 0 {
> > +            // SAFETY: We registered the shrinker above. Binderfs regi=
stration
> > +            // did not succeed, so no Binder device was exposed and no=
 page range
> > +            // can use the shrinker.
> > +            unsafe { BINDER_SHRINKER.unregister() };
> > +            return Err(Error::from_errno(ret));
> > +        }
> >
> >          Ok(Self { _netlink: netlink })
> >      }
> >
> > base-commit: 89a312991dc6e638a36adc43ccb91dbc25504c04
> > --
> > Shengqiang Zeng
>
> The change itself LGTM so:
>
> Reviewed-by: Carlos Llamas <cmllamas@google.com>
