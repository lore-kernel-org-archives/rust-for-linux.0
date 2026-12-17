Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533940;
	b=zGy96QCf0rJSSo4V02+jOuYIWu1X5i2ri2nFgGwIZl5T/P/tgLMpdmSQiEI49EVf67iJ
	 iPcASyZrrE4S+CctapGMhCj57J+CDklpPwcjtxPDAA7l6vlTxujteMTEeoh2K9Fm2HtiQ
	 G1c6dtwKCpK5ErYSm04pOr8djpa8ES6dlcDqbYMkWF0EgQHAGS/pDqVtv/2O6VckQkk8w
	 3j4tF870TkudMWk4Y4o9CrZoyAHJspS5Y754x5Z4dfiPgviTTYAxR95ETwPtfo6mjZJQP
	 BtsNp1+xetWKTGXn3RYJUAuaJEUdtUovGmZ073/HXn9AluSCmj8ozQ5YR6/Yp6/cR6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=SpFBV2twe/B9dpauOgXPEC4ouYoklXCo5X3Fg5rDO6A=;
	b=CjoGseJsi/GJCII7Sr7zJvQBcXnKFqZ4l5BIdW0tVmcDco7A4eqkhSVZ1U3Sm3fFwsm0
	 JiZB/8e/TGr7KDWKKAOi6rsChPgojpcA8J8OKwfAhGotYTu5+gvcxDofh6BmKzE0ENwjv
	 ZSJJJbBYDLPUO8CkqNVq0ARuCzToYncyqyzYTtL4KJEd6lfA4oiLqY2oFQ1+nvgHx9nFi
	 2KEzTvV1n8EVnqxDMBDU95+HNRrgaH7gyghbLJQM2qel6/KR30kxkKJyhPVkgqmIRwSvi
	 1o32LDn7q4xMvhK/eD55ClLYFdX2QcgEAMz8fBJHazo41JrXe5nky4Gvsm06EZGYHeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eohYoPgd;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7546606A6A1
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 18:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7546606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eohYoPgd
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so4245ad.1
        for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 10:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797533939; x=1798138739; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SpFBV2twe/B9dpauOgXPEC4ouYoklXCo5X3Fg5rDO6A=;
        b=eohYoPgdkK5NNAMXWwhoCTdLvu3eLXCHZTDmhvYt9oMEZIoaoWmyjN6VOcaSiF5f4e
         zXtCLtF9nLaNXy9V8PkIGanO3sIgboIqqc39f9wKSQtwYhAbCbAhGxXFOVpyiBjSG5aD
         viAIxV+xwDnLUXulJPq75BlpJ9hv64upsjkTeZ/tlPQZNdCIJi9X/L3PQtn+MSuAx/ha
         Iz+hFDDRRpoyMQrGMhIm8bHTWlYyAGvEx8T+sAUungST5TKL5Em6F3IqcY76q9rTxS+0
         XvjXG5R5vCHU/cACkW0wjzwS5ZZC2w/FntiXi/VouKgfyHzPx+wvTcQ04XYnRUxMnlSh
         AkOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533939; x=1798138739;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SpFBV2twe/B9dpauOgXPEC4ouYoklXCo5X3Fg5rDO6A=;
        b=2kDbmHHuRzRMKpC/iG9HQFM8NQEJdl/lxXpG+y1+UBWwvIQEZlCrs0CokVgmVWp5Nf
         dZ2zLo3MkzskjB9nNdQPqleCe7zyaF4GdWfGm73vglAxOSiW0hgsc19xckfBJ2QYpdmo
         PsaH1620DYNGn0xEqoDCnp2eaeTMUuPSdz7JufN4BIbseha6ysXtDLY/g6p/+7bPSyww
         I+B46WoaESFhMT8dc4nUT+LnZW5IUfyGquw32Ghej8FQHEtl9vQ5YB+RKN2P3dJznKAK
         0XlEtpxWfUG3kWPKxfzL1aUi3IA+UgtQTzN1mc8nbMOzF6hqsU0LTsruZCf0Eic6eV4O
         vNdg==
X-Forwarded-Encrypted: i=1; AL+hErEviTmc8mNAO02aMEDFXuo/x0+Ld4VrPbwsYhRhgx/z3TlVkKWuHP5G0VmngjFWZvZ5Qk+OmP/5xSD3qSCdcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHYUI7M9GJ5K8swxUvbQ1e4dIYEnccFcWz1Rj+BNX7IRRjsNbs2
	deblDDKItQYjddkjIh88bzSbeiTBj65uxA8ZYNBj+6bJXJUDhDBxTqGmyW1WyXpWew==
X-Gm-Gg: AZFdTZdOTEQd8Bl+JcqNLHbOxRMNYPKEF3UG9M7r8zL3iF7Uupwb87ICzwmjDIFPXLn
	Uu304OEqKjNpWK3zCzmWSKP/BHdS81xs9aQhT1GWAJ+wx7sYDgrUaQWrb/FZW2zW++VeCJRA5XI
	9DWaMOpglJ+UTad89c2IekaS8KAMZHkwing16DBFMtdBopkShimEBGjxJmmeXyUds/02BtnTWlN
	JsTHfyF5SbF92/MNzlzv9RhhcLZcobMwx5JRr4SHkdDY6RzsvKW1rPV8WvN0aL1Os4JUsxgJ4wW
	n7ZYFzR8jlz/wh7fdB2mu0521Hw7wuF8S0Kbe7ipVBwjQ2I0NvbkZuWtF+50jRETJVzPJcaOSp7
	V1mX+H4CkibrPApp9gA9totvHMDiaPGccgPbRjYpMmwleSUbKKx/UPA2ihRn9r3DMftGeNB4ib/
	GG53CbgCsGgoa8SACH0sLTDwwsKCos5Mp+UwTtGaRz181h1Jdt39U1KG2xR620aDHFq1hZtNb9A
	ip1bEmF6xpCGaFlnq3wwZ7T5g1pgvDzzqKI36PcuYnbiej/SYslq+baFZvGyxf5d3Gtj8UVBobi
	8GeN78xzULaM1SqkeUd9R2ILl4Mt55Dk3IXSWuiLd8uU5D9PAx6qjbHsSsFrlkcEE5JXXPzSSWS
	/pvoeIaG8oXnKeXZjoTnIRIWoPDscabNZabuRUOWf7BnV2PVybXfjK9LggB5qDk3N7YEILgLP2D
	4595i7nW4mQlOv08Hl0399HGFYhDKoTXGyAOlGmqFVX9f/88mhKI4ns9fopv9bh85U9+n2mYgzW
	yBdIziXC1Gu0WhCOpz4QrM8r7Zx22vbrsDtBmgb
X-Received: by 2002:a17:902:db0a:b0:2e6:1735:f645 with SMTP id d9443c01a7336-2f568b792cbmr81785ad.4.1797533938473;
        Thu, 17 Dec 2026 10:58:58 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm17991028a91.5.2026.12.17.10.58.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:57 -0800 (PST)
Date: Thu, 17 Dec 2026 18:58:54 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Shengqiang Zeng <poilandgginchi@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/4] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
Message-ID: <ayQw7rksMt1TIcNl@google.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
 <20261217-binder-batch3-2-functional-v1-20261212-v2-1-3508f53cb975@gmail.com>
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
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-1-3508f53cb975@gmail.com>

On Thu, Dec 17, 2026 at 10:20:13AM +0800, Shengqiang Zeng wrote:
> Rust Binder registers its filesystem as "binder", but sets s_magic to
> RUST_BINDERFS_SUPER_MAGIC (0x6c6f6f71). The UAPI magic for binderfs is
> BINDERFS_SUPER_MAGIC (0x6c6f6f70), which the C implementation used.
> Consequently, statfs() and fstatfs() return an unexpected f_type for a
> Rust binderfs mount, so userspace checking BINDERFS_SUPER_MAGIC cannot
> recognize it.
> 
> Use BINDERFS_SUPER_MAGIC for s_magic and remove the private definition.
> The source already includes linux/magic.h.
> 
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> ---

I don't recall the reason for a separate RUST_BINDERFS_SUPER_MAGIC.
However, you are right that it might be problematic w.r.t. the uapi
header definition and I agree with your fix too.

I was trying to figure out if we would run into any issues by
backporting this to stable branches where both the C and Rust versions
of binderfs exist. However, upstream makes these two mutualy exclusive
anyway so no problems that I can see.

LGTM,

Acked-by: Carlos Llamas <cmllamas@google.com>
