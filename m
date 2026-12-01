Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090816;
	b=bJzLEdEUKr0cWzxOKbwn1vI2LJyhh8xF4+AvkVYwNRm4I9BpBlBAJof6ylXDTa2FlEsR
	 Fk51YEyxvlmBBA1JXUS8aMNwXERHs85atkNjIW/lwifRNm/seoksHNpnqhAU3PElbBKKX
	 sFwcRDygwe6oiIoHiRdXIl+iXpYeNtk8+FNbMD3brpVWjJUt1Uzghi2k1fvtlzTyMt1OP
	 JECKthq2mODCOx1i5KZ5lNzCINN/S6fFF78fA5ZP1k9pXeZmbLFfNmXfiRHp4xWB+95oH
	 okxox4C1GbDIt5hPv69xxT8Omnf/wpAIDTd/D1EbgLWLLKb7FUuTTINUD7E0HVd1EeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090816;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=oASwwe7CmOQVkPBWJ3/uwA2ARMDcyuDvGn9KbIPeAds=;
	b=R8aCWjEmze5ocOuQT4b0eHEDqm/DdBw3kd7RMPCL+yVkaiw82955avG4JqqSjRfplD1u
	 XsqjjzF5jM9tsWVvTO1M+FSejbHP2KsMas2vziB9zadKY+iS340VlhmEK+QJTA020V3by
	 Iz+boT/tRqBMyL/E9dfPlfurMlwFzMejjtv+RLq0fDHXAbaLt2CuoHnBf5l+y89PqHa/L
	 OWrIHFVuMuqoQZBnxB/NmWqnJIbzSrc/SbUB10uHVWUHSDOl+v+ipiBqWI3Ub4/vW8zYA
	 QPEZOSKJz9UodalrOpXLu3LIv2SPoUcaEFkOsluROPPjonEXMgVvu/pzpN1gwoomXRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=Eb3kDZaq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=JCe3K6iu;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE5F606A320
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 02:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CE5F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=Eb3kDZaq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=JCe3K6iu
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 88DF31D00466
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 21:06:54 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Mon, 30 Nov 2026 21:06:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796090811;
	 x=1796177211; bh=oASwwe7CmOQVkPBWJ3/uwA2ARMDcyuDvGn9KbIPeAds=; b=
	Eb3kDZaq2F1bglxAFnXzfp7Dv07oF/89yszgCmpzHGGjBu6aCHKWqCmUmQTou03B
	/wphgryOuqOhMlRKSmTTNR2XAGg7Ha1PcDcAwFN6txb+WjNWbM9NXk5E0iSKVL0P
	lG6api0Z4OW5k2zQ6UdIKanWb9HGvDu7uqjKQq5/IxzoF4PunDvtrbTvoeHvt9+Y
	gSMsOa/J/ICnshfSiz5PlLrgbJaCuzaRIjhY9IpJ2PEFaNiAYmOrdTi7Y3EGoQ5q
	+3wttBodErHUjdIkfjDGrEdTKotjzTiKCgOdvRWKhqcrvw7V0Gni4nCshogYLFyW
	4AXw61jI7br/ZvytgZHrNw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796090811; x=
	1796177211; bh=oASwwe7CmOQVkPBWJ3/uwA2ARMDcyuDvGn9KbIPeAds=; b=J
	Ce3K6iueu3Al4BVWb4pvMcPpmtgzrL+5B20KsefQDgzGcd/tj13Nvrxj8GS5Ezjl
	dJBme7670ci2St9FKsTtu/h+5vW/Nq0N1JCE0l2hKY2K7aOSfFKQrLOi/qwYnQGG
	+/McDAsDCunhMONLkg8W4pxnMhS6FeGz+/cpXYJVF8fYtyhwFRm9BNN58xRRsAF+
	LHzTOJT53AoN9WEYfRBuOfqOy/SvGnowO55qT79mO3qF5/fOUf/+qqdvmoimfv+G
	Ur8jXibVOTzquJGkxYbenQzq7PxnfH+JTCYZi4Pw9OrZSG4pc02Vn5zWCH8VaY4J
	3K0n49JS25sA8bfT6lozg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796090811; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:KuWez8ZQ9N27JvsQUsABYeGjwb/+5idM+P91JOiSZiWEztb
	bt2muz7TUZlsCc0kW9FJ6zL/t7KR6py5BhuTAwezL8sNWEgMq8NL/Kx6wweBKrZH
	aoCw9E0Zb2UqdoBbaiAhOjV6wSm+7AMmlQB1KSWyigUF83lg1yez6o2BgzXIVQRS
	jkJIkUsHzCFAfyQ7fMwtfp/70eKIkCSjRxSuB8/n2sKLPSYRf2ZugX8VLP53z2J+
	dYSKJy7jzSMRw2D+VoeMm0zNBskK+3wLdi1H+yM7UKrViwD7317IiwcI/q9EK/RQ
	zye2L07LY2v4S23qzYT4SCJqV8cdPdepkm44B/A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:BXlVZ7L9l9yNjhH2CP1d/3yvc7GdFYPoPNDEDA6tyPM=:qZetpIB++megP9y7cXvXHO6sys8ZSPDL9YMwzifggMA=;
X-ME-Sender: <xms:uysOa5QcJY2niKgwztihhyThfCt1NK5dsGKpZ7nvD0lFDB9slNuzbw>
    <xme:uysOa7i-Er63z-u8uZy0iT3rwRSu4PgUnTJhn4a2ZHKSqRBnYPrA98uU39882xeSI
    fx9L2Ban8Ju8EZwUD17lljr8hz_4mSK8NJwzMZTQmz-NEIRKmk2yhHs>
X-ME-Received: <xmr:uysOa9ijk3E5kgJUdHi81Nn1QUzjYb1Q0E39aVYxHO2O68wPQpoVzX9g3u8_wPIfWDzdqRjGByMFN-c-tT5wzE8s>
X-ME-Proxy-Cause: dmFkZTFr6lxIZ5EJxbaXR4ziAtb/A16nne3o2gnHCum4BQu2xXWasE+GnQbPtDstOnsrO/
    BHbIYBrGik6ZxegOF8s41PJztkrR5/GKHuZZhw6qFnLMDrNAyMfmB6wjDnyqkZuCZxIe0K
    ogdVfF64VS6OyOhpGw6LV1rmi4otY7+krA8EwpJ7mPYf4Hrxvbldc50MEPESFSmcODZfx8
    76MSN2J+peKsnza43p0NYIcjsSZdYVzXGLCmGtqDlOlhobzX7EM1k8MjUYjaW9SZ6ypu/U
    enzzNoafi2MsmTSFoz330U38gR2uOAtA4bUXnCj3V2zFt2lSSW8jWCNviYBQOmvMyUcsPP
    ymEvtUtk72GhW+sE5GLW9Fyd9E+mYHf8U0njYbs1GrgPSv+hdjINDpY6w6pYe9GC/VStWP
    PDY/2AQXnqwoTaJC4AwHEICkBzUkKXxLxdlfBKpXSjK8fbPwgJ+P5aTIZHfP7B0pW//gtf
    ebLv39N7qlzZdQN3HpOrexNuEnMp/xvjwpJTlKmITTSMx6hljaR4J6kQgjyPK7RlewLyRL
    Up6kDVmDlg4Bxg5GBb/AYzabq4nnWE0GK1bOme3NTu9DpQ1xBLFER2pd0xRFcptHrRKNFv
    0F7hcT6rinDURNGEXVXTQ7Y0pNOj1FLVw0lA92EptIVFzr9GtN5U44945NBQ
X-ME-Proxy: <xmx:uysOazZqS76Fkv-5YiC_Gvs8GFel70cI4QrMfz6pOZVJHDG_nvrTWA>
    <xmx:uysOa2V8ByEhYJKNsyYYLVQebb_POuDT7TGtUAnQlmf2E6PKd7wD6Q>
    <xmx:uysOa6hrBRHMVsEvbxU51q8f8A5YZAC11JRdi7-OupNdAFhw0UUUMg>
    <xmx:uysOaxnQjSLa7XlTlQLY_HRoCB0a9xT_wdK51uMLrVPSnsoULi6PSw>
    <xmx:uysOa59d_WLQKzndW3IUz2Opwdic816tmVLyE1e0mY11IEwB67bXxBwE>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 21:06:46 -0500 (EST)
Date: Tue, 01 Dec 2026 11:06:43 +0900 (JST)
Message-Id: <20261201.110643.1613182710699989646.tomo@flapping.org>
To: aliceryhl@google.com
Cc: mbkchelofficialdev@gmail.com, ojeda@kernel.org, liam@infradead.org,
 fujita.tomonori@gmail.com, boqun@kernel.org, gary@garyguo.net,
 bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
 tmgross@umich.edu, dakr@kernel.org, daniel.almeida@collabora.com,
 tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev,
 nico.antinori.7@gmail.com, linux-mm@kvack.org,
 rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v3] rust: mm: warn once on invalid VMA range
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <20261130141543.3699023-1-aliceryhl@google.com>
References: <20261126145257.192636-1-mbkchelofficialdev@gmail.com>
	<20261130141543.3699023-1-aliceryhl@google.com>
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

On Mon, 30 Nov 2026 14:15:43 +0000
Alice Ryhl <aliceryhl@google.com> wrote:

> On Thu, Nov 26, 2026 at 04:52:57PM +0200, Ivan Tverdokhleb wrote:
>> Use `debug_assert!()` and `pr_warn_once!()` in
>> `Vma::zap_vma_range()` to report invalid ranges.
>>
>> Signed-off-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
> 
> (Minor nit: the struct is `VmaRef`, not `Vma`.)
> 
>> --- a/rust/kernel/mm/virt.rs
>> +++ b/rust/kernel/mm/virt.rs
>> @@ -115,8 +115,10 @@ pub fn end(&self) -> usize {
>>      #[inline]
>>      pub fn zap_vma_range(&self, address: usize, size: usize) {
>>          let (end, did_overflow) = address.overflowing_add(size);
>> +        debug_assert!(!did_overflow && address >= self.start() && self.end() >= end);
>>          if did_overflow || address < self.start() || self.end() < end {
>> -            // TODO: call WARN_ONCE once Rust version of it is added
>> +            #[cfg(CONFIG_DEBUG_VM)]
>> +            crate::pr_warn_once!("Attempt to zap invalid VMA range\n");
>>              return;
>>          }
> 
> I agree with Gary's reply on v1 [1] that we actually want `warn_on_once!()`
> here rather than `debug_assert!()` + `pr_warn_once!()`.
> 
> The TODO in `zap_vma_range()` specifically exists because we want a real
> `WARN_ON_ONCE` here. Fujita mentioned on v1 that he already has a
> `warn_on_once!()` patch that works across all architectures (including UML,
> ARM, and LoongArch), so I'd prefer to wait for `warn_on_once!()` and use
> that directly instead of this change.

I posted warn_on_once!():

https://lore.kernel.org/rust-for-linux/20261130230914.739923-1-tomo@flapping.org/

With the current Rust Binder, a bug in user space could trigger
WARN_ON_ONCE() here. If a process unmaps the tail of its Binder
mapping, the shrinker looks up the vma with inner.vma_addr and calls
zap_vma_range() with an address outside the vma. I reproduced this on
QEMU.

Shouldn't this be fixed first, so that only a kernel bug can trigger
the warning?
