Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796294529;
	b=Sk2bvfgVgr/0qkLtdTZKmy5Jkewy1ZbnFDO8YgE4H4ZnsAYepLMxtn7oj6LDoTwXHO/R
	 y1GOk8cyG/msaKYwtScNewvn3MBFeGROHjoC9HBu5Om0Hav0iyPmZxF8JDNpCE5a8srRp
	 LfynDNLeYOipVQbqEKCXpWBJURE6Mrgup9nIez0fYaoeDUbYuenwb8OkAirTQxCaL39NT
	 o+CcM5Nz1kced8V4ECYmdc+Gh7SV03tRNhtoR24U0pGdmEUsCIgoEiwqHNRFVGTgx7bWW
	 P87/mx3ajhVWS8sQWmJt2xGz8g+10RVRZr5Ay0Wujtmh5Ead2ebOb1H5CHJ6Tl5XOiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8E+hiAfU8Aoob4Rvv01+0Vo+NXG6d22mxPtUAbM0NGs=;
	b=MfP2FyUUC0n6FSyBXe+BlgOmiFtPYvLHM/vwuZNl23lwV39nOrY4V/ne+wIzNxUrZw/F
	 ZNRt9O1L+7qCwBjj+0nj78p/x1u7NWEGhVo+FxeNXce0BO5TJWwHnSBg7IFT5GY+nmxEr
	 wHHrKoo7QU0AFrT/U5Be0j1dnkriu5VblDKvzj2G1jNiULHumCPfdxr7ux/i6OepGGawv
	 vqnvRry58CA0OugY5ls2KXJbDsXvXG4ukNqk34zXxytKOElugchDrACXIC5q4QPouaynw
	 rzw1qLeCT2eZAFslLWXka8INrFqqA1VM/gOm0vLBpf1z5KNbq/X39345lDUgdox8aqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XtfNkw6F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 015F5606A32C
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 10:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 015F5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XtfNkw6F
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so129830535e9.1
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 02:42:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796294527; cv=none;
        d=google.com; s=arc-20260327;
        b=cxHM38Bm7SJGnHPjELEoM0b35VJ3LuslUejoJMTd4f3NKcy7JRormM77ZeW8bAzXJZ
         N/nxuHx+8G/vyEdzouhgl2/iMGCXqYKjcMdO19RLq9AXTDtzzXDAJx1LawHHJvL2fmnl
         p1TE+tL+YU+toQFiFGWc8THIChJGVekbCWDtwamSXO9ixCjbTonFrZy6QsYDbRCTjeOK
         3WGqWRRaa7jin+m7Cv8HGiZwMAQNlrQ++kUP5Jw36x91jVYfWmu4axC+7flb9fDx0S6L
         fADccFB9GowEyxd+Brma5GHRjO811fcdiWX66ZFz/ZtqHvtxM+avt2MGPJPiemO9kLoG
         Q6HA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8E+hiAfU8Aoob4Rvv01+0Vo+NXG6d22mxPtUAbM0NGs=;
        fh=fAIV14M5W5mm+NiJ1hOnq1gmKGWkQpXz32vqFl+R518=;
        b=o+uJDyhhXoktQQ5Dt0NiKGpO0C9ZfgiCpen0uTNadqiQ9QwS+6q1lz5AY0rIrz9zh/
         xU1nPzDVqn7QF+x3vaylw70iQtVlyfxLC+oDUWKBBoUoRUZktAwMppomZtXqp6GGoLV4
         EcdZLBXZBdXUfBKgARqu/F9JT9+fA/dK0wOw4l1MkR+mkXyRjOuhkEj2OwzzHsCPcM5T
         fgSSyEKqZGzgIJb6rvwDYbT5tXKp82DAHqh0FKxcKbOfHIC91X80uSfFijJZ6TQDOJ4u
         nqX3NStEqa4U3jOKJarZPMFM3KIf24y6RcJNz5PhOrpLJccmPULgor6aTdi3+NsStPpM
         7d9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796294527; x=1796899327; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8E+hiAfU8Aoob4Rvv01+0Vo+NXG6d22mxPtUAbM0NGs=;
        b=XtfNkw6Fi9fhqnwptg8I2vygxtmw0IZFxjCbLL1G6KG4S0CNhmOzFhMxnRgebHedHF
         k7pDJYM4BgYb9fZ/vlPiN2tLQYL5IR7FZsw7zzUB/RhPJi33L8K91vbrRjdNgWlO33ls
         SHlTERpvEPZTm5oDJJMgPzsAAN98sPRKiqZbJmIBj7MXiFXfCPSBF8+S1lZwK8FmM3zB
         ERtYdfhT6/k2hIaGv6nMzCCDyrTlrVJSF/5HXshH6LSPDQ1V8AhM7QsUwqUrFbqVTn8k
         G5ua3PNZTbB3M8O2BP5t6MFP4nW8GtKN5jJHLReK6u/TBc5lvS7TtC4fnMC/kWJi6/y4
         seyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294527; x=1796899327;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8E+hiAfU8Aoob4Rvv01+0Vo+NXG6d22mxPtUAbM0NGs=;
        b=MxAn2bBIgwyXmCV7fUX4JgREVJIPNSoID66PARD9emVTnCTDstdwT17UZRpTOEyY6p
         55qwHcjF1C5zhOOL6KY6Ioxk2+DYCjujm5USHFLyLou6NrCFOlZER+APO3MOE1vU1wg9
         hyEbNWBTbjXx3SGCi7DZUSfWPzduLJBT1//ymuJ4L5y7ia9W8giigrQIll0cm7wwGIHq
         QUEXGiACNRMUjj/tmfK6tKvPf0P9JcDOcr++3XzHqCK6u4NJZMGWF9vfQSdIteF5EYhi
         1z/t4PqmRxIvX5MnDkVmjjxZE7bKtD+WM1tkRcmcxEubzjApTHMnWsShs32b+WjwXPJJ
         P+0A==
X-Forwarded-Encrypted: i=1; AL+hErG5odMOWfqjNiGjl4SxAhj4FhqyPQQ6rTaHmaA7/OIEdha6qjs5MGBmOc27yaOtXHB/IXZ9WjH5Lcg/LK1p2g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+PvOy7PvOa6XBMGYZ1mMrlHNOXpOUYlbRAiyfdIHZvRH2uuwda
	QJPEMbWIJaqKEd3OuHbFm9yiOi1x4DFAZ7priJNqv5Rt6hBmr82jHaqYgxaDUDwYyvgUUxf0l0K
	qPSh7vnqy9KF+unWyN93NXWXArQ4v5lrCpIxbbXhB
X-Gm-Gg: AZFdTZehIXk6/HXSpz5fvFiEg9WpcFzjQnH/uPwqnj3nb4IK7nPToY8oDgWGg3dhvWB
	i0bpm47AarbekMcbR/17sI7Y9zcU57xR7oCTYplGg8Awsy4WfASgnSL7b2thMh2OHzD8pCpXOQP
	VU7+FA2x45h1a4OUx30EL+9nyc9zqiH1ON1IPXDNwZksOKEdJdIH7fYEf8rVAWETAoZupAfpwU9
	GaU2wcRv/DXciwqJbstNdTwM4HXQ3fevNmOm9U+bycIkrkF38b6NLhxCYFOOmtIKSvo0LELtgkE
	TBj6WZNtHWRE9Rg94gEcZETAwmxSKHT6huhaeOK2ePtGTo4ksPe9R8MLfKRmxtjh6rU2ib2/51s
	W/8njAY0pwvxicDdYACmy2PCvnSYPRuBvxMl+riK8AoDgfnCJ5mJLD3uzaiOcTlPgjZUHbd98g3
	6j/jyR/ElJJaTh
X-Received: by 2002:a05:600c:3ba9:b0:4a2:1050:aff with SMTP id
 5b1f17b1804b1-4bb8881c741mr1009602525e9.6.1796294526977; Thu, 03 Dec 2026
 02:42:06 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130231950.955224-1-dakr@kernel.org> <20261130231950.955224-3-dakr@kernel.org>
In-Reply-To: <20261130231950.955224-3-dakr@kernel.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Thu, 3 Dec 2026 11:41:53 +0100
X-Gm-Features: Aa3M54raIfxqcCS0A-9Zle7-O2J5Hq-FaaA0Z5yZlGKHZVq6Rcwvcq6Fp7aXd7o
Message-ID: <CAH5fLgiTEonvwcAw_jb6X1CaHPJz4E9w8zdD5NOVt1br8P7rAg@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] drm/tyr: use pin-init self-referential support
To: Danilo Krummrich <dakr@kernel.org>
Cc: daniel.almeida@collabora.com, airlied@gmail.com, simona@ffwll.ch, 
	lossin@kernel.org, gary@garyguo.net, ojeda@kernel.org, boqun@kernel.org, 
	bjorn3_gh@protonmail.com, a.hindborg@kernel.org, tmgross@umich.edu, 
	tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, 
	dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:20=E2=80=AFAM Danilo Krummrich <dakr@kernel.org> =
wrote:
>
> Now that pin-init supports self-referential structs, Arc is no longer
> needed just to share resources whose lifetimes are bounded by their
> owners.
>
> Use pin-init's self-referential support to share the MMIO mapping, MMU
> and firmware VM through borrows instead of Arc, avoiding their separate
> allocations and reference counts.
>
> Hide the invariant resource lifetime shared by the VM and its sections
> behind an existential lifetime that outlives 'mmu, so Firmware only needs
> a single lifetime parameter.
>
> Cc: Gary Guo <gary@garyguo.net>
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
