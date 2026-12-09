Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824301;
	b=b8JCDW64J0Td3e7yBjAQM1R777cVw8KfFg8gibEm3RBlEayMdz6aOEzjH6dcDUvqwonf
	 +6D2lK+48GSTH6Q223aGnlCyN4dyvbwVcyYdwfcicPj2wZNhQsCtiNZgLumw1+Qdeg4OW
	 g1bX/UkxSWhWWCyH7uCMSjr9IDXDP+HjcYRrBJILfz9n8LXHYlgAtOaKf2kPexyB5WDMa
	 mQjHUU1drqpouX6657XEEIVIeEKCBfxcjlgnub/rmNPYfo1WahrLAtgcZvmIUvL4q1F22
	 G1gBEJXWCDpH7llqvTIFnws1wRSedaGkJ929pNYMmf5ehhxi2xBCNnLs7B3Yoy2TY8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824301;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9MgCZNOnUU6poXOF16JmRDLUBOpJ7RtnC8PIAEGGoF4=;
	b=hOKvmJq4j+Yr1Y7HdpNctu9hjb026HyNN1VYlTgaCfiE4NLzIg1aed8AvtUJ1Hdk2em5
	 4TCU3o+MYH5NaDXEjp6gaI6OIzSolVO3PPICWEuEBZzYs/Q29+Y9bAreC3y/qZeFsgVLS
	 +ipZx4jbSoG16urrU6MKJ7ZVL7r+DLgxi7Xz4iER1weDJa4/BhqrEDr/zQdRxXTvVBLRw
	 NiQcb00iwrQpj3qWRxgQio4I9bIKHPJNjUhYGrrvOqdHwnedXwfbM+s8OqblF08jKWFS0
	 lRzHbB60oBw8SNq++RTLKUZHPIDuBNA/Mep4l3ViOguwQxto5cMRJHaEaR0MmYWPQOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHH7X1ft;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F35606A335
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 13:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHH7X1ft
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 881261F00936;
	Wed,  9 Dec 2026 13:51:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796824300;
	bh=9MgCZNOnUU6poXOF16JmRDLUBOpJ7RtnC8PIAEGGoF4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=oHH7X1ftlMWdpmJXQs7B8494+q01eQc982WHMV51jb8LjeVdSwGOOJuXlgSyai6Xl
	 9IrGZAGkLbyymGbrtv+Li22H2+phPD7uvHdWTHkavRA4kFQHcG2NVDPhbeyA7sfZJL
	 ITk5HAj8rGqgLhtQCTYk936dmuCRfnBk/SaTpImR0ghO2Rz/KQLUSgxGGQqqXgwb5D
	 SfXYhh8CNJjGEZyGW1MprMF2//OItuAznTZQ4mM3rGKB5+QNtckYMrtSO1mOi/EGUh
	 qGmN/8vE+8L5FF6VXg5rcgcvTCohAbd8yor7Hx+LUBUkUR3XywHSBtxRYgE7JLXid4
	 L1lp8ZuA5lurg==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 181F2198004A;
	Wed,  9 Dec 2026 08:51:38 -0500 (EST)
Received: from ams-frontend-01 ([10.64.2.36])
  by ams-compute-01.internal (MEProxy); Wed, 09 Dec 2026 08:51:38 -0500
X-ME-Sender: <xms:6VwZa9769XTNlKJJGrp4qKZwGZXRQh1uZd9GQ5ROf5C9rrdZ7cEBPg>
    <xme:6VwZa1RZ_Bvm4Vz4cF4ivt_MY5boFPdWbZIti2JSUbriAj2DfuTuoGDJ2v14qBch0
    -aQXXILVS_3yjQ4gRz-_drMBVGtFZ3AmWGhbrYQ0ooLcomNquF91swE>
X-ME-Received: <xmr:6VwZa6kg6oASmPkjUy6mB5Ftrdg9CmXmq_vbcMuM3sukQkKUp742R76DH2gsowKUBt6L-A>
X-ME-Proxy-Cause: dmFkZTGsqs+h+6Q+8bsxXFNPv1tO3pxeHrSB8Czn+P5YHfYjhsX/bmkUVitH2N4O7E+yo5
    RB1oShChiMPSc1bc9+zfCZPv/d1posvqQhtzSpl/jrKL+HetON8bi+hqoP8+PQEv0bKi0t
    meA5h3wPtEnSXDoGrtj4Ed8QAK5iEiy6jhACGtcOsR6/SRmYZsDsB9OM0ZoVIFOAb9kCz4
    ZgJBFz+ZCfZgkb6dgqcVlcaJUjJajQP7x/2AbB6OM4uabK1N4zoogHHj1jlgIeGDavtT+1
    KkQ2F3B4eQDB8jORUD5MPP8pYShHDkQAYNcg//WzyHU7LXDx0K2u+CkEpQRqOsWFQO6dHI
    97Ap9hoq4gZmDL3nUFs4stiIyYZwWTfP/rc6oTRMHvayozl5jqxKtpDjtH9/hbZGsJY29u
    CnVFnQmcLoF2kMrcPzFOdybBurOhw3V3/u3GYDdHX4a7iryGCSVSCkD7/2s/U6cnqg9an/
    a1pFpMmlZj9n5bN7d8qVRVASfrMwvxrLbkdkutNum3ATQA+cH1xBBSxricchJ4a+8o50JW
    eftv4LgGOnstK8XDBv1AX6PHDYYUHRYGvY7jD7urT4ghQesmjEPf8MvW+CpElC1t2heNUJ
    jqer7rk6dIDZSiyT1djuEG5kjSeYfQiTYcY3rFMCAI2qxj66NjQbIO2Xh2Yw
X-ME-Proxy: <xmx:6lwZaxTiOgKu5pKKtgnnPZSlNbCa5McmyFbE2vRhgjzm34PBHqxmyA>
    <xmx:6lwZa5s_yzCn87_9fIuzRxnNKC-S6FQaowitUPOutX0l1e2gMgIG_Q>
    <xmx:6lwZay7KPaKZxA_oTBvldLLJb2ZeXBC7JLGXsZz3ZgLImfM7uaUiqQ>
    <xmx:6lwZa8jZPz8Vt68r83oBUqKwKcYvoALWwEZ0KS9xOaphbmsSZripBw>
    <xmx:6lwZa8k5y9ZulWhTmwQTVRnWjyrkW0xPJtSL5NxjSF21jxpq2XA2TXo5>
Feedback-ID: i78584a88:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 08:51:35 -0500 (EST)
Message-ID: <a26be5ed-61ef-41ee-aab4-b789b8ceacaf@kernel.org>
Date: Wed, 9 Dec 2026 14:51:34 +0100
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] rust: const_eval: add `#[const_only]` attribute
To: Gary Guo <gary@garyguo.net>
Cc: Eliot Courtney <ecourtney@nvidia.com>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
References: <20261203-cv-v3-0-bf8bfa2593cf@garyguo.net>
From: Danilo Krummrich <dakr@kernel.org>
Content-Language: en-US
In-Reply-To: <20261203-cv-v3-0-bf8bfa2593cf@garyguo.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 7:24 PM, Gary Guo wrote:
> We have a lot of helper const functions which are intended to be used
> during const evaluation only and runtime calls should not be generated. Add
> a macro to denote this explicitly.
> 
> This is similar to C++'s consteval keyword; however, I did not use
> `consteval` as the name of the attribute as it fails to capture that
> annotated functions *must only* be used in const evaluation. My preferred
> name for this attribute is actually `#[const_eval_only]` but after sampling
> people's opinion on the attribute, it was settled that `#[const_only]` is
> the name that most people are okay with.
> 
> I refactored build_error.rs to const_eval_select.rs to make it generic
> enough for any functions that we prefer different behaviour between const
> eval and runtime. The rust/Makefile changes are generated by Gemini 4 Neon
> and I have validated it.
> 
> Signed-off-by: Gary Guo <gary@garyguo.net>
That's great!

Acked-by: Danilo Krummrich <dakr@kernel.org>
