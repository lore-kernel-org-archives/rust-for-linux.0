Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380736;
	b=pn2mZ0orPhFkQJfrw8jXeb7JLrTWZotfjB6cSmkIiCdoO3xDxo8h/avubGHznLHDg0NA
	 J0OATQ66T3OZvP/w+To+vw4DF1DkW97RuRuLrAMe8B78/yyQyGDev5HKXAKx44fkjPXwy
	 xMpC82B/tk1fBYTbEmg7jrHgRZ9oOVLpUE1OgMZ1cXbHekB2gRgd4SrEgu6vkE8EqPWGn
	 DFn5KtnkL7OFimnMlEsrFyvfjFh8Q3nv+G7t8Sd/iwioEnpDrGMlGygY515+H6YGs3cHw
	 6BRJcCLbHu+KINN6JC7OsKzd8lE4CdFPEYE2a1OTmhuArCJCKicuX0VT5mzKp0EQzFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380736;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=hEQliDKKLhTeAxUrvlHRY7IPOiiTh9LWTLM2mRJw6qE=;
	b=Q9K/3H1CEJ/m4NFpcBiRHLSXjn+M+IGBBTq9+oethZ/iacr6vBpxgqZlYCq+sHUslLT8
	 XcrIcHzc2F3pf5B4hGiBVCud9aGq2NaXIOJxF/JlxIpfBlU9NUaMH4C3KSW1EgEb5TG5p
	 lWrSY7prAXPe1930CZADbDMXjZOBGCfaw0tN7KL+yl2jvFjVHbhlh1ICa2WhgDpLQtTlY
	 qHvwCM245BoerCEEi20Tu+iE2ZJBEqvNuhLvTlCfFtcOOGc2h/xA88sMGKFrXKh93pGSY
	 kbetfTxBEFCuXb1f9llrfCY+/E3MYFJe7Vu4p6wqSVHd1wWlXa3gLv//Ss6cGVTjYpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=Xi66Er49;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mQGvWwK6;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F4B606A32F
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 10:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F4B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=Xi66Er49;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mQGvWwK6
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 7EB471400195
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 05:38:55 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Fri, 04 Dec 2026 05:38:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796380735;
	 x=1796467135; bh=hEQliDKKLhTeAxUrvlHRY7IPOiiTh9LWTLM2mRJw6qE=; b=
	Xi66Er49lrOm61vzIglfRQW65mVWPN5FsA1BGfYf7qzeTzpa5DWeKQpuGkvBZBdX
	OuKPhCZ0HgFIlZHGuXmFqxDYWJkxQ+AIlQg7fvToAUqJCRrJye8OThtuART9XrEc
	Jcz0wje+GZ8Z6TYjs+zW2Kx0GFoBi+FlYTBe0/uQLayTLZXsM4xBU7Kzj2+Mw0YH
	syDTHOCrvfKV5ijlvhBp435TZYMOL8jIuxKqbrBZ0H2mTWFqwYJF9g+gBIk3oxMP
	Qlr3PzpYrbepI1DCLpRl6XIwoy8mp3xItgBHvC0ns89b/lO6Pm+fSg2eojFPqGTD
	9ONtstFX3Ei48HMVDELcdQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796380735; x=
	1796467135; bh=hEQliDKKLhTeAxUrvlHRY7IPOiiTh9LWTLM2mRJw6qE=; b=m
	QGvWwK6EJagYyF2ZLStqr5vUsLTqbAY3ynXoqJtVrabjqHzkiG0PtNRgES75IEz3
	youCDFzHFQY4JyDA/UKOr3K9BxVKILrykayxONr8AcmVp58IYiDQfRijXJqvwmAS
	dMGucBEhl6vHyB8EgPfaEL2NwXIGoP9WeekPkZBkowZzjPe5T7Ow7+graCNCnFxK
	J12LS3y/lMnjCFR8mhoPsPe7Vh08uTFlr8Gd8U8hm43AXmf9weZ4yrNeckqlRRo3
	8LvbEL5MHlehLqcVqkivv6771R6NvQMxx/YA2wxF70lb/1kz3alowPrDL2UuEGDG
	D+FAr/qLSvJ3Wrv3ZpPww==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796380735; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:NIjwgy98HKpAjp/TnZ8jHhPwu/bjI72EpHAbLCbkihxsE/+
	QUwXE2VThLjdkr3PwKwrt+vNMo1Nv/3Bd5B8Y+bPYQ29mfkq6F39eN6UMsMtQDM4
	JCDYzbbIBiyL9cP4KlmumG3xYY1YweHCfRxrGHggE3szb+rX2oVC1koVLNoJrs5F
	09E9aUwrar/AGngI1NLg4Ms6Xuh1O3inGbDNjkp/RlWnHAWiStObYBNKsLn0zBgz
	+O7hIHnH4P/DvA7R1wVFMQTHORoZzWBqr390KGr/9aSalvlzT9jVt/jpwIMhheDY
	6FYNBZvjKzTgjuzIITMshVAlRx2QavZQStHQpag==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:9z3xmCsjfL9ArFqGf3T8gNaEu11v39780LsTRqmwrZA=:83CN8VbRl9EtY4/wV0Wi24Q35Q8uarjPeDzAscD8yRY=;
X-ME-Sender: <xms:P5gSa4u2CGJiVDQDvDE3PV4c2J8saMECPrT_zNADgFj9IEUa5qy7CQ>
    <xme:P5gSa9WlhX4eDrHEA9p4eluxBARCFrTenDnoa9zS_Aja1sDujLT8wAaWai9MISerN
    OlXsTLCBUQbXryiKHCr3RvmDrVdoeciFNRTdYiA5FGfB96SJrYEsSzK>
X-ME-Received: <xmr:P5gSazJZ9DuKozpJ_39vPSSd0DhGFSlaHpBmGQq4pkxoHsxTAhxjZ_5laTqiNu0V2CkKHFk3ks63swZ8Dad5N-gi>
X-ME-Proxy-Cause: dmFkZTFtcKdLVkxckou4gA7p/nudtzDWTHghBI8FC4ef6kgkf00haC0SSD6AjImXySc5OW
    vPfFZKVl9JTT85JAwMMqA1bOOOOSIojBy4bT+RkMNB3bJY/KD1IguhrVxJ6iBfetdqJfwC
    3kuxO+BM/IqtjOd2/WZ9NOLelprP/J/CkPUOXfFSABBu2NJYPHBF0I+GhA2jZVu+yqECYE
    K+TH0xfN22lXs6CSJGTZrjMsZ4nHyOEt6qHrqhB5Duc5q3FEy+LTsuHEWOgaGbeDh0A3vG
    S9ljKg9laMdCqURfW7EZOQolOTFUopIOONGTfvfAsYlRVwHepACzi4gKeDfVZF6CTSJFlB
    H68iOvHf/FuIeN/heuJOQdY7IQEizg9m6nrqe73IenAdS1H5WgnRfjVw4Y5Pmq7GmiqcDU
    fwToyNyWQi3zcyo8WxZC33DiCo3hffGKIUoO03ffeAYUE8o3tSKgXD2FMHMDiWQKw+zXIQ
    VO0LJ5iQ/K9svFBdpAC7rtwJP/hvxBJkaouLkvna4RDP5vXgzcMnYD9MsmKHKO/E6SJLfH
    xTC8NH0lMFpCMXv+qMDal1yMd9G9G++cZ4txn8Fny2Ht5vN5vgStvjrtCvYzEULbCbCCRw
    04W6LN1v7Gd/Q3nv+6ktIVMcCWjOizSkQBiRGNq1Al++veiF8YzNlQyChcDA
X-ME-Proxy: <xmx:P5gSay9ulrkMiffbXkWyONEFuvpWy8RqAEHEQ2nvjcytNfqyrUF5uA>
    <xmx:P5gSaxNi5WCB1pj4iL6HWRckujGXzg0qO1Nlsj7CfPPtHFoTj43BRw>
    <xmx:P5gSa-3vR7HsANCnB08rWTjm3s27uSBx7F59niJexS3dSf10Q7zJmQ>
    <xmx:P5gSa6dhEqMX5TLsXmrpSPEU1AXLF-GL8TSR1ileyvW1MbfDi_NSgQ>
    <xmx:P5gSa8DNIQbBhTQ7yyoB_T713lkSRHz1tFq0VGRizNywq3P2OWi6J_zG>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 05:38:51 -0500 (EST)
Date: Fri, 04 Dec 2026 19:38:49 +0900 (JST)
Message-Id: <20261204.193849.1565097226333531479.tomo@flapping.org>
To: yusq77@gmail.com
Cc: a.hindborg@kernel.org, lyude@redhat.com, ojeda@kernel.org,
 aliceryhl@google.com, fujita.tomonori@gmail.com, boqun@kernel.org,
 dakr@kernel.org, rust-for-linux@vger.kernel.org, tglx@kernel.org,
 jstultz@google.com, sboyd@kernel.org, frederic@kernel.org,
 anna-maria@linutronix.de, georgeandrout13@gmail.com, stable@vger.kernel.org
Subject: Re: [PATCH v4 2/2] rust: time: add KUnit tests for Instant Delta
 clamping
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <20261204092910.253781-1-yusq77@gmail.com>
References: <20261204083408.229840-1-yusq77@gmail.com>
	<20261204092910.253781-1-yusq77@gmail.com>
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

On Fri,  4 Dec 2026 17:29:10 +0800
Franklin-Qi <yusq77@gmail.com> wrote:

> +    /// Create an [`Instant`] from a `ktime_t` without checking if it is non-negative.
> +    ///
> +    /// # Panics
> +    ///
> +    /// On debug builds, this function will panic if `ktime` is not in the range from 0 to
> +    /// `KTIME_MAX`.
> +    ///
> +    /// # Safety
> +    ///
> +    /// The caller promises that `ktime` is in the range from 0 to `KTIME_MAX`.
> +    #[cfg_attr(not(CONFIG_RUST_TIME_KUNIT_TEST), expect(dead_code))]
> +    #[inline]
> +    pub(crate) unsafe fn from_ktime(ktime: bindings::ktime_t) -> Self {
> +        // Instant's upper bound is `KTIME_MAX`, which equals `i64::MAX` / `ktime_t::MAX`.
> +        crate::static_assert!(bindings::ktime_t::MAX == i64::MAX);
> +        debug_assert!(ktime >= 0);
> +
> +        // INVARIANT: Our safety contract ensures that `ktime` is in the range from 0 to
> +        // `KTIME_MAX`.
> +        Self {
> +            inner: ktime,
> +            _c: PhantomData,
> +        }
> +    }

from_ktime() was removed in timekeeping-next by commit 6b391eec2dde
("rust: hrtimer: Remove HrTimer::expires()") because it had no users.
It is still in mainline and rust-next. This patch adds it back only
for the tests.

As sashiko reports on v4 [1], with CONFIG_KUNIT=m and CONFIG_WERROR=y,
the build fails because from_ktime() is never used. I confirmed this.

Since it is only for the tests, I think it is simpler to build the
Instant in instant_at() in the tests module, as v3 did, with a
core::assert!() check of ns and an INVARIANT comment. That also fixes
the dead_code error and the unsafe issue.

[1] https://sashiko.dev/#/patchset/20261204083408.229840-1-yusq77%40gmail.com
