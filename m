Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032485;
	b=uYNJmUAg1cfTErEnBf1Ei46NUNuuGXiCI9/A3sp4hmULogKlA8KRCE0apvuJAg7LXPnA
	 F3primW60+m9eOZaIZMbDqfN5gLN/2MWd2N76rXBU4vvxLOsiiI1PpHekNp8X736aBMBT
	 90Gnbbs2bG5VnjwMzFP4bOI8LyXX0EdbyOgMZVzyeahNCJY+RyGM4UcPqZu2MXH8crET6
	 2D8mSFhOHAbl4Qu5sLOhgXjpMsiydYWIGFooUBC/AZcH8S+4CRp8DZIHlSK/5TwErUof4
	 Q7e+g05RoTU1p/6T5tyVE+/nyz4uwjoFDc/THlFLCxJ127wRMaKICjoOVmDupbrg3mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032485;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=O++eZWEyl55hVtukhr7cN8jewqbmbB92S3hYbp3rScU=;
	b=LsYYDnq19VHtlTmI0lUEBklWfp3uNdlLZ7qjA84s0r8YRvezrkL1qF1Navbo/pdq4B2D
	 LG66FCnV62bZGvvbjia93E2Lwe4EdrnF3O43Z7L8EaWZffH6fgtottVLFVVnsS5LzuL2O
	 gxTMBk/O5Y2SoYtVAF6g5jWbEUBGu21XZdv9pAf8YnhHUyMWxqBg/rENZJV2l8UB9Yahd
	 4obTZPA2kZshcr03VmU74/ZA5cqDjM9tlR2FRsqhwf4hRDtZ+igD3NTkXmyeodb82+rlu
	 sS104F+lE4HkaBNXNlPpmmEylZbWwd61dPyf6BM5389n0/NvRs24tSZRQWwkUVgEZOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=O5uP7vEa;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=zm5xhbDv;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A21C3606A33F
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 09:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A21C3606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=O5uP7vEa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=zm5xhbDv
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 261DA1D00517
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 04:54:44 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Mon, 30 Nov 2026 04:54:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796032480;
	 x=1796118880; bh=O++eZWEyl55hVtukhr7cN8jewqbmbB92S3hYbp3rScU=; b=
	O5uP7vEawn6wuDgXEAZZD5nP9Zzim7qVzf7SX26bZFway/dZDgxOB92J4KhJpfqx
	qkCj9sxFdQY18ve4YoOvkGVvmbZxE+qsA7ugdkMEDnqDM6n1kWa4xLGmyidWBmdl
	caSYpCNiXWqwGZpE0oAuOz8QaFE4TIEmJOHtlnwe631p8NFj1aX1QaoWC+clLKAa
	6IbxIL++1uhlNqhTNyf37fi8gJZ4Dy/VsOtDe89UyPyhDU8mVmCZdpvNDAMS+8So
	C7Rw0oaUQoTrE/ZNg3IA9D3ju2mIoc6Q8zHEX59upEdONNm7IB4CiEj7lTqjHvx1
	OBasNnShvMq3LmHyG2zW9A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796032480; x=
	1796118880; bh=O++eZWEyl55hVtukhr7cN8jewqbmbB92S3hYbp3rScU=; b=z
	m5xhbDv0pFNnReW0cM5IhfsjgYW8yRzHA1qnJ4eMWEpYwAKB3cbrgSl9LN0RW8Ku
	auGzwO1jTT5K7XicIUE/jcPWztNKEKnjQAX4IgpEMtOoi7tJpiPCSYa8IMbSCjTi
	KfcZfiWyTNR3K1UgpndlR6TCmxKwHXXcYtXv2IsLLmBBuoCSMQIndOJ/HBK5I1A5
	Qg5Gqe9B04JOJz2Ta5PJlOLhhOqTwmuB2OWj8OZVHoK7xP0If8EXMq45IboTZ17g
	nenBSqKTAi5MNgyFl+39DMRXVNByJx4g+jZ/btpD3O6ZoLW5xpUV8+fQcp1eZyS+
	aASShhoxi9/TMiz9MUi7w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796032480; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:dAhUlXmoN1vlzct3BMg7f+pcJIPn9/ex1+sUjQKoXQVqPWd
	OmahMM2bMv8gLh/841w2oouYoYNIQoT8pvJf5+Y8XK3qESUxJZaaBmjHhyxWSDU+
	UhkdNlISLJs2XXZcwl4orfe4Urm0xbe8kZPPT8BWNfMCeyJMZpVU+LaAy0eUCHE5
	qJ2G5U5j2RdBpB5a2KEz2EjngDVVUOOWv74rqqjmESq5HfDDUZByUgNyRnsFFUjV
	2aRvXsW/V581a0FVR9vsR3uyDmGVgQJjjs3LzKk0cbd7u5SXxmP5ncMfj1UIelcf
	x3kunKuw5od3SQMF4Nf7yTxSqBE0EQ87iCsM4qQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:APbrbJ6bZcF+Xe/INFqEzcV7KT58VgYPe6f/yWSzIdY=:2q1kZdMDmY9U7Szg/X0zuay7zQYCbKYHkqZUDemosQ0=;
X-ME-Sender: <xms:30cNa6it33AistvMoRz00T9Mw2VNk6TaB01LFR_Rd-vYVfa-xpgDkQ>
    <xme:30cNa65fBO0UO6Uk6oRxSYtu_uz-gslYvEwkjpldPJBWI3OJVu36PFclkTlPC9z3r
    -_cpGcQtXs4PAAI9VUzJBkQqhCJqbRRzGOo8fzvEbSUdZxSCuSklQ>
X-ME-Received: <xmr:30cNa_YXE0jcEa4uaZN95xS6q-PWDQRFw5um7LVXPY-e0LLM7LCWXQzkUx5OvF40D81pG0uOAOzKGWsdKa4xEmyQ>
X-ME-Proxy-Cause: dmFkZTFrwrC4R33m+aIrfsTlVTXwGrgrzmTLT3RRVyCLVAkLml5JLcb/RddviBNAxNuEuL
    fD28bKdOU8DJgJg8oVk6GtKkHvjR0fqqaEFMeIRay4w27EaVxHAK3zkrTsEVhXM1lxx7I/
    kt58qYWVn63cyQunmYxelbmXjKUFK+GhMLW0oxLDsdwwtx9rEFfx1CkJv32DvOiwT2cUw3
    LXbGxE1srbtxO3VX4uD4ZSgwQJq9yIplGKmGnveZCXIKJ9CoH6l45LKLNzujXaNjPHoAHx
    f91SRygM7BPoeqMzMfZASVP32uKA7OM7cpMEfGfr4FitD4XlwCiqIjjkSuXbRbkH7BCeDO
    o24yxUmgrmdKk4+f17YgjFejg6Y4QrZvjvdnlTQ3uwX2tIPwLAxgqbdxyoOEis9GWPczIU
    2sgEaskv5ohmE+Nb5NPDrA5jnWk+KatMLPMvOKenPh6hMN1cwqN4j/3CftjWBUJWKe4iCs
    jbkfAO8Yth/6AHSaVLANbLSIlKqne47IADBF5IudG8TIwuLsK4dnY0ZP54FtiAWOjcEWLf
    UkwAUMAlB+24tBFhcjOfbrmvSOvlAYTIb3x2vej4XzLQSEsdirPBZ7KsGz8tNXNx9FZZ5S
    5paOWzs4mIyGjQeLunIO47bmKa+DJUGf2Kfqh6wo7Hn6dVMHdT3yleeNi+Fw
X-ME-Proxy: <xmx:30cNa_fuICpyOifWrJMqXJ8KIzlN4adiEZOcAOSq5qTD6xChKvA3Ng>
    <xmx:30cNa05-8zrtoWd4b5LNN6CQmsCVOKYZaaQLd6h3FT9v-wZhCt4NUQ>
    <xmx:30cNazUh6UOGYny9OKti6ILoe5NODgVd1GFr2p6SYQYy2-LBBH5wLA>
    <xmx:30cNazZ9RQ9tWSCELSTBHW5nI6iESRsKz7W3r1Pi-GIesFSvltGBCQ>
    <xmx:4EcNa8iKAiQIXv6sVuwgiIM7x5A4mIqwIfPNL7vsc7eY5TGV5a9mbYeJ>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 04:54:34 -0500 (EST)
Date: Mon, 30 Nov 2026 18:54:31 +0900 (JST)
Message-Id: <20261130.185431.878720321458571811.tomo@flapping.org>
To: engineer.jjhama@gmail.com
Cc: fujita.tomonori@gmail.com, tmgross@umich.edu, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net,
 bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
 aliceryhl@google.com, dakr@kernel.org, daniel.almeida@collabora.com,
 tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 netdev@vger.kernel.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v4 2/2] rust: net: phy: pass &Device to
 suspend, read_mmd and write_mmd
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <20261126-exp-phy-rs-maybelocked-v4-2-16f9a10bb579@gmail.com>
References: <20261126-exp-phy-rs-maybelocked-v4-0-16f9a10bb579@gmail.com>
	<20261126-exp-phy-rs-maybelocked-v4-2-16f9a10bb579@gmail.com>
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

On Thu, 26 Nov 2026 23:08:33 +0900
SeungJong Ha <engineer.jjhama@gmail.com> wrote:

>      /// Overrides the default MMD read function for reading a MMD register.
> -    fn read_mmd(_dev: &mut Device, _devnum: u8, _regnum: u16) -> Result<u16> {
> +    ///
> +    /// PHYLIB calls this with the MDIO bus lock held, so calling [`Device::read`] or
> +    /// [`Device::write`] here deadlocks.

As sashiko pointed out, genphy_suspend() also takes the MDIO bus lock.
Maybe say "methods that take the MDIO bus lock" instead of listing
them.

> +    fn read_mmd(_dev: &Device, _devnum: u8, _regnum: u16) -> Result<u16> {
>          build_error!(VTABLE_DEFAULT_ERROR)
>      }
>  
>      /// Overrides the default MMD write function for writing a MMD register.
> -    fn write_mmd(_dev: &mut Device, _devnum: u8, _regnum: u16, _val: u16) -> Result {
> +    ///
> +    /// PHYLIB calls this with the MDIO bus lock held, so calling [`Device::read`] or
> +    /// [`Device::write`] here deadlocks.

Ditto.
