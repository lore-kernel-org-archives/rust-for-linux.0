Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796928366;
	b=yp7FhsubP8LZjwRmHpV94Qadk45PDw5JujqxHnCbez15vOL2m/r3yyTbgY6pSr4g215u
	 MecK7CFjGT3A0NxCYCcRKIudvN1M5olMg5TyCMeZQqmtGDCMSABIS91tFjgd4O4l/KZ12
	 AN/t4MHmpkuRCLxJhH4AYnMZUj5/UZhfg6v/Feu614UbPTMf0engE9pZB+jnYi01XxSHj
	 2ZlorP7vjY7rET2kQzYHLphtxBBtxqITp2YfeovuWfcQ1Izy2BpswQt8C9vN1FBuYRUEb
	 tzd+XS//0PEbnE/liSZc7g7SgIcooFjo04mbeO8u+bG4rNmqzzbNW0MAXv2V53sn76g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
	b=KdPL9HK7pt3PzIuKAMW/2EkRTtf0H/2J8wCY9A/Wq87owZwvrRVlrkrUkV3nZ/+81Kmf
	 jwefq4SisY4+pk3VF4IML2yS0WL3bqw2a7wnhpQjqJJTSuPpyUmUczZrG5nN519XWYRiE
	 LXbYWlVKEpAdpBO/uZVxZJPpQGm3GCAw5UCzMlr+gPZx4baE7rKS4wf3rXm0j1YMQJ8K4
	 Nn0+fxfeKif1FzXv0rzfI0CkALYPoXWgom8JoPDTmS12aydPrtR+6F7TAToEpNTWG2uWb
	 hI47QK3LMGQzn+wlCNVZBbLuGycmiF7BPmK45HXDJVKTP9RznvUqbmIaNPA8Dd73KTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qcza9e/G";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B356A606A325
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 18:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B356A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcza9e/G
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b02a46b889so150231fa.0
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 10:46:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796928364; cv=none;
        d=google.com; s=arc-20260327;
        b=hxvHW28JTtac9NTe9MwPWAMwDetEDFZmsNKl+2F8EZ7lsK+ELwz6SREbzRb+AZbheh
         YvUsZWLuqFba7et/fyOzaK0GmLQ566yLiyNDvDBKUbixHaWZ7idnvghcbf/9K1TDaGeU
         Ash1ha/pnnGRFcisfm/CUvbF7DznF5q498ZN81xyZJ7iVt0gpusabQXcbUHu4ei7gT0u
         8HwMVrpJOteGm0cyct3HOKsBvSTB8hF7qwOfnWwXc0MR7WcaG3+DdwhTCmGqUdu6Mt2q
         MKz97DrO38b6fQk3MNWjPfdUzk6jnPE6s0xoH8+NifM6m9wotwKyvnK9DqelwfyejWnl
         QnAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
        fh=Z8KXlgebWyJrenmrhsAlRSjsVzRM/d12RIGaZvTuBms=;
        b=E27/D0sNR2/+Kq5LyHs8nmNaXMiW+/MnVq7h6IPC5T/wQj6g6oSa9POjd6DVxjZVNO
         svgDqpA67G/Y7G58i6ulsoSgiUBstFuQYD+gGPLJ/6UK/lDvIuWMm+J/qckXg9IstAI9
         zc3x0XusPA29K4dLA0qQe4YOf2R7pNG0c/OwXMTiarT7OstVGSqliVE1PntuGUxpMKoJ
         Y53Inq/wJW59N4ju7l5SHTXaA3gNnUxZTZ6OhplOyVVRM+A3xdDlFUf7aNHCWF+sT8CV
         Fsvo8WMFCX5MKKnH17PEHW6JxexGqB+/zphvsOWrFpQ9Nh18kKFxpNzcm95qRBZQKWzS
         /5eA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796928364; x=1797533164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
        b=qcza9e/GolaFaUA32ZtC3Uxk3O8hUMWuw3HNXTghR0jp5zxuCvnQSVFm4B4ap4Bt5a
         j+jFw/lkrvtTq1HQF5OKW+E7/bj4wlcdgYjnzBtttV/uHqbYzdrGBcwHS9vRzk9K2A4W
         gT76KRHrDNffyA8kX1uhZolVYjVlC84vHUHo/K29iFFg9/p6YPb50tbsyevG+DIuZkOw
         8CCn6zcuw3k+yLuVklI9s+nI2AvmWRZxtxEqvJPMXC2izW7pUHWMuRXZXAMNNAzDnVbT
         9V5WkgcLs2yrKRo15WwgMk0M2P9UA4xK2eCbFIJgDBt/bkFE4cxHeYS9505gNSckyyJv
         6d4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928364; x=1797533164;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
        b=akSvJZlgQXP/vPSo6wLWys/G3meJrmrqm+9jhv6UpAiGez4RvvcfviB77KTvmgaitJ
         zgvd79I0rdTMVsRVZn7zHq5QXqoZuiWjPdBY1G2s4Q6skw/pSE0ZYWfbiQgZwiSgWEXZ
         owr3QyO4qRzsmwPSxNAIjakO673UGT9Mec/J895BCxnE6parUGOuP5Io9gRQQ9rlf5bv
         8Vhp3CEBrRSi3wic5yEpee2QwIJT7ZYFxUNYuB0qAB+VM5M0t+RTKKPXCQwIZckvUClw
         v1dTWsnGE5fv/CoBfRmeyEkeJTh+C1eBX+QWB07qAc3M38ysigXMzOT7y3uCxw1ZtF06
         o6zQ==
X-Forwarded-Encrypted: i=1; AL+hErFv9hix403daE0ZjH30ck4qSWdi3lVdw/hRvvP+3e81zHZPxDaGw6fBJdq3ZH/UsSYeVaB04PS+qVZfbOFXIg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEzsYda5kszMqI7rH7sAtenXlRREjhb1P8rsfGflwuz2l3AUSkn
	xxiYVDzQMJVO7IRvDJnzWfbGSrIAWufl31pzotBpO78YtZfj38t8rLhsaIgdbf8hw64zJqgpqNt
	iwcoxDp0X5WK2PPaxEZuUX3oC+Qc0x1c=
X-Gm-Gg: AZFdTZezJH7lh0upFQxkqk+MrajE7uaR/q3KDAsyMlk+1RZNDUAx+BuCs3RbTagNbC6
	VXFfTdlYUu3xgnjP36gEMXMwGRT2dBqepLnQRbYUBHOaCJIC4U4RRhdYJkwA8Mm6SsYkF+HmHoc
	OLf+VfNRQFKBITScLUwqhxvU+01zibWQYr9mfPwglXgFAW+vIWhKhCL4MUBYJCEo+7pfPL3fSMi
	nbm1bMsrQpdSr2m2HVvJ+br0HsOEgDUz1ZHDmEGaAw8FBoBf9KGfkCD4cgXb8rFRLmqFu/CpekU
	n6w6utNREw4SZW70tStgeoWJzq9S8QtSF/WKoLrkIw1h4dNy1yMlFNGEFLiI1efZnqCJUrMyypq
	dr0bQYLxj0T4wOtxJzUsjjXFq9B5p2dbu1EiDNm8q6yn3NpQ6riv7svc0roIJLmrit40HzUshHk
	uqS+JG8CyaLKJD0D1YY13uqdWy0sdLopOmC9w7AbV+lnE0Pw5NppT0Sozi2ZlRWP6jgBhd/KW8s
	Czdg4E7BPh/G2j8jlx8WK0VLMwJZxh5KmFjBUTJ0DvVkr0YSkixqt6oCFISmIqXaJvsh/eBGq4Q
	Lf09sZMHb+1xsnh3vio=
X-Received: by 2002:a05:6512:3b8e:b0:5c1:57b6:c731 with SMTP id
 2adb3069b0e04-5c5053f26c8mr52998e87.0.1796928363753; Thu, 10 Dec 2026
 10:46:03 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210154611.2648364-1-xinmengs@nvidia.com> <20261210154611.2648364-2-xinmengs@nvidia.com>
In-Reply-To: <20261210154611.2648364-2-xinmengs@nvidia.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 19:45:50 +0100
X-Gm-Features: Aa3M54qYQaq2gP2n-WcIzAl5VspcRjUbmP50TBPONy0ijr34lCF2lHLHply2TY4
Message-ID: <CANiq72=pQOHrTYdXFPA7DE57LJiTUL_wd=-uL9vx9_pE8ASVKw@mail.gmail.com>
Subject: Re: [PATCH v6 1/7] rust: uaccess: support bounded forward buffer traversal
To: Simon Song <xinmengs@nvidia.com>
Cc: dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, nova-gpu@lists.linux.dev, 
	linux-pci@vger.kernel.org, alex@shazbot.org, jgg@nvidia.com, 
	yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, 
	airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, 
	boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, 
	lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, 
	tmgross@umich.edu, jhubbard@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, 
	smitra@nvidia.com, kjaju@nvidia.com, alkumar@nvidia.com, ankita@nvidia.com, 
	aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com, 
	linux-kernel@vger.kernel.org, zhiwang@kernel.org, zhiw@nvidia.com, 
	boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, 
	work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, 
	dri-devel@lists.freedesktop.org, peter@colberg.org, 
	"Liam R. Howlett" <liam@infradead.org>, linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:47=E2=80=AFPM Simon Song <xinmengs@nvidia.com> wr=
ote:
>
> VFIO PCI drivers need to bound user-buffer transfers delegated to C
> and traverse device-specific fields without fetching preceding bytes.
> UserSlice should cover that use without a separate VFIO buffer type.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Reviewed-by: Gary Guo <gary@garyguo.net>
> Reviewed-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Since they are public now, extending the documentation a bit could be
useful here, i.e. for which cases one would use them (and/or an
example) and what to look out.

But that can be added later:

Acked-by: Miguel Ojeda <ojeda@kernel.org>

Cheers,
Miguel
