Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903907;
	b=okoSxMab1rOTp7wBnh6lQGk7Zh0NAJBzb8QgAF+EejEhW+VRHWdUq3+Ad+c5wjUVDZBC
	 v5CxjLP0qfWB4iXp/GRNrmdJjm4S4r1zhlhKh9toIqrmpfikHnQBvXmlxogokxOoTnI7p
	 JkDYPVwaafneKTEL8ym2p96HcZr2K4/ZoKrg1U9EylpDCLCzEGpuVghEtUo0YkQ1jFs7e
	 iezMfgc2uwF8U5Da+8ikeaI94kNPlfLICxmc96FldBsBemHfjvSPYIATE2ePty6XRFbGp
	 6pjnvSBOImO0htYenYcagsFCznexnPu2PROoju3KQmSihB0fLxVbAd4+DPQwc8i56tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e9Lu26vmwFqAdVCTgUdZ+acJCv/pbQtOdXuQ74kyupU=;
	b=AG0CegWdccwCjoxckHn4gBKpBXmD7Ips0D5ibQDunmjxxTfR8qtmw2s/IrgvzNPsNDZb
	 Zkz4muYqmI/L84ODz6m4bBNC4cR7GC0dKQZpYSiGl/GLMPQnhxPuWLP+hJ5ZUE6kPQTQh
	 gP+f+tATkDU0b0WT3phJXqnoJ6voNqiV73tqN8YdNFWQl0hF6QlpbbAj3PFYYkEZ3a7gI
	 an5TsIPx/MpgGK1FUzg81HGboLgfZX9TrYnLX9fiYCXB3pM+as2QIw5jWPCwXRqYKHKPp
	 OSCw3nEsk+u9gm78zHAgTXynFakyBbHbWVmys/ptZ5DTLaoiN/6q4BkdPic20CyIv7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZIz1yrj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CB8606A691
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 11:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4CB8606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZIz1yrj
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b028238edfso1540031fa.1
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 03:58:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796903905; cv=none;
        d=google.com; s=arc-20260327;
        b=ikwffUHZu3Z3WG2N9UlCC24ZUFAKpgmuOSJQP1nGVPosNGZjX3B3SSBpyTpEJa/B6Q
         VKae/tM03E1Vyhncvv/Wk0em3Cx1I6T5Nxb6zfxArcHr54RNAKtmlVn1SuvHNeg8mXzV
         wIfoeC8ICqoUv0ISehbHOiPyncCVkMEHFb8ORPjHKOE+shVZY/Ng57i2jRZ1xpV0Oc1b
         In79TcbLXV+aznkD9OxqWDXaAc6BSuU0VQNbVeOJy3rztLzDEY+FLwGiuWXmc13tqTy1
         NV6j4s8Bfg7VUuU0mGXKTJ8jO//2TtA9eVm/lc2YHxI+5MLpgmSLqcXP7LxTd446Bz1i
         kSBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e9Lu26vmwFqAdVCTgUdZ+acJCv/pbQtOdXuQ74kyupU=;
        fh=LBtO9ZtMUlZcg8OwcbiGw2aT59va3/l5bzdEzWzqO8c=;
        b=q5vUF8ItrfndF6qz6zdihNUzKmLpGuWBxb96+N6VJ7lLiX4KpjOfUJ+3sYJlAeEf3p
         ZMlLxuLopRF3AhrfRz6/7GBfzokyAwiE6Ig37jwFRTKqUbsfA7NfVqHI8kTMmuzujSQJ
         3a6KL19B7mFcA6NLmtVVBpd82sSkOSLhq5wEMHoty90E7XtLKU4aEdkmNZV5wm6Xyh6Z
         0ZA1u9fXPoupFLEQpJ0sQAu1QZ6K0M1ucgTKfKzFz5EkJKA9B6tV3tLz6GVKpHelajRC
         qwVVGnwDpapQzEVXOEKq+J3NewzeDo1Wipkg3T7EvBVGEd21UwMUbBpgYNgWMLKl6/90
         L5ng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903905; x=1797508705; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e9Lu26vmwFqAdVCTgUdZ+acJCv/pbQtOdXuQ74kyupU=;
        b=AZIz1yrjhIjrzqiUSrS7En4W4G7pg5enp1cpOWr07wSmGjF6j5solZ4U0OeC9ZkS+i
         BxmHvXnm5NeJ5BJk5xRZRJmoKs4uA4V7W6eqcICP+rehioaF1jmX/tNQcb1iZkYU7yqo
         20eYPxpsEc6+TvJaPCKdzWev2Z6kps57NpbwZJPISBLIbIOVTTzPG0nadTxTinQ5/RND
         iZj45JPOY5DjowhL1GDYnbvkNpnnyRk/fNjlDZFLQXYKaXp81Hmt95wFlAsywpEkyVk4
         sOBBsHPLquILehq4DLbSeOyzRq70V8KFg/lkXLX/7y3Ar6vsc61SQzPuSWJtnWd1Efar
         Gmdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903905; x=1797508705;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e9Lu26vmwFqAdVCTgUdZ+acJCv/pbQtOdXuQ74kyupU=;
        b=L1YosI33wqdHW+rELCqtdm5FD+MB0QcIv/B3eva9axdqyNOwVTz5N244dB5WDf4DWg
         AjvuKLlvxiC9L46sOuMqR45rblZI6Pl00cgwk4WNGw473b7la6mTP7gb89yh8qGvSkX4
         z13yaLtSLhtLFFMsISsyauxaDLKsgAPVTMKn38wBZdbxNUuummNCcsWH0UaNXCqLz3gy
         WLgOr0nCO8ldFL0cSN/aUAI1IJa83DCe7FVyE+hNzlmCjZO/eqEXin7M5Yy/uwHnRvrA
         pjGGE1i3Zr3wTxdbbmR9kRLUaGFOiDLmJLJrd0LswZD3eusW7H4NILLqOPUfLvUf/rYt
         oyOA==
X-Forwarded-Encrypted: i=1; AL+hErHXI48iINcxtSJ1oqmbKobdBje0u/S6XzegFVEUxETKT8JqY9yrjWmM6KAoy4ZyA2dWbOu/A2ZOXsUBj312JQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHXOO/x3D0jkrTozd91i9ILEDPL3P7L1EJEcB277Sp/bPJK8O+y
	Q6u3V3tBVUYtS/WqaKUWwww/n8Wv80mRvzWmYIYCgAZnr2nE9ECoVFT1OjjtQZ6xIB9MWXc5Rm0
	T2YW8ymwlVyNQqgAGjMu8F0gcQI8ERyo=
X-Gm-Gg: AZFdTZdOMcg/7bUY9z2UXM6BwqrxYNqeGtAzjwT8drw39EhQijVm8n8HTzq9Xkbc1KA
	X7sX8QUA8dY9BNXEiUJ5QPeb4b9Ptb+Zcb9jeua0doxfGK5eDctuKExuANJVNHleMmQb2oT3hul
	7ZEaWWE1UPz2C+hxbb1hRq+ewF5sstvRqJpuhhUuVr5o36Tuv3m+RXiyu2scHh6kqWoIb3pNDDh
	UtaRG0YFjA2a/KuChh4OotrpWALkYG1qx2v9m3EWQw68oGXYHKH7JdmCd6eU4uFWtKdPhfQ62V8
	vWDGHIgTSZecGwjIw8rypOukhU9/0eUaCe1qGvcdAw+cjJOGV55du2mcrZPz6h/oSNh6RA4QUMJ
	KbAe+nrOemBa93NWmIaVsm+sRgUg13rEdGe7pks0kWn1xAqLaF0uNN/YXxPSmsfXO2t1uGtohr6
	dO2GVPEldsGwhU7QKor+0uMSvqnzRCvl4KfBTbUIBjOY3mt4BO8rkLkqNBdwSblyfXicQ4FqWqj
	GEoRJXQSKKK0U6nqqdV7xkhBcyjO1w7Bv92X5IjZKnIdncUSBo07JJCKsryOgu/ehPLZYDyeA==
X-Received: by 2002:a05:6512:39c9:b0:5c3:9015:7726 with SMTP id
 2adb3069b0e04-5c3b846866amr1348822e87.1.1796903904789; Thu, 10 Dec 2026
 03:58:24 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208204414.cb0bf59d305025f2@kernel.org>
In-Reply-To: <20261208204414.cb0bf59d305025f2@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 12:58:12 +0100
X-Gm-Features: Aa3M54r_5gK74AW8Q3g1vKSFsd7sc2ZP62nHgu7nViGul-0VZd1ngHbLIGOI_Jk
Message-ID: <CANiq72n6eM6-o5Okx1dGynMebD_rq3PuseiZujs4oS9LwdnEAQ@mail.gmail.com>
Subject: Re: [GIT PULL] Rust timekeeping for v7.5-rc1
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>, Frederic Weisbecker <frederic@kernel.org>, 
	Lyude Paul <lyude@redhat.com>, Thomas Gleixner <tglx@kernel.org>, 
	Anna-Maria Behnsen <anna-maria@linutronix.de>, John Stultz <jstultz@google.com>, 
	Stephen Boyd <sboyd@kernel.org>, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 8:48=E2=80=AFPM Andreas Hindborg <a.hindborg@kernel.=
org> wrote:
>
> Hi Miguel,
>
> Please pull these changes for Rust timekeeping for v7.5-rc1.
>
> Note that this pull request carries one patch for the C hrtimer core,
> "hrtimer: Add hrtimer_forward_safe_from_callback()". Thomas reviewed it
> and said it can go through the rust tree [1].
>
> [1] https://lore.kernel.org/r/871p8tvhf4.ffs@fw13
>
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63=
fb:
>
>   Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
>
> are available in the Git repository at:
>
>   https://github.com/rust-for-linux/linux.git tags/rust-timekeeping-for-v=
7.5-rc1
>
> for you to fetch changes up to 8ecc26b396a2b587088e8ffd4d4b77d878f1eb33:
>
>   rust: hrtimer: add active() method to query timer state (2026-11-30 17:=
08:48 +0100)

Merged into `rust-next` -- thanks!

Cheers,
Miguel
