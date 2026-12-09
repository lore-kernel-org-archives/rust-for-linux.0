Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815902;
	b=zuliXkAKzhN2PFGxuNKhTHp9OpjSe6N3VkAWqjWgxvJKWDJRs4rYZwdLRfLRVpHPEwF/
	 QFDyXAC8nM75tCxbiNObZDzVppe4eMJE23r6HAxPD/wofI3HLDjXt4y9NMPZE2T7jrq5t
	 RVQtsJXOBK9P1gWidmfjWX3ksyMJbZkfq3/W6luxKhHPaqI33EmwclryXat2YxHlhZExa
	 GevMD0ifwHKqbBrD1bjToCCqqfk4TQb+MGOwMR0JCFhgBvARIr/OyqDBXtcPTBGQtCUWl
	 QEnFjrKDNG2kpPZoArHVYpiCeRrN/+Gb9z1RZ4v2BnIq9QqBWKlOD/a4OfBPbzg0Jzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815902;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=/kUyGCwBdrUalApdFRGvm9dlfPA+KdhAZkNlwOMRyao=;
	b=STQg+Y9ouZy17Ei1gloiiDUbQWhVI/hcwtdP3tqv8xRakGfUX8q6ALfYhxkFJXKgIDAP
	 S07QUzv2T7c+LB+5TQPzgG54Op1upVUYSYotqs6jj8zYsL4YVQslNcdk/woETNGokNXDp
	 wpCXY/G9lhi4+FL8CYeW9Bimp2tbMyUmmtFiC9w244gnmmHZKDUNF2z6xANdM+8zfpuNG
	 tQm6uB7KsVM/AnK7JkFmStY+NRiEUnZ/F21UMzbmcccxJqX6ZLcRuAVJLEgw36z31zJm6
	 RTzElFDdeoUzaUwSSNjte7IKBQFXIsg+aFMH5N/3eprro9vPEAo917RXF246sYJRfxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=QbIU+YZz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AVINFOnf;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1953F606A31D
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 11:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1953F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=QbIU+YZz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AVINFOnf
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 56F58EC0312
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 06:31:41 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Wed, 09 Dec 2026 06:31:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796815900;
	 x=1796902300; bh=/kUyGCwBdrUalApdFRGvm9dlfPA+KdhAZkNlwOMRyao=; b=
	QbIU+YZzy78WFx3QLpQtMex2ScGK7luIMi8wv8nHo0fEV7TCJRq8xP5VMRc/EWWT
	XTKY6HRYx/zDv8iZxwoGRclYvHsqdB0l2vPkhMXpEjkttYyTxjIRBNGctPY/fj3e
	dJ6erGNlMDxcpfODDFJgZsFN77u0JgCfZ0yUS5fwlqMlP5lqcD9FV8axr39SNbkw
	ampMN3DWPOBlbLVkOL53nrKdkX9rBJlWf2DnfN2I2BtQueNSSZ+XgjsnpFp1Qz+9
	FscPlASWifSjSQZ7FJDer39KQDtYKWfQzHLAJMo6XATaLSexrv3Mu5aW1h8vVWYR
	e+yY1hHPzRYJ8GTACeJiVA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796815900; x=
	1796902300; bh=/kUyGCwBdrUalApdFRGvm9dlfPA+KdhAZkNlwOMRyao=; b=A
	VINFOnfodB6xPfkH4d/e+jc6XS4//1k2Gfuj7FKpxRKbgnHCcsGbPCXnKDLMsXe0
	1W1k1YO+2cn8ADQdAq5feK8RhkpT/S9nE1ncso3yRLvrXuEqY2XyY0HSy368tdjA
	0Abkny/Rv3s2yNVD3rhxVJKqOiXA/ae5W50CHkFHPkFzNfjNw9GlHthJb8+zInHd
	hibPNQs4hs1ZbkYxpYX4AYf1NfeGkz+YUkhJB8unhiUG2hvqt11Gau+/AuCGin44
	jko09I/OQHNbxQRc+QgsKYGxfXCZTojTG0wyNrnGxyc6WDvnEV6JPyiI/mzzf6v/
	+1qeVemAFz1dYPBqwUQeQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796815900; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:g+LYcJDHdU9Hf1EbrZMYUxlWLKu4skGi5t8W8lfOHnXpsJE
	wgiJOWJI2zd9PKFWCnEDsUYi6Y03haByoHtMcuw8qYpIyy2OhGKdtTbRKBxWakzH
	dFVE4ja4QEh2fff8BC5inP8GNeIMtgoOmZaQ57oXhUl52AuZo1mcVQQguFPNKvUG
	3vWzVkzz1FR7pjJzCdtRSzSkh/1lnYCOORva/K1w2N0DkaL1gJNTXB69FXscjGCS
	ISZ+CE+RG9X0w+caeTeqqK84TJZy0kBZJK3diIBNMdcEdq15rtWeBFza0mFgEW0j
	5ojs117wdqRqZVIyyuNHCaWEm2z6xBr3VMP2RHw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:XSe+dezmYB4Yukj039afpOcfokpe2PkX7Ry284LBvFM=:gbyn9/dHREG7LPKeofySEXcyytBg99YE7sBxo2UmMsw=;
X-ME-Sender: <xms:HDwZa4u-VqZVUv_RobBMmQkwl92zjeC0eijYwa5CURWLzNZ6ZylxSg>
    <xme:HDwZaz9BytMD0xON9WpZdNalUR1voyRhTrBEdBDRT3jUa8bc9WUJFUBdXM2qiH9C8
    otZG3a3B4iHu5Oo_Gj0HNsQN80q0_WqksShmpLlp3R5KeuTSruQXh8V>
X-ME-Received: <xmr:HDwZa6l9zCHUw6HWSAOAAYXheO7rL58ekaIvGWwKRolzLGecclYZzOvEWGY-GVP7cll0DBatoV7AWSgsHJOihY3E>
X-ME-Proxy-Cause: dmFkZTEAkcWWR2Uu0Ta4444aGeo/OmrZ4kD+xQW5J0N5U2wnWYO9F0o5cBrAmbX5GGK8Z1
    3f5HYGiQdLWGzALG6VjMdlymlb2GZbKyIJlKOE+1svKNKakUmmGsFb0DIJemz8GrreV+z2
    pLJY+0dinoc3juSalXpTmNO2a+41vDdDyG1Elg4mqvxU896kjXZr453bSuAKl+WEa4IA0E
    tKLlDOvy8F7eg1aR5cwdIztb1Na+haIstIDQMaTQbNXTawYx7LhLec/mGzQtwtwzUVDMgJ
    RdzktEllahjN/RSa7GIapsGpUsgzWStUiRDpE/PAHIzyyecfZXa5IN3/kaMwvcmez0H+bo
    R7BgDaVe3HR4BlhvPWmGjIQqJ6Rfdo/6SVHaUxigqmiJ0HxfmbR2afvYgxRCOfp/vOO9Wj
    N95+qgP8w81j5V4agg1Kak7OrivUuterxvipQjlJacSWAe84EY9S3wkUNJ2fUahCf3Lcxg
    UfM1bgBthIWI9FJEH/JfwhbWwG6/dLsH15PCKBkxKXeyNVpO0PE6skFYyjQTEQTtv5YW9p
    xPIvDvC1NbwQxfbBqxVIYfz9a+hIlY04EMr525mecudGLpZrWal4ZsSysnGY9m04mPvE6Q
    ceiZcO0SpkV0o/y8SILCf3voX7+2/ElFKSdr7q71ZZsUaVi/5wWoqB4rfcFA
X-ME-Proxy: <xmx:HDwZa7OiKVS3SyDaR_8f3PQi8iId-L9Vf2o6MQQ7yDOZDdZr0_Oazw>
    <xmx:HDwZaxJW6kSpk8z16FD83bNjnMlVYmT63csjjQUbHGHZECzgKySCWg>
    <xmx:HDwZa-FP6xFfSbtY_FB885CoER-8UmszMPzo5URCysM33DkKsSudrg>
    <xmx:HDwZa6AuDqsEWOXXrmhrtC6qMsZqocKyDwluZCUZECrihI9Eoh_XnQ>
    <xmx:HDwZa7tATpBPtxeJjmfZESrytPmaYS8tHOZWdMHFS-lR79JhfQ741BrS>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 06:31:36 -0500 (EST)
Date: Wed, 09 Dec 2026 20:31:32 +0900 (JST)
Message-Id: <20261209.203132.427080988478511294.tomo@flapping.org>
To: ojeda@kernel.org
Cc: tomo@flapping.org, a.hindborg@kernel.org, acourbot@nvidia.com,
 aliceryhl@google.com, bjorn3_gh@protonmail.com, boqun@kernel.org,
 dakr@kernel.org, daniel.almeida@collabora.com, fujita.tomonori@gmail.com,
 gary@garyguo.net, jpoimboe@kernel.org, lossin@kernel.org,
 rust-for-linux@vger.kernel.org, tamird@kernel.org, tmgross@umich.edu,
 work@onurozkan.dev
Subject: Re: [PATCH v5] rust: compiler_builtins: Fix silent trap in
 prohibited intrinsics
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <20261209111957.15731-1-ojeda@kernel.org>
References: <20261104231007.1240323-1-tomo@flapping.org>
	<20261209111957.15731-1-ojeda@kernel.org>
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

On Wed,  9 Dec 2026 12:19:57 +0100
Miguel Ojeda <ojeda@kernel.org> wrote:

> On Thu, 05 Nov 2026 08:10:07 +0900 FUJITA Tomonori <tomo@flapping.org> wrote:
>>
>> Move the stubs to a new small crate, core_builtins, where panic!() works
>> as usual. Add the name of each stub to the panic message, so the stubs
>> are no longer merged:
> 
> Looks fine -- I will need to add a diff like this which adds the crate
> to `rustdoc` and `rust-anaylzer` (and the `<...>`s avoid a warning):

[...]

> I would also add a note to the commit message saying that, since commit
> 73bdf8773de4 ("kbuild: rust: disable function merging unconditionally"),
> the stubs are not merged anymore.
> 
> Does that sound OK?

Sounds good to me, thanks!
