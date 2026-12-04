Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796344194;
	b=GvF1+6oqfDSskdbdTYT4V7CA+CN6tdZrIA84f8MpKPcrTpywgWNM9is2lc7S1aubWieN
	 wALQ4zGJ8ponreiB1JvE3D4NnCbaofx+fv/HY67Gkbi0RWzRkquSp+OeX5nzHgOc+Cj5n
	 j+F71dM5b6Du6B4KFCJ1E2lBm3vi4Ta+yUClMQw15YRl6x025z1Bxyuo5UFzGqnbUtIFy
	 WGxYmd+4W2IIxLeqcrKHMJWDbq1T5JSSIKPROE18lhcUYjudTFFKGngkd1tF1MkqCsfws
	 flHp0iD9HKwBS/UtytTkZPgxASzByX/En81uZsk4PvQ9cTNvzDdFwedxIm6j5WmKv2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eyd44JoduYlAowZcH2lYJrlvGP36dBJbZRtgr7hS0zU=;
	b=wMa2YGVSWvYFlw/OQPneQkmfN3JuFnbeCNiPCr6OW4JOAFFm6WmZXwTHXYVmDdJgbCmk
	 S6pDKdgdan6cCrSC/GOGrXPK1cJkx4ajP1bF+UR+eHXQ3dKvNvDCIcW2ws1HLKyw9NhAe
	 sWfNrrXqt6gQgr06uXN4pO33p+T8nTD2mrrGDSP+Umgr4HAyDfmDOvN+2rP+DgNAwrvSq
	 dLP/VPE37JUB4kEzfJWdYNpe81ScDtQ5q72HZA6rrcsFqh9+JX+SPsjiqm7UN8059GiDb
	 aR36LIKVMIV2cfKv0qOJJulxFzRO6pXGi/7dDu67uXofrmuaBE+vzoSfZnlF4E3spfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uci.edu;
	spf=pass smtp.mailfrom=uci.edu;
	dkim=pass header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=MIM9aPNn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E45606A32C
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 00:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3E45606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uci.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uci.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=MIM9aPNn
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-921df7e7f36so5506546d6.3
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 16:29:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796344193; cv=none;
        d=google.com; s=arc-20260327;
        b=qAyg5vvrd2kX2VGJbJk9c/66Xbjj1LHh8nRJyPu89Uo8wVTT3W1KZxQkYV5hY3kwWf
         NJOdkm+iUhyS2W3FATSy0SqceAb4uRrilviftq6ngEaipyQT+PKBwXWYX6oOuhA7TBPB
         e4IEIpiRWC/kgtMZdcY1XsJ1kZNHRcznVaUt9HF+QiOSUY4U6y3sZgppiQ6dM07627Wr
         NOcZQ/DOXOcYxdsSLJRsqTVCkSHrDAU4oRCPUV8pYVvu1/vliShJ2l+M/Zod3P1EdjwT
         b4aLo1nKDTycQEVR+aOxBK+GMPnoZZ92oEXgc8ZRmFdrxDTH8z579yA5Zzpj8+AZeQAj
         f2nA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eyd44JoduYlAowZcH2lYJrlvGP36dBJbZRtgr7hS0zU=;
        fh=LhZN5PlqT3+UtaponP/WgeVYMBIXy9kE3t/RDUBEdm0=;
        b=G8W9ERFpC9dqE7jiZarVr2x4ltz06Qw4K/elzE5hYp0hHDkLMBASWeJNZQVeYExNOP
         q/8jjdlsCkeS7bmKnmumo84oW6NW1sX+Hs8b0o5GrZrUD8Ar66otWAVr4tknhR4kV0j7
         JOOfwALG3KFGrYDpswd+0B3KHLnurYTXvpLW14WzqIEWcXCr1teSpe9KsIN7ZEgfryZg
         TMNwbjfmecKYw+O1FKXz0ySEQEjbamZlBCukC9PMchyqHYPjffnSzWpT2vFkQ9rwcqAy
         KxmqKBmR+A1usR1RV2DZSgjtjTVZ5G4x3cx+XXJmXkyu0hBzYuj6Svnv82eG0MLbtwKG
         hBLw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uci.edu; s=google; t=1796344193; x=1796948993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eyd44JoduYlAowZcH2lYJrlvGP36dBJbZRtgr7hS0zU=;
        b=MIM9aPNn5piPanhF1BEJRePwqR5yLBKMZr1bjXGKiW24G14OKU/TUjvIMLcuw4RmnR
         IqEZ3ykAUe6P3Rxdaaczuw6j9RUKY23LrkZsC0j8cG3/02QzHuUMgRc9FJ5xTfBpeHCA
         x1ZKQ0GImuH9RDQykijK83ecDKZNRUeugmnRoefrevHqvrwZ+OujyPqTW5hNvpx0K5VT
         m6cjTD1+XAGHr5OfOg718pMUx9H9lqTIqMJQ38xmF46Mur0qyXU5s+3N2SaU5kkeimwk
         QkFmE2EHQVigor+8yy9qLabdrzqbblnnDbxziPb8zfFtOL6lhWCkOkbqQcFz6GhAnIXH
         1ecQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796344193; x=1796948993;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eyd44JoduYlAowZcH2lYJrlvGP36dBJbZRtgr7hS0zU=;
        b=r5X5TIQP8j6tHz0VkbvJBszjyAVvJLM0nGLfH5nFqp5LvQXPUC4LVLpGajZMNYjunD
         g2/BVZ8wvzuh73BvnK/nNOv0qEYwGKiKlojG0v5XqCHpfACaED/N94/JpJ8B88bDVciz
         IK8nNErFCwnMvBX7hZd2d8IxFyVaC5NhU07wBM/hxtaNPbPg+WWZyxUut/TR/AYc+cax
         6m8tnA/yyKCUGYGP7tlHlZNNGOov+qdtPwVwzupqvGrcOw7YMDbKJXx9NAD14wIxUdZv
         /80/pgr6vvKQF6W8mY7OotpXRBIv5/hZtIFGfvf2oM4aoGU9I6rpxb/bYj6j8OCtJwtR
         Wr/A==
X-Forwarded-Encrypted: i=1; AL+hErFAxUSoe8/pokSxGg8Csm11YLMsqR+ZFVJCrRPkn8AsmYuViqsRLkApkwkgCIGCC5/XSpB+/Dn7G2MomWqCqA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+e4meHLSUcfCjdlKy5oprCs2zXswM7JtzoOvK+VybfOjFn0Akx
	W/UIYrH6hw5wuFykA/Q4FFRwm0RozgA79vdHEwZAQzwdL7gvSbQAu2cC5VL78ytYmte4LdAY/o4
	QsndgVqTXcaA3Zh+RkSNsBzh2GMcmVgvK//wd2N8Rog==
X-Gm-Gg: AZFdTZdb3rUIz/JDmLYu54t37TyowfNrGXvIvx5mLrLW21lUeYYnyRnT+S3GEwBpaC9
	F4p7pjzGEGsP80gqGf+Fv4VjFY79kr4sS/bgbOSgFzhqroyRnHJ8YpFs3x9Jr3I0jfQzyvLtK6U
	6x2YuqrXF81RrXch+i4HElJM0LQR/A20dP0/c94/x5U61e23T6PsSOrLgVpfA+/W/Sb/MdWWAaj
	RpQyB5mMLJzqJ6wuJit1Blo/0m+hkPeEs+gdcM2151+q+BPIODSwh8Fl/nOQgbkqTGFUAMs4z4I
	CQO0o+uJN5XYekW4aopLRZswtL13/k5pYvASu2POAP/ylz6lsksQ4XUeIfIVh5GZqnmzlLkZUPv
	/sZ8jhE3wphGoOmXn2+3YViFqlOrKs9TLUPofbCc68jSdBwYOrpzwkMB4JoMxBReO4BeVIQ==
X-Received: by 2002:a05:6214:29ee:b0:921:d99b:d94a with SMTP id
 6a1803df08f44-921e2471a52mr6623216d6.44.1796344192792; Thu, 03 Dec 2026
 16:29:52 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796073594.git.pgovind2@uci.edu> <10e19c83b81a221cfe2f01b3756e530b9742bf84.1796073594.git.pgovind2@uci.edu>
 <3e112b82-0b41-4dac-b7fb-1d1d3b3e1530@oss.qualcomm.com>
In-Reply-To: <3e112b82-0b41-4dac-b7fb-1d1d3b3e1530@oss.qualcomm.com>
From: Priya Bala Govindasamy <pgovind2@uci.edu>
Date: Thu, 3 Dec 2026 16:29:42 -0800
X-Gm-Features: Aa3M54p5lrmccWE9SUI5FRklEbezEbH7cvcRA1Hd7hpCAVQZYCb3qDkbylQlinc
Message-ID: <CAPPBnEYQ1CUZ0A_OZyvMYAXj22OD1QydJYW5PDaYtPDoO=uPng@mail.gmail.com>
Subject: Re: [PATCH 1/1] rust: cpufreq: Add Send bound for Driver::PData
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: rafael@kernel.org, viresh.kumar@linaro.org, ojeda@kernel.org, 
	boqun@kernel.org, gary@garyguo.net, bjorn3_gh@protonmail.com, 
	lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, 
	tmgross@umich.edu, dakr@kernel.org, daniel.almeida@collabora.com, 
	tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, nm@ti.com, 
	sboyd@kernel.org, linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	ardalan@uci.edu, zhiyunq@cs.ucr.edu, dzueck@uci.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 10:54=E2=80=AFPM Zhongqiu Han
<zhongqiu.han@oss.qualcomm.com> wrote:

> I think Send alone isn't enough; PData also needs Sync.
>
> Sashiko also reported the same issue:
>
> https://urldefense.com/v3/__https://sashiko.dev/*/patchset/cover.17960735=
94.git.pgovind2*40uci.edu__;IyU!!CzAuKJ42GuquVTTmVmPViYEvSg!NRHSNtIWgZSRlR4=
skB8ADNss1JjnBhQG2rhiHUftMHchYTMSb7H4yw9XtgfPzl9VfJtUcZY75H69H_kjdpa7rcH7mt=
y1$
>
> Please take a look.

Hello,

Thanks for your reply. I will add the Sync bound in the v2 patch.

Best regards,
Priya
