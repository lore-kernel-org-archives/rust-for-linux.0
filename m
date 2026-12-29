Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798529552;
	b=sSQmkNXyB1M6P7rgobf+2VNkprws2D49oBM29bNBp7SrR8jdK/1qYZznQ7eOhYp1oxfK
	 eotl3odcTUBxJre9/3i8DcaHW1YB4GB6K9dsIAomCpkO4b2ShUe7gE+FzqeaPR5gYjnJF
	 VLw151Ixf+OW8rXRcPUyh0+QpdcV/L94Z2yJDIQ7ErPL5mLFM9ANPi/pLfvE+fhVZ6ryg
	 PNWD+2qulIQDH7h02chnI9d516L2Ms+hR/tg8bbB+YorTqzr22tsL8G/wEKVvkk2bOjzW
	 rvvkhUs5bNPpX3OP1mCYlhrLdVzh3KEzLvfPYOgeJQI5n9oYTetMWLDoF5cUS9PUdrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=DN1TmDE+OpYnImNmlmO88Z/x7ZkzhnI1aFHlp25XpUI=;
	b=mgJvVZVnaLVaQtgG2WzTQeHXnXSPmh6Tv24p1UaKkZo1pqaGB2IKlRZ8qGMs7J6IGMwj
	 eLBYuJzS2x19dJPLh0l3OqfbSUOUKS7wv7FWffnc2ncwxEg3TuWLGcLlOGu9MF//xuCCF
	 9TZS2bcJNqL8l3s9MsSVzjTancwdR+Gb9d6Y+l4GiOon1yKKj4yDL1zyXciiNZadTSGNJ
	 QcftF0bsiCMRE/onjXpKaAGcWlFxWs4i3QpQY1i3EqMkVkE/L6DSWuxxHtnSas9RUvxpr
	 voufnZS+uISUER9aDyrHzudBYKTITqp/uOrUzbx3pJIHWDZDfpXlaa/ZgfsnyQ/SxsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4XLvpCB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEE7606A335
	for <rust-for-linux@vger.kernel.org>; Tue, 29 Dec 2026 07:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FEE7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4XLvpCB
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-9a35c189ec1so3341819241.0
        for <rust-for-linux@vger.kernel.org>; Mon, 28 Dec 2026 23:32:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798529551; cv=none;
        d=google.com; s=arc-20260327;
        b=pNyXxPXAQqYqsZSYcGqWOh7GwqdFIXnQM9mql1HpR1IP5Xygp+akV7FY55UCY8aFlY
         kh6XoetcaeJbhim7PPiysZOmN5pY/ZbJczpUkgsvF68dnKMKeTrh2zf60i7QuJ5oIPoj
         a0XX7rXCW7E3IE7TbTotBCvlkuToUBTvjmxGIMk3h89ThoFqf8pSqxu9OXDJRsc+/eTK
         7KF2LhyT4QxZU/9NvRsIIZmUnC+YGtU/mMEAZN46U9Qx6m0W0eLKV2mMqXGgw/zNnFAE
         pkkSVZLK7VidhUTb/Z8rp7zcDVLFz/ez5WgnXpHB4xge17u14pqPDCYIRf2Mluumo8bP
         BOWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=DN1TmDE+OpYnImNmlmO88Z/x7ZkzhnI1aFHlp25XpUI=;
        fh=fxR6gP2UxT74eR9f7jHsOY1vnu4Q+js7mHzGxLniR/4=;
        b=KX0KhUI5UfGJ2/ReMeUyi6UhGKwrc3BymKMMH+/5qtP5iw4uLA4Xa7JR2cXpNmkotB
         CQ8fNrvzN2GC5WWn8pD5VJyCYlRG02Do7gKVTgu6PIwj4+Jrg+SkdJmT7u+d/H8Ee4ng
         95RZgAhwrGdEoh0M9EoOCyMygN4EBoLC8qoRqkzHznWHPtk3V0kI0r4blRtF5oRW/BC2
         oIOITGO6Sn+93Yg32MQ8eUY0h1sGps45jqn42edCJdAKWSEjGNGIKrcgzDITb0mTqxkA
         RohePIDHo4+CvJCxlVsKliNFD2ELdeEDY2djIeMfDmQcCMxW9p/yMvnY5ewC30GyL+1W
         Uhpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798529551; x=1799134351; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DN1TmDE+OpYnImNmlmO88Z/x7ZkzhnI1aFHlp25XpUI=;
        b=N4XLvpCBp0MdhvNjr/+nvlneHGUQr2MkA4ms4w6pdDL77MgHtyoNP6UdF13vIV/Kcr
         XeTl+Coh3HcWCtuUlX8pAyUsK2ml7SbfciZDDBpQ2Kth2D952PcQMr0NQ6h3XZdapvar
         P2X1snE+Q4MhjhZuvpsrcCT9T4b9EuhVsUuS8VpQQ9L+Ny8twGaRNRMHk8jJtaVbxMTt
         bqFudaAd7fsRihwXDqyMQA5Q2AF0dymfPLsm4DrkUTHFnu+QZCu+WPRpJRLenBwM3bwg
         r0byDSiVqN66xbnOHLK/AWmUA4DLmv5bEneQI7vi3Q9NVFV91FVssKfraNzFVVWTYwJP
         etbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798529551; x=1799134351;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DN1TmDE+OpYnImNmlmO88Z/x7ZkzhnI1aFHlp25XpUI=;
        b=JcY6oQneLoQjrf4RuiWRtPeqrmbYqwbUvWWfHFkCax+vmIXZl5EsTvkb9Sk1RH526t
         Lcv+lGHM56+FBHHCzWNqumYZtlTolK1K/akcjltCU+7Z7idAoqpUZ0X0z+2nOreqHDsC
         2rYnjGocy0UP2b9yjaaN1iTLcllU6NQT41mp1WKpnnLUJlttgtswMGRI5yTURDI1itCH
         3ZmbdZwcIiJmJCZz5y8BKmoXB/3xZUJXLzpcVaPoGvhaYXJ6a4pDd575UV0yzXs7/6j8
         +UdsRyXUDHtBQexNw2+z+OVCC4d7vVsT2fntlhYwBzEQhTfMEbUg5u8Rsggr2AeH5HNg
         KonQ==
X-Forwarded-Encrypted: i=1; AL+hErHupznU+NTPppito0cPia+jD8Q45Ks8M5S9hah4qWtVq69OokOXq4Dmmmm+y0Ib45OIS0lzhbV3K1nsq3z0AQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFOrFoLXqL5hoPiNHvQCkVrr5uQj19XGzmjB0Bfml0UhYrvYiNU
	fBgNv2bE8uOqTY5I2UJXLLuY6DEIzT20iLS9ah1kPDFfc8Gp7z/l0SizpBYyDRe4aMqFZ9HA/1l
	RP0GB/c3370V7WJL/B4UXzTBuzNtQ05niYp1s+kQ=
X-Gm-Gg: AZFdTZdu6N3wvt0l3tCXujKzcb+LHTu/SG39fsz3r229XD8e2uCrrSdi9Lhb/gKVMlq
	4J97re98IY3CWRYea+Fd3JIFxWSPQ81vAnkICEO8Q8cHXCrshbIFKMgerVxZqG2hQb+pUyf7JcK
	EIbjwkl5qKS7gHAjynCj38HYAx+8khsC+RYBSHNPm7FaXqG2icI/dlXQLcjCfMiCtSH9Z+zi/oD
	wGKCL69V6SDJlQr8ROnu5OrmRRD0GEEb+vnZnz4aTElaRKLjdtZGe4lmFkkJ1aPfPTidrbM7Oz7
	BErZy63HfsQ1jCpJpfcFIvmn1ckjkGE2R/ZweAKIc1THco6ydSrmJH6DMef6OrEwhLSwsRgFlxG
	mCmZtn4HFN8Z+sxaVYpCTazh6Uu/Flewcq0iQGGsjJG0/1xVX2bd+IUtLGJDbX4RpHJktogjpnq
	ZVHxO2AfEuOuCNkmKUywH09Kwdy/P13YR81HR1hg6mrE+kJpZiJA7lTZGfRrDqWM7MJe8NmZhHT
	HB6It7NZhxgIlGyzRipNTJoGw==
X-Received: by 2002:a05:6102:449b:b0:7db:867a:ef76 with SMTP id
 ada2fe7eead31-7ddc00a5dd0mr7414584137.24.1798529551389; Mon, 28 Dec 2026
 23:32:31 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 07:32:30 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 02:32:21 -0500
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 23:32:13 -0800
In-Reply-To: <DNRBZCQDDPDP.8TZW3D0LM7IP@nvidia.com>
References: <20261218-perf-nova-pt-prepare-v1-1-9802a38b1cc1@gmail.com> <DNRBZCQDDPDP.8TZW3D0LM7IP@nvidia.com>
From: Peder Bergan <peder.bergan@gmail.com>
Date: Tue, 29 Dec 2026 07:32:30 +0000
X-Gm-Features: Aa3M54pifI5FHLxsJR-faGIOsO7yzX6qalcg011_B3Zo-hYOD3NIR4NMOtVkuLU
Message-ID: <CAKHwh-E4HXPhHY_DqcXOYgfNn4b06G1E6tTbDXyqHW6rAwm4tA@mail.gmail.com>
Subject: Re: [PATCH] gpu: nova-core: mm: prepare one path per leaf page table
To: Alexandre Courbot <acourbot@nvidia.com>, Eliot Courtney <ecourtney@nvidia.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Gary Guo <gary@garyguo.net>, 
	nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thanks, Alexandre. I tried your suggestion in a local v2.

MmuConfig::leaf_tables() yields a LeafTable and the range of PTE
indices covered in that table. The preparation helper takes a
LeafTable, so passing a Vfn is now a type error.

install_mappings() and invalidate_ptes() use the same iterator.
They walk the directories once per leaf and write the covered PTEs
without reading them first.

I checked both MMU layouts with a mock walker, including ranges
that cross a leaf boundary.

Eliot, should I post v2 against drm-rust-next, or is there an MM
branch or series I should rebase onto first?

Thanks,
Peder
