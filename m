Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798695915;
	b=ea50FQpp3fFe3LOwu5qOnbJLSVMz3ir1Az3A73C1yBQ+fqkMydwZXPCHGGIKkkN00CQX
	 2fJ+3nCX5FNgLzCZ+3OXxj/q8FkHxfCv7LILLffjeqfI81T7ReLi8s/V8pV2iq4r6O19i
	 es0Qnmgm+2DEyeCF8grkSCYeZH8rKlph6wUf1ooeNj//t3EpFbtTAz6uaIFYL0NWKHR0z
	 E0YuHNA0dC27+FSzfCo0MmQYxYjBU+Al4c29xX6t0nCXKj+zAgSnGiP6GZD89UV87uKQZ
	 TXeOfQ7Z/M31gVjuDmuAhl6UPTFX53rRVqzNa8JuAZeBovKKt88ZYIMVY0bOH7dywgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798695915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fghg0vQgJ31lQelP8XCi1SmANZ4EIZ+sEIIGs5mrbB8=;
	b=gFd/x/atddbLm+doMH134QzZZ7NNmsBlvjwHhYAvr+SWhPDTetU7JL7yrt6FbLovfb/f
	 hvoLw5YYipJmNyesqavjKwG2b/f91gwtPR+H41D8Asb5PjXHWdROR2KybhXcRpdorJYX7
	 dJu3HiHOo2YudkaJC0/ALXOM9uES+WUIV7mR8tczy6VMl7pbw+D82N72lg6jAsZ2rwHD4
	 r1eOnlwBjWnj8LowDRJTrv8Jk1MgfYLo6KocMWDUM5DTY89Yxa+awM4RVi2+I7R/QlTKG
	 SqOp/SobieW0tIZ1K/EvhxCwsXL1IUHaLt94cRUobjaxZjtSX7IVGi/nc4UdZXbec6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=noy2fBMU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878D2606A688
	for <rust-for-linux@vger.kernel.org>; Thu, 31 Dec 2026 05:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 878D2606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=noy2fBMU
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c778449429so1168e87.1
        for <rust-for-linux@vger.kernel.org>; Wed, 30 Dec 2026 21:45:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798695913; cv=none;
        d=google.com; s=arc-20260327;
        b=RBQtjABpgiF6OyWKs5dUtTSoqmXTHLKvzoEIaR/zU7wB/ej2oyPWYUObMRNIC3RiCl
         xe06Pl7VCkqL6meEu+t+xLcyn8t/2pzPr9MF5IO7POAM4RJWCsNlZUPGAtnyOSKuIs0s
         KYekjxSf+EQGJGmzzzl++xAu5BT0JOGeXxJlD/yubuXnwzOiIYypSupEeh944us/pvI0
         ypsK8JIKlvKxhZsd7SPQbES1G32jwQ4FCeVQhZO+VMVsxX/gyG9hTevIads4YkdRzne3
         Ws7ynFCXiEtKLU6hIP3RF69Tb/mgkEY+4m+xD8B0MSXYMWS0ItncpqTvOjueny801dtf
         gLKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fghg0vQgJ31lQelP8XCi1SmANZ4EIZ+sEIIGs5mrbB8=;
        fh=OQm2w04cKsPhYUwVnmyJvT14VhJHggvBT2XFqGBF2Zk=;
        b=Kv4nT3pX59Q6S05ewgEifn19n7da1ru8BN6la3kCrM1vsC3c9EYRQOVRdAszSoP23v
         +KomaAlaxN1hO3YhaFTByaNr9of6R13M3H0JS7/OTrgBsoZjcnk35qS1vlmqHnwlEecs
         ysAyDXIL0f+Fi9MJVG4PL02l9bj1ApJNB9aK+4So4xpqvjjAwjW53BEd6e6k7YOn+zDK
         ni/HvxbXCkz7JdvryN94NSJSX4bUsnJVnBSLAOwH0aCzrnCWK2lJM+7wjI1tjUiCbMNu
         p1vJx+FZeLGMCCD9Q3H/kQ59XPoWbrNwnTO7SGK5Clmp+nqSpp9Hokdyw8D/I/ZVfdjJ
         xY7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798695913; x=1799300713; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fghg0vQgJ31lQelP8XCi1SmANZ4EIZ+sEIIGs5mrbB8=;
        b=noy2fBMUkfuzehzBhwawMZZ4tUoaToKbh7tK7ux+w8WDpB9ppi8y+Sr08N67UAW1p0
         CJZaBQFA6gWo4cJVOU8AN9GS8J24n+LpAfetW3vjKflNtcDPDxSnBPYT6IMxCX+rhExa
         OXeQbuP6ivFqV1HDHD/T2x/LlXR1Evc9AZdsXQ1jvTtz5swNWzmp+6iM3Ib+jmXVkRuP
         WV2EHjgza2j5LI8+7lJoMgLF4PKtzkvXaYSxSMZuCDnIb5s3VyMYsH8ubdJZmyQE9BZK
         t539/pDK1n2wI34RwttbWkW0NElE8BS7FH5qIMD+vEOkiBr7NcM+DjkGMsHHcKyIngSe
         m3Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798695913; x=1799300713;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fghg0vQgJ31lQelP8XCi1SmANZ4EIZ+sEIIGs5mrbB8=;
        b=WrkuXgIPXIsUKBrlPblczs8FR4xWCw8/Uutv3xhClwlSKx/+ZhcRBEK71r6hVqAnRw
         p1vIb9+Y/j1ndwRaHQYjpiQAngC77zSTlT1DNMoQlUiERif7U4TlF3t7esBZM6BbOwUN
         dKsTjNFH26k45ycpOKGM5crA3R1n1j8qjRkOviSOKhQNjXSFmOIq4rcFisbdpca0h77U
         Om8yVcSfyt+lfr4z6NAbSlTabfmQ5RS9csZmDBdtznvPO+O+hny1QBGF/WFOxnBwfDKL
         UXQgKRpgPsDC43MJIJRKJCmG9xSel55RUOvqEnGluSK5D+LfO69CcDxGna+TTXrxNunJ
         rLsQ==
X-Forwarded-Encrypted: i=1; AL+hErH/4ZKYKImyi06TAS2Xa7WSg3HeIImePK99Qj+L9vL4uMANBDhFhcRXVCGBxgzKydoTTNxcGa6SKDSOenA6DQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGeFM7qSfYZ/UIki3p0dLYNYvEntrFH5xtSzhD/eVV95yxe4qaX
	DP1PanvVlFJPr+aKyui/EgPh14vUCtnvvnCg2Xwe8ilBI6us5QEWgR1EvIp2axckrjoOVtvTrR0
	+oXooQy0ayrEg5Q0iZBgjb3Kb5rbGM/c=
X-Gm-Gg: AZFdTZfYjkxQMbhczCuvXrd9hXiw5eMJessfSHF8FP/8fjTzH3XiXf4mwQpMsBiLRw6
	8tXApUessV7d2N77a8dsrv5mo4B5sRLZnVrXLIBYVO6tOStq3R4AR0JunaWf1z7vAt5z8DvhvMx
	PX/GSmYoNHH71ePch8UfkowVPwFTONi74M/8Z/G4MycCAyIqb17kjEjYPeV+FsKPPgy8k9GAZZG
	w22optTowRGUcCXnnb15njyKwJyHY10bBL7eXOYRFlaH7Xak0yBcl56Xa9AB1gOQXj2gTGhHrOH
	XK9tjQH0ql6cVy04RVHuk0raUqf/c+9715IQj/LB6/0p1pYloVaTTiAiDhLMM1xLY6sAdf688LM
	SW/knGsG9P3Hk1frZxTcLJvRoBMGCL5MTBdJqwnCpsMQaZL46Sy+rN1P/4s5ikUiAb/cyIZtCPB
	SXbymPHIzKyIWFhShjib1C8eafMNaqJueyl/MA8PhxCA/JRpKb6wH/2h4Li0UGQdEtpvV35MUj3
	0NrgWVq863M89hdum4q3G+pj0v/vXohiVWAlNyLEZ9ep+uXM5hKIudsdzkfAL7GREF9Ir8w41P6
	2NmNL/8ZsU0iyBVG1N4=
X-Received: by 2002:a05:6512:1087:b0:5c7:78ea:54e0 with SMTP id
 2adb3069b0e04-5c778ea57b1mr7256e87.4.1798695912367; Wed, 30 Dec 2026 21:45:12
 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229145825.327418-1-yusufsalihmamur@gmail.com>
 <CANiq72m0oSpDFdiLeA1WMF+WeSaQWVwg3i0QiQRFPLMy1UWAfQ@mail.gmail.com> <CAM6WbjR8x0QtZUeNCXLREsAtPtkdHQ5A9b6+EOK=Xxrt1Z0ZcA@mail.gmail.com>
In-Reply-To: <CAM6WbjR8x0QtZUeNCXLREsAtPtkdHQ5A9b6+EOK=Xxrt1Z0ZcA@mail.gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 31 Dec 2026 06:45:00 +0100
X-Gm-Features: Aa3M54oToZRhSKUn36kBys4aNbs5uMpkN6KCuD2cOZjSPHi2NuvS1xsyLHpG2fw
Message-ID: <CANiq72n6qNmYzyALh3meCu9Ss1N6mnL7okFbGjeoLxX3X+1Fcw@mail.gmail.com>
Subject: Re: [PATCH] rust: mem: move `Alignment` from `ptr`
To: Yusuf Salih Mamur <yusufsalihmamur@gmail.com>
Cc: ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net, 
	bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, 
	aliceryhl@google.com, tmgross@umich.edu, dakr@kernel.org, 
	daniel.almeida@collabora.com, tamird@kernel.org, acourbot@nvidia.com, 
	work@onurozkan.dev, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 12:36=E2=80=AFAM Yusuf Salih Mamur
<yusufsalihmamur@gmail.com> wrote:
>
> I'd be glad to do it, unless you already have a patch planned.

I think it is best to get people willing to contribute steadily join
the project, so please go ahead if that is the case :)

> A type alias in `mem` should let the current drivers build without
> enabling `ptr_alignment_type` for them, but they couldn't call the type's
> own methods on Rust versions before 1.102. Would you prefer that, or
> adding the feature to `rust_allowed_features`?

The latter, but only for Rust < 1.102.0, i.e. conditionally.

That way, drivers can use the methods in every version, and newer
compilers will still complain if someone uses the ones that remain
unstable.

With that, I think we can just re-export the type without alias. I
mean, it is not perfect, and perhaps someone comes with a reason to
avoid it, but in principle we should be able to do the cleanup. Worst
case, we just wait with it for the bump.

Thanks!

Cheers,
Miguel
