Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034688;
	b=ZNylYheNAjpZ8zzr3tsNL++anIwMsJTkC8eiVEF1gcziNfqdbVkzrCUXkMKe/VpyOcbC
	 725Z1U9bmeYiy8duaiSGNKN9fO87SyoMWbtGCLTJQFCjbYm4IAnysnTsGusnZidRjOevj
	 RFfLE2LAOwiPNHWojOtoWI2h+QwFP1DKVHgG9bxdRro83ET/UbyCf5z+fgrmqwduDqgN2
	 pfVFcdFVJLkCInVhHd36fswxhwGGWSLgoB6qsb8fiUVEQwR6shh2sDiNTESQc8rWzSCbM
	 43QhHMYEKWxtabz+Ixp/FmBJTmC50EJ6OjRCOftIv2yjpfJInUp6iwsX12H81lVPC2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034688;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=WbepktAiIzuHsjdmUXcVEhB/+IPHnUv66kjKvvUL/8c=;
	b=MqzvVYbIn/+R/a6TRu7UBKlQI+4IXetchnHLkAcgCR0BfjUnp9IBexu9et+x8xlVsxCE
	 vFFjWsjUYs97aTagFyuc0VyOHCURvEXl/k4jTw0WW03AjUSvD8u98FbZndGChUI1EhwUU
	 myZy9p9bNUm+C3LQix10CFr1uhKpVzJ9SYqFlmbGlrmd1LR617Hse2/KCJMV4j5pEjdeJ
	 rgZMe+pJgP64NE6UepUI/m0Ub+1c9MI0dRiiIcEubdwWTfj9blLlnSuV0CCMue+BsSvwp
	 0yZZt75wLKx+KZVw9jltiWTqE9QkWqURcYWrExCyKqTb83XJmWJ+yJlect8nD6BNoAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ei6toh70;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A534606A325
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 10:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ei6toh70
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61BF41F000C1;
	Mon, 30 Nov 2026 10:31:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796034687;
	bh=WbepktAiIzuHsjdmUXcVEhB/+IPHnUv66kjKvvUL/8c=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Ei6toh70ZmY3EfUOXuXcS7xusaKCkemFQa+WOemRYbfCTUfPN0JtiOkjEFe02Rvkg
	 tKdl7SX9gBgiH4ElzN0OxKad5fI0u6UuZOSZEYzGRgVbdigL8I2RqDqSIE6JvN6asb
	 4EPiTkbS5XLqqPND8jbB/CuHNqPB+nXbumqOvIGdrVCpoVzVppOCnPEORPiCkUEj9/
	 Niqy3WnOUXfA7YcqyxDCWqpaepx1K13g6LkqxNcxFPPjD3Oau3NCpL0aMaUTW+L53g
	 PR95R5GS5x8JhwnCjehtkVbOGFqHe+C31Gr4TsoV4SkVWIGyCoh7uRQnfXdsQ/mT77
	 aYwrOB4xwwd3Q==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: FUJITA Tomonori <tomo@flapping.org>
Cc: ojeda@kernel.org, tomo@flapping.org, acourbot@nvidia.com,
 aliceryhl@google.com, anna-maria@linutronix.de, bjorn3_gh@protonmail.com,
 boqun@kernel.org, dakr@kernel.org, daniel.almeida@collabora.com,
 frederic@kernel.org, gary@garyguo.net, jstultz@google.com,
 lossin@kernel.org, lyude@redhat.com, sboyd@kernel.org, tamird@kernel.org,
 tglx@kernel.org, tmgross@umich.edu, work@onurozkan.dev,
 rust-for-linux@vger.kernel.org, fujita.tomonori@gmail.com
Subject: Re: [PATCH v1] rust: time: add #[track_caller] to Delta division
 and remainder
In-Reply-To: <20261130.190518.1422116437979434220.tomo@flapping.org>
References: <20261118230708.2599659-1-tomo@flapping.org>
 <179570237815.3865922.5425805498685614983.b4-ty@b4>
 <9osCPwOdoUm6cQgfo3I1m2M0FXGaAzJyl_uWnJbfaLBQXwIsXDb-GJ7n89LCKKRKnR2j5xHC2tuqyePglCFcAw==@protonmail.internalid>
 <20261130.190518.1422116437979434220.tomo@flapping.org>
Date: Mon, 30 Nov 2026 11:31:16 +0100
Message-ID: <87cxrmtxu3.fsf@t14s.mail-host-address-is-not-set>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

"FUJITA Tomonori" <tomo@flapping.org> writes:

> On Thu, 26 Nov 2026 15:12:58 +0100
> Andreas Hindborg <a.hindborg@kernel.org> wrote:
>
>> On Thu, 19 Nov 2026 08:07:08 +0900, FUJITA Tomonori wrote:
>>> Delta's div() and rem_nanos() panic if the divisor is zero, or if
>>> i64::MIN is divided by -1. In these cases the caller passed a wrong
>>> value, but the panic message shows a line in time.rs.
>>>
>>> Add #[track_caller] so that the panic message shows the caller's
>>> location instead.
>>>
>>> [...]
>>
>> Applied, thanks!
>>
>> [1/1] rust: time: add #[track_caller] to Delta division and remainder
>>       commit: 6d614de4288dd9738557b5bbc5be90851bf27701
>
> Thanks! I can't find commit 6d614de4288d in timekeeping-next yet. The
> head is still 091dbd126927 ("rust: time: add KUnit tests for Delta
> boundaries"). Maybe it was not pushed?

It is up as of now.

Best regards,
Andreas Hindborg


