Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122019;
	b=aHI/jsJWzEcCQ+J1ssWmQKyWmevSyWRhaIaQuDP8w7Zi0bR9tN2FCyi4CYaH0+pdKlgT
	 2/iMKREfJ2amC9P0lNLri2hNhjtcejN6XDgv+a7/Mo7wVTZEfiQvBIYqB0/nhFtoxfmG/
	 DYPs0wrwzoeV85H0hOmyJt9ekndc2zBojzKACG3g0gy7EPKKUzHeRkPr1XWYnWEXvKwIi
	 t/Zrjg/xa1sDfX+knQFjOuvoegfQq7tw7YQ5uUDKZlDsyaxbRvi8mJAH5ZU2SzO84Ifag
	 3EImUHn9s+O7gzt/AfGaw/JvBl3Ay6VzXTo6GwMptNlb4rO4Rgk5yV70tLaRZ2e18jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122019;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=UuU+1IxmB640e7BxmJ0Ds8d3UV9shg+v5fUNhsU8A90=;
	b=QuzozQBnGzNDfPGIDyYEztHib0u/5K2vvzJjNbg4NBZhkozY3DD5uf/SiWsJ//Gz3X8X
	 pi3hSE6lFsx8aqJMxvcLf/g6aXp8uhCl2/sHxHup5/RQ87aji0cTliS4Rl0phP6NAm3yK
	 JJ7/lFmUBFeooR0gxaNNoMJSpYmOP8wTK22ho/smk3tO9UjJQ50eMh6W9nLXmog7o1uo0
	 wCIoEjYqkqS0PteOJ7h1Cz0iS+HybOnVby5o1RRYSuXhdCsWf7NS+cHubmgGtL8N/peLY
	 ePyYgXTMPKPXBiEGmku/VYArf0vTML3eDQAkExWacz7L1b5truALxRRVgI0NjfIWJaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b="kykMxR/X";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=An5ypZzH;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0911A606A696
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 10:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0911A606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=kykMxR/X;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=An5ypZzH
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 067347A076B
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 05:46:57 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Tue, 01 Dec 2026 05:46:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796122014;
	 x=1796208414; bh=UuU+1IxmB640e7BxmJ0Ds8d3UV9shg+v5fUNhsU8A90=; b=
	kykMxR/XqKirTCb8+Bc6Zu8gbyX1j31Olw8IesgSIaLEM7qaZ3HpobhwY1Ju8FsN
	waDXQFaP5QJMEUvErQ0WZhTCk0PjDDsX48MqKNCkRQ6X8zSrc1k6U9Nv9P2cRZzi
	LuQIdwrdL+4l/7FOlPyPMMvPRc2MDuGiQ26C9RDEuBxSFeefvaRArdsdNs+7zDEQ
	gmMel7GTo6VujaCrboL+ub3/iyAacyScVN00EJge2XzNLxpLh3fGemx98XjZyThe
	wrfEPDss0SVLQxqG6XMDGeH6UART+iwG+Fh/Rk9pTRhIP9lsMgw3RjC7F7JUKUnq
	p/dtBeIG36OJKnvDDPlFcA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796122014; x=
	1796208414; bh=UuU+1IxmB640e7BxmJ0Ds8d3UV9shg+v5fUNhsU8A90=; b=A
	n5ypZzHW7hlYv2NMNiCmOXzx+Mf4NrwFSna9/PI3y3+mVqHiffXFzkQRtVbNepot
	FkQwzKDVEDCURtMcdRJjdP1zmOSzSOdkdXdBrE9c4xJx5L9atCVVrE5Cc71q9NE7
	p98vEnzlKG4VlYjg7STrFeluDQTp9radSZxfdFiA9KExl2eN5Xsv5KtZQqCYX65z
	2WaYMrvY+gGL83L+rts7KtryjO1zaCsMrvp55VJ0gcsnMJ1rnQ6jaAE1MgKOiHtr
	Q7fRGytAZnTlMmLqHTewAc6127EM38/uwcJpkcb9d1+bvjpIzgkYhFFEzLQ3kUJ3
	uA46sedQCR64ZBtRvDy2g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796122014; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:HStpYO+NxPEep9rXOQ3upWCaUl/cedZK/UUPUHBxrIEzVlU
	qjYCqsb/BSPC2RFW47NKJFHQA1aCBUjng+neYQupV1mL3cc/gVHHf/ZCj7/KwyW2
	pSYhxoPHeAlsZtjtE8QxSzH7xOJ7uc9Y6Ka4QZfp0ZFrKhmKr7iOfiPyFwCsWmlv
	yPnv54plDIB4nNtW58jIdAlScuaopXD3GL/rr5ZH2Jf/wBX1SuX0TTTmMX4m+Q9q
	aD/vob+dMXTDdx8GY1eKBe5F/kJYoDbvrUJE3NvMlkk+jL/XbVoRvOjZlVKOZbzZ
	tO2G4Prn6a0QxDJcUfX2J8ciXc7nbUqjmbitVxQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:c1hG9TecDmdSQ0LKVdWMqVGqiZjdGVrcX/gB16KAc+U=:Xc3n1bcdpGKUmxhe3dBseHMza3C2el/L53ee4OzljRc=;
X-ME-Sender: <xms:naUOa4ExLVPwuga20yXeQsh-AstawBd6BUZkS4tBIFKrgKBWEu5DsA>
    <xme:naUOa2PRdQIgJWudsh1c6tT2Ob0d574GAEoEX21jeFL6ntiMcJmo8DXBuLQwj2E0A
    k-CZvNFcdFdcoRSXfMw5yQxlB6PnO9fVIypxmtCcc2Vg1ravGpOBhPk>
X-ME-Received: <xmr:naUOa6th2fqbZX24As3_Vsy_fdKyNZBB_TOMDYyjMMAlBQQGnmGCKYpBCdJSZvnrjV0YGT6eYMN8D-7IRXPls2is>
X-ME-Proxy-Cause: dmFkZTGOZk6GtFd6cpd79y1pGEIYTGSTg392Rk5n7WNI+CIRMiYwW4AzL8DiX0jWhSZmqN
    O7IDqEAuXoRTvZUJm2xPSDEHCJISyB/i6Pu9Ecg9+YKaOlg9fXx4P9KWGG6LOmNpQF2Msg
    WrXdaH4wQXAdrSwd8F7wNnShWPd+pwW8IIZ7mrPeu9U330wWDDSvbruLeRfyoZqAionxkx
    npO0eLPqcXJP53ClGYpSUZNRwZxrUFJNvM2dOUYu7DDTek1XS/rWj6atTZxRZSbkVQBbqh
    QRYh/maWvwhjMQptGuJzYLuRQ6EJM2J7tS9hvBKBdWj6uavIDXaKitCJaxVzRxOdp8pSSq
    Sy0xEo+EKQNIsmnJCP7Hk2RrfN7IKcoAyspD0KlkEszI+xtLMN3ddSTpdYGyYoswPvvv/7
    0EZrM3jgMHDnvXZP+PiLgJcwNh6n8BoXap520BRFeWjl7jJxfNE9bqOscTGygXt+yAq9e8
    7VCCfL0ihmpF34diuhV5U5i1CBSy36WdwYGgYceoTp7qFbTdM48qHUy+HQZIgF8OXd+NDf
    u20bqHr4SmJ74Orc7jHPg9kl+7svF1iWgn9ynuI+S8YEt4WPWYh78tBJSfg9/lxvUkfuGy
    7DZyGXt3wWX5qvI5+LIHUKL2R4sK1/KcCqjt9d4pcz1AWdGxTAg/bFvf1rGA
X-ME-Proxy: <xmx:naUOa7WG9Utse_crMju4SNcPnYQvSd1kaJiPthJ4dxSSQYLnrofXgg>
    <xmx:naUOaxTggBy0JpMoyZyLiJlsEgrne2z0Hfxf5LVKgj8PdXlbDPzuKQ>
    <xmx:naUOa5JKFCqvrA5C6lj1aU9mhxrPkW4PsPW5ITBIKaiqOQw1ClwzLw>
    <xmx:naUOay2lpvtEqbDfOyc99xELeZwtEGqKIleFK_DhYEeovScDTQzS8g>
    <xmx:nqUOa5acC5PYqjsTTMd3JXr05CYI-6jWJU7XSzOOdfEnq3-gCi7aQHiu>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 05:46:49 -0500 (EST)
Date: Tue, 01 Dec 2026 19:46:46 +0900 (JST)
Message-Id: <20261201.194646.521995843631900028.tomo@flapping.org>
To: aliceryhl@google.com
Cc: gregkh@linuxfoundation.org, cmllamas@google.com, tomo@flapping.org,
 mbkchelofficialdev@gmail.com, ojeda@kernel.org, boqun@kernel.org,
 gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
 a.hindborg@kernel.org, tmgross@umich.edu, dakr@kernel.org,
 daniel.almeida@collabora.com, tamird@kernel.org, acourbot@nvidia.com,
 work@onurozkan.dev, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] rust_binder: check VMA bounds before calling
 zap_vma_range()
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <20261201-binder-vma-lookup-v1-1-5e8b1150975b@google.com>
References: <20261201-binder-vma-lookup-v1-1-5e8b1150975b@google.com>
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

On Tue, 01 Dec 2026 10:19:27 +0000
Alice Ryhl <aliceryhl@google.com> wrote:

> If userspace partially unmaps the tail of a binder VMA, the shrinker
> still finds the shortened VMA at `vma_addr` and passes an out-of-bounds
> `user_page_addr` to zap_vma_range().
> 
> Currently this out-of-bounds operation leads to zap_vma_range() printing
> a warning and doing nothing. However, this warning has a TODO to replace

zap_vma_range() doesn't print anything currently. It just returns.

I tested this with my reproducer, after changing the TODO in
zap_vma_range() to warn_on!(true). Without this patch, the warning is
triggered. With this patch, it is not.

Tested-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
Reviewed-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
