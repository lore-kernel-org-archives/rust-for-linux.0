Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907991;
	b=nCl4gHlqZU4AsBgU6izYC6l2uim1FMhfA1JwlAbE1u+KbUNhKRMYsVw7Ut1Yh2jrXX4d
	 lVRPRF3m8XxnEoBXMloYq84WeYue6n0S64Qu6DiXYKSXXUm5Xlo4RAlz/GFSKzbsfV8Ko
	 RIOPVx3xi1W6RUSSyApS5ACU6q8PFGM5Vg/dcF/JgcinRMVPZRqXxvFR/cTMHYMYvTrcd
	 m8gIMQjS8KU7tkTxa4z4LL2kbPDAmcVr0/livmCEU0iJ5whBVtz1+Hy/xbb5BvfHAWGxm
	 ebRphuJ788FNuDouxAh2h4JzL2YjPe8mTmPojFzvAuMe3orQhuJwnamkd8DDDYZMiAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907991;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=sWk9+ybZPJXok5oPaT7RDfvhXXvEQ4FSFSUEty9Qmpg=;
	b=XU6fweOqHdzWMhnfkIH/rPjC23vuSn3UWced6ZF1xRDaGho/gKe2q8aD5wsCeeOhg6gi
	 W/35mY7BsOiMUeY3amUeELYcw53+RGeoKuZTyCTH8wA9jS6PzxfvyqbSrdJj936nbS1d4
	 Q5LNBAq10QrA4hg8D3kz2KwFkel2xCkDDhUXy4/7mLlePToRh/XO8oKIxsXaOZjVFA1cb
	 Uz8gWxw1PpaPUEXD3A+Kk7UqL+JIeGGZply5wRCI7lZ0meiuGOTwonIRZ5ew9GGq+xaJB
	 w/GqzpMI44EW849nXRy+qJTsH0yMRGFZx8gsEEDX3xaXT5PUzm8fSJ6zF/dK/7kkY5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=fSqglE1b;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BNqvvgGN;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7849606A31A
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 13:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7849606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=fSqglE1b;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BNqvvgGN
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id DA01F7A0387
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 08:06:29 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Thu, 10 Dec 2026 08:06:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796907986;
	 x=1796994386; bh=sWk9+ybZPJXok5oPaT7RDfvhXXvEQ4FSFSUEty9Qmpg=; b=
	fSqglE1bKy+iQj+h3dCjOz2jAiEzSb9oZatxeVnXKU2o85DuFCMKlEhVhoPWz/vt
	01Sy3HP5Bof7apxhV07sDULbZvzL6XArLh6SDZjbPDGHQNfduY7ng5ZwZp9STMqV
	iril+n+9y83yN23DHM8yE7ctQJEPUxRrUKaoAVCVlY5LChMY+OCd90WsP3e905oT
	XUazJayp1nkYHher8jEpjesEYf6foHwm3EXHoL3FzJhRJHsG+bjXBpJHRKIKA+Q5
	Qggf7/328oRP2U+chHo00vSyKAZ3NFOLpsyAdf9Fsgk2ryzmkfGbMXOPnYsiav98
	r28Ts1wdkB/otb5CC4pnJA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796907986; x=
	1796994386; bh=sWk9+ybZPJXok5oPaT7RDfvhXXvEQ4FSFSUEty9Qmpg=; b=B
	NqvvgGN8/ulmHI+cs3CfFHLl0+tpDv0i+dP/ds+nLlBJX3owBFnim/fDe3sOG0tc
	Fj5sdpc4AqGag7j2uiKP+mFVCnaq2VvaGKQH+x5lCXTGbMV0fr7G5Q1eWCn0nbPB
	qNzejK6iOs7mw8YEz4wGC6rj+ck0H6bjdxFjQpM/GQmktfbpGtc1OXV7cxXKnU4B
	8tVW6gH+fk4jGpnRZ0O1QstSSC03SPeTr7EPMSFzWP830NFVfxRsepUhqKRYceLf
	apKcD+9yTOQLp21iQWMIuALf1yP1O+lMmHxHmPjKvP6HydO5MCj0inEchI/Y9qHM
	kq8vKp0OQO2oYenHtcW6Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796907986; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:Xsgti0XW/mfLpgEhOe81Z+wpm8SNt5105iz//xRM1ouVQKS
	Vmt35cgt7YJBBJoNJqRniPuAj0wTfupuXuoHjZQVqcEpyspI0s03t+jdADVR8apt
	vyJbE8hT0fpljIszDqqt/WKFQzZuc7YorTw5CmMrj0klw4DVfnyMw53m+1w4TmEb
	ZTsGdAsU4AxRF5qC3bbM8QhNjOZZabgNjtrRE5q2zaqNkTtATyMwz0OrPQGznKQO
	+yh4DtET/CHGvOr21YeRPyjLDi3IKHmV/CdQwlyOSVMX/dRcoyTNh3s7FjJMzIu3
	08hlPN6NXxAKxyQ1pPuuGyIitQjrFoYaFwkGNCg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:O/9lkbiXjmI1eoAvaRr/RrQdgiQ2RHJzl5EcvuCvQGE=:nEATXme+YtKDQf7HnlL7ubysCKeYCXHzs42o1+P0u9I=;
X-ME-Sender: <xms:0qMaa_cbSwoHGqawxEwNoUp6GZZ5n0GzGkyqu36OIE0NJQzkgkX-jQ>
    <xme:0qMaa_t5ioGLZCKNptAI0ubfg0L-spcaPmpqOj9lir3WuLCwodEJRb1jhvQ5nqDE1
    4xp3C1jTcTgUXPEQX-Zfq69KzXnEH53W-1hyAg9UFg894KjSR0Nd14u>
X-ME-Received: <xmr:0qMaa1cPF_WBRvoSrkhL_7ZzSqAMbN7ISqMOBNuPXsAn5t0ygBYRjISv7UiJrvbIcE5Qdl2a8rPsVemCD1k8dRWw>
X-ME-Proxy-Cause: dmFkZTFnrwTwA29YKarL9EVIZUp2Vp/WzvHzKqqo/cqfxrEcdmZNSIkRonVAOU9O3dkqOz
    hdCmVgeKjBF4ddtS78N03M0MnSCQhi2I+FQXhkGJjq2kh4IuPzTgEj3Q/w5Hvo7lFopOvB
    TK+hXASZXBJDsuBIcRSuSCeYA79jKcQp4ThDGUUN6BZgQWs/1psUf/VwWLgjEGYg1KsOfl
    hRB3sjHe/LX5HL+1Hkf9eEoRMj01Ye2eG+i9qDXg7iIG4HTj49Wc789d40z3z2/yqN2Mrh
    5qccj5CJkRCioPQGNMVfcdvftfl6UDJguL0OagMVXcol1+w4jx6VodKZZHWbYEj9iUy6Be
    P2EbXqkMmZZsHIeNuqrQ+qTKI8IwdZExUelJOkHCAARQaK1ii413KVoQflqyaC+dj/Wx1Y
    vECsoG7sAelLCPOCr7hT/S3eW0A/fAEVBPxVwIvNo/rg4zlL+xTjsADyt3wNj9KCEr2Vi1
    llKZRpG4cGvecsR/ceeKqYcoLP5s0PX0fErOogpjfQdySESy6NpIRIFaxE/qTb/RBe7o8l
    F9XJoKuYyW/FgVM4/xEqc+/7HgnLKP055KcDIJKznqd7Ar5wO2VLni1p9/ng+pMbePshtX
    atb7MwLu8TpfVHrNM3Rx4qGXtuiYP18BtiMgB9GegJySDv89i8uJIPiqsgFA
X-ME-Proxy: <xmx:0qMaazp5OsRrMs0DMQxIuGsiIvRbct-m_PnaRTHCMtt1Pa3qpUzagQ>
    <xmx:0qMaaz_9BfjOZi49OGQDuUNd3ojAMnVPaqtw_sWd7bBZfTXtgIIY4w>
    <xmx:0qMaa87EXyp5Qhenvnx1FFswhqSk0_HlxtTi1CR3cw4GvOToinScHA>
    <xmx:0qMaa1hYNx-tp4EvqcrT1s2k1Vxf5K6yLSp3RkJyKZNqsQdcGUlWMg>
    <xmx:0qMaayZXuFp2pybq7_gX2AzmObcLa3O3M-EeLsMFOcxMOeglRg0mkZWu>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 08:06:21 -0500 (EST)
Date: Thu, 10 Dec 2026 22:06:18 +0900 (JST)
Message-Id: <20261210.220618.1920756906143909074.tomo@flapping.org>
To: gary@garyguo.net
Cc: tomo@flapping.org, ojeda@kernel.org, a.hindborg@kernel.org,
 acourbot@nvidia.com, aliceryhl@google.com, ardb@kernel.org, arnd@arndb.de,
 bjorn3_gh@protonmail.com, boqun@kernel.org, chrisi.schrefl@gmail.com,
 dakr@kernel.org, daniel.almeida@collabora.com, guptarud@gmail.com,
 linux-arm-kernel@lists.infradead.org, linux@armlinux.org.uk,
 lossin@kernel.org, tamird@kernel.org, tmgross@umich.edu,
 work@onurozkan.dev, rust-for-linux@vger.kernel.org,
 fujita.tomonori@gmail.com
Subject: Re: [PATCH v1] rust: core_builtins: Implement __aeabi_uldivmod()
 for arm
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <DNH1QHQ00UKC.1O0I3H55CY059@garyguo.net>
References: <20261210115726.68522-1-tomo@flapping.org>
	<DNH1QHQ00UKC.1O0I3H55CY059@garyguo.net>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 12:20:10 +0000
"Gary Guo" <gary@garyguo.net> wrote:

>> +core::arch::global_asm!(
>> +    ".pushsection .text",
>> +    ".globl __rust__aeabi_uldivmod",
>> +    ".type __rust__aeabi_uldivmod,%function",
>> +    "__rust__aeabi_uldivmod:",
>> +    ".fnstart",
>> +    ".save {{r4, lr}}",
>> +    "push {{r4, lr}}",
>> +    ".pad #16",
>> +    // div64_u64_rem() takes the pointer to the remainder as the third
>> +    // argument. r0-r3 hold the two u64 arguments, so it is passed on the
>> +    // stack at [sp]. The remainder is stored at [sp, #8].
>> +    "sub sp, sp, #16",
>> +    "add r4, sp, #8",
>> +    "str r4, [sp]",
>> +    "bl div64_u64_rem",
>> +    "ldr r2, [sp, #8]",
>> +    "ldr r3, [sp, #12]",
>> +    "add sp, sp, #16",
>> +    "pop {{r4, pc}}",
>> +    ".fnend",
>> +    ".size __rust__aeabi_uldivmod, . - __rust__aeabi_uldivmod",
>> +    ".popsection",
>> +);
> 
> Let's use naked_asm instead of open-coding naked function definitions.

The attribute changed when naked functions were stabilized in 1.88:
`#[naked]` before 1.88 and `#[unsafe(naked)]` since then. The minimum
version is 1.85, so we need a Kconfig symbol and `cfg_attr` for the two
versions. If that is fine, I'll use a naked function in v2.

> The inline assembly itself looks good to me. `bl div64_u64_rem` could in theory
> be `bl {div_fn}` with `, div_fn = sym bindings::div64_u64_rem`, although it
> probably doesn't matter because that function is in a different codegen unit so
> LLVM doesn't need to be able to see the dependency, but it is good to have
> anyway.

Sounds good. core_builtins does not depend on the bindings crate, so
I'll declare div64_u64_rem() in an extern block and use `sym` in v2.
