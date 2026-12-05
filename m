Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796485552;
	b=TkCHZ6fVwJLvIkBp6935YwEx/EhD94kTH/vUTM3jqsrZuhh8PgPt+DoiblVv8mBssy3p
	 clf4BPAD2KQES9j97ITXKuugBOcx+ETqMJS4AF8p1Lm0Hocy2HaimcaC3xXa67P3tQ/lH
	 Da9aEIEMAEQa1QSiVUm7QaFrcWuDA6u59jHchRMDiCdC1zaXWLZovZQwUXIWILVbMTama
	 3bHdzr2NmAHsk5gLiu9xuUvh/F0Tmw4n+FhhUmCGHHTp3Q8UrslAyg13pafpAQXCJBcd1
	 Nnvbd3k0XSvDRmwlYeGdmj/rgrZp6nKPm/mye8GY4htXtvXSQztUFUu+McKNZNrjdOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8AdpZBjrTMGFXKffZuXODDxI1NZq6D9jxbHf8I3K8kw=;
	b=fdVqV8iGcKR19mZ5tnSdXsfKIRVPTUga8e1xsN3doCZPIvtTloOZkgWdT6MKnHnxjcud
	 W13PAz7DwwtZL42Xs2WOmVsrKzXAQbHfOQxxX+sKNfA34LzQZ/a3GrRtLZ9PuMaH/wxaG
	 +p4GEpGIKJeWXb/SbJGERW9DBbElqnX+pH/s9o8loKoEp3VMmgRN4GCe4gXk2yxs+2VmG
	 g2Qbpi+XAr4FN4HEGFAQWcn85ZXv2gqLw3TsnvxBCE3FXfrHDc0xi2AmagK+32jBeb3OE
	 3jAU6hUh9PRyyrZ1Zf2UGxB2t+KC8+TL7dRCcy5jDSH2zr031ZLrEJZHwOOKVnbGGEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFjPCmpN;
	arc=fail smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B088606A322
	for <rust-for-linux@vger.kernel.org>; Sat,  5 Dec 2026 15:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B088606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFjPCmpN
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c09dbe96b1so143376e87.3
        for <rust-for-linux@vger.kernel.org>; Sat, 05 Dec 2026 07:45:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796485551; cv=none;
        d=google.com; s=arc-20260327;
        b=mlxDijEjQRMxrxQLgFWVcjSAX+Z5fi6xdBQrU6hSISXSuHh6L+PYLS2wtMVAbsN62Z
         blbXNKCrPS/z+ej2PsGL9DtiTHs3g6dELvufUvOtPTgAXZD2xULAdkORRD0SFprrEfC4
         hZgUuuU7LxGV0SUtOWngyBmQu57oKmvMM9uPMzhHY6y7FeaUE/M3OolDwH8WS8A8wKlh
         Tml1dORdm3k9RsDPlEJUceyb5FCDi1lb0w2nOKn9HYxVN2MOIrV5LyEIY3+3F8yCspvf
         GEaudgd6BhAn4+m+PFtLg3mJjSndtsbWvcg64+z/wM9u1zwNooygJ32OVrk8sW0Ima0G
         a4iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8AdpZBjrTMGFXKffZuXODDxI1NZq6D9jxbHf8I3K8kw=;
        fh=HSkzsKQbMffFlfq4SBV/UuBgoMwL/xFAxnVhqlNNGI0=;
        b=TvTlxkW+QW+AwaGunb2G8+y8JaNCdqC3SDu/Xw7gQrrh+RTypWsS8UC8+Kw08i/rSk
         uZCmm8MsOmTFBNkr720+/qHxXRa3YAafbFVDYF2gCTH1NeZpqcK44rglq7kV6hgQoVGQ
         UMuUA2z7AMv9o9C6cQ/b3T2IkI0fRwKcJv5sUGIrvWhJNoSCCo5pOr87ElWgLPEHtwGd
         TU3l5DaAgAt73PqGJPHv6kCECZ8LBcH5O49sNzPMwP5IC9koie+8nfLYVM/7BvPul5J0
         Z8bI/UHCxJIUncPvJDumTjvEj8CFTMNbg+p6kJlpj4hPl5vsUpCIEDOPyr70t3EXPTgr
         MjnQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796485551; x=1797090351; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8AdpZBjrTMGFXKffZuXODDxI1NZq6D9jxbHf8I3K8kw=;
        b=hFjPCmpNn2sqaPfCdrSDOSvCmzXi43sUOCSUNML6MiF2RPS/VYbTz8xzIPJ9vYEYrc
         XTBQyTWGR47K2GF/rqC1gEJ0eQtggMpLD0910G1T6ayN3VrVaw31S4viehRJo2zINfMf
         x/OMljFb1i1Oi3upZB1Sc2D4NAKYfAtMVbhcWsweDxeHHbLyeErr/LuWOYkiVaM7Bavf
         PBM+IXLxckth1d/eMZHPoU7bytv13ehPoKpVIQUQN0dt+DdP6EJrQwBvkHvHbeXEKz/W
         dItVLmzvjwLupWzkDR7Xx1KfoESU/O6EiId3ruhjLvSKZnCGX8OBuzuUCSGyJ2YLnMpy
         5QjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485551; x=1797090351;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8AdpZBjrTMGFXKffZuXODDxI1NZq6D9jxbHf8I3K8kw=;
        b=h4x7G+KHKZ031BKTS+x0R2oR4q34rxHd6VGUeUs3LTHLqyJbBabjljytVwfGRimpje
         12iaAjBxEh7XvFpiC1twD3Ft9Zmz0n9Z1ZsF4ri37ha6zSujEKuhnMI37vNm9mj3lhJg
         viIs0/4cOBKO1/m4Qo1UXHn6ZYf8pZ8s0US5djYk7piU6hhXeob8s0seXAhZBX3F8Kfa
         oMv11bnXq8kMwhtuEK5PMXg13K379k9E6gyw+LtNqxMKCzp1KLHiAnb+FZiXnvWMxPlo
         oWyXdl9vdiLjr4OWcWw26VuWqww4+nsVEAsVrCcR2g6Eg0Zj7ynRoaEzOAF4U/ZzNq+8
         fwpw==
X-Forwarded-Encrypted: i=1; AL+hErHzEMf+wXF1mnZwq+2K+paIzw8eLr4uGR5O1ePPhZC911uio5FH4NiuJfmaYLd9/XBhHpUbfGQmO1IedDbnWA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF1s5SCoMqEH5Rb7esn7U7Q3B1q7hNmUDY8Ph4EjjBO4enCvl4s
	7yop91f1j9VjXcvu2OlCTnNc8LDr0rzQ6De2k9e3P14PRUYi/eWF2prLenPaPWUfGyDcXKOezi9
	KY/6ZpEgPM+14/TkNgANTJM6ux9gW8do=
X-Gm-Gg: AZFdTZes26cozezZNdc7MJSqf9gYDqT1MG6u3boCUACnirlVJevAaV1VzHuYEzZsGYj
	IaI2OwLpB1hn5v4ssRqrW1IZsJGHvM3sUA28XDW5nS1eIY6EsOD9rBtc49G0CZqyn0uGNjmM1wm
	UVpaSYnRrHPAMmD2/BXlE8zjkobUV47cDqjyFme0h7YuNjq6kT3/qQPo2q4XbwJz9IHI63kmGgo
	UXITAiDEwgi6LtMuGFnnpDOE+gm/sreNc+6P41io5gbY56jP2aQeR2RqUSnzk26CrKM23wJqqi6
	ZReNPUg0c5wiv+5gdRw+PDyXMwkn6wv2fu+dc71LM5FgKg+Kjjm8ZhW0K9jatWjdR+sLKu4BvcR
	0aH7IM3X15HVj1cM3x0HCanjc38z0J4HcgneOGcwBgecEd6bfNXb54ZzbcDz6JNTSSBcVUWPs7y
	njxfn0hoNHQ3j5SvDco3o/d+p/DrD06tSbq/SItjm8RTEnbvZwAu2irA2WaQrSuO1Va5iNaM9gY
	KWi3BxHGME+sMCX7kKjX/aTyJwsK83nuaMkzGjlHpd4+uorUyGlgMrESF8UJGfaIUR7sA==
X-Received: by 2002:a05:6512:308e:b0:5bf:d00a:b6c0 with SMTP id
 2adb3069b0e04-5c38bad17d0mr866828e87.3.1796485550366; Sat, 05 Dec 2026
 07:45:50 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106164521.116168-1-atomlin@atomlin.com> <4jn4wweentbrpxjcac62gubxhsk6pirtxhf5g47oiqo52osejz@mxaj2w5ib2ga>
 <CANiq72k_fYQXEHT_dtTYz4P6ooA=6DTSbdqqrOeQQBeqA-tZvg@mail.gmail.com>
In-Reply-To: <CANiq72k_fYQXEHT_dtTYz4P6ooA=6DTSbdqqrOeQQBeqA-tZvg@mail.gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sat, 5 Dec 2026 16:45:38 +0100
X-Gm-Features: Aa3M54pEHC2FeBraTh6G7vGppE3Qn2R3e9f7jbY2IlEJr7I9Gzs2FRfSiB2JE5k
Message-ID: <CANiq72mBXcRsO7eS8XugniQxH9cZcMDGD2iMFXgh81t5ErrABg@mail.gmail.com>
Subject: Re: [PATCH v14 0/3] module: Extend module_blacklist parameter to
 built-in modules
To: Aaron Tomlin <atomlin@atomlin.com>
Cc: jpoimboe@kernel.org, arnd@arndb.de, mcgrof@kernel.org, petr.pavlu@suse.com, 
	da.gomez@kernel.org, samitolvanen@google.com, peterz@infradead.org, 
	ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net, 
	akpm@linux-foundation.org, gregkh@linuxfoundation.org, mhiramat@kernel.org, 
	neelx@suse.com, da.anzani@gmail.com, sean@ashe.io, chjohnst@mail.com, 
	mproche@mail.com, nick.lane@mail.com, linux-arch@vger.kernel.org, 
	linux-modules@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 4:42=E2=80=AFPM Miguel Ojeda
<miguel.ojeda.sandonis@gmail.com> wrote:
>
> Thanks!

I just got a few email bounces -- is the Cc up to date? By the way, if
you send a new version, please also take the chance to send it to all
the people mentioned in the "RUST" list.

Cheers,
Miguel
