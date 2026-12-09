Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796822532;
	b=ha3WrFXaOAgAvaZqfc9Sk8foS+CNzudhsuVr0gCsIG3YUQQVv6pmxen+hK62NxVPUc0+
	 tLoer0i2MBAG1OG/jw7RBr2IQiGpcIc5W01vM+bto7owlAIQuNp5hd2xQH+irPh+KSCvK
	 xAuj5IRdu2N3YfvbKDuFPTIlrraAUsCvQ8iFy19H/2iUkO09ImdCwI6PY7Z6YP1EQtH7J
	 CLrhpyhdmcf7lylNac2v3QXurn/Orw6mpbhqxnU2HMUWIIaKEQeOWFeeFpX9yLqbhQmmi
	 bGvoQyLyqIFQFe41CBCK4/O66YtTvMs9AHC6CY/CO61IwoxkVRa2ioeYoKXpeucqCGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Tnw3zlTNbBGaj/Or6VPpv7E2uTRtrjeAjFGhm2KFVIc=;
	b=E803Nf9fWTK9HeaYAgUyNiX80PBT4Kk9bl5pwA2wryzi8bE7+1b2c8Nb3B1w2s7AhMnQ
	 x6GH9HidZ6Zs/Wy8PR5BK3NzY+fK5cua7b2xj1XMdzGTghi58JHBP4nRsRXunyqDlYnkh
	 XHOpzdcoMtyD9JAqrB4hiY9b1U68G/Mf2ru1HqdAISPlfFj6eBtbWDPXzla8TXoJNrMsE
	 fWdJp3syHFTEBGGHtr6Z6LmkbL0ttGHo2BN6TNUY6Hb9+0wIqBXsCdBENXV1KmCm0Y+fv
	 VXmVUmcESsNgsb2r4DPpCm6um2YY9nuGlUJTMtb0LQN73FcyEj7bFWcnn6SgrN45P/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9jn9rb7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D6A606A330
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 13:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6D6A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9jn9rb7
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c39b7b65c3so94800e87.3
        for <rust-for-linux@vger.kernel.org>; Wed, 09 Dec 2026 05:22:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796822530; cv=none;
        d=google.com; s=arc-20260327;
        b=GkPNB11eSDNAw6LU4rnwSpGCX6V5VMgW54CxnisXLz/Hz2Ml9M0arb04aILLlOclfW
         LZvUL6jvxBFp6v4bZyJl1KOvqSbNiT29UFzWMZ20+4BO73katLsYR2zNszNOxV7IxcpA
         97SmsJWR9GtL2Qf68LuOw2afSdRgGg3HWQ2c8jfWZ0qR4/i7vxmAX93EQ92DUIb5C74N
         8Z7aOdAo6AzXMdB2iDyy7JZWM9EvlFP+PEZhdepcqhB+AEPaXsmSgcXEjdtv5EGEIAA+
         3I0dKDzMWvD20Zc5vuf8/lkwIACL8kwcyY6K1yLiageEfE0GZFmXsbK8H62eLRraIeiw
         sMUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Tnw3zlTNbBGaj/Or6VPpv7E2uTRtrjeAjFGhm2KFVIc=;
        fh=zzS/cOLtRtRHPene2YyMvpiMLohJH0QDpBn43ajXgl4=;
        b=T2hWkbwaXDmWtiWS22ju8uUtAoNjeBb/ebFY0u4KfMNt1DHKjJYs2jBVe+EyGil6Z5
         arK7FNd63LMMEow7yuge1qqQK/DTFU8tTLCYHol44RCDdW5cQ+HS7aci5MrYCt37E7YH
         Mvt1yzFhdqkyXyQD2ysN2U0b5FaEKvUG1sKnwLDfHSStr/ovx8AvnUzFLaPWOWpNuIGh
         Rou5BjTeRyI2Wf2dxHgXN6eonCHGVTMT+9PIhZjXpfSKy9O0nFF8jNEStEUqPBUa9Wfj
         fKCFxh1vH7HARj6sTBK0AzXJRhE8EFOE7+P2UFYGg3TjQ/r+bz/d/fP8DSlTeqXKAkxz
         KoUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796822530; x=1797427330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Tnw3zlTNbBGaj/Or6VPpv7E2uTRtrjeAjFGhm2KFVIc=;
        b=f9jn9rb7twaScKYyNa3si0VCap3yBTMzHuscHKfgf95jlxnwlkW75K9dviPzvanydf
         jwTjHrCnKlpmJKex4iN17/5O1S2BuxmXG/yTVlSKACoI+eQxUvSwaPM1LSjR2TAQdiH/
         3fN0fXKnXOq4RCeUStdWLMQasnUexphPc0Fm4jvOVkTGFD8/BDLQbfRvj+pAT+O92irb
         onN6DEm58QU6GhJg1G1RZUpAMkAUIenVY4iSc8DokDFf8gQwoqe001izhP3mz5uluXkf
         FK07Ct41H63ZaUNYpnzTG+6lmghnkQpesXUNqPZPkwyuUxj11uuqegC/EPSTD3QMEaA7
         3ChQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822530; x=1797427330;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tnw3zlTNbBGaj/Or6VPpv7E2uTRtrjeAjFGhm2KFVIc=;
        b=ple1Im3wwz4v64uoh+8LOht9Z9DsfOR+FJ0criM27UQHlZTS8ca41imgv2KjBQ/R1R
         Ouq5P1wbOeLu0xFF1R7/YAfx5gZP5OGakv0isnhPxtlb34nmYNknW9gPvH53y8BRkbE1
         NBLoDLjBxqtgGnOpXNoCHw/iIlzwPRXdkIbU6EQq6J9+peOMGXjEy2xyQvi3WuR2GZlD
         d56bjuggRDckYs6y0X3IcycEN2NtwueXvj/vOdTR2qFq8OXZXfe+SRLr/T5jMZ7YCJdl
         eHBqneTXYfMGaKUZHNc3ZystCwnvFd9EONOuDtPyEseK4NEICrdV5v329O4+3V6KpeOP
         AXXg==
X-Forwarded-Encrypted: i=1; AL+hErGhW6P7kna4o4WQaK+3xNxfrBJYrLIKbVlXmjoKeiB/3TKWOTRuZ2ZavtXKa00rEeSSpon7PIqWojvLpGWpcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEVyIhRRCYPi4nG3rzYPlJKn//aKl+Mw+Ent1TFTOwX/kjjvSnI
	Mshal+tVFMGdKQ+SiBz6M3JA0WMBooKGFL3eJ8QhRuCjXqwWC8pWExW2ppI2MfTX7rjH6EU9T0M
	JNOWE9pAIC+uaZHfj3RQA08HqiqMSma8=
X-Gm-Gg: AZFdTZfU9ePTOYMegJTG0LWfZLFObLp7gfr9qh9UTJQShudEbRbO3GqUukmq39wNaaD
	fNQ3S/qCTWSbSxTR8nJgbb8ZYe6wWVRxkyqr/HIIPtxR/QZFx7LKBA3hN23HFJdOL/zA0ZT5aAO
	z/AstiE2yoSA3gPZvUlQPkbI5YhsbDoTNSONgvkG0BT5F9JHZIAT/XN4SULXcf/DThmmqLDOmnT
	shTZtzlt1MmuYGZg+AeOSNLdwr9dM0qECElxJW92trRlFiq0I/B6FN+vBS9zSLjsmZjpheyfArd
	vCFaGIWNU5DbcHQ0RajiP/wzKygfiOK8Bqavts369tJCKJtF/dm9lBtzuBVzbGMB2MuvvGBbKrL
	mOBOiNQY0n6+SFX3kHnTJGtDfutsV6NV9ND3WIJLwRE/R/I5hSTWP3UWDugR/w9CPpWF1LvQb3p
	C/ST6vXRi9qwjCtLXK56BE08fDPFTSif65t1neMaLqn8KArbVLO0dHDilgTBLvbTB1G+n4dPNU/
	kP0vOT+VmEg35f3FAjUkuUVVQZ2IJzvvW+paG2znotYcNqerobrYUiZdzDaJqiRsEd9dyMt
X-Received: by 2002:a05:6512:3b8c:b0:5bf:cf6d:ef1 with SMTP id
 2adb3069b0e04-5c3b82810e5mr461872e87.0.1796822529799; Wed, 09 Dec 2026
 05:22:09 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-cv-v3-0-bf8bfa2593cf@garyguo.net> <20261203-cv-v3-2-bf8bfa2593cf@garyguo.net>
In-Reply-To: <20261203-cv-v3-2-bf8bfa2593cf@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 9 Dec 2026 14:21:58 +0100
X-Gm-Features: Aa3M54qBVi_urVEeqJRRKCr-CAeN_WRcszldrLyvvF8SKu9ZS_8piHBYpCBN0cI
Message-ID: <CANiq72kLjbotSDAnhKvp1a9jLnBoQVbPd49hjwbciHFikj_04Q@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] rust: const_eval: add `#[const_only]` attribute
To: Gary Guo <gary@garyguo.net>
Cc: Eliot Courtney <ecourtney@nvidia.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 7:25=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> diff --git a/rust/kernel/device_id.rs b/rust/kernel/device_id.rs
> index f0b9cb84e58e..126be49d9ecb 100644
> --- a/rust/kernel/device_id.rs
> +++ b/rust/kernel/device_id.rs
> @@ -10,6 +10,8 @@
>      mem::MaybeUninit, //
>  };
>
> +use crate::const_eval::const_only;
> +
>  /// Marker trait to indicate a Rust device ID type represents a correspo=
nding C device ID type.
>  ///
>  /// This is meant to be implemented by buses/subsystems so that they can=
 use [`IdTable`] to
> @@ -108,6 +110,7 @@ impl<T: RawDeviceId + RawDeviceIdIndex, U: 'static, c=
onst N: usize> IdArray<T, U
>      /// Creates a new instance of the array.
>      ///
>      /// The contents are derived from the given identifiers and context =
information.
> +    #[const_only]
>      pub const fn new(ids: [(T, &'static U); N]) -> Self {
>          let mut raw_ids =3D [const { MaybeUninit::<T::RawType>::uninit()=
 }; N];
>
> @@ -144,6 +147,7 @@ impl<T: RawDeviceId, const N: usize> IdArray<T, (), N=
> {
>      ///
>      /// The contents are derived from the given identifiers and context =
information.
>      /// If the device implements [`RawDeviceIdIndex`], consider using [`=
IdArray::new`] instead.
> +    #[const_only]
>      pub const fn new_without_index(ids: [T; N]) -> Self {
>          // SAFETY: `T` is layout-wise compatible with `T::RawType`, so i=
s the array of them.
>          let raw_ids: [MaybeUninit<T::RawType>; N] =3D unsafe { crate::me=
m::transmute(ids) };

Greg/Rafael/Danilo/Johan: could you please give a quick Acked-by for
the diff chunk above? It is straightforward: it restricts the
functions to not be called at runtime, i.e. they are only expected to
be called from a const context.

Or we could move the example to a separate patch, which may be clearer anyw=
ay.

Thanks!

Cheers,
Miguel
