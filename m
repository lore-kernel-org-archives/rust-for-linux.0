Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881135;
	b=PnYnOq3mBq+tXGt83KFnz0qy4QqztmtlvIJEXStYbFmxG88oXNUSLs0+41PpT7x7l5un
	 CUye/hkYxDgox8hTonDdnBmDXvyMtZ16a55qAXODKNIIUsZEykxWUZSED2cRR8A84jdnw
	 yVbQgYDDsHVXxIsNmexsiPaLJo8h7oAegMg0W4ZI19qcRBq4rSIBgJctjTLu3ggBcQCZl
	 vKmOj+hCBfEKV2hWddGalz//BXJKw3BZPMRT1MB/WKrDg6eKA9na59G85ZN+vPggJVPaN
	 jsPMCo7mr30Kh7P8c2vgF1Ba1yJWoIyX+4exbsvOLD8orAaTq8ZFA9+MwIZ8Zl5sAhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881135;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=aWwBpFA3KfPPWL8DaN/lgpN/Tcljfu0/35FrLviZ73g=;
	b=1xqrDVTZsQhFdGLdMkvpbOsr0nB8Wo6nKrQsP8W/0ZxgSUaqXqpovXwoxz0190k0gTNG
	 GNlnuI3UAZFx9skM3AUOp2wjIXlYLbcEor8NnGCnw0MOYMIFpI1gBYGtf283rE2NuEywl
	 vTvr8RNwaNBGPfrAzoFm0AruICQZt9P4Qf3g6GbEjGYh+eoCaqN8tWX9rMuP6BV3cG8GF
	 tKwyBpvSY8dXf7iht2GRWRWl4h+HW0YFV9UnQe0jPfFP3mHjJb/QM2Xr4NYW/zIdlXfWO
	 uKQ+W2mwZ8Ej0CbHQVr38CM/zR5fziYRx9fKW7k8+74VcEuS6MN487ZXAAuQ7Zt0yPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=fNIqreew;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CtjFBOYG;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2718B606A31D
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 05:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2718B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=fNIqreew;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CtjFBOYG
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 5661CEC040F
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 00:38:53 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Thu, 10 Dec 2026 00:38:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796881133;
	 x=1796967533; bh=aWwBpFA3KfPPWL8DaN/lgpN/Tcljfu0/35FrLviZ73g=; b=
	fNIqreewkQxusK3hPFUAozHxy47SrXBHxXHlHKT7+2HxGz/weYvAriv0GdyCue1l
	SDyeIzz2xmDH9TRGaJ02I+8LpUYn2ozuEGr8OXaIciP2MnkCUxc9ETj+GiD4HTY6
	4zNTE3GsdNFskN9nHEcp2VSnNeWZRaNpF/fjtE/ehvL0fEXxcH6gsWLsD7bfVI0M
	xXPPP85w61KLIamz8xk2sdMfHlLViSfvhHgTHRundRgg1YkW4BB8qRqtctyGoHnN
	PU+fnU3xetzpttXL3lhiqVqk9gZBw2Yo+PSNSLjpMdQ8qLHTYS8iAROAdp4O8S2Q
	YWTe+UyLzMAvifD3pzmSVQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796881133; x=
	1796967533; bh=aWwBpFA3KfPPWL8DaN/lgpN/Tcljfu0/35FrLviZ73g=; b=C
	tjFBOYGJhwBJJ2JVwiw2NV1MBDITs0bh+QUqXIG+JgNkzI2Tkhp+qema7IPDgvBN
	oPqwpYz7f5vtXEtfRifgTwCuTs/Z3dHRaktC8YZClgC/fdyYng4qU4FhnbNtYxsj
	o5tafVnipIiHFBo+lK0mnBJX4dIhzJ28VXWpQgwpynBjsLUxfJEHi/IKj7h93WZB
	5A/fVhFeN8Jm3yK4tLtrV8111ZjF74ex+YZMJjBQS1xksAnVEo0xy77oEqmNjGff
	jbkR/r4BHwzkJyJCZic1S6Cgv3h0AB4YfGUC1xKeCWwhF4d/WaDjrMYplwqq7n/+
	WOb9o2WPGCIMmt11DV1Ug==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796881133; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:JCgHTOumDOFZfmrwiKh/yzDbeh19/z/TxEPiOXp49fLYXMZ
	a2dzJ/kmNCe+5eZHUV1mcpfGzZiaCOExKdtym4kZa4GLlSt6uE0W/7DjsX9siUcn
	MhCTjvhpI50GFPgLX2q0vpVGiq0xiNj7noWD5vLvZe0XKM1ZNXFJFMwDEY7lRxx8
	E6ajYQm8ub5nTf2Tp1JHs3gk8G99pzafSgrtRJKOJXykrczwKclFaUmLl4JbxJpf
	g0n5TvDmZlIpyRUC9ylzYMPUSmmgCQgs4zDBlneV3AFkMFgNWZq3YD1LrFJMyoUc
	hZY9or25bghkv+fy/SxvAhF91T5sQLJ4oCblrEg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ltLsfX/6GesbCb7NfMMN38RvpYrzGgx3b14C02LWsFA=:geTz++Aei1YHOgigCN3WLwz5ft2rvk9a0jDbz/ab/+0=;
X-ME-Sender: <xms:7Doaa1xqtPbAHBrOU6KBDsBgKHynLufNDn5tcyEkLPh6h4UesXG3-Q>
    <xme:7Doaa8xIJ68MrZ07pMQ4YYmXLCavrnZOhc87QWkeGGK0twNZk_G1uoohU5raV8QX-
    8M5S4qEj0I7fl-4HRGLdeXEa81-tAhQJ22Hk9SwyEQbjhwo-PhJ7ll9>
X-ME-Received: <xmr:7Doaa1Zd1WyE2dSe0yc9-Pcdvk5g37WgpW7TiDIYIyE4M6xI1qmQg7dY2eff4nN2kaGd0MkZyEs3EJa3lZf76rC0>
X-ME-Proxy-Cause: dmFkZTEu0zPn5rZi6iUr7ewIvvwCTT2nlucBnWHxokLAh3UoxSd1wtOBriLBwR7z0w9dJG
    qMDn8RLrg7O25ahvDHP6Iz8i01Q2A5+7mlbARP7moFpPEz2QeKbpSOnwF62DKw3SxaehHN
    rUm36KrQt7hHgivSd58bvHuhxJvGF9B64I65SPi98nOFC+MtvVkd5Q+neh3M2ccIkerH/K
    /lIPtQ8JmbHyNJAlg3z5VqshDvSoVTCYjRSiLlKF/tmXHIGL/aeMnqCHdGVOjqtZetuMlL
    67CH+xyV2rtb5HY3QeNqUrlZQl7ABST8h3bhGxRhSrYA0D+/ijpvgCp3ihr1P0U0pXg6C2
    z+dox8E7wvJbyOE0dWOf6fLIIjFMvsItv4UrwL/8GQbOsnxqd8Ioth+rlPRr4weEf8ruNO
    dgf+vYOjQ7DD8wvPyPYkxNhefWMzJ/rG6Bbmzp4o+H5p07uikajTHp6AgTIYWCrW1AxaWp
    r30rIQmRNbPczhc4KmddzwLZ3qKKTqmtJsWKt9GHE2B9K1/Qp4bY33Hl8Ouv9teKm/RtBS
    lVVGULbhfdWfJh06zBXROyfRbzPMm11zJdbmDNNkfr5P/Nh0NwDblXG5Vl9aHBm3W9ChF0
    GZAiBrAMX3osyDj8siFZnTyOIz6KprdVZCiTwxg6ZLHjf1KpNk0xgiok4L1g
X-ME-Proxy: <xmx:7Doaa1kLrfepqACkphvF9Ogisc7HSb1zzoj-4MrCynp8lKMob7xJkQ>
    <xmx:7DoaayGsmY7NuwZmkAIcChF6WjVf3uXTIwcG5yU9HS0caAGhJIajMg>
    <xmx:7Doaa0hDo1HiFp9ybpbLLtXLPcjAypFED3eKIihHA6iMXiGx-DxyYw>
    <xmx:7Doaa8k_Ecz7LSUyF8JR8mHhXrkjRyZJBfOtIMrwiBzq5E35q-q_0g>
    <xmx:7Toaa4lNsefqv3xYGQZxPfsbh9LOH1tlPbOnqvA99frCPcQ8hNaJCRn1>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 00:38:46 -0500 (EST)
Date: Thu, 10 Dec 2026 14:38:43 +0900 (JST)
Message-Id: <20261210.143843.900962606479825664.tomo@flapping.org>
To: netdev-bot+sashiko@kernel.org
Cc: engineer.jjhama@gmail.com, fujita.tomonori@gmail.com,
 tmgross@umich.edu, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net,
 bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
 aliceryhl@google.com, dakr@kernel.org, daniel.almeida@collabora.com,
 tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 netdev@vger.kernel.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v5 1/2] rust: net: phy: take &self in methods
 that do not need phy_device->lock
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <179683164663.3148.12229908057690348687@kernel.org>
References: <20261207-exp-phy-rs-maybelocked-v5-1-d4aca7b67e1f@gmail.com>
	<179683164663.3148.12229908057690348687@kernel.org>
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

On Wed, 09 Dec 2026 15:54:06 +0000
netdev-bot+sashiko@kernel.org wrote:

>>      /// Reads a PHY register.
>> -    // This function reads a hardware register and updates the stats so takes `&mut self`.
>> -    pub fn read<R: reg::Register>(&mut self, reg: R) -> Result<u16> {
>> +    // The MDIO bus lock serializes the access, so this takes `&self`.
>> +    pub fn read<R: reg::Register>(&self, reg: R) -> Result<u16> {
>>          reg.read(self)
>>      }
>>  
>>      /// Writes a PHY register.
>> -    pub fn write<R: reg::Register>(&mut self, reg: R, val: u16) -> Result {
>> +    pub fn write<R: reg::Register>(&self, reg: R, val: u16) -> Result {
>>          reg.write(self, val)
>>      }
>>  
>>      /// Reads a paged register.
>>      pub fn read_paged(&mut self, page: u16, regnum: u16) -> Result<u16> {
>>          let phydev = self.0.get();
>> -        // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
>> -        // So it's just an FFI call.
>> +        // SAFETY: `phydev` is pointing to a valid object, and `phydev->drv` to a valid
>> +        // `phy_driver`, by the type invariant of `Self`.
>>          let ret = unsafe { bindings::phy_read_paged(phydev, page.into(), regnum.into()) };
>>  
>>          to_result(ret).map(|()| ret as u16)
> 
> [Severity: High]
> Is the MDIO bus lock really enough here for C45 registers?

[...]

> Could C45 access stay on &mut self, for example by keeping only the
> C22 path available from a &Device? Or is there something that keeps
> phydev->drv stable during match_phy_device() that I am missing?

Right, I missed that C45 access uses phydev->drv. Let's change read()
and write() back to &mut self. No in-tree Rust driver implements
match_phy_device(), so nothing breaks.

After this series is merged, I'll add methods that match_phy_device()
can use, together with the MDIO bus lock accessors.
