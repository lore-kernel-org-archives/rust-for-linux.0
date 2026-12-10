Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910190;
	b=aYttWWlEKuvoY14i6nIUBexPG0gQnf9VCQ0/Fb5oxN3hdz0kzNaPV9NZW4zRyvawEnK6
	 1BWoWQwnk/QgjGz+gDBKRkpW4g4MCiqPxI/pAFnrryQ+je6GCS/esfjFvYVWdbx/wTCMY
	 0nCp4qT7rgkqva4FtkFC2a+KHhQYsTFis7vQfFWWvoyVS9ek5WMDvU+Bbm4Va1oyPWXe4
	 FzElVscSSNS6gpfVzvJn8bAko22W/9JkEO+WUquMPs5s1ezH55KNt+FMb5rf0Qje5W+Zg
	 GJcZUzo44xmm5VJrcfndFibft8gEN0UxZ9RqCp9lS2/cgJmLp7ZW63lU13F/ACwnKTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910190;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=2rJpsb5cUue/r96NTonTGH3upC4IyPFAMhorYWwrMq8=;
	b=Bmz/zDVl1TYxA7aw3As2T+Ca/waEOBixK+n0GUhbcGkZx6+HHSZvr7ArPvWBdaSQHh+M
	 A5LeTyXFi/Nc7yOB/d59GNEBCZBaUd8JdSjq5/Nco13IDLZ83Pc5aaepdrQA2AIXoxiPv
	 Bakel/UGcnj+tUSLnLn7zZ/Ri41+6/4bsqXmv/uWGwBDK/4BPo0lqbRtLO1HPsBQ/eOhI
	 qtgoBH/CFdtucacfl+WEjIlpo8h98ElsUDtHs3Pvpp82srbno7ec+A+O2BTb+mxpcUzTr
	 kpHbUuCFavCnwGZFscaysI+GIpj9+Bic5C7qHjeZHdZZ/00jYtBSxU9kOdjP6U9iafA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=Gy4g3XJr;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KVFmQmqu;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF691606A31A
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 13:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF691606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=Gy4g3XJr;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KVFmQmqu
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id DCD5D1D0023B
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 08:43:08 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Thu, 10 Dec 2026 08:43:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796910185;
	 x=1796996585; bh=2rJpsb5cUue/r96NTonTGH3upC4IyPFAMhorYWwrMq8=; b=
	Gy4g3XJritxfiz7av5Bvpp1xCmrY73aATVs/KL5LE7s/wuPzd0D3DR4wNxFLj5r7
	ViWWaHtpzJohToWSWbphsgEJgWgDouFja645V2FCOLRQ8xsiLqgu0qUDYqp8GlfN
	3RfroFTXEHw/CnK3ZZ2X7vcEI1pKHRM0ZHFwZXZ0i+Qac/a2lp8FuXHl3ynsc/vu
	m9iEelnusyK4ZpOHtYZusd1syNRQFLIiGz/3sJ5+Ic2JyP4XFvstb9c3+h9K0bR2
	3XFiphnBEkZpPpBYoxk6v1d6bOtnCbq9Zzyd6Ix263186KpiqyI6hSOdOJJyiQEM
	g3l+OcpScaQ/GB7A5/Dc2w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796910185; x=
	1796996585; bh=2rJpsb5cUue/r96NTonTGH3upC4IyPFAMhorYWwrMq8=; b=K
	VFmQmquz0MZHKl7L7sugL1/1HWWe+eocOBOSUS1itvjNC331XdSpfRe5ar1TTigU
	5EbcWd1W4ZYp6jrz8Ad7ZOH+N4eV7dyVkeC8YM5PBBAxWOdAqossvwGfbhuTQQnJ
	LsYda8zk1WkjMBRVmZCS1CAFq1TPIkgtscBWp/cNN+KGp9XQaKzVaoAVt7WQ/TGO
	+DhdN6WfOu1fp83to9u+QbqK2xDD3Y0SAAmhYosWa+myZmseYbljtK2ubamdCYd/
	lrgCB/5G/+VKBXPZYw5bjeVIjbcEnmEzLFS82wFLwxClGVKgI2D3/nC4fPKJPnjw
	sCzQ+BsFZyWI9nWjdA4Gw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796910185; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:ZZsjOLeycUxqBZ+oYvhQfOTlcFO/YrHU1k1QJj0oP7Wkmle
	aS1UV4OFcdDyrq012qnbYLlZ5VJ+jcLVdpBF2KmbvJHfrMIw94wRTGPdxsCpGxM2
	umAhVwIQcYyDodX0vNlos42wNqwA0+4TsWkPCqsv+v2tyxiqQEKedQjGMAkdbBw6
	wsHdsD19KN921wC/hWchAX1iG616a0776o5diS/KI9EGPZD5UIEzGJgd37VBl1nw
	l5fkmsnvUz/zwrIe5bOFDBMt/JNT4T4o4fLaWBUYLL+n3rytekgFKpRE1oYOFxnf
	J4f9hEDKYPRd8Vd5s7HKvQVoNABZ3lCMaOJSdPg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:d2zPOTfLfRofja8AnjWvmkyNKilIMIxnaUUomcwpXqQ=:onby9umBtO4O0oRH6ssrbjC5emoOAFiZ4ejmloEHSaM=;
X-ME-Sender: <xms:aawaaxKJbR3la8oo6FeIV2atnYEzSUDYSuW3glQCFZjtXRs8yRa2OQ>
    <xme:aawaa3owHZQT3CstFxg3nOASLekpm8bL1Hf1ptr8eaAyMr-rC5SL4zGqdepQvE9y6
    WIBNr_jOqayiQHIwQaKRf4XrH58qyDy7-N087hNyxUgbicQbhwofhvf>
X-ME-Received: <xmr:aawaa2rdmAzHKyfropMfEjh8acKeiiFOEQUp_CLu34PQP5WPmjdfSPAbtK0NM9f67zr_-T7E5IXfCPcOvUnEJvCo>
X-ME-Proxy-Cause: dmFkZTG1sQKEzADpX8d7693RS7X5UkYUhUlrepSIwUiZ3GWfUbnEJFy0ZP4a6HmPq/8vFR
    /LgrVx/GIkvWuymLQisWf4YO1unNK7mhV50AE6WVsWk5uVyVVSOK2DDmqjg9yn/uU3nico
    v7jMMm7ipiH6Z7YAW4mPILtBxJHqSu4eCFbqxKdTf0X6NSw1KBDjtw+EnySPTKeutFV6bD
    ACX8DI1XGnZLf6dyrWx6btdhVu/Hz62DG+M17JUGoWxUTGCjBtGwdJJosPrHgoyAxWgJ9m
    KRbRmPCschSRgw6CzH2HPObz0PeACgFrXLYBGxz2RFmuq05BbQwh8gnsa6VG6k1PEHmbDR
    /oDOhSJSAisBRP6eCXTIBy2aAGTCF1hUcwFkTeJJ+enDeP3kbZpTbgf8QgGz8mDW8KmS9u
    anYhRsFMTt/cGnj9PsgJ9o6aeBGip9d2AkGtAH5CKrOaEJYr5Ql9PqazFAmvMGQP0S6SIX
    n2cFOGXIfK7xamUwvqemAD1b1aB3VgO9+O0Cf+xBR0o1Gby9WfXAH281ri8pAaqTKsi/nZ
    JIYBBDQnTW3Lw+6TPizbkEmYyrIZTDzWdw7UM0lpPdoQhpi0ANk9WIp7Ouyqb98mKP171F
    s/7fuNwKVZhXnkk50lubqlwFDDOWnK52utc9BI5VUBreZjbJM4qaF+shnNQw
X-ME-Proxy: <xmx:aawaa1FJKNkzG_so1U1aISkpebzm3ZW7wkvqlj6X7ouoTqaXM_mFyA>
    <xmx:aawaawpBcFGW8U5PqdGpigTIQ2jnDKw1mtZC9IpY_XRL1fqdkYXzsQ>
    <xmx:aawaaz0Eqz5VcEN9auCAJ3tk9Co8AyQFjLRT7KVWe6SwzGvcBn6BTQ>
    <xmx:aawaa5sUkxoGYq6ygKGF1Qz53P_X-jPVQk2_HCmqrbEEl_zJ8IEEzA>
    <xmx:aawaa4FDdRaxJr9avK-yRd9Goll36csH3Liq4sQJ10F-ZmpKBhJLikwK>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 08:42:59 -0500 (EST)
Date: Thu, 10 Dec 2026 22:42:55 +0900 (JST)
Message-Id: <20261210.224255.1217075393052982178.tomo@flapping.org>
To: arnd@arndb.de
Cc: tomo@flapping.org, ojeda@kernel.org, a.hindborg@kernel.org,
 acourbot@nvidia.com, aliceryhl@google.com, ardb@kernel.org,
 bjorn3_gh@protonmail.com, boqun@kernel.org, chrisi.schrefl@gmail.com,
 dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net,
 guptarud@gmail.com, linux-arm-kernel@lists.infradead.org,
 linux@armlinux.org.uk, lossin@kernel.org, tamird@kernel.org,
 tmgross@umich.edu, work@onurozkan.dev, rust-for-linux@vger.kernel.org,
 fujita.tomonori@gmail.com
Subject: Re: [PATCH v1] rust: core_builtins: Implement __aeabi_uldivmod()
 for arm
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <d43072cb-f9ef-4960-a351-cee7fabcdbf3@app.fastmail.com>
References: <20261210115726.68522-1-tomo@flapping.org>
	<d43072cb-f9ef-4960-a351-cee7fabcdbf3@app.fastmail.com>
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

On Thu, 10 Dec 2026 13:25:30 +0100
"Arnd Bergmann" <arnd@arndb.de> wrote:

>> Implement __rust__aeabi_uldivmod() with div64_u64_rem(). Only calls
>> from core are redirected, so u64 division in kernel code still fails to
>> link, as in C. The ARM run-time ABI returns the quotient in {r0, r1}
>> and the remainder in {r2, r3}. A normal Rust function cannot return
>> values this way, so the function is written in assembly.
> 
> Makes sense, the panic does seem like a bad idea.
> 
> What about the other functions that are listed the same way
> for f32/f64/i128/u128 types, won't those still have the same
> problem? While we generally discourage using those in the
> kernel, there are some instances in C code, and they may be passed
> into printk().

I checked core.o on several architectures. Besides u64 division, core
only calls the 128-bit division stubs (__udivti3 and __umodti3), to
print a u128 with `{:e}`. If we allow 128-bit values in Rust code, we
might need to implement them too.

>> Add a KUnit test that formats u64 values on ARM.
>>
>> PPC32 has the same problem with __udivdi3() when the kernel is built
>> with CONFIG_CC_OPTIMIZE_FOR_SIZE. It is not fixed here.
> 
> I would expect the problem to be the same for any 32-bit target
> and any optimization level, not just arm32 and ppc32.

Right. The 32-bit architectures that support Rust are arm32 and ppc32
currently. This patch fixes arm32, and I'll fix ppc32 separately. I'll
also update the commit message in v2.

>> +    // On 32-bit ARM, `core` formats `u64` with `__aeabi_uldivmod()`, which is
>> +    // implemented in `rust/core_builtins.rs`.
>> +    #[cfg(CONFIG_ARM)]
>> +    #[test]
>> +    fn test_u64_formatting() -> core::result::Result<(), crate::error::Error> {
>> +        let cstr = CString::try_from_fmt(fmt!("{}", u64::MAX))?;
>> +        assert_eq!(cstr.to_str()?, "18446744073709551615");
>> +
>> +        Ok(())
>> +    }
>>  }
> 
> How about making this one !CONFIG_64BIT instead of CONFIG_ARM?

I'll change it to !CONFIG_64BIT when I fix ppc32. For now, the test
would fail on ppc32.
