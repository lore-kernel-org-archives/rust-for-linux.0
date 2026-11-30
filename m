Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032007;
	b=HteRrz+SVum20kM4SzqTskk38iWx/KGgqXt+ixQ37J56kf+buZLFXYXJVHurrpU+vhjR
	 ITc4wicJcfUjvBVG5/7hSMM8fsPBjyENiiSTxtFZZunn/0UsDk6Jm8lb4dOM/DXiwCNNg
	 BAxdRUumQt30CKGwcMGc1vl+Vj53gSL5utgPOu/trjo8C2w5cRz6/cZ8/tKETkfMTL0zb
	 U22gAWoHbJYeM73zTCVlhQ7aSTnwDmBj0C1v1+iGzF1GUsJea+zpX3wFQTvdLXNDs5c3J
	 fx2/HSjUDDkV35pEocsLPDP5MGF2NyqNvC7Bzv9MsEran7dElf7sh9JpYsWfJCf+J5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032007;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=Lnsc/pAbWFGGcHlMZrBHHNME2AT21JjPtp9TZlhtCA4=;
	b=IO2E5tif7gCazCqy9gAuZSHBpx244nNR8Do8ymNpYF4wd7d9MHcHLcmK+e1059HRuNof
	 m+5VvUrLUWUQk59Dc+jveZ6/gMi27KxDqeN0OV5lONo4byIjp6DdLQD6eHSXphH9l2VIH
	 n7hlInaNdXp/GG2HTwlUXfiZy5fSAdaR0Ml+C2lOBqu6r0YaelCHzviBy13dkVHkZiez7
	 XTrVjATNYrZiWXlqSXEuSXD8cfgF5wLxAEqqUap60Ob7CYDMfQ8C5SZjnXKkFd2/xSFeA
	 aDmI0lR8aSvJTRG8nMHrYUpBrYjJ8z4WXvFuqUga5ku+IMC2TPkEsTbFqm3XsUP7VGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=YE27ZW1j;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=E12EIBTS;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4009E606A31C
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 09:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4009E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=YE27ZW1j;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=E12EIBTS
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id B58771D00594
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 04:46:46 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Mon, 30 Nov 2026 04:46:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796032002;
	 x=1796118402; bh=Lnsc/pAbWFGGcHlMZrBHHNME2AT21JjPtp9TZlhtCA4=; b=
	YE27ZW1jfsuVILohyEJWNd7mnHT4gvk9UDdbxb1Plf0Jn1iukXTArwbBIO5BK7PO
	FWmy/8dGUiN+EgKFXRVTuMawe98VvaaIjYgnV3kl+kAKhChZQfaxFVLhwcvecgnL
	Umk+furLvs4UHxqdTZXg9UfIkaKj/v1T36BJL4JjttMjqCwtbwWxzWvrjOcMZaJs
	I0UyCcHV4KZA0x3/5r0ZWDnfSQXex5mr+LCVj07Fg6HpqaCJzvdzylIMqchPdLEy
	Y6Zec736+pLWBgOiAJoyoZIWvRPS2EpLPxrUg8rAXlZcLYFSzt+sslG+qnLZoQSI
	mfn6fesjgfMCux5Q3loZsw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796032002; x=
	1796118402; bh=Lnsc/pAbWFGGcHlMZrBHHNME2AT21JjPtp9TZlhtCA4=; b=E
	12EIBTS8fz//EovHCds5mv1oKw7erxMHexKr8ygGivwodiO3ahCxZQA5TTCN4Lg0
	ZeksSbYAwhhq2fFGe5thzyEn3DoVshHHKxoagLIczXxu7OC2RwgxhbBNLLkpHCoP
	mBq50vJ2s9yk26Bxtk7FxDnbU8C2DiYur7cKdgBVIATtxCF+WfN1ts4AQjIWUBT6
	yhu+eAtGTMZxKYifGB9L5qrqpids3s07opV0fMF5RTeTmLbMTpS+TDC4e67iBs3o
	EnZ67KrKNbcczrs+7msyD85eRcE6mwhfPWZaPUp+IdMHUa9PO9aygypRhFwy7KKW
	OQvFK8oHaIL5bwsXO9N+Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796032002; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:SnOFJhQdmZUFCBqG3CCfmY2oreWFXtKp96XoZ34K7EZFX8k
	aH3vCEtNRyyXprlmR1MA7+TymISbZ6OxQOONyE8yk4jo3nqecW9Phgd4gPiptIKo
	SMe6TQ4iD5KHJiw64abxBNHXy7Bj8KkIPuDoQWfjx0Vv3MJHp64POygON43bVtof
	idJrUjercjCT2qBhlAfnRAKeiwN2DeTgVnxzJJ2MAiGApLT7KWm+5PAPkT3r7QhK
	X2PfF+WhjrkSZfoC7B3emuAP5p7zlT3fhFgauYT1ll5V7kT6fpPp+hy0UYvrkkyU
	Yp2egneiBKh/ezfQPyeaeZJ8xS+9ScBRnGKIhrw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:t3nhA2/ztSKOj8OV/pHADfg0SntnDB3FlGCTlb0PJtg=:qmkOegHf/T8ixWy/HIpzizyCd3yK3j4YC/uOJIF90fw=;
X-ME-Sender: <xms:AUYNa7UEtSmW-JNLxEsQZQGLC8KTCp1w7e6yjXusNc4uI_yRNBU39g>
    <xme:AUYNazceDNKagwl4C7HtsuflwxKVG8Lk49QinthJuJjd7Rl_ENdiZEcQTKExmY-bU
    rer9pKG54hYs9DOq2V7Ki71x_LvtfxlIOPHtXnzdiM68kRbDjaTYlt9>
X-ME-Received: <xmr:AUYNa0tO2jWX02SzzEvoNmFDj-6oeHBjraKth2GMP_P0N1xlKlNVCtyu3iHn5f775tLuV_AI07aoyTzwy6Z0FCUb>
X-ME-Proxy-Cause: dmFkZTG07pL2Q+EnsDbGX8JDermY0+iSq+FpdipK3IHN4RtfCWwLbJi0iqESmP7LeJ/7LO
    yWWrktm64E3AXqgIwujm7ckgqeKS3qT35DH3mOhgMeMCwjmvOozLzb6iS6whJD4GtXiXjd
    yUpAx6SN9sT6ZzlODQJ9egJ9nBydyD4UfpJkeiBXHNSGTPXhQXXY8uB8anWC2ba8cM5gYg
    re/D/TPKJl/9SqHlnVQEeyFIXrFkS90Yz8OhpOINsbSThFbklZcdodQYt7mz5ymaH+ZleA
    j7eWjw1a+dkvh3oemeJsOBOpy9MVfnhGscs6ISdCAq3ekR3/QyF5e6seZRl4iMMe6flkKN
    apX5PPw40ndqjqqKfROEgvW5Q5dY2VxWd9LLo2k92KxTOPfLOqogF6K4iuaOJq/ZdJbi/w
    AezfkowiQIy795gbNpTCVeObGaIheNp2+VcMN6TQEcIEq4KseVpdh3vx/Fhc9GpD3VE35W
    P1kIlkTgup5FdycNoNt/MzJqxQl2VrxhKnopuXuM4gC/BXLoZNgrRv7qAGmcstrsgo4Kch
    Hh/WHux6ddCXFLKzXwOpV87pVfq4h078chLgaheojol7R7ouk0Bh2k7rSLhsU2w5F2NYY7
    t1S7b9nzONeQDcPHO8X87nKUHWNjm5CHJPGN7ZrM1TsP3I+fSD4ty9059JSg
X-ME-Proxy: <xmx:AUYNayhvHy_PszQ91-KohTjOzAksgOYBEK7fBsKp4B1ErmXKHUo6YQ>
    <xmx:AUYNaysZqK2najvTE0TC4KdG2B97Rm-pnUUBPw_i1_pVeNqfmIsSoQ>
    <xmx:AUYNa06frceGHA-ZHTeDvKhtsHTp2jAH4EFRW7oA0zAOwkRyVC1RXw>
    <xmx:AUYNa9ujRaCNp3-aJeS3MMwptxsCi-eXHtw61ebg8I8R2Uld88tk0Q>
    <xmx:AkYNa61g3I5wY4wlrzpo1sUInsoa61bml5i737lgvWJtUEe1SUWVC7y4>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 04:46:36 -0500 (EST)
Date: Mon, 30 Nov 2026 18:46:33 +0900 (JST)
Message-Id: <20261130.184633.1152374256389299845.tomo@flapping.org>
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
Subject: Re: [PATCH net-next v4 1/2] rust: net: phy: take &self in methods
 that do not need phy_device->lock
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <20261126-exp-phy-rs-maybelocked-v4-1-16f9a10bb579@gmail.com>
References: <20261126-exp-phy-rs-maybelocked-v4-0-16f9a10bb579@gmail.com>
	<20261126-exp-phy-rs-maybelocked-v4-1-16f9a10bb579@gmail.com>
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

On Thu, 26 Nov 2026 23:08:32 +0900
SeungJong Ha <engineer.jjhama@gmail.com> wrote:

> -/// - Referencing a `phy_device` using this struct asserts that you are in
> -///   a context where all methods defined on this struct are safe to call.
> -/// - This struct always has a valid `self.0.mdio.dev`.
> +/// - `self.0` is a valid `phy_device`, and `self.0.mdio.dev` is a valid `struct device`.
> +/// - For the lifetime of a `&mut Device`, no other thread accesses the state of the `phy_device`
> +///   that `phy_device->lock` protects.

read_paged() relies on phydev->drv being set, but this is not in the
invariant. Can you add "self.0.drv points to a valid phy_driver" here
for &mut Device, and the same to the safety requirements of
from_raw_mut()? The callers can say that PHYLIB calls them through
phydev->drv, and the SAFETY comment in read_paged() can refer to the
invariant.
