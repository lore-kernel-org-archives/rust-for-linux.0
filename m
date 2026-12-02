Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250585;
	b=zE3U0oAYUPKVUUqiGEC+d9dzF+2n5oOsO+cuVDZkZici/XFoncw/SeFPDoY5yLdwFoz3
	 j/7hTiRVx8tbBk3jFWqS+V3lOxzTukyICijHqtbkBzWahqrkKwd+QCElD3fXIYnXxVYKJ
	 /38egkP7pZ9p+n0x1f39PErXs8SoZosi9drfFbqcJ/GsIAetdaC+mXIA3zBuobqnG2/uj
	 2kI7docM+OJoa/BEhNdmMJjNet1aSjHEVz51vttnzDWVJyYUvwi+cV/IUakSHTNde/eJM
	 ru3qIA2OZwX14l99eahrM1K+JE0cUbUR39l2AHLYdOoCJXpjbHGLCWRpQ8rMRIDWReA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250585;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=RN8r7q3P2At8IOMDzEEqgH+nE6bpL8X+j+PVYAKhYFI=;
	b=lUF8J1e9UchFxhVYAjOTDE6fAaGltFaQqGcf7Sp8vqt3SqA5JxHXCwxD1CV7/wOS+38W
	 MnZcFdNFNc6YDvt98QxsIkJIukvjUt+hQmxfpR4KGh7s/aRAE+7rkVsgEyLK6qhh6mXUq
	 VURBHxWjIR0cUm7soIEPbP+13BVkkHGmswOetd45J9Wp+EPuxEefJCBYEA547EQweOp5o
	 cGQP+YG29g4FwvS8s63oQM807WHDV7ndI5f12KXz7kT6B0bdstC900o3qLMlXxVmUs6/k
	 hcW8VQt4mLcK5eau/7koCk4aOXWe+Cet2Judkj/IDIuHmY+CmMyz5QCq646hLVAes2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=rvE1oxXk;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=baDFuBay;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B1E606A322
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 22:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B1E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=rvE1oxXk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=baDFuBay
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 8783F1D001C7
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 17:29:44 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Wed, 02 Dec 2026 17:29:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796250582;
	 x=1796336982; bh=RN8r7q3P2At8IOMDzEEqgH+nE6bpL8X+j+PVYAKhYFI=; b=
	rvE1oxXkQJMtBbgxwVnxL5GefF4bFzf85rKYyncxKiVtMiuiNq1XMQz/BO4ZGJVn
	jfy0GwYZt+5efr9Ao13WNj1AdZW+z1i/lCRhLxsfvGTvTzh2BhFj7pAlhnXMMw/X
	SZgIpFykFik3ZedKKG3EOz/7FOtVVMquVHQshf4lRtWgvdz6THVspeIpwGnNkdsD
	33eblw6sr8efODRLNFV+Ne6Jiud+lbuK1FGQGMsYSm7SBse5UqQMBVO8iO/jNsou
	KafbGUcjdI/KnhwgKedDvRggeBhJdOphcKk1ZoRAYcTrGJvePlSyMUi6OXhe3mnR
	aadt6go5dn997tY8+jciLw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796250582; x=
	1796336982; bh=RN8r7q3P2At8IOMDzEEqgH+nE6bpL8X+j+PVYAKhYFI=; b=b
	aDFuBaylDzFrjSgpTfN+JNMDoSnSvM3Hi0WEL+Eha5cAfWi0Bd1QeOY9c33STp5o
	zwch6Lv8BO2L0HukrOg2R1bEIri/PfpAYWBKtOVp3tjJwAn1NlpVreNgEQ9AfnIA
	nzTkKI8YaBUwbVo0MLABvLV0t7mL2JW92BqygNtq5llYClQosvhYpbEcNunY/P29
	992/kDE49ZpbFfXOkd6Oz7kR6saH8qddIkw1KbrHBU4ld4XSHC3deH4xHHtri4VI
	aiN2LSFVmWBav8YzR+RnloEh6fA9lumtmDMMusPQamoHWZUVG3kTZKC/t1lnePUD
	EBffqqBTffiefFR9sdTFQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796250582; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:rlYtPzRAZ7nVKiYlt3tDi/fJwutcBdCQiRtR/EF4arWI2Tn
	/o18t+CtX9rqNz0yMiSTNRL67cn91ca3uXr7QRjuoSLP+L4drekxxSyJ/fEyfJkC
	bN257MQ9DsM46aa9/+9M4FW13q828Dd2WZk5yBm99NPHC9KHXl4siq5d0ZSiT5XS
	irT0ETt8t/pn/5veAW4VwqQba5lwR5smPvTd7pTbjbTOBMaa0vOGFLetLdqyj+Ya
	qlOPGfWclck2ukzlevY7ljevmjaFPXGV/zdjsu3hD42ZsA7nadjQk8c6r5YXeKxU
	1syouEWd8MjEteQUaK3VEZ/xjs6gpW5a120SzRw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:UuyufwTxFZGrrfX5V1VOQN2btGFAZZzz1u+S+sYlu9M=:5lERMTMMbGN7YIvztVfXJUfywyBsOYj/GRNMstPC20Y=;
X-ME-Sender: <xms:1ZsQa_rFA8rD72Bu0dERE1d7Dp1R1abgO28nMRR9Sddnm4XWqGNkdA>
    <xme:1ZsQa6FanOllvMc_Qtr1glKiNWx_t05VSWJFJeMILvdeO3x91K8ZYmkWl7qMQEzLt
    DlXCvGxUXg0H815QMtSWDuqcN-M1SnR5MLMCbXu6GALLjR9F3PaAV2D>
X-ME-Received: <xmr:1ZsQa7-sTnw45gcleDhr4L6QrMn6PXqS99FsCgx1g200nYTaIXw2BN-egcYcM5OyrT0PVdObVSFtm5-W03icmAKg>
X-ME-Proxy-Cause: dmFkZTF4TsdeREEu9NEvp5oSaki7Rth+BGHS6ETHDojezPqSARTW4UmwD8iBm3IUa16T4d
    2eLV5O5r60Pdm1T36uT5Mxs3nKm/TL6wbooo33VjALCXOvx5fyX0BtyevqpdFFBP1Rt05m
    rUB628f1kpjwPrXqRyrYKOy//T/wzS54T1rASGDgj3XGOiL9Ep2v98WHXmmmH9xXM/hboP
    3FCSMlnZ1GxNvjwf7+g/kbioX5ecYRaIdVniOSWcUUANqCyy6FHE2kqOrzEoM5WPPnff6w
    8g+2YKAEiEGhYqCm5Zcrafy/p0CB/0Cn5AjSZDaMsGRohOWdUbvbf8wdTwL5YgGtGld8aL
    SQ6zdyGETKAJNfI1u0Sw4E0t/nTntPiRHu5VrbNmlXt0Y9idcY/plK5L2k8ZGNNocbqrtu
    dTRvpM5pEV83LanmWByq5IIH/kT70YwddC7m9nTckVM7mKqtGAseSTrTAg0GdaFeQ2OjIo
    dJV+fNo4psMN7F2mOhukvpgwBh4GbdYcmSplv9+lsYXpaYl6xrjEYyoHteu2XNbMZ8gNCe
    zSL/hno6dfQhZepkwApeQMhbJFxlSN5qk9Qv/JlNSkXeJ5hP4OVjzLBekav6y1VWvkGcYH
    TMmMDlR3aQUnDK/LfN9RerhAqdjaW7zqRl9B959+QB+Mv/uNM6x2FzbNLSlg
X-ME-Proxy: <xmx:1ZsQa_T2WNWeUXezC6VkGk-LaAIyBX9KoDb07BamD2JlbtE_SMX12w>
    <xmx:1psQa4poWyAK87SSCfKmAGhPjCbJiTc6Lgb_EtZY5lCiVZJDOjB87g>
    <xmx:1psQa0PewqXO_2jNaS0srKWbnq-kqVC3J6P6ybq4VFjAh9RKe1G9Qw>
    <xmx:1psQa2xcvruSwBZDGQQvcGjmnkMrdkIK-tiWgF7quWqX-xjbPWwGww>
    <xmx:1psQa3loG6DqrmZL0SuI3CjANDVBV-PEuPo4FUYdcU9RMBknLmzFxYY6>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 17:29:38 -0500 (EST)
Date: Thu, 03 Dec 2026 07:29:35 +0900 (JST)
Message-Id: <20261203.072935.1603948681176556376.tomo@flapping.org>
To: ojeda@kernel.org
Cc: a.hindborg@kernel.org, acourbot@nvidia.com, aliceryhl@google.com,
 bjorn3_gh@protonmail.com, boqun@kernel.org, dakr@kernel.org,
 daniel.almeida@collabora.com, gary@garyguo.net, jpoimboe@kernel.org,
 lossin@kernel.org, tamird@kernel.org, tmgross@umich.edu,
 work@onurozkan.dev, rust-for-linux@vger.kernel.org,
 fujita.tomonori@gmail.com
Subject: Re: [PATCH v5] rust: compiler_builtins: Fix silent trap in
 prohibited intrinsics
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <20261104231007.1240323-1-tomo@flapping.org>
References: <20261104231007.1240323-1-tomo@flapping.org>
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

On Thu,  5 Nov 2026 08:10:07 +0900
FUJITA Tomonori <tomo@flapping.org> wrote:

> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
> 
> When core calls one of the stubs for builtins that should not be used,
> the stub runs a trap instruction that prints no message, and the Oops
> shows a wrong name. For example, when __rust__udivti3() is called on
> x86_64, the Oops shows:

Hi Miguel,

Gentle ping on this patch. It still applies cleanly to the current
rust-next.

I have a follow-up fix that depends on it: on arm32, printing a u64
value of 1000 or more, such as pr_info!("{}", 1000u64), causes an
Oops.
