Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796197928;
	b=D4RYXKLO7H5Vl/tn9A6xipN46JCfefq2mOZePMxiO5J+aJrPLK5/x704VKDnTRnK9mRU
	 nsVbWMXb6/PFUTajStfDurv2w6gceSVLGXWy507IKjx+a0oQdNg51qAYz+d5KpEZwEC6W
	 3OYVuP06/mOANfRWT8lmZYbDPzvUKYzzg2oP10MJapqX+pWHR2kLaboWOpS/1CX8+pJY8
	 9SIymlrZfk56hSSrUSt5kQmdNYwMBQlO7ojlP8IBTPPokmk0H/LRE1NxDZYUgvUhKDOT6
	 shhCrd3zHKKdmDQtmn3nfOrLGa4iP/T9yxKS/qVsRUzMZ85DVlBeilttOxUJ5XLBpxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4OL/bUKGGVsqaO3iu/Z8WyTjZE+D1et35D+rSow8aEs=;
	b=YWgwaqGgX8EEReaq19j5L6WOdQBXf2cIkkb3hXxB6+DhjCdHTm2nqvTIoNRIQCKOcDDd
	 3PH8n1WjT4xW27VWEgv6A9ALLWA3JKuKgQ1CDF/zeGbkyGuLcTuerl5DDJ3nOcwDF51Q5
	 B/36t59Jm8Fe6R9nvvgpHvMgjL7Bwoh4Mf000JwMHoTzH1HO4PTHnP3nyBqNY3n7uZc54
	 n2iRJ4Z0xphcfjdX+N2qnpaReYaCukBXdajwWmMu5C9LjuTqWZkGz4M8hpEkZ1Co2gJIE
	 GpSgBH6MhSq1xZlFLPxdAFRn+YvUZpLCD92r/xbtPrJnrA+nOwXaSkvedF0eGJ0X/rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFC4eYNY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7580606A31A
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 07:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7580606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFC4eYNY
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-9495e8ae239so1380803185a.2
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 23:52:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796197927; cv=none;
        d=google.com; s=arc-20260327;
        b=dL4hD+wRXjIvquYN0ioZOwoN5Cw72igYRl3ZIaGfG4sHno1n4/HCcKVfKFdh8xdjcn
         fi/9mBgtvqzgy8DOxO6z1+z/JNuoh1Ac133ftBShYvIKVun1kqkcEnEgA87GwOAP8to3
         HXCKekkuTqdJ6vD+e5uL/ORbUlefv5m1ewWqmQFK50MYgNuskNT6wjXwvRPpkH/Ttz8o
         CSleouP/c+BQAuSHT3ux3mFUwe/SN4xrGdpExgMtmyuoGnV0AE2u955R7O+NIJJUZj/x
         lNPwLpwqIwSB88FlZZlht1L4knsKdPEZYOQ9Yx3dTrm2PlWH5J/zTlybaDLAi2NddTqE
         j94w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4OL/bUKGGVsqaO3iu/Z8WyTjZE+D1et35D+rSow8aEs=;
        fh=I5vlGURwTRPZ5hWa6r97boWZTVSgmt3B23AcR3RgnPw=;
        b=EVxGQIfgwMnJHlQN2xhdHU8Cb7bkPpmr8200mv0DuSlo4g7GUSzzYG7ssjekZClt0K
         PSVq02xe6RJv7cdF3xaRRz4Xdr8RdDEWojgF1Qg63tH9fQdgi5EYRLmdvjAiqKmHHSzU
         oWWp7OJWQkJYnT2iQfrTcuyuXEKjz4r1zF67PKdypO8hpLK9I7qAedwYR3HByNjPEJcA
         RQJ8+J8lUPANJ9mLOYR3zWwdDGWEYnhNa7I354TrulbDOLRbmptfCTKq3vgQmWuY31p7
         Q6EceKuLmm27sLCqueWCZ5sXPZNG7mSptCIcx7M51LI09RzpKb+nlpA0tAI1L9pjMSpb
         j+rw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796197927; x=1796802727; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4OL/bUKGGVsqaO3iu/Z8WyTjZE+D1et35D+rSow8aEs=;
        b=aFC4eYNY97kaGf7GqSsln06RKXuN2wStVKnBdCCBQ4C9L+71qMlqx6EB8lbyU9yneW
         +p10BC53ieTyqh9VCoGVLeMWc/3kAHGLaWN7WXfWFK382GBI+CEioiWsO94YJjZKK9gY
         kxcwx6mOf+wKTpTB+lA8zv/k1iYTmNN73uygfX/DSH3S2kpDtTmu+HSe0AwuwGMo20Ht
         bZiSG1gTrWN0BEF8HCr5Rp3cwEnLROu9m65FHcEBsHNTM+sc+yH2aL60qpLYg+NMSYVr
         N/Ctaf8LsWwGthIxbIgLlq3/lf9fm/yzXKf4u1dmFVkmrrr2KdQnuID8EfevbssNV1oi
         HOMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796197927; x=1796802727;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4OL/bUKGGVsqaO3iu/Z8WyTjZE+D1et35D+rSow8aEs=;
        b=lUmuLd237Nq8Q1NPFfgeetZ34bms7OGhboFNaJwYIcGhjseVzUVgnD0HSx6pQWStl7
         geflbPBDifwm+K6BvwWsEnFmXMGDiGc6ojEMJaSGqtZbDAZFSDehH0mjW0gx+WM6IWzK
         JZnYYdxgrP5bhDs6HfxSVgoj6noozwSgClLKgWRFBcAUH1KuLnwQL6hY27A0ezPdY7WD
         qsSElHKjhbqjgMo4Nc961ep8atJiX6r6UWQEI1qZKbTaw0mBFiaQMyf8n2Vyvr+B/w/f
         Ao7ye/yVlyvxBQJKllUaflDF6AP3Vqx5Z7AcdS7pMJPbvvy6CUbhpwKkQh6zqtlL6Brb
         bpKQ==
X-Forwarded-Encrypted: i=1; AL+hErGGwogmuqy0h+VnUQY0xQjPUL5GQOk5hwFKqDLKz5mv3TPfKIou9NNuBWLxLQUql0H8W37jldvRKgA9Y8zxDw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/8usJv5N7HmqsjY5Nh2eWeyIh5P46qLwYhwYaIQpW4UC0PYtua
	LZ3/YWMURTW2vFhoe1lDYFql0DPadSHRe2M34TMoaSJENqXo2G7Nc5Kf66OnJHonfKyMOMDAxlE
	+kJjrcJuGRDkfoRKbsje7SVyzTr+4yQo=
X-Gm-Gg: AZFdTZf7x3UrDt36WD8bFBRrKkBvQEZK3NVXD0ZXGi0SVYpbYo1vkquSA6uodLGHBci
	3LuIgb13S+K1RKZCd1M6iLtzwpcsUPqAtU8lzNmttA9Q4hdyjkagNKGEIKVQ0xm3cWRXF4odmHU
	h2MrHX/osDyGuZ8WOLgHyr+B/9hOotuGjQQNP3HfgOKk9bz8ChQAjSdj0oxP6zx4WD0Ju1CzM7W
	phn3fDc2y4TCI5pd+ozAcHW+AfuuPqwcAiziD3UomvKFDmo9Vdy7l/IHUG7gs+5IT65kl0aOhmG
	yUhJFLRILIjnZBRmbWXjaL6vUinCw/VW0eeTuq7J2aEyoDv3tW1y6abyCRGzLW05ofndvqXQ8OI
	uVu0SelxpmyXQOtGW+artAdHfMhWOnaQwpMUT
X-Received: by 2002:a05:620a:270d:b0:949:6d95:f63d with SMTP id
 af79cd13be357-949ba99cda0mr7378016085a.25.1796197926876; Tue, 01 Dec 2026
 23:52:06 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202010150.1202355-1-tomo@flapping.org>
In-Reply-To: <20261202010150.1202355-1-tomo@flapping.org>
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Date: Wed, 2 Dec 2026 09:51:55 +0200
X-Gm-Features: Aa3M54qxfMDgqmkfSg7g0coOsB_11yHrcZ6KQ3rithkYtt3Tjv1hy8IskWHsmgI
Message-ID: <CA+YDrKA+chUkPzbGMbcbaz1X8q3XYaek3Bzs671B6qKSO+Sssg@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] rust: bug: support WARN_ON_ONCE()
To: FUJITA Tomonori <tomo@flapping.org>
Cc: aliceryhl@google.com, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, bjorn3_gh@protonmail.com, boqun@kernel.org, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	lossin@kernel.org, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	rust-for-linux@vger.kernel.org, FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Fujita,

I've tested v2 on x86_64: both `test_warn_on` and `test_warn_on_once` KUnit
tests pass, and the patched kernel boots cleanly in QEMU.

Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>

Best regards,
Ivan

=D1=81=D1=80, 2 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 03:02, FUJI=
TA Tomonori <tomo@flapping.org>:
>
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> This series adds warn_on_once!, the Rust version of C WARN_ON_ONCE().
> Alice asked for it for the TODO in VmaRef::zap_vma_range() [1].
>
> Patch 1 makes warn_flags! take a once flag. Patch 2 adds warn_on_once!
> and a KUnit test.
>
> Ran the KUnit test on x86_64, UML, ARM and LoongArch.
>
> [1] https://lore.kernel.org/r/20261130141543.3699023-1-aliceryhl@google.c=
om
>
> v2:
> - Select the once path at macro expansion time instead of a runtime branc=
h
>   (Gary)
> - Explain why a WARN_ON_ONCE() C helper does not work (Gary)
> v1: https://lore.kernel.org/all/20261130230914.739923-1-tomo@flapping.org=
/
>
> FUJITA Tomonori (2):
>   rust: bug: make warn_flags! take a once flag
>   rust: bug: add warn_on_once!
>
>  rust/kernel/bug.rs | 92 ++++++++++++++++++++++++++++++++++++----------
>  1 file changed, 72 insertions(+), 20 deletions(-)
>
>
> base-commit: 82d8023ec40420ed61d7a96a173ef862741f1753
> --
> 2.43.0
>
