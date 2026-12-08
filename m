Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754999;
	b=IL1gDr7Sr075oBV+cXpGi0GuS89LDv5X/NIIdK8ETS4NkBgRIqY1+nxXTn20ReOra5C/
	 +M9M+RM6xBI4m5xDwfN8INxDWOsPxSgLlkjPs3r+D23TwgZl8xL06tjL7bmQlM3dnAnA7
	 DTC3bZgFI4PlSRBok3Cj+FWfPVusXi7Tv9A/z0uBSvPd7cA/GrAfs0YYGyEoTHSDLCNXn
	 zDGoGY+d/fVU0O84flBZv00wj9nMG+fgKSypJ1PW1dbBHEQmOGWrTScgUeIpJztgL3KJJ
	 entWVxIT/EVgQ6He0j4XHoAwY8TKLGYUgh4DUD8+OqeVs6F09J2A5XctDpDOs2ULIiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ee4gxaSBB+IalC2ei6UdDN8Mk9I+OSsCK4+Ka0vNUsg=;
	b=15cxtbNNU7PG/nzKK2arfZU4QA5H7UQMEfdscybxaIH3d+A7JB5IMjNlIbQ3X+6M5y7v
	 GVW0WhUzCIvHFHV4mHC+y8/aNSVcvjJ3TPni5oZFaqqo/5mIbgwHAOQ/YWzMGyMbV/EAv
	 AGNucdc6UKMXxR3R9Gw9QrNl5YnYBXeyUc6IAfgNguhqZzu2V8AII4kzBk3mznqZqyHSh
	 i7o1J+qHy9qDXOckyi1J/LliqyFpMBJuJidv7q5XaqJ4fXBZp/ZATv9/LzUugCjrZqwSl
	 jlcezJCYy6cuR6gt5C1OQIA3Ikq712cLldWqLah0NSML8hVqz7+q50dMSAtPVIFDWAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uci.edu;
	spf=pass smtp.mailfrom=uci.edu;
	dkim=pass header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=QvvBmfOD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3725606A333
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 18:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3725606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uci.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uci.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=QvvBmfOD
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55d30c054dfso856041cf.0
        for <rust-for-linux@vger.kernel.org>; Tue, 08 Dec 2026 10:36:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754998; cv=none;
        d=google.com; s=arc-20260327;
        b=IKJV+W11sPBM9qXm3peGDCakXoe7ZSvMHN4EibvS3KEc20HfKXSbIBtgphO2QaVQFD
         RiB2XtaDBiL0CTxgv0/yAIfJ/D34XAZp039xRxd1YdVDiEnwycKfyBEdhzBa34uEcVPs
         Bvh84PzkfaXfnCtmd0DDZGpOPHtzMghzA2yi7hnZxCbdldJcSJ2BF/qF3unEmT4jQXJd
         c2Z6tokhf5DZLHNL3MzO4dopTmckQrCNCTfStrgEJf7HbW5rmR9m2lkS+elTDiF6d+OF
         rZPyGZT4DtPbWjajYX0JNYjGUoC/bNhLg28zzJaHMGEf2gG8NJXzioxX49ACb04Z3ZO2
         Txtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ee4gxaSBB+IalC2ei6UdDN8Mk9I+OSsCK4+Ka0vNUsg=;
        fh=e5HgH3RqwZwrwm5gZEUjhhnn9C8ifL6dZatW2ANI6hU=;
        b=GlrI+sPok3AAcyjq6HD/60ZII14Na2jm+9JKAYZNn3Oe35mR6AsyDYT7MFvRHTKSto
         iqzDwvWQA9fJznkSRto4RFfEgrcieo105bvgKrrxMnfrH4pIRy4VIbc+Y60gfqUTDZXy
         aauMXg0UhAmb7t+BizWaY/iNf6HWYKybvLiKsE41BsqF/rxqZuvjZQ+eOjqESHJvjgoa
         k2z6xyLTuZAXh6ol3jcXi7tOanEg7mBUi/5j4begpjJJwAdrMGonQobS66wvWOWxeyQQ
         LVUr4fbgv3uVr3jtjxg8bMWtXkK6e5uj38vLy1gPSyLpAWkzvzR7fDc71mwzoF48pm/h
         nFGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uci.edu; s=google; t=1796754998; x=1797359798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ee4gxaSBB+IalC2ei6UdDN8Mk9I+OSsCK4+Ka0vNUsg=;
        b=QvvBmfODnjDyC8veq7qAHfRdJtd/Wd+/2Iv1Y9VjtpcwfxMwL3VQnL6jDNlvdzptKc
         7YhE9iFNxxMXaWC4jRVFyBn40NluiTByEQi0ISk0qvGsjh2ID6UtA2ks9v1+s/oGQGkG
         ogW4QKofTx9fzzMOEoo+J4c2xRyRlFJR+NQS4Agu73XZFq4ncxYgH4CY7yUCevo7XCga
         zS/AA0+2bs8PuMH1SpXlwU2DGHpIbftyGgabpLifLtgAg7UN0g/1VENHBOOyplEHlVdV
         TQCrDeDZ71oBh1H1SJxMxvbhweAgAt/KsW5URWoFYShc/4RvBA4lEXL+i/eB7pQXeVs4
         Cp1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754998; x=1797359798;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ee4gxaSBB+IalC2ei6UdDN8Mk9I+OSsCK4+Ka0vNUsg=;
        b=GvBiVnPOH4LlOOwLvii0y8zrR8bA9xTgW1JBqL9dE7X7pjUsPNrrrtjGxRI8d1UyyS
         oSbGm/p2vFqpR5t8VKWUy3stUrjqhvJqEykRq5si2vlSQYi7sVVYaC16mms9Xr1dmGBX
         rn1yfuHf+5TSa7opEjmvdbFtGdaJz4djvup1DBTst5GHJQqgbJTr2FYzpaXEw7ubdo8y
         hO0+m1TV9VX7uE0kZkb17iPUGwbGAl3kphcEYHL+eztMwW7jZvDjLehHQcat7oDXsH4b
         gJEydi1jAlMb2VeFpNEpdsgUv8nIFdV4cm0uncFnNDX+uacRCrtRhricNPCo1Gk0n9LJ
         Qzfg==
X-Forwarded-Encrypted: i=1; AL+hErElLX/MBJZpT7r54F78BCJyErez5hFDkQv+qtPMNYtf7gGKH0g5a2xeWtcli+qm1YLI3Mq7VdFvyRPnW6uLUQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/VjEyxr+9CxtFowg/SjerhVHxDKp2Sxdy+ieBpsFhJY5sye+0i
	jhu0wadocep7H6mTXt5aPxAYpqfKFRZcyzAbSFC7nSRX7opFv4Nj3GjqJl55nbgfi+4Ei/2XYFw
	wyowpOIzn35Fi8GZyD5HIXd5LQZEuDW8ey8KaP3WTGQ==
X-Gm-Gg: AZFdTZfdS8BudEackPl6doya4YnV8D0l/BwAQgz3eQXiDnktgv4gE1unm3G82IWT5XM
	w8qI7FsVQMOmSbDikigdE/yuCqsCOFN9hMzNBryK+IWjRgbxLJSA5+vje8ZeG2bNSmh1O+t+MYU
	Vgds9agRRLr3CK+8KQ3ThPV5qCvxhSo3969+DirC7aGVdVXj1ryA9tooIJ/P+nssbq7yWgRNugn
	LizmdeA0XgZRtw4Z3RtamVY6IAGRBpbWDSVnTkf8Ybiuq+epGecszG0pRP+K1AkCKqbY+Xn/dPw
	m88ErWCNJ0/hO9OKOfa00oQ8O7dML9vYcHhimIPIi56Ws1F3QeRnnWyUFCIl3L2scJHAbEoRHSN
	muAbdjkJK8Up5Fq0gVDuJOfeM7eDUNjxl3tq7LOCTGUwtB86dWAhA42PAxDzYsCdSD00p
X-Received: by 2002:ac8:5752:0:b0:55e:30f2:2795 with SMTP id
 d75a77b69052e-55e38d765c6mr201639061cf.48.1796754997774; Tue, 08 Dec 2026
 10:36:37 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204010823.10596-1-pgovind2@uci.edu> <axZW3ovpIXECygX4@vireshk-B250M-D3H>
In-Reply-To: <axZW3ovpIXECygX4@vireshk-B250M-D3H>
From: Priya Bala Govindasamy <pgovind2@uci.edu>
Date: Tue, 8 Dec 2026 10:36:26 -0800
X-Gm-Features: Aa3M54oEM6laVsydQsW6gRPZBIus0DO051o4bsDPzoETPx4qODq6JWU_iiG2xU0
Message-ID: <CAPPBnEY7QDUK=ZMAza4iqKNUMD=JatBxG-=z=C+4Zxb5pC3Mfw@mail.gmail.com>
Subject: Re: [PATCH v2] rust: cpufreq: Add `Send` and `Sync` bounds for `Driver::PData`
To: Viresh Kumar <viresh.kumar@linaro.org>
Cc: rafael@kernel.org, ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net, 
	bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, 
	aliceryhl@google.com, tmgross@umich.edu, dakr@kernel.org, 
	daniel.almeida@collabora.com, tamird@kernel.org, acourbot@nvidia.com, 
	work@onurozkan.dev, nm@ti.com, sboyd@kernel.org, 
	zhongqiu.han@oss.qualcomm.com, linux-pm@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, ardalan@uci.edu, zhiyunq@cs.ucr.edu, 
	dzueck@uci.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

On Sun, Dec 6, 2026 at 10:49=E2=80=AFPM Viresh Kumar <viresh.kumar@linaro.o=
rg> wrote:
>
> Can this be done in a separate patch ?

Sure, I will split these changes up in the v3 patch. Thanks.

Best regards,
Priya
