Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796994378;
	b=cjKM59UDOE6NC9SNQVSJctmU4YdIuYFdecHMr+NN06e20w0G3eJ2dp2SYDXFM8lpA9FO
	 cVq8TpsNnyuUgmLmiY8SPUEDNEnWPEhSEbBcKeCapMqiXDt3qBvTNH/G2dqWzEsKXh/xY
	 37Xq0YCdqyTQQNBSq5p8d4A0Yk1nx0vj7OFMyo75EvodzJXERAV+Vw6yeaGWGmfOvrNh/
	 RliHNxYSyEIvJqy+7fl32SnhdJ9nbE6PwY6GQeMCEVG5yF2FZRzc/zR7vR45ZdzAv7dTu
	 sL0z1hct5kIw0YHhFH+b2EXoFWPAF4zckuKfpbMeGJYvYMMbESB10c765fRFc0p4Zgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TKe1IUUMWFmH1WFT+4gsmfOITfayeJNq3T0RkHj59UQ=;
	b=KwaCsNHzbKsVYH31MxLneCFQ7ERyhP8js17JR1e/EagboGCWlEMrEzGJVPe+9TFrMYHN
	 BSLy2ZARFN9fy9iG38HxN5CWHw+cnspyq9irz4Ebzivl2d87gmsV4UyHEVL5yj6E/EsmJ
	 a9QJCVSyN5YyPYr8H+mQmokJ+UcpfPoIWG+q8zdzdzpz5Khn0TRcoH/iaBXtHhFeI9vLD
	 S8S6LBcRVlcBnJPlVnp8tpT2u4grwwNY7yxKlWEaO9vDZI8KoCYh4ETeRUM1vP2Jp4/nC
	 av9I4/al5cQVnFlH4tjS7XUdcfa532BFnjJG6EgJTT8zeW8flLQgz6tusQI0N6H2uWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rPVKs5ru;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE3D606A334
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 13:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDE3D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rPVKs5ru
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c00c727a26so32270e87.2
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 05:06:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796994375; cv=none;
        d=google.com; s=arc-20260327;
        b=FU5B5zJ8H5xYsRNESqvVFR6e46K4E9CvDrR9bQOaXrqNSmgC5qAgp88Ok3S1VEI7UW
         bE7twvhIuis4iCazuI8YoTjMjLMFDh2CmrTWCD1pdcfIKChA3yVyYQBCgltZbzXnb4to
         fF4YYj+Gufuds0YMHcolEnbrTcsJBivTSyacVatduW43HJtvliNIUMI2YLFtNJYoYOC6
         vHNzIH86mH7IUsa92I9KXNEfCClzDFjstDodoYpqRiGY7h1umgeEg+dO8FSeoDCjqJXl
         H9Ty4NJTwelKDcjoigW46sgbWm5QuMUmHWXrMxPVObit2yzY3/z8GYICe4XH52eycphs
         6lKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TKe1IUUMWFmH1WFT+4gsmfOITfayeJNq3T0RkHj59UQ=;
        fh=49K07cDd7X1HuhxmJ4Ktjoa2z3cEn3qRRhZJoHCft+8=;
        b=UvOzKeZ8hVadP7oQ3KcoDnn5vPdpsmX29Feq9zq1KVN2lPSsS88bB3QCyfrpfKiQuD
         Y2rB7BtqdbpsG94YexLAMGrqQ+ZbMbUWxuRWnFG8wzTm8Lzy+4JjpY3JR2vO/C6VRr+y
         MJTz+0XOQ1i4Wa379cnRihppbJVWrdgT5AhWG8sNco1qDktvrav2Fsw5zMIVPyfAfefF
         DSmyaPhbCuwW6GfpOBSJIOVs9zwkrWzC/l42uuYPz6UBxVo7ABpPS0HHGvDlCt55hv6e
         xK/3NbZIod9gkcROTd3RYVwsC9LB8I6RpM7vHheIPkQ5FAzivyJ9nn5YFeqBBHnHC16u
         6AAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994375; x=1797599175; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TKe1IUUMWFmH1WFT+4gsmfOITfayeJNq3T0RkHj59UQ=;
        b=rPVKs5ruE6WLjWES8TYxT0yTZgh7FCbv8EWjbYaDRo7wK50uo3ctmfc8LO3ORMhlEo
         k3Ref6JAuRLWCchZme2/PBC1FXzRFRJnJTilb4wD0o1ZzyGQkxcCjka6mJNMPwH5Kqz/
         +tepir4Tx0lHw6UwroL9hQW/3xpf+oLRDwyh/kfZ5MXCrGdIc1GEZWomMEzk3XQpDvSK
         AnofoujfwbeptOrrcoPyZErYBtka0qotRrqSmQc3UQl1oCVAxeLeIcNNOZnyE+FYoWvx
         T+NTKXnudQ02jfQdt0HdShl+b2ccVGhyZwIjvhZCfU475TSUbyk54DnUKN6nDaA1AN/F
         RrGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994375; x=1797599175;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TKe1IUUMWFmH1WFT+4gsmfOITfayeJNq3T0RkHj59UQ=;
        b=tNkEla8abacm1GxLB3PhFAE3aVQoOfGjVP72AnGIsn6ZDjaPhrctBGRNu5b7JS6vL+
         d9ZrcA4U6l/xv4eBy9FYI+ZIpCIrkqlWBk6yLWzUXdm8Ewmu/8VsfuIrVBMD5hUj53vD
         b+IBcE/k22pxMOXcym+7P3PVK5ljD9GWTpJYDj+1+Xmz6ZenNyOwPsav4yd0iAJmwX3S
         h2/t2eUSXNzMz32Bkwxb4iwpnp0jT37guErPT81xmpbpZ2Hc2G01vfOxu0f8rISUhu91
         OqnaWj2iTmRKFFKZG3fe3l66I+CSS6WHCFO+yrxHbjBlvzqe+qvWZwKihOWUuwMDwG7z
         GhGg==
X-Forwarded-Encrypted: i=1; AL+hErF3EB6cQscx6NxzfV7dHoaiXsWBOEVQwQSfmxZsLX9tPEb6vm3hzPVLdCgCdJ6rYh+gb6BGHQvbtiXKcYIRWw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEDr/4lRMVHHJFmjcQ7fx91Oj2adbi0d7bOIWXhDS2m6bH8H6fy
	9unOjXR8pyvluO4LJXeL3q65ULWOXGtsbU9UMGhDMWv5EH2th5DHv7T3gkRAYASu42k7+C9S74M
	shu0lU/7py/EscqBQAnhlBcldS32LnP0=
X-Gm-Gg: AZFdTZfHJH7fDI3nx65jTPWgY4AKmjVFyYDjPL9Cxt/5fbZfmyYnVq0eGfIIJr7s7/S
	IBZcyQSmYSkSKuKeOoqZo308pg6ldgF4evgZxzIyrVCPqmLqqA5ipZ9axcAtFR7veoMJpJsz0Ie
	0xURL2sA14svw6Yvxfg6S6bInIdbB3TGdT6LxjWYG0s2JTZ/D5peDr8fN5CLXhL+XWVXwfo1vu7
	Q01maiCZNq7914HeRgV21tsfjcfIscdsKr9YUYgykLq5apZtSy8lcZWqk2x2F53I0cNwwlxrd74
	+h4OpxJtPf18qhtVfVdgyqQZbenLKQootOSio1SemLnL0rp2AA0fJcD1Td50gqCZMkenwS22oNq
	dKqRGkM/eah4r/ejEoE4GiepVrcMtGV1b5d6+ttiH6W0HfmeYdIb9ZXXF5NCi2OlsAOiXrHt7qn
	5L7rERbLChVDgQwHUUV1CvDpXaPb+rLz/o7y7QA4gEUWsTJJF6BCBm4fVocZO/2osntTqFn47Yo
	DockZQYw8ydOEiR83rEz4cwV0lcyUoEGuXztjrdbiwDSwAJEd/8Chyui/gHLZBSi6LIshIl4YP8
	A6wALBdHT0i4/TQuHw==
X-Received: by 2002:a05:6512:6d3:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c505535c45mr723670e87.3.1796994374813; Fri, 11 Dec 2026
 05:06:14 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261104-impl-flags-inner-v3-1-2968b1303d8b@kernel.org>
In-Reply-To: <20261104-impl-flags-inner-v3-1-2968b1303d8b@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Fri, 11 Dec 2026 14:06:03 +0100
X-Gm-Features: Aa3M54oSknZqyhNhGVEfkNfEYeMOsYVt8za3L86KU9QgiAVZ5sEqco2o8KogpNk
Message-ID: <CANiq72=uxd+ODRE0gOtwnJD_mY4dFaVs0MwCzHOCWiztxdCydg@mail.gmail.com>
Subject: Re: [PATCH v3] rust: impl_flags: add method to return underlying integer
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 4, 2026 at 2:44=E2=80=AFPM Andreas Hindborg <a.hindborg@kernel.=
org> wrote:
>
> Add a `bits` method to return a copy of the underlying integer used to
> represent the flags. This is useful when passing flag values to C APIs.
>
> The macro already generates a public `From<$flags> for $ty` conversion, s=
o
> this does not expose anything that was not already reachable by users of
> the generated types.
>
> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>

Applied to `rust-next` -- thanks!

Cheers,
Miguel
