Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796586431;
	b=Omo72ZXSPqAMZHzTDhT04Q3eCI4uo7/cTt0yBYy5pIBJW8ENdkWA24TaZx6n8BJr+Yz/
	 B8bPPzcX3LvKdjOIQKzqXd5qiP8GBvQE7D8uEwgxZOrRQuGXuebhNqNU4vOwxb09qQqR9
	 Y/84la1T3jbTqd/7+rrEoy+gw9ZnpcvonzKNq3rY9XWHr9oA7TQszkQVaNLajeAjsNlkI
	 v6JKDoBd4dM/aJLE3f+RkamVCQFF1hRd/gZgQp/NKjXUGAkH73sFUB3sLtzxKnf4f6V/8
	 98KfNakOaCnmrlmfohTNPqTHogqTlZkUoMculuMkf3wTOR+uLLycaRnO3uARO+d4Rzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/p5YbWvPfoFpxQ4PCaEq6Ko0dfJE3oYsLJ8g1WimtZs=;
	b=HOXzgZwkWkVuyf4nyzwo+2oO9WMtmom0LpavasW/JJCoi6oUXYiQe1KaGGIQHjBfFZ1U
	 DA9ha86As9nKb4z5LagOsRKezby4NobqDEuzncslebP+Vmz/0lRBJCA1oumMqc4a2VHPH
	 w/SVNCZEuPxKTzVYDITRVtMjotDhBC609UDvNw9hL0i+sONCeWF+5x9uHe71d1WFSBRug
	 5NAtr2TK9ku0ZpswURjAnz1d68i+cKK9+6i98+f+VUlLhfeCvwlmtojNkNv2B5fWS9Y0U
	 dRfDmNohfaZwVwswa8UYO5eV+YZ2BspB45Zofn6ROtbW1rAD6A4BmfvFhJiMHGRaJWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dn56t/qk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9100B606A321
	for <rust-for-linux@vger.kernel.org>; Sun,  6 Dec 2026 19:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9100B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dn56t/qk
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b02653366bso340211fa.3
        for <rust-for-linux@vger.kernel.org>; Sun, 06 Dec 2026 11:47:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796586430; cv=none;
        d=google.com; s=arc-20260327;
        b=WuogSIZQaYoz/9qqF7xUJN+Fz4wKnDa3YRKb5D8DO4hVB1GCAQGrFgi6ZPSFo4iZpp
         yIUuEFUm4YQPFoEHLbJr9s9Mmg2wMNkEPPBOjVNsgEZsFsuH1gkmbJFEvjm2hCKJJC8N
         vSiftXAskWZkbWvfMUaQ867JpFcwHfzB/x8gkKMQgmGx+WSYlcauksG1F204rLtlIrzZ
         mVIJu6uPejLiB6/PXYBF8no25DXi/hF0dbSBdmMdzztTpXIybmU4oy7uba4CbJRicQi2
         CJ6CvIKvBg98UbJfrU8GzvNMJRULeM5Lx1/BY60pkctm7fljVt6aa4HpGTH34evvdAII
         pcmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/p5YbWvPfoFpxQ4PCaEq6Ko0dfJE3oYsLJ8g1WimtZs=;
        fh=/PiXSulN2Yjl2/VHmvEX6bn4x++71RjO7KlE62On6Cg=;
        b=SortAEn84QP4+35XyceVYxiDUHbA/lXd0ifEcTM6iB9egcXIfpS4dzSxWExCBokhHe
         mRuAv7FCIKFUAq0eFoRfZ4dFCK65GzHKA4Ox/2JFBtniMk8afAftOjBfyL6cxWTBinNQ
         lIdl+IxiB8H5dsFYF/WiVbd+XQngQ15KBdZeOs42kAg5423NYxH8CjXRy4lFhYHhGvzZ
         6oPx43hQ9qNQCZzY37U1rpNId5Fb5dD+lZPjXqLK5HY4tdcr0BXqoSltg8ehZH5wnePx
         dcJZ7yQz73ybK21xuy6xSEoeoHZdSEIOaghJj3RwgUZq9snpV5CI+2Iw/zhTBxUw59gW
         3O0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796586430; x=1797191230; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/p5YbWvPfoFpxQ4PCaEq6Ko0dfJE3oYsLJ8g1WimtZs=;
        b=dn56t/qkKU8/rwEQzIUk77fiJEDhbkm6ehvhLhzZiUYzqPO4mzmBsoFSHVabB2PFBi
         ONN/ZQzHrRXyE2vXELBWBpXdFMs5092fsbRRTaZfcO3glqP0m4ZT4rDpKqZe9rggEgkK
         UGmyRzbHvf9CnpM7dnHF2aYhaBb+xzhtKyWJNw7UkKmw9wALLhYC+sCa8Skqy3ssaeh1
         k1+KLORPAsbzcJgLg26hfAa4UKObfqM7jXmYPquFs5vEU6KTrRG3O9hT1pkgnJIRjIWS
         x+mB1ie0UpuGuYKKUtfnijii52Zrn8x6YSENE5a4lfa18Kx+aB2epP8ZWMM7zJkNjm/r
         ndxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796586430; x=1797191230;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/p5YbWvPfoFpxQ4PCaEq6Ko0dfJE3oYsLJ8g1WimtZs=;
        b=n5KbRQ0QkvkwKIduWT6tTfML94yjGZTlGiixF1JsspT+UPAgJUWkfzhZJfYPhooedD
         Rpeieub6zJJRP+vNpKQkEVWavuZijGTvCGZXgP3+TaDLPCHyH6NZdqzhJmAyGN/evwK6
         d1jslGZRaRTiwUTZ8PuOXRInycHdIYDBuLRwxhPRQSursKvrK2OmFVRd8dRcgciRXNAs
         vk40GBalLEYKJvy9uIuHf7lkuXkBfrM+E5B4veyRPpyL/bEuRs45OZZZTMEgujmRz80A
         hqg2bnhkySHKE0XNNBdkro19CuULU2KmRx+qs1sBNXYoIX+AFGOiBYLY4SzpnOZfOsCd
         XGMQ==
X-Forwarded-Encrypted: i=1; AL+hErHVgfBEiwue7JNYiDRRAfnnPUDAYnRXUfky/rDbk0bhtWsdw64ChE2v+HVL8U/Cuu8JoUKWa8vLbLv+T13qlA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFHETqjtPLn28n29eIeuMEsHnua9zqH3GJhUZeLSVaETZIlbwMr
	7+45BM73rzpydBJSFZYu39O2ZhOb1CAuCQ18ef7Q0VLhvWQKqAHluf+TbzQsgnHTXi+kVcq/StY
	n2QqvzVoQuG+pUAWLwXnqIhAIXxgbWt0=
X-Gm-Gg: AZFdTZfIuPXEjr3YmHHjCjmtZdgSK+p7gt0h+kmfjCHwtZDbWbijHt2LAGhl1x4Ov17
	2qb/3pSnepjNxJFKr4IYh2F2omZdjGMTw2m214P/HCdXBRbGWT65zBFIrhIRriDzjenxZkrFlA4
	kyE0Dgb+pMK6e5duTCF57r8zLGllOXsExl68DCN76AbMk2oF1jTMw9bVTSR4YxR+sxO9dcLMW57
	hXaZz/xRw6mMhxPj1vqMW/F33a02G0WA4OR80GxWqJvieNx2cO5tyHMhdBgtNbi3bTYA5aZuXml
	KRWB39ElIjBMGf76eDbCMLlpNzxt2F2YrMRTVm0WdmHUwaqGrYMdWiiUo6/PDwm8Yx0AFXnDjuS
	5igmIPXsS4NZCNWbG0U7lDj8DQucSOxU5ilb0P8f/E+t6tLF9EHq1tkIxOT0SyZj3DzFlucPlEz
	/AgKLMh/YKvyVR5tJNtaVY+ts0Yrlu4prtkmNBNwl/dHwb3qin+lYky6t/IqHTcB1YNIwWSWSMb
	+iUKtKPvZHnEzjsNb4Xh4cq4qxSKF0zusAezLG4gKoCvyd6wR7QdaXcIRNGuoQ7lVNZdLXbKg==
X-Received: by 2002:a05:6512:1114:b0:5c1:57b6:c731 with SMTP id
 2adb3069b0e04-5c38b9329demr1709166e87.0.1796586429457; Sun, 06 Dec 2026
 11:47:09 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204034830.117532-1-michaelkongboming@gmail.com> <tencent_DD14C9B737B5E33E88714C74BA1B4A3FB20A@qq.com>
In-Reply-To: <tencent_DD14C9B737B5E33E88714C74BA1B4A3FB20A@qq.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sun, 6 Dec 2026 20:46:56 +0100
X-Gm-Features: Aa3M54ojTCDD9i_RL19gr6nXTMqjDddyuOCKTILLpFCFa8BwwHnR1u0v9FSbotA
Message-ID: <CANiq72mexuQUM-i5mOnDY_nf+efy4ojY-J+ayyybt=TyUhSmqg@mail.gmail.com>
Subject: Re: [PATCH v2] rust: bitfield: implement compile-time bitfield!
 overlap check
To: Shuai Liu <847807867@qq.com>
Cc: michaelkongboming@gmail.com, rust-for-linux@vger.kernel.org, 
	acourbot@nvidia.com, gary@garyguo.net, yury.norov@gmail.com, ojeda@kernel.org, 
	dakr@kernel.org, aliceryhl@google.com, boqun@kernel.org, lossin@kernel.org, 
	a.hindborg@kernel.org, tmgross@umich.edu, daniel.almeida@collabora.com, 
	nova-gpu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 10:46=E2=80=AFAM Shuai Liu <847807867@qq.com> wrote:
>
> Regarding your note about a preferred way to test compile-failure: there
> is an in-tree precedent for compile-fail testing via rustdoc doctests,
> rust/kernel/types/for_lt.rs uses `compile_fail` on a doctest, and
> `make rustdoc` checks those blocks.

We don't have support for `compile_fail` yet -- that example is also
`ignore` for that reason.

So I would suggest doing the same here, so that when we introduce
support we can remove the `ignore`s.

By the way, the doctests in general aren't checked by `make rustdoc`,
that target is intended to render the docs. But we do convert doctests
into KUnit tests as part of the normal build when enabled.

Thanks!

Cheers,
Miguel
