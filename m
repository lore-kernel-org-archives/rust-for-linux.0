Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939908;
	b=jnTDiurKqIFdr8p2k3uTmSzYoTy9oWrsYvcGkXAM+FmFxaNTHCgvTd0frfT18t5Eq/L+
	 tqcnI3DNz3JYaE5dM1x6PrCFsCtDR6UOOf014mXtDyv72pVuHAgcvJ5cNvb0JVY54H4VP
	 eEqNZJ6wU1EQ83vxqekMhulTMffk/eQuJ4B/f/T5SN+VIeyeRFn2xZodgvlbf4urxLDfe
	 gkkrZEvIrcIha4ED3xIYzp4pqFaJoCmNOeYTxQHbTSCwmlSRavnU8vQLj5uOMVp18jOuH
	 yH67/d99+mcWGOSdu+BBtTXQvtePeT8HAqXcD6KNTEAXbWfRLJtmQjRPvo0sRzqwtNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dNItB+/baukr564CKyDlk7jETS5MAj1foRiR2GSsiPI=;
	b=js4d3QOc8tAo9hw2ABqlTBCcl3MOyuo8bzYni5IrsJnrtWwtHoARoeB8RP8vuC5bdVBa
	 hUtoPr/1WIuE6ns/lIJroFLn94rBUM0oRsUEQGHQwuWQeTMTPkND9TS18650UtWvpxF2m
	 zJH0fprX6BzeAMF9KkvC6SnZ6YtHbJBYhvgRaJTbakN21geMxvbS4cg3sLh9ZQGoyker+
	 qN71cphV/WQ7zWjDK6ajEDlkKNNqrRzo6ZVK+EaAH13PJHGmoXVYJKnCgEZVsIyeYyV6p
	 3HwXHLRvvtk/LDudi2eqA3apVGggFeQvIOQi2cFp3OrTqFCvEvnpOfsj/YI1UCpS5vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qQquq7Im;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CCC606A31A
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 21:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86CCC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qQquq7Im
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so8275ad.1
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 13:58:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796939907; x=1797544707; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dNItB+/baukr564CKyDlk7jETS5MAj1foRiR2GSsiPI=;
        b=qQquq7ImyURcnu8GWj20tLWhq/C+T7YXqUTHk2JbXEG0RMZLYocGToOUhE7ZMiDVfB
         4nnIoK67Y/oQSmi99+17zZOQMVMN9OJJ6z/3yEamxLM+eovP7VKMSDHS3x3ld86WtRsU
         9l+pvJEzClMd2huF3ZRLlDpcXgWgAD4Fsmz6hKELvetlH+NdTf4L34HToGslr1hi5xG4
         edVLUSqDM6Pw0aWnGsuyNaocGZe0csv+bz9/98y9Jnk3ARCJVN4LLeHQFk4tCWW4iKxa
         XpsrpdYNh5mzeKtcktgTdUKVrsJ9/8yuoVtUeri+ioVbuWzn6/bQsIRhcmHHL0PPk5Iq
         DSHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939907; x=1797544707;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNItB+/baukr564CKyDlk7jETS5MAj1foRiR2GSsiPI=;
        b=y7vBCHcBjWiYi5KpgeCQO+znQgy20cRN9eDMsN1pzXzSvnDKIun2cdgQtQoEJpIA+n
         j3nd5+/RFjV79nJMWLbzPcvBR/zMhy3oS4jYN6MDgdVIH2vnFo1MWhE9KYi4mBHLRI7M
         OPw7uFUnm6OeQj0XRMehVPfMEHf7yq3va7xnxc5yg07BLnBf21oxOqGr3rfp25JLIvG0
         gpiEslz3T7RvkGwrFbvoU0V+H75lxxgmm98GvLTrUdqic5sIQ7vQHvxFbVoxxzworOeZ
         4/P4jva1QklBPeI9NeWx2WdCvh4j4wxWQqjEdRKY+gsj/B4cvILrRHS0OgZWtuKIIsm2
         57Gg==
X-Forwarded-Encrypted: i=1; AL+hErGyGzcqW6MLT5/mLvfbTMipmGmP7mO74jAEpz1f2XsKpjcJ922/w44hU9OC5L5cn4b/M3l5SaDsVij+XwyT/g==@vger.kernel.org
X-Gm-Message-State: AB4q+uF0ewan6dBRAsN4PgYQykNE2st/y9S/H7HoEnit1F4su0VtLmTJ
	owq5OrdNK2dALMpNzKFojH5lWSTVMAGV0qNr/MreHPm+JjtQjGrvUdP8mC+9D5zWMg==
X-Gm-Gg: AZFdTZegoYBKM0qJKTAJxCtAcjuJYaSqKIq54bdwxu25fVHSjfP1dWDdlOsGLbz5Spt
	hQN/nozw+9f89+UQ9qDUpT1EiurwnHDQ37Y+9AqrOg/0TdBDkNL+PjPMPPDs2wptkfeQWOvX3Mk
	claNCDDdo0iZ+zSRtw3UzoIxiaJDtEQjycBkGkeVgzJjjQQupowJ1FUPrC9yIscqTVxeN/jC9YV
	Q4JLWNzR4IFENZDLDoTJQq9ev5D/2wxdyyRcvrV327ZO16cXCaXip4shPAuB2WAPZXMv88700xO
	f5GwBfNqMBZjGXdAILJTWUriS7xnFSTsOopBf53phyyfJuC/6Tn8raGD+BhSg4Rcdlo/PYZRcxK
	PA03L+/EsWtasLVjbzxrTZ+3pqdGloW8tMMSO2NvsFrgJ45ErQ5S0OEr7q/aMf7rSC15NSjRNaC
	CC8jHi5rtWGX8BkQLtZrWK3tBEzFmmHJXHiDJ1WJCdV4RPV1yBp1u8h6wlpES+9IumEdhpq53TL
	WgEvWdKAwAl4ZitokSYWjiQXx8bDCmwTeSRKBtxoM7DzF/p5vYlRjNVSUtk6t5ML2B3dqFgh/na
	og96vX8MtzK1oKSkw5O1Vt+OxTTmU+eKlPiYXTFbwax9QCD9VDO3Ps/2OwVznQFVJf/041eekmE
	AcytU4XVi4N2AHCLZQysfgnhfYqSAVjp6MIgw02PZJx2g0vpg2EKARxhh6Bz20EAWqbnuECKs6R
	cKA8gcHkSre1bCQWzS80f8ei7DrO2JwkTemrNFVm8KlJkXQEye0RAv9o2DLwHkNERW959VGunge
	A/PzgZqLt1jmMjypA==
X-Received: by 2002:a17:903:2443:b0:2f2:1120:ffbf with SMTP id d9443c01a7336-2f47ce3deefmr931565ad.2.1796939906236;
        Thu, 10 Dec 2026 13:58:26 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a1e24sm207455b3a.10.2026.12.10.13.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:58:25 -0800 (PST)
Date: Thu, 10 Dec 2026 21:58:22 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Shengqiang Zeng <poilandgginchi@gmail.com>
Cc: Alice Ryhl <aliceryhl@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuai Liu <847807867@qq.com>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v5] rust_binder: unregister shrinker if binderfs
 initialization fails
Message-ID: <axsgfn4H0GmPvFC2@google.com>
References: <20261203134353.528455-1-poilandgginchi@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203134353.528455-1-poilandgginchi@gmail.com>

On Thu, Dec 03, 2026 at 09:43:53PM +0800, Shengqiang Zeng wrote:
> BinderModule::init() registers the Binder shrinker before initializing
> binderfs. If init_rust_binderfs() fails, the driver returns an error
> but leaves the shrinker registered and its list_lru allocated.
> 
> Unregister the shrinker on this error path before destroying its
> list_lru so that active reclaim callbacks finish before teardown.
> Return the original binderfs error.
> 
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

I'm not sure what the rules these days are but if you have a Fixes: you
may want to add the Cc: stable@vger.kernel.org too?

> Reviewed-by: Shuai Liu <847807867@qq.com>
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> ---
> Changes in v5:
> - Use Shengqiang Zeng in From and Signed-off-by, as requested by Greg.

Did you see Greg's:
https://lore.kernel.org/all/2026120427-suing-railroad-b0d7@gregkh/

> - Alice suggested extending the safety contract on Shrinker::new() or
>   making unregister() unsafe. I chose the latter: only the caller knows
>   whether a Binder page range can still use the LRU.
> - Document the preconditions on unregister() and explain why the
>   binderfs init failure path satisfies them. This follows
>   ShrinkablePageRange::fill_zero() in drivers/android/binder/page_range.rs,
>   which also leaves a page-lifetime check to the caller.
> 
> Review: https://lore.kernel.org/r/CAH5fLgjDuAi6-QQ9q9X20oKZdOPr_j71Ncnzpyzmk+dY2jhbxQ@mail.gmail.com/
> Rust safety documentation: https://docs.kernel.org/rust/coding-guidelines.html
> 
> Changes in v4:
> - Resend with git send-email to preserve the diff headers.
> 
> Changes in v3:
> - Match the From and Signed-off-by names.
> - Use Error::from_errno() via the prelude (Alice).
> 
> Previous revision: build-tested the Rust Binder object on x86_64 at
> 89a312991dc6 with CONFIG_ANDROID_BINDER_IPC_RUST=y and checked the
> failure path by source inspection on v7.4-rc5 (fe6ff8d5d675).
> 
>  drivers/android/binder/page_range.rs       |   20 ++++++++++++++++++++
>  drivers/android/binder/rust_binder_main.rs |    9 ++++++++-
>  2 files changed, 28 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/android/binder/page_range.rs b/drivers/android/binder/page_range.rs
> --- a/drivers/android/binder/page_range.rs
> +++ b/drivers/android/binder/page_range.rs
> @@ -103,6 +103,26 @@ impl Shrinker {
>  
>          Ok(())
>      }
> +
> +    /// Unregister this shrinker and destroy its LRU.
> +    ///
> +    /// # Safety
> +    ///
> +    /// The shrinker must be registered. The caller must ensure it is
> +    /// unregistered only once and that no `ShrinkablePageRange` can use it
> +    /// during or after this call.
> +    pub(crate) unsafe fn unregister(&'static self) {
> +        // SAFETY: A successful register initialized list_lru and
> +        // stored the registered shrinker in inner.
> +        unsafe {
> +            let shrinker = *self.inner.get();
> +            if !shrinker.is_null() {
> +                bindings::shrinker_free(shrinker);
> +                self.inner.get().write(ptr::null_mut());
> +            }
> +            bindings::list_lru_destroy(self.list_lru.get());
> +        }
> +    }
>  }
>  
>  /// A container that manages a page range in a vma.
> diff --git a/drivers/android/binder/rust_binder_main.rs b/drivers/android/binder/rust_binder_main.rs
> --- a/drivers/android/binder/rust_binder_main.rs
> +++ b/drivers/android/binder/rust_binder_main.rs
> @@ -309,7 +309,14 @@ impl kernel::Module for BinderModule {
>          BINDER_SHRINKER.register(c"android-binder")?;
>  
>          // SAFETY: The module is being loaded, so we can initialize binderfs.
> -        unsafe { kernel::error::to_result(binderfs::init_rust_binderfs())? };
> +        let ret = unsafe { binderfs::init_rust_binderfs() };
> +        if ret != 0 {
> +            // SAFETY: We registered the shrinker above. Binderfs registration
> +            // did not succeed, so no Binder device was exposed and no page range
> +            // can use the shrinker.
> +            unsafe { BINDER_SHRINKER.unregister() };
> +            return Err(Error::from_errno(ret));
> +        }
>  
>          Ok(Self { _netlink: netlink })
>      }
> 
> base-commit: 89a312991dc6e638a36adc43ccb91dbc25504c04
> -- 
> Shengqiang Zeng

The change itself LGTM so:

Reviewed-by: Carlos Llamas <cmllamas@google.com>
