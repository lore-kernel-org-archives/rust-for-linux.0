Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633799;
	b=q/5ojDt3gmQHzFyCve5hRoBTiN0E60WBdr4oXsJFq8n4YDevGVCGPyffQOxAyki5D4hJ
	 F8tuOU+j0xBt35foxXR/XB85YgecPVq13luieG/xyW676xOMRUDojisZIpOSbq5T/R0va
	 L6icw72eheS2tvMerddDTWU9G9gB6UA0BjdCY7qvDv81dxSPXRt8CRZa1or+FVzfPBW1M
	 OKglA1MvrKH1yd9z7FkxlLCKiZml60Gl2Hm6wyz74TDFvBXkaNkSKCep7CaoLDFHT8+ms
	 56UvK9+z4V9xa93sPy7UP7HSu5HlIYq+5ONeGzuGqT3yOx4jiZg5yIF+kNbL5ZbQpfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PT3wcYgan96jWglDxA9sZFSSYrb1ldUEIRr/nPwBfjk=;
	b=02D5Jx+Kmae0MtWS/k/5FrzhJo4qHOCaHKtXQAn/Mh2PyAJCm+xGXBycHuwGtD/wEXZ2
	 MjWjzYOPyrERP5PjYwJVD7N8cfpltDoeOQrAGNtNKbn0bvQROYWWYX77qkhGm1cqkN60O
	 y6aOQei8y2u/AYgZ3bZSjHAgZyCAGDO63EuGSHoEOTOQkS+5NFFKyJfnYo0S0o3/KOviY
	 Icd/JzHK4K9mOSVH6x6auI9ISfy2hMCPBQv73AiDhBq3P/lB0UYAnIwwX9/CldbdUaxpS
	 VFxD3MNv6q8B4ZKg14BmeTpasrkhUOJMTtQNOFjGLKZcDoEKIx7XEwpCRV1E9PIKr+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NHWJjMNm;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C694E606A31F
	for <rust-for-linux@vger.kernel.org>; Mon,  7 Dec 2026 08:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C694E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NHWJjMNm
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b546061d58so6989162c88.1
        for <rust-for-linux@vger.kernel.org>; Mon, 07 Dec 2026 00:56:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796633798; x=1797238598; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PT3wcYgan96jWglDxA9sZFSSYrb1ldUEIRr/nPwBfjk=;
        b=NHWJjMNmsERor/o8IX5aO/C8Y62emKbFAQX3QYShcsEZvU08rWCMqCZnEjz1ptVF0R
         Vv4cQ6qU8EsdnT/HCnQhtixMoVZSNd4a1tuihbrVD7mJMWZ5N2QYC4oPs8obKYfszQr1
         y89S4ildZXzcTjtYSlsxx7p5BYhOUlfiE9XnJzvKG6nU90w3biQMHYjsqWKXebE+Oekf
         yW2IgoVpFMe+YGdNcMNozFr7pKGoGU+HICEKr4NOcvANdK/P+Pf/wiqy0di/QHmlMvmZ
         34Km7A1CUJoW8kSN0tEsw6ncnMPS3q4qdbQ3FBK9ZUJZxTCa5Bp6YrF5zUP2T6Y4TUuS
         bl6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633798; x=1797238598;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PT3wcYgan96jWglDxA9sZFSSYrb1ldUEIRr/nPwBfjk=;
        b=rzRPT1i0xJYe+SCgAkGfh/v/zhZYHYvSw20WaBzffBcLvavfz1On2JvKarTSpqqabX
         4+sWAD2Ntf94CouFnH/KwCuZb8NObNHd/wXgGV7eVb454IMhmuPh/mD5QvLa1WAmXBaJ
         aSrsHn3Pej4qYISpp7uJqvWWQxy3xHwP+R/uvd6D3ZkE+qupSeKZDLQM3br463Fuik0K
         2f3mIxrpBUMh0yu6nyKGXHNh4exS7EFrgAFmo5lrwR9VynSNBn2tGHg1jZL0dpaTocLU
         85ukAN72uFlrBZAV+6TZHSM6H0g0C10Gl/p4DoJra8S1mHT6ekg+VhBiwuAymDY55VeP
         y7xw==
X-Forwarded-Encrypted: i=1; AL+hErG4tXXlrpNU6Z7lM9FzngdYiF68d4PIINwuNryM7LwSeZo6b0svK63uYOcS0pj2JjyHZrmjlbTywtcgbqJpBg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/5QNUU6nc/pz4Due8ogWxhOFX2oUtVmDsN9rfDvA006Z1Xs5D0
	8FilNe4WYY7xkMt8KW51oS8fiviZI6W2bAi7B9JvUCsnGM4bKJU6K4NkPBvlNZ9wveA=
X-Gm-Gg: AZFdTZeo5dsrOkqb0rFvIPMzJ2GGoQaq8GbvOAJzcUPaVm6YjVxgbG9KTVv+wi+GySb
	4uxDUefke/Uwp3G/EqJJSeMuQE7O7UjkJBLmp64oTXtLUPGDXYFCSLDEGT70XE/Y7IeLf+x6WaF
	fCAUP26OZjLnNmN4Ux/kD+j3abwyHVAebBBAjQ/N2uNpmwcIIT4z+29muI1nV8siMB9udqfoRHm
	GLKXLS1g7WGM7/7BdNPFQjQkyybr4u8Xjt+v2120IrHnmg0SepioZbCoboH3KT1dEEB3sDUKS1a
	wRAfYmOA+jP5jhrxNJ2WqaufZYK0kddoW8bVSlkfqZxs/CaJDwwvYR4BvpOKal/XXbQTghCry04
	BfnqwEiAdgKpVbubFe85/X9iPl9GBgWPnhuEcitt+FTHEu9umVrWqjyB3xnaNkXGlNS6+Sy+AsI
	Gd3q0ofkKyyd5fEsZlTPCv5qvYyNr0lH7ZgEOxemiztKiY6aXBl7LkBwWCYpqJnv37WwJAqO5ly
	xixeBzFYfMPkP7NRAPEmw+5XW4kH+HkVLeJ1mXXJSHcqz6Le1hy7KXd9+sdMN0c0CfqMGvtmnxJ
	Nf9/YW6tfQfRBieE+QZyN24qhtgpM8fpReFLFUMIVZu15Cd1uw==
X-Received: by 2002:a05:701a:cc95:20b0:1b5:b713:5863 with SMTP id a92af1059eb24-1b5d70f9515mr9612388c88.20.1796633797555;
        Mon, 07 Dec 2026 00:56:37 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm38445350c88.0.2026.12.07.00.56.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:56:36 -0800 (PST)
Date: Mon, 7 Dec 2026 14:26:34 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Maurice Hieronymus <mhi@mailbox.org>
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org
Subject: Re: [PATCH] rust: opp: Handle NULL OPP in `config_clks` callback
Message-ID: <axZ0wgQrys_0Bo1R@vireshk-B250M-D3H>
References: <20261206-opp-config-clks-null-v1-1-69caa93a29d6@mailbox.org>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206-opp-config-clks-null-v1-1-69caa93a29d6@mailbox.org>

On 06-12-26, 18:49, Maurice Hieronymus wrote:
> `dev_pm_opp_set_rate()` calls `config_clks()` with a NULL OPP and a
> pointer to the target frequency if the OPP table has no available OPPs.
> The Rust trampoline assumes the OPP is always valid and creates a `&OPP`
> from it, which is undefined behavior for a NULL pointer.
> 
> A driver implementing `ConfigOps::config_clks()` hits this from safe
> code by calling `Table::set_rate()` before OPPs are added. No in-tree
> driver implements it yet.
> 
> Pass the OPP as `Option<&OPP>` and the target frequency as
> `Option<Hertz>`, matching the C contract that at least one of them is
> provided.
> 
> Fixes: ce32e2d47ce6 ("rust: opp: Add abstractions for the configuration options")
> Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>
> ---
>  rust/kernel/opp.rs | 27 +++++++++++++++++++++++----
>  1 file changed, 23 insertions(+), 4 deletions(-)

Applied. Thanks.

-- 
viresh
