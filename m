Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209297;
	b=iZ1FKvMXCwaoTUkTqzIzQbhcT7Th5wj9PI4mbmZ0VHU31yUXsDJDE0i7Baz8Ex0Fa1aD
	 ZZth4pVE/NtR4//Y5xxPYeX/U75rvLQW7hQKuISZSrC3ewkLOZeZxdkLl98cZdJJJpnCR
	 lZDKJ8KDtS7Y4b4BhJ9iD/dEa5BK2iZKHo1GoRVmvDIxfIG6rmtracVOtjd9A1KTDd4o1
	 9noWrZm+gmbrwS0gYi2lVP1wUpTYfiEriDErVCIey9gSVU0Rc5uRD4wGgcEx0M7TwNgBB
	 VwCv2hezXgF7u7hGnOI+oTpjDqWwJNx/mx3SukG0RYJ6XNov8+Vn4bLtgfAjkD+q3Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209297;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=lU+agKGfhG5exZUUFa0bzQcKZEFv9KrAij292KoliQI=;
	b=H8zun2LNhy9mO8ZhU0qCntThDS3KhnmwWUXvZmqfv7+u7cO/BTKnPF22xtiw0DLZNVl3
	 ujVMxmxx/EHaux+UJgz6eQhfvr3+SFA4Nat9b54PoHZBoEhLlxDzm174Fx2h8s+KzNldb
	 ucUfybM0XV2KY2SfB6rnthsvZK8SZj28TrSatOP52eCjeprxt/dlYHqN95DdgsylCdXJ1
	 ZGvlbWqy9uOimbZa3+fRGRFfquUHsOPMjCRGr3ZFZH+YOyr8b+uJQLLomGBHbjPvltyzN
	 IB5r2un4IyRySVyObxoFZ5zAZRcFlrXILkuaz7k8QvA2U9paMV5jpPdrsizanNr+Z8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=dGdZ21jd;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="sXIX/Mbv";
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9B0606A31A
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 11:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C9B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=dGdZ21jd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=sXIX/Mbv
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id D241F7A00EC
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 06:01:35 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Wed, 02 Dec 2026 06:01:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796209293;
	 x=1796295693; bh=lU+agKGfhG5exZUUFa0bzQcKZEFv9KrAij292KoliQI=; b=
	dGdZ21jdzfT3fnhRBCCiLZq16o/iALk8EYpf6Kf+ASs8apV7PUT6pcoROshlRG2B
	FsxSyz2EngwQc9OQwNWD3YLHB+hiiLymaw4ifdLljCGLmyHGUonD5m+YThhYjVln
	eYSQjP8nD8pK5CUsE5q6vZXWSmfFy5caJL7rLEyWoZ7PXUbKRGZ2Tr7wSxfitVv+
	Xg0ZNtkcN7TmqpodgocJXqf1ResnZVhtEclPDEqCGc2DXl7RffmITCmV4XhSpq2w
	5OTP4pTxmUtf7Dqhgk6RgxKYJu4In6WF7+Sm+tZMTGoTCDPNha+RQsJKAGa5N5B6
	fiTxpBDobVIFXn8WlY7HuQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796209293; x=
	1796295693; bh=lU+agKGfhG5exZUUFa0bzQcKZEFv9KrAij292KoliQI=; b=s
	XIX/MbvK5imrlFbgO/dRLZ50PYIVErfniA7VJlexBbLP5LQth/tzsiRmuOfRKQ9a
	DlkwBkkOkNtzdUBysy8c4jVrTtZTqy5lIUsQW4irLfoH8QiHeU5A7WQO7ntMIzox
	kbnnfRzYe05EDZTRGt957xHmwdfx0m7CkJ91wF0v0UMLIbkM2jcoZuuN+Oq0hbsZ
	CqBgD+uoekrOpVaTZL2r87QgDPLMdohcOhMoFzpP6Zm2PL/21e5OFJTBgoTgIGTo
	g/y9iIs2KhTU4id8jxZ0LM6+sMDlDjVZd96mUpLPaz9igfa8YEWX7tdDTMZBnm0t
	xM0EYO22NAerVsJZemdwg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796209293; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:A0hy6ZyM33OplSNLgBKa8xkfFH5MtGSj9UXDZm16OMrco5G
	JZdpTPHFZrhOs1IOGXcrowqZPVyFh4/ohh2qRYFbfESjcGNMw4/1DuMLedKKdL46
	vFTnVPZPDFnGQLe1z2SQpL23krMIQ+wWYYVeZA7LU2I9zgldSKcEx9FoJgy/bvFV
	0wxgoTkrinFqAkBpcb51jdAHOVGG+G5O5G86DbwQdz36HeedtrW1f3cibvFnXmky
	THJVthaz4pQF1ZHz53tyi4Io68hsQyr9ulTDjIiVgxSCDuGJ27nVd8A3tuQUGQM7
	kTzwm8PUbvfcQ1RiSJqdX2/tQesbYq5nn9wVJBw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:1ZMrtX/GZiGL5m/nt5cBXnymDRY9VvGHEZpbhGF2aQs=:DEvybeOgyTX+nWxA4mLiotZLd/cpvHJ9KZlvwHBXd2I=;
X-ME-Sender: <xms:jfoPa5XNeWRrXVSnMaSHg_i_Amzut0joBYp7nWkcLT90OLXaKYi6Qg>
    <xme:jfoPa4GkctHxa_yBQnZO92kPxiNdV4xEF9H9ZUlywmvVvAQ67w_UR8WRQBnnBJ8Gs
    eF_AgbSWTmobWqB3154raou6NieW-Q6riD4kjSB4mE5fgzQ82p1Ojzs>
X-ME-Received: <xmr:jfoPa8MMhCh9RA_qs2iYj88hiIQ3OBqDVqqxy98nmeB1dnMzZ3njBcCLmAr_Oqen02936on0POtJwDYHcy3U_5LY>
X-ME-Proxy-Cause: dmFkZTGM/scZKXex5vaWkSUOsCGzMZkoolMk+7QgLYBshoF1/kFUSUfgiIMYYXJp4gSFrm
    KjQgiVWfo2QFuPlILBGkhOr/KxtfO4wssld27DkyRgcEdpJrW3vFEWnAh6sjGEB7G1wLPL
    en8SdnXrC7htKxNOOr2li14Pevq++v/rTJJgWZgc6V8obIQ0obH6Kw3Htt66X1laHRJn/8
    mcGXGRMr4nk1nm2i2P+VNUjT5TqwAYOcgVfAJvtmohsYub1WNHomXA4tu3A04ofQZZFYWT
    B58jgzbusQR2BBNi2V4+XcQtYqeYGyDufEEQYJ17KeX5nKIi5aTRDv7XRSvrlFPhkct9NU
    JeQ/gafhyzadT4ZIfVf7pJGhFZk1uLmD9vrIpD0ESxG6nbjtBJZAXAylvJlB94WzSfYu8b
    RvoDUV+HkAtLLcFT92Ba41QOw18gWH6Ff8ys5e4rwKJi0ZEM4AqHQ6rlQ6SCFQIJsBM5/0
    T34wjAzN85M/pt1Tti+V3dONqTTyU+z7j6/EsQfkopZtC+C3IjTPdCWdh8TDRk9rs441Zu
    XOZyRs/RXVebfy4v6iKTp4k1bM9vM+kM0UPviG9sXvOot/zXeOm4iZQrezV1zZ6n78B332
    Bk7U7b9L0loAqrkEqfUDghjq/8ZLn0GceBeMnVutaX2CFWJX3Mdyqy3a35Qw
X-ME-Proxy: <xmx:jfoPa8Xs2pJsJzIJ66D3pSH9FaBgopbxYKur-uc1TnB7ihktVqUytQ>
    <xmx:jfoPa7wLiyO1gNN4g2-xvml5R1Zh-JFmO1GUR6sBpxKHsad9CfP1_g>
    <xmx:jfoPa0NlRyT97aVS0MatF33yyhAjHKK1z86VVHqettzklTiFnM1GbQ>
    <xmx:jfoPa1pV0ekoO5XR1yboMg0yIPrJlr4pLJdX2uNJaN3B45VK8smXxw>
    <xmx:jfoPa92psK7vCuH29EU5Nc16EoC7EYsFivmSAhhQu5QQh90fV9QBLlFZ>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 06:01:28 -0500 (EST)
Date: Wed, 02 Dec 2026 20:01:25 +0900 (JST)
Message-Id: <20261202.200125.1403710849798047907.tomo@flapping.org>
To: aliceryhl@google.com
Cc: tomo@flapping.org, ojeda@kernel.org, a.hindborg@kernel.org,
 acourbot@nvidia.com, bjorn3_gh@protonmail.com, boqun@kernel.org,
 dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net,
 lossin@kernel.org, mbkchelofficialdev@gmail.com, tamird@kernel.org,
 tmgross@umich.edu, work@onurozkan.dev, rust-for-linux@vger.kernel.org,
 fujita.tomonori@gmail.com
Subject: Re: [PATCH v2 1/2] rust: bug: make warn_flags! take a once flag
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <20261202100615.4180915-1-aliceryhl@google.com>
References: <20261202010150.1202355-1-tomo@flapping.org>
	<20261202010150.1202355-2-tomo@flapping.org>
	<20261202100615.4180915-1-aliceryhl@google.com>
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

On Wed,  2 Dec 2026 10:06:15 +0000
Alice Ryhl <aliceryhl@google.com> wrote:

> On Wed, Dec 02, 2026 at 10:01:48AM +0900, FUJITA Tomonori wrote:
>> Prepare for warn_on_once!, the Rust version of C WARN_ON_ONCE().
>> 
>> warn_flags! now takes a bool for "once" instead of bug flags. The once
>> state is kept as C does:
>> 
>> - When warn_flags! uses the bug table (x86_64, arm64, riscv and s390),
>>   set BUGFLAG_ONCE in the bug entry. warn_bugflags(), which replaces
>>   bugflag_taint(), builds the flags.
>> 
>> - On UML, ARM and LoongArch, use do_once_lite!. A WARN_ON_ONCE() C
>>   helper does not work. The helper would have only one once state, and
>>   all Rust callers would share it. After one Rust caller warns, no
>>   other Rust caller would warn.
>> 
>> warn_on! passes false, so its behavior does not change.
>> 
>> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
>> Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
> 
> (Minor nit in the commit message: powerpc also supports Rust and uses the
> bug table.)

powerpc uses the bug table in C, but warn_on! cannot use it there.
The ARCH_WARN_ASM patch for powerpc [1] hasn't been merged yet, so a
build with CONFIG_RUST=y fails now. I sent a fix that makes powerpc
use the WARN_ON() helper, as ARM and LoongArch do [2].

> Reviewed-by: Alice Ryhl <aliceryhl@google.com>

Thanks!

[1] https://lore.kernel.org/all/20260922054311.906816-1-mkchauras@gmail.com/
[2] https://lore.kernel.org/rust-for-linux/20261202044915.1463133-1-tomo@flapping.org/
