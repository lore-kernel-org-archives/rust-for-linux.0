Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243801;
	b=k+WusW3xM7TzU6iHOZFWoI4XvTwvwt8sQu8zI/rI3s2GtWS38WqqFRoJuplfPaAvUrQx
	 BgjuOcarhksSqecIn2oi0LZ0plRcQB0LL03+qKBVTqLwvHwtkASdQfBt4EojvH8H4eQnG
	 v0joME48j4VQeaZRuidSss345SDq0Ms3pP7jerLR5PpxD9lJJWwf9GQ/key9GoiBkAVIN
	 9vSOLfzML8uh6hiN1wFrjFAFBtYUWWZ41dQ3QR42P4ru5AdoUu9hVF6rdur8+HNso5sYR
	 rnzQLYiv2kSmZknqo3uUUl0c1/kdqL61cOqX3n8ruY1wIaG/U9L1zvvZAtJtQPS0Clw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243801;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=DCjuhOtQ6zTiIQIgAssnNIUDSSF6zUdPayYc7g3VAXU=;
	b=VsBQbfW6LGS1NZ9rZsBnbfC/uvIHRo575vCvBCWDsI8+O95Xa+nFeve63k7YvpLhWViH
	 kw+avCtLVAiWPsvowoXAzkAmK4tF4lQwVJG/dMp3GnHDpLfGJHH0q/5X3LppJzVc53VkW
	 9SUph8sFzLxpUvP9ItLqxR9SRsuvjmLc876C0mTl1Q1EHvj6kE/wAnx9+C+Tj0edazaG0
	 4yW9eTymQ5TNu+7Zd36acljc1AZd8uWoYAtgfFIV2z+vgvcsj4IYQ7EvJYdcrhfnEKLT4
	 1V08PyeetR97TEKzH6HdWt1+EjzF2okDxt0rSpYfRI4/NYX8o0PX+/OI3R9cVzA++Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=CBWqox0D;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Jzpg5tsI;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C67606A327
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 10:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C67606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=CBWqox0D;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Jzpg5tsI
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id E17CE7A009B
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 05:23:20 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 05:23:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797243796;
	 x=1797330196; bh=DCjuhOtQ6zTiIQIgAssnNIUDSSF6zUdPayYc7g3VAXU=; b=
	CBWqox0DRDuGBIaMYJuIIwJ2d0RM8XONDMNj7/ATTaJihZxLJtrcykU9zdb0uB3t
	498wSyh5JxySjiKWxAuHMPDiaSBa+pj+OXcGWs93WRZdOIMG15e8F+3YL4OYTffq
	e8cpgnHLx7cuZl/wyr/JVXmmh35lB1WjRlvKBsQZEQQ/3m5+jLDIuDt/hHFxVa1p
	IuSP69EnRKuEPkPCR2DyTvTileJcBm6eMu9GIy9OqRm3RrdPHMPgrbdU/6nInc9X
	gxxHtrsDtw/eR8qLLGPRpGG0pOGhFz/zk58/cUhc9zi1SQhIwTnYu2QzWz4uDEWP
	bRFE1Owbr80jP2gKg6/TuQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797243796; x=
	1797330196; bh=DCjuhOtQ6zTiIQIgAssnNIUDSSF6zUdPayYc7g3VAXU=; b=J
	zpg5tsIAB2U/nbBT5AefP9Fd08NlvNP3a2jVJ2AyHMsooi8v9/J23J74PnTW+AbS
	GyWD8WlviDtqaFF9OALxWWSvt6elB2vXuSeZvhcLAqbRaBzZkC+OrtOswlTqfPv5
	R4dBnAbHiGVYgTXAGO+b0s23iEC48TZmlPKY6fAXpoxoyUPV5BwNt3I+MoE0hK3Y
	f9w64zjyrARy/Z29Nbn4QL+VYM8C3RBbvB3NK8std/8SUdxAWkQystsDDFp9NPtK
	5nORxmKKbpRJ2lt3QiQ9Aw9VYUACrOiT7hnoLxMtHECNobSkLR4ZJxM5GyiUsjzl
	jSKYOVS/IYiXWSKrAhM9w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797243796; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:hbujpbPWLTKDU2RYCXO+ETG75uVMCkwfTn3RjWYWSjTeRJC
	SZWi6AxBFTLVRJISJ9UaDw5ihDPCan/6Gv7sTI3C84tHZniUiIK5h4hh69Amqaw3
	GQ14xysr+kDpxT34gWKMT01qu9UE2Fx3O7nJfTQEoOeunytJRIDxJCdjhw9egJXj
	lzHDPGR2j0CoP7A6xwwOO28dNIx/Craa02TGxMZRpZwa09Xu7v5WlcTwQ5NImzDN
	SNyKr72Jd1GtXu4kyIpEsNaeWtCKB1NhNn650cA5CGcVL8+0iqhlh3IZIfgjm47S
	dTmUu8L4LaQORwBO/s+tilLZQ0b0KSWx5So8tdw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:DslldTPX4MpBVc5ioV0oAGEUTb5MQwVO3ALxOGvrW9w=:kuUz+heeiJlFU3m01hRCGsukGfrx8QX/k5oij5cLrxM=;
X-ME-Sender: <xms:lMMfa3XmtWP8ew5z7uJdfI2By_uNCV0Ny0KQy-OHDQdyk3OauE6Q4w>
    <xme:lMMfa3_WoDVlKyYt-qlTpeyTcxcfD9sDG1cWDTjSKigiesQtpnMoi__Ish-oZaiQ1
    ALPC22rHeU-M2UCXEOIGwhQ_NgIuHt8DOVjC55kmbXeS8oJat1a7uax>
X-ME-Received: <xmr:lMMfa1nGCWCXST0C-12MfD7IeYJHq_1u7VozmHHzixjcLcixmbFkARWsH7NjL9qnoD9TmRIXlqpj9au_G4b3iJ1W>
X-ME-Proxy-Cause: dmFkZTGow+NQ3Q7gZC+0xhkzuyH+JGejvkHsABnKQyl4VvD2YdecdDq2t6WbXHKC3YqqJz
    1DN6RktxkTYDVfIn/mH64IpT1eps6nc3KlLuvoucsVQUCwPU4+GrNYKgXqbuCXsWO3Vhjf
    UO7h1zWdR+KMXp42F6DpNJWgHsR75vjgGrsMhoz+KvnfGOtoqgIjH/bXgzFWu8ahP0RMfu
    9AbaGbCuAM7oLhAvTmytag6A2c8y1HFXE0cm3oT8nODIYm6QDVljQICQZYA/H/gaQPkabU
    gJm/WDkkbYrXetP9VU37ig+khYa4OAYDUeCtcM1J/roEkXLe6gLCUhQNLccNogHOTh3gQb
    RJ1KGrLfqqQ9m6JO9TKl5yP2cJk6+RtfRTELeIjrXcbHaUcLKnB0eTTgZj4Q7+FKraKd1d
    Fpitz2t1QLgwy+CIDM50K2KhRwelqHFx2YTSnswlKCM+X9OzSq1GnnttZssrPqXeONMYBc
    7bruNgA3i18HLO3ZoHR4bg0Ai6DurQ8vRHZHX3NJtOaOoWpZIS7aW4Wa8y3q/JBHdhZJeG
    glQkR74CTNShiQsgnTBXqnHCHgR6FQRDrcrqRMYn4baIauRZub8+oCeR0aa40jswLK0Vae
    1kgtDHQrEM+SF1nNRT9ohqU014HVvOJwdcMGroIxuHnIcMvvar5o70SXUPMg
X-ME-Proxy: <xmx:lMMfa6Kbx6XDJhCmF4EwNCN4qwDflCriG3S4akkNgSjzzBWLYwHyOQ>
    <xmx:lMMfazo5-io0cPHm5bqVr8sWozE8KayWy6g6ODEywQN-yCdq2ynDlg>
    <xmx:lMMfa_TYe23-7RgqlbjxXI5mbtAMwtYdTv13ojCtZSsUpqeb_t-V_A>
    <xmx:lMMfa-5BiB_hcgirphhL469yTRc2FeXEtSiYt4h8ocsicTcpJUY1mw>
    <xmx:lMMfa8mKbUlsWYNTB7K57Rh42SyL6-Lu_yxlBw391bMz6Zx-lfm6sF55>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 05:23:10 -0500 (EST)
Date: Mon, 14 Dec 2026 19:23:09 +0900 (JST)
Message-Id: <20261214.192309.108705065186563018.tomo@flapping.org>
To: engineer.jjhama@gmail.com
Cc: fujita.tomonori@gmail.com, tmgross@umich.edu, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, ojeda@kernel.org, boqun@kernel.org,
 gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
 a.hindborg@kernel.org, aliceryhl@google.com, dakr@kernel.org,
 daniel.almeida@collabora.com, tamird@kernel.org, acourbot@nvidia.com,
 work@onurozkan.dev, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, netdev@vger.kernel.org,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v6 2/2] rust: net: phy: pass &Device to
 suspend, read_mmd and write_mmd
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <20261210-exp-phy-rs-maybelocked-v6-2-9906ef758ec7@gmail.com>
References: <20261210-exp-phy-rs-maybelocked-v6-0-9906ef758ec7@gmail.com>
	<20261210-exp-phy-rs-maybelocked-v6-2-9906ef758ec7@gmail.com>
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

On Thu, 10 Dec 2026 16:10:22 +0900
SeungJong Ha <engineer.jjhama@gmail.com> wrote:

> phy_suspend() calls `suspend` without `phy_device->lock`, also right
> after the state machine drops it, and __phy_read_mmd() and
> __phy_write_mmd() call `read_mmd` and `write_mmd` with the MDIO bus lock
> held but not necessarily `phy_device->lock`. Yet these callbacks get a
> `&mut Device` and can call methods such as set_speed() that rely on the
> lock.
> 
> Pass a `&Device` instead, and document that genphy_suspend(), which
> takes the MDIO bus lock, deadlocks in `read_mmd` and `write_mmd`. Update
> ax88796b_rust, the only user of `suspend`; it only calls
> genphy_suspend().
> 
> Suggested-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>
> ---
>  drivers/net/phy/ax88796b_rust.rs |  4 ++--
>  rust/kernel/net/phy.rs           | 36 +++++++++++++++++++++---------------
>  2 files changed, 23 insertions(+), 17 deletions(-)

Reviewed-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
