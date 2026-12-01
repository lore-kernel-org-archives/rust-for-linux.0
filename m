Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114757;
	b=WA6kV1HSG/lquWDROEETb3GMEEPkpC28Nmzozl9alY35Nf6WHmfTz/t7dLtGFek8sr/H
	 N47ouF7OYY2/8CG/1kp1ocTDunDeelG2JIxyBZIbjyvbPF+GUSfuIbNZghIZoAqGNys9Q
	 RuwVnMKCtEuqYS5hu7CVEB6b8GxMoqYNx9R9tPQZPWlHimBNeJEqybNY5kZKBlVaHPw/k
	 E8mTzckINLiTwX3miA5HWdSmZpWix8/vQpSzktCdHvT1z3LloZMMQ5zK56Hr7aSsUiOw5
	 KndR++hH51GsR8DFBON1PJNAPiKKgm7trqtvUjYH7Tv7/DD0PCAM8+b2WfpjO8eRehg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9n5tKlm4fZHLJ6gn6k0ISTD9Hq0N3bAgq8cE3yQmZxo=;
	b=MdnX2Z+uLMV6pLlxdMAm5wz+DhaXEH3D1KMjTG+WMUnt7GLTMaOGCl+Z5JAvCaY5hGeY
	 oMRpD/ddrWtsIM1Ojs+1CtFxi47etwnaECJHwPaLKrQ8eXhbuXVC73kXgxagM3aYMj/Li
	 MoeQOHJw9KntLWI/8gPwWffc1m//z46VShXT/DAchUsbqw0kfmqxI5xBTl9nCkVaI4/Bk
	 2gg31edDP2dTwT8D9ToN2trR5qbEKH226VaO7N5auJbvByp4R9kh+xjtrgPUNtdjyW872
	 wanUJtJ1HXdUu1HBI+Q/nxXqhr1yTgwELN1mdItmDEZTxAe+r+yoRBiQq+WCIIapeAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozxxoFsG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66EEF606A31A
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 08:45:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66EEF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozxxoFsG
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-949b0d32315so928233585a.1
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 00:45:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114756; cv=none;
        d=google.com; s=arc-20260327;
        b=oXwflEyrKBSC3h9dhhNThZvlGJSaZ03OUiF+clUIwcHm2H6gxdv+FmU0fdHyqYssNW
         ZFLM3J4Fk8E9Mf92bpdelhO+L/eGg7yu0krxK12khCvk3C/euGcLkLFrIu4I+MvHkAHN
         vjBx7SLwz/lL01q/boI5sdB+jb17kNAJBh6wZ9EREht7ocoXFpAOYRevEMH8MUxK8wWl
         eNtAtmW44Zg8fSTMQXN14rBlvj0qWbOSeD0sa6qGlMN0TM4AhzV2+Agedrwzn3Jkh7Vp
         NtrS0b3pX+4/vHt8Ueed26leFE/TdiijYx1ErXJJyktq625tSC/GTAyaiHCN9DjAKCQg
         SJZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9n5tKlm4fZHLJ6gn6k0ISTD9Hq0N3bAgq8cE3yQmZxo=;
        fh=mlUhkZHuV7Z8rQpu9eHCSD/GHVvvbzHvslJR/hAWZGY=;
        b=U7YexXwwAykJdG8y4gMjTDQEG+8DogbSK7tT0qLYonXstqUcLL1B95F85eRIGsX2Ls
         7bbG/Bup08jd+acUc7WCm4OGrcU5khPMIqcsXAggKcYfJP40DFXTkcFqTRSDScBtBnNV
         8o95WOplQul2HTzXGgEhBsekIkZbzdwHtLLWMFO+PLfjLvLeXsmdpPGU3+fGZUbE4dt8
         Od/ylGrECNkofJfUu2o7McGdEi6Q4uHQA6C2UU2YMbKWnuKM4T5g4ky4NF4qWYQvvv9a
         vi8k3Z7GkFB5mhRJyfVPiDxXru29L1sT5HoH68990+fFz7FzCc4DVrAy0u1gm1/Tl4yZ
         Z/JQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796114756; x=1796719556; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9n5tKlm4fZHLJ6gn6k0ISTD9Hq0N3bAgq8cE3yQmZxo=;
        b=ozxxoFsGjh6D7M/eGb3+zoviz/NUXKXcueLlrto8awQ2hy1uipcf6gDV3nfptKQu6v
         VH/yUrV51MZ2+zkfI1nOuUXRftL/RmKsew90h7+ZdU/3KDkA33aiMpJD9TZRXG4LmTQl
         P+Scp47WjsF7ndQwQl4fAix5eRfBxO+m3GmByiFbkkKn7HGEHTwX3axcJx1seQ+rD7ub
         rqumXfe1qxCIpD3CZRk/0Z0ar9t+V6BDiAK9sKich6SbJxBOBGNszkL41Sz2yraxmYtZ
         etaDQ12ni9raDR7i/DR+MVWyWHKrTN+vswILJnZo+xt1dA+/ajBEIUe/1ER7MStFYkHq
         CNMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114756; x=1796719556;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9n5tKlm4fZHLJ6gn6k0ISTD9Hq0N3bAgq8cE3yQmZxo=;
        b=rH9Y606EWM6ddo5/lEoKuIOki0oKEGlZvVYD+Ti2LFOM9eWoVYcT9XzEP3cq1dAx/n
         ARWyPni5oU1T6h+n4bPU53ZHIz3oP+Qmsq5zxbRnqW92686BcGkvOmTIGvEyQNKnSHR9
         IqO7BaQWBmi5tjNzBDd3qO1NovD0yENmzZfw4gPwcZ0ZA+lTWEFT1ALlIiy+z/KNDqmp
         CX8OqTIbPK43yhVSKQgWM7a54DC4bAE2IVItb4X4nvHgnN70H0rOZjgFSIDrPcheKSGI
         oHz3lGB3XZT8U2OBB12H4uP1ywg6QlU6I+ConiVJ+u3r1e88Iofe1xgxS/8DrIopRrZ9
         Ketw==
X-Forwarded-Encrypted: i=1; AL+hErH3vNlNd5qhmIAKAbQvNGZgYWwMFNXmexFKjsTrmqu7qoQiwj2v+hmFt7pDjvfBKtnOI3G8G7VvKK8g5J1RUg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/iK0RemzqJg6klRowDZNPIdR4kf6oA8o4clYcHo0MQ65DIQs0t
	GrMZ35nLhkbABKFueA0CELc4xYj2xlREVoMJdUqgNiXxdUfPtE8hRD2nyDTuFJztxDLhqU8oNqa
	zTDcSGEldKrq6m7WGM3JWJEsVwBGG8Tw=
X-Gm-Gg: AZFdTZfhWdSIfDCU9mP8GgHu3q6sUR6Yltb9/z3L1zeHWXQdMXRVWA8K2TS19+46QbF
	O5Dju7IlPqK/7fAl6VdaP8vHBejd9U06oor+URmBbZFiU0fhevQI9Zm8TN1ZHTssT+ShXT4F0UA
	dC8lHwS/QpWG4LwOK+OsCyk0ovUROpBnsgNSytBQg2KKAMi4TQCItXe5lbRwtvKx2D6J2HjQ0Cx
	QLBsA6NIs27R48GelIAiC2N0VFpzNAaBhgtR3HD8va63oe24WOrQXY5iQ1W12SDEFfVszhUfD3x
	0uflRNqwI+D2+8pon3wV4tnOJkauoLxn1ugAH0yyCnm01uMVVtUdMDuh665S37u1iWWunM9s/DC
	K14CV73VFBdZCTPDoEC0fzhal3LIyPfBY2h8OOg==
X-Received: by 2002:a05:620a:44c2:b0:945:dd80:75d7 with SMTP id
 af79cd13be357-949ba9a5803mr6711378585a.41.1796114756279; Tue, 01 Dec 2026
 00:45:56 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130230914.739923-1-tomo@flapping.org> <CA+YDrKDBstF-YBL42NebjCPpxxurjkNKYabiE8LhYwTwcY9QsA@mail.gmail.com>
In-Reply-To: <CA+YDrKDBstF-YBL42NebjCPpxxurjkNKYabiE8LhYwTwcY9QsA@mail.gmail.com>
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Date: Tue, 1 Dec 2026 10:45:44 +0200
X-Gm-Features: Aa3M54oahzDeX34sC3v37nuOvT1rAaz2dbDksVE51onyCbUClkhrDFlkTjzZebA
Message-ID: <CA+YDrKD-3zUzq2udQ2C7BCAZPckX+Xp6VPbs7D=FR=zupDc53Q@mail.gmail.com>
Subject: Re: [PATCH v1 0/2] rust: bug: support WARN_ON_ONCE()
To: FUJITA Tomonori <tomo@flapping.org>
Cc: aliceryhl@google.com, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, bjorn3_gh@protonmail.com, boqun@kernel.org, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	lossin@kernel.org, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	rust-for-linux@vger.kernel.org, FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Fujita,

I applied your entire series on top of my local tree and verified it
in three ways:

1. Build-tested the kernel for x86_64 with GCC (CONFIG_RUST=3Dy,
CONFIG_DEBUG_VM=3Dy).
2. Successfully booted the resulting bzImage in QEMU.
3. Ran the KUnit tests for the new macro (rust_kernel_bug); both
subtests PASSED (test_warn_on and test_warn_on_once).

The new macro works as expected and resolves the TODO in zap_vma_range().

Best regards,
Ivan

Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>

=D0=B2=D1=82, 1 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 09:39, Ivan=
 Tverdokhleb <mbkchelofficialdev@gmail.com>:
>
> Hi Fujita,
>
> Thanks for pointing me to this series. I'll wait until this patch goes
> to linux-next, then get back to my patch.
>
> Thanks,
> Ivan
>
> =D0=B2=D1=82, 1 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 01:09, FU=
JITA Tomonori <tomo@flapping.org>:
>
> >
> > From: FUJITA Tomonori <fujita.tomonori@gmail.com>
> >
> > This series adds warn_on_once!, the Rust version of C WARN_ON_ONCE().
> > Alice asked for it for the TODO in VmaRef::zap_vma_range() [1].
> >
> > Patch 1 makes warn_flags! take a once flag. Patch 2 adds warn_on_once!
> > and a KUnit test.
> >
> > Ran the KUnit test on x86_64, UML, ARM and LoongArch.
> >
> > [1] https://lore.kernel.org/r/20261130141543.3699023-1-aliceryhl@google=
.com
> >
> > FUJITA Tomonori (2):
> >   rust: bug: make warn_flags! take a once flag
> >   rust: bug: add warn_on_once!
> >
> >  rust/kernel/bug.rs | 128 +++++++++++++++++++++++++++++++++------------
> >  1 file changed, 95 insertions(+), 33 deletions(-)
> >
> >
> > base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> > --
> > 2.43.0
> >
