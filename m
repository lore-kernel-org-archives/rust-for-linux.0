Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534738;
	b=craGXadCgFKZO8bZcbihzM1v7YJgzfjMRL4uqpEnts1GzjZ2oUVctu2SLlJHg3gWMXoX
	 qOZKf/2MKLrHJp+Dh7XEet0iepFW8Fw7CVlYmF1igDeUJKQVQIt/Kbg83DfNdFuU1wRuI
	 qxWcfxn76+XsmLKv3HGyLGCrkPpFqNHZ4FYdYfl8SDjqSq5mGwtCve9sfuqd+ddPc2ag+
	 8ZffvJZZfIJEfw+gKSYrodEkigoKPhceDgpUtmJw8s7exeXiSKDPI/52PdYnXt2AuyMle
	 7hq01bjxUcPOUjUfBCT7GNqdUvgw4orMaa0qPy8AsAQy7Kr5Azvg+3yvb4AUJT3jcwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=b60NFJQ0FLvC4xsiidBYN+o4CWMerbt8PGAB3FzS95g=;
	b=riYJyjviAibCJ4yeKm9PRQ21xjgYwM7GijgJF/b9rao6PtNDoAbipLrSbW+cx0fxVkwx
	 sgGtmCFofkRm7gEHqBmSqGoAVoBTMYAZVXXLFATOh2BWFw+K0sGpsjXtET1JhkJAfX1VC
	 B4Sg1R8aVYxCF/Hza+oMtNrI3uLModI6RCMtXpjx7Shx1tzq1vXHouke3LE5ExGodbqxG
	 fzsyQQPKMEnXD+mX4105SNof4bt6DDgITjU4zs0F69eNvnQFBNS6xdN68iwNBtiC6HrWF
	 Q76hKUSkB1W6V5kzmnMWAdDt6T/wvyQvLNmQXOVOp5hlQux8qtiB3CCQJlZQx+JdRXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FxGK7AHJ;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74EB3606A329
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 19:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74EB3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FxGK7AHJ
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so5395ad.1
        for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 11:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797534738; x=1798139538; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b60NFJQ0FLvC4xsiidBYN+o4CWMerbt8PGAB3FzS95g=;
        b=FxGK7AHJPy1Qp5m5hu0LJ9vWZ/rOyDmUARh16uguZSuscTuEhPY3UXcyLUqbYKfMsh
         wdI4Etd0dsQD3tDLSM4sDnuxca2Q0b6FtlMiI8XwNvdDVY/63/j0yYPwKsiYI41C4NKl
         X1N+HLz0eEOm06mHhVQeh6HZ4l95unCYH3oRbNo+ixeAEE/KKQ0+RNZFSBEr4ui6SbMg
         1dRA6X+sfWlWwNzQVq7jDp85UGiA+R7Xb4VLUsI28Xl001F3gk6Lorc8nEhmcLvh5UId
         pAbGZiuGvJ9nulkRUpJgXiiW0VErQ2ftpgIBoQC0gGbXqnFYepbCyaoruXH9XpxYIkcR
         Fb9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534738; x=1798139538;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b60NFJQ0FLvC4xsiidBYN+o4CWMerbt8PGAB3FzS95g=;
        b=khtADB6ZKCgOTvcWuXJb/k0OjJus5uxjfbipTYQ/XMzFSDFR+/WkAaQd64myTKulnM
         pTyWlHEI/LjrtdGNmUlCIoBfMNNutMzCPHOEM8Y1n5KTnx1r4uSaGJEtygwVhANgE2CR
         MNTVDYNFx8+xLVMLkRopt5+fZB57UF5bnClUY1ekRp65e/TohNzz1VPT6fd/PEzljKQT
         wa6FeEF3KZUkPaMkqogcU9Kns0/zVpuOIY+jDGmtvKfsFlfa/NlPFt9e+b/EdXKWr0PG
         ssojWxif1FxH7IJ+3wrkxxKUbfegqh2MRVGB02aJ3gGvWe0CeBkxc6dsH1Vs5tW9fy8x
         GkCQ==
X-Forwarded-Encrypted: i=1; AL+hErEkVW/1qnyWvy3v4rf9ZqnWkMk+pGChAkXteHVrXO4XgxBd1T/HFeP3cNR5878XQr8iDxq6C+kj869dATS6Pg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGTrKp0Y6iHE9SRSXrSkr60xkz/E66ZfzuJdI7jBLZ76ZIWip7H
	Xs664q1hoGbgXOAuQ5w2JM1FSntwXJak6n4l2spGqOMEP17sCzszEkVRn5hLW62dYBVieNorOvm
	v6gE6mJsA
X-Gm-Gg: AZFdTZfSy9UjVLLXes6rXdWJtICFqlcFUt75wJ3OHVv2177UeO1g4/q92r47FO6PV8I
	A/u/1YL6stOoA7fGNMBTEAw2gITiPSHjaWn+tXBfjtt4ETuuJArR629x/fmC1qnJ1iL+bwpop3w
	uy8UbH8f1fADhEy4tUnQ0LWCY4puOQ7ZagtX29hg6GO24qZ2Rm8VXYupzb0NYP6fnCbedmsKwvt
	qSwQ0nsTj39fyA4lBCI018aWAE96mWnmEnufHdHeqk+T+1yn1YwEPDfyGjKMj+oORVkgyByz+Qc
	zyR6L7pp7kjXwd/7fGyYiX2Wp10KlDafvvYf+27HCWOJcSpKJj3kpJwhzoK3WPU0MVmf/UXiAGC
	4hi3tKu3zKUdNQc4cFCxqRu4YxMWRr1dwSc8cMAHXJtjDpRj6l4hzQFpP9NRlGxbCVrYzjKBvtl
	/YBw/rFu1jgO3f7MEDzVuAXSC1biKY8wWOFPcUiUmpt37ZI+vG30wdGbltCWYqRHnCdEhoVL05r
	yK0njpb1BxMEAh/k6/VxvsG0IZXa5aGJfbCiENWvZwdn3UhZnjkrLmZoIRJIZS7EkyLdy5wpe9a
	mnnuXxPMd2xbGRVvO6w+EULr/Na/4HomSNwII/XA7NFZ3atR7ho9RMn9dQZBYwooEAAX0SEc8li
	/aAzOVjkE3rCSgvApTHJFwL0Kswp7AlXHKASa4iMkOYEueU2KKtXV9bxOMByt28YlUwmy8X9NBZ
	Y9x0BH5iyHGcf9VZp4YTDoxDoUWY5CkFVyaQT6oRuY/2/H+7FegVX+nMsb1rlGVYyuiqx+6vJvC
	zQMq/oqIxARwIRCQPI=
X-Received: by 2002:a17:903:1d1:b0:2f1:b890:506e with SMTP id d9443c01a7336-2f567615eeemr532205ad.21.1797534735846;
        Thu, 17 Dec 2026 11:12:15 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c52b78fsm130567a91.4.2026.12.17.11.12.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:12:15 -0800 (PST)
Date: Thu, 17 Dec 2026 19:12:09 +0000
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
Subject: Re: [PATCH v2 3/4] rust_binder: return EINVAL for overflowing
 transaction sizes
Message-ID: <ayQ0CWJoo3Yl_CxI@google.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
 <20261217-binder-batch3-2-functional-v1-20261212-v2-3-3508f53cb975@gmail.com>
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
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-3-3508f53cb975@gmail.com>

On Thu, Dec 17, 2026 at 10:20:15AM +0800, Shengqiang Zeng wrote:
> copy_transaction_data() checks the sum of the aligned payload, offsets,
> scatter-gather buffers and security context before allocating a target
> buffer. An overflow currently produces ENOMEM, even though no allocation
> was attempted.

Agreed, EINVAL makes more sense for invalid size input.

Thanks,

Acked-by: Carlos Llamas <cmllamas@google.com>
