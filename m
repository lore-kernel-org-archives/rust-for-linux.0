Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938489;
	b=12wa2sY2fFoGRs4m+v+vS0fXRp+B+lzt+hNOmqoCmu9bN5LLaC7pf3cbKW6UNIR3YqG+
	 nOOLyK8ip58CCF8oRgmjzWLvZ4JjptNmpW3t/aY5sxZJmTn/Yw1uPhMRBe1PNXPX+dvcg
	 eoQU5IfoXp7yp3dSW6suw9qCSLrOaX07j5+3obOd2VDs4hvhFmHgcLpmvsKbcXil6QAQf
	 AsQml5Di6EuFe8qJZO6vHX04SvCgt6ziimTjtHckm//YQhWwW3sgVe53tcYMTlngp+Ezo
	 bqPEYD6c8CpRtDe9j12ug/SXEW3n2UpEK5akLjdFOhiPI+PagvI92jL8HAhaerwbwow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=G+XUdA+1lzdns03XZ2y3m76IFinvjGPeEcl6FTnxLLU=;
	b=ep1FqMJPtIoZBGIM4w6X84sXcCq0yx+bJb1BWKNWE+JLYZwqz/2LZzIiY+X+ddQC/3Db
	 po7I+hIkfFoyKDZ2gzvIPXxvzi/jcuLNZ4lj4BchdyPkUYOhg511orgrDyiK1ZVUYlt6V
	 KJOccDDLW5XGnveFD/9ctfpI6Z9AGZBmjdgRq40ID0pX8qXYNQpvbpfFRPR2HBmoC14UJ
	 z17btgzNCv3EAg64qx3/hTZlKyHctc1YeGqheasXvrem29H4aiwsnPqAHv7aHmdjV7pM/
	 5cQqv3Q0iEYgXEVl+8SVUR6FXx3xA9g9mMZ97xsQxSfIWw1CqQoKTQJOORYFDWobXKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BD4yMBYQ;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB19606A325
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 21:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCB19606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BD4yMBYQ
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f146d5607aso18065ad.0
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 13:34:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796938488; x=1797543288; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G+XUdA+1lzdns03XZ2y3m76IFinvjGPeEcl6FTnxLLU=;
        b=BD4yMBYQ+8XlzeVoFHAY3odRdNyhS5SRZV87DlvccafZ6Y5WNBh5JKhbhfR3MYoon4
         bK2H6irXZ+uYmKDmd3vFR/bUi5b2CIu+sBqM5/G6UbwUc9UctY0BJvCK1/TC/Cz71b3m
         eiGpQZK6LWKQVyAF4HG14GaDVu+67/tRzRCeC9oub95m8ZFBIqSktJj4sL753LOmpt9r
         itxZRyu/MAPn4sUs/G7XGnD1tzV/+GiCStRyIQUSfrlUeCJupvoRZKT9S0FJJjUnuhXc
         I5I1pfSawP7EsqdAYa6++pLZWL1MIrsM18c4Q/UfVmM1VqPtCbuh8ZEhgqgzraxwCpbk
         ULrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938488; x=1797543288;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G+XUdA+1lzdns03XZ2y3m76IFinvjGPeEcl6FTnxLLU=;
        b=NJwxqCSsTpTwvTwK2+xQVdwIJmVMByRnQB7uRtfIj1y0rnKrqZwhkLLtyp4o+j65u3
         0jHzwygxA2tYkVJHNwqsvU04lkzJR6kl5GjL1VbySRvYF8gbz8S/vJE+L14Q7T2sHaHd
         Z4AgPcNPBkLvds+5/kCjdEyoKFTpK8xENC/5h6VSPlyi2Xzcvh0b+VJNh0BavgxwMR9O
         abQK/264PSN1SG/aOq5ikuMGGHauQCO/lmLdisUZjF5euJXax2dUZ9j2mnUzzpL/ciXs
         iDLddR5iaSI+W86JoEk6VmakG7wnPw63ecwTxvEEK/HTPvF6LQ8E7rBMWnBDWN28H8+2
         GH5g==
X-Forwarded-Encrypted: i=1; AL+hErGFtcGUwwcOwOzqZARqTeUtQbIR5dW2qEc18WKxMguRpsy45RKWyinqJMUbbtT5uBHXaXr7b8FDo6i0LojxUw==@vger.kernel.org
X-Gm-Message-State: AB4q+uESFIQX9L/pVgm49jmA3IrdRX1yjg6m4ki+4BLUI6WtCJAlOmYX
	gFY5bjJJdSFFiVXB7EDQLYgb6AzWgoBd7ynIMAIWxdBUjp7ihFs3HKH5MoixO92gRw==
X-Gm-Gg: AZFdTZc167V4a/ciWEz4DaGV0AQakt6rGIkmqQRMdoy9Vb6t4SxPtIDIwP8blQ40/iM
	wDpO8s9gcNluU0Otqyq0yskHqvZwqfmoOC04mxl8WU2UEUgclxg2/yMPY29oGdS1hpttyCFmwP+
	PiEJguyoFZOW69NwdOpAoVUp8SC9GvKEtfcMyvNJG1ZzE+V56pDhPsMVNU8fVCoMSJM06p6+zOW
	r2Tsd4MRiz+VhfWGvn6MbUO+LV1j97kEa5+yh4TgZnEcPOlhs22vVF8OKIQlf0oPXGHntPbUttU
	sV6LetW1shCJE8zNLrJOxEmNgiMBQf5mar6vaqyZi8qSE6dAXCzjPVqjFPCMiQyAoUHEjYGkANs
	xMAHsJFZWiq7cw/2FXHvL1UzFqJyGHe2z5JUvExsgJqqxX/JlUXduXVddbENrhhg/TYJNskgm9R
	kqA7/M/odHSJAnMN1EGzkqe1LZTEMaiCfee541pBjmUGgWNWSixvjLkRTV86zA0rE3eoqDfIwb6
	RsEgrPfjgyB+xqIcV0nVWL3YraI1vSzZkow0n/tRoQ+q2awyNyuhO9yao+gLzSgbwyTXiziPOmJ
	YO0WYTE8FihFZV7FHLjw9Ow0CGwpoc+JcfES2esin+Dma7Tr2TRLOyOpONqCy6XdeNZOXuTT7WI
	mK8hELV0uDBkjVpLnked1RedJx/vltzzWQjd6yRCh9rHGcJO7Sh7Vi4qyQAtI8BQHcuO69uCzTX
	LB+a/lDXGdSJSzWNFURIc9WLzCUKbzLbJB0VqpxhhLlZq6CdbCBsyOdXXyl4ihftdL9WWWvVwcE
	G/LOR8R23skKyXhbQJHFQ49wXB/kgE2Qe9zl0g=
X-Received: by 2002:a17:903:2443:b0:2f2:1120:ffbf with SMTP id d9443c01a7336-2f47ce3deefmr854915ad.2.1796938487822;
        Thu, 10 Dec 2026 13:34:47 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc207f8asm323043a91.11.2026.12.10.13.34.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:34:47 -0800 (PST)
Date: Thu, 10 Dec 2026 21:34:43 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	FUJITA Tomonori <tomo@flapping.org>,
	Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] rust_binder: check VMA bounds before calling
 zap_vma_range()
Message-ID: <axsa8zKq1Ic_uGUm@google.com>
References: <20261201-binder-vma-lookup-v1-1-5e8b1150975b@google.com>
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
In-Reply-To: <20261201-binder-vma-lookup-v1-1-5e8b1150975b@google.com>

On Tue, Dec 01, 2026 at 10:19:27AM +0000, Alice Ryhl wrote:
> If userspace partially unmaps the tail of a binder VMA, the shrinker
> still finds the shortened VMA at `vma_addr` and passes an out-of-bounds
> `user_page_addr` to zap_vma_range().
> 
> Currently this out-of-bounds operation leads to zap_vma_range() printing
> a warning and doing nothing. However, this warning has a TODO to replace
> it with a WARN_ONCE(), which must not be reachable from userspace.
> Another patch series has been posted [1] to fix this TODO, thus, check
> that the page falls within the vma before calling zap_vma_range().
> 
> Note that Binder doesn't really support remapping or punching holes in
> its VMA, so we accept that pages in the VMA aren't reachable for removal
> by the shrinker when this occurs. But we must still ensure that it
> cannot be used to trigger a WARN_ON() or other bad behavior.
> 
> Reported-by: FUJITA Tomonori <tomo@flapping.org>
> Closes: https://lore.kernel.org/r/20261201.110643.1613182710699989646.tomo@flapping.org
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/rust-for-linux/20261130230914.739923-1-tomo@flapping.org/ [1]
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> ---

LGTM,

Acked-by: Carlos Llamas <cmllamas@google.com>
