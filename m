Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130469;
	b=lu5pNzHoisphwr9NLgN6DDp526t+CvLTEeMoXTkFMnlVaO802nmHddRqCKtbHVffdydC
	 P8U1PdaY2lJJo/4nZHFWTRVULJAKPDdX/tctvve24ytjkcnGeRHJZQ+q3THLujKNJOinV
	 fK1FNBRNmvIvVuZlg8eNTq3FakeP+UXDrPylW4Ob/RhgSblXrt4bZOxC3vP27HvNGZ0UP
	 BLzDL4GQ9iYBJbwVD0EmaXyv9puBA+QIBwWK8fx1XVZnb1EodLGEw0MEpFGefxsvHY5zr
	 JAFRkqukmgHNcJfciPa8KALsSKqL/HJxuXABUvxKZH9CwKVGBDSHpSC1eeNY2XDLzJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130469;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=FJj1NFKPu+rw7HUxNF2vXBXsWYvIVccJzU7JXo9yh+4=;
	b=tRlBkbGaV56Z+VEWZuc4IleRXZbQ1q/UhHn0v3p/xektASnxg6KY9hFVlLLQ3qr34ei1
	 V7xgexqRgHx26aNanqTjm0HJiGR3OX/X5dvJ62KoaKPxOqd61ZY6lCKKHw2r3nl8pQzzJ
	 2w+9bvWFYrxFCAOhIEMecLgywTku1X3YNkdyJCGzmwosdK5qLDJxoj8xBUv/4Cq7bQjz5
	 Oqh8guyycUqM565QvSLasUS61GioI0gZjCIeB5yDrY6YaMfVBIACfRRGvrcx19l1bvx2p
	 aiSYbPb1+heTUGYN6zPMxyZWeBDv0zk1N463fVwQAoIj9UgK25GKTKQC7Z4Skx20tow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=Zye+BU8R;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="JSyJNgS/";
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C171A606A320
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 13:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C171A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=Zye+BU8R;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=JSyJNgS/
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 215231D004A0
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 08:07:48 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Tue, 01 Dec 2026 08:07:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796130465;
	 x=1796216865; bh=FJj1NFKPu+rw7HUxNF2vXBXsWYvIVccJzU7JXo9yh+4=; b=
	Zye+BU8RHhgy46JcewRAdV+LYsnwjXuKaOIkVOleljrnZYZoaCiofCX+lIxtN34u
	bNlapm5E+9xoPCH0pNlS2DW2DdBfDHbBob88BKMtzv6hXQdn54FaBGOWi03jPlA3
	a/LBsEiaJ1NwgvIu38B32f2xX6uBAro+VfBcmvs5H4xwd2Zh2mIur99+YWJER1R5
	IVoExbUcsv9kFMnMZssUu3OKhBjOU3JaKVsrlsleGYJJiuFxuncMK3L25nRQ5E2f
	IGBNv59Obv0WNUyZu92SRPofkQL1v7SbvRSM02yFz9HlJKCr/uM4Vyno9ctYjcc6
	TxevRVv7CYeguWuZKLk90g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796130465; x=
	1796216865; bh=FJj1NFKPu+rw7HUxNF2vXBXsWYvIVccJzU7JXo9yh+4=; b=J
	SyJNgS/lKoId5qEubmC0HFCzO0vlYAyGgTMUeUw3tzc1wCboV/i8oK0LyFW+USVB
	Rri8prDd/XvJW2K19sZRb9MzjL6oyeJq7shw4AVq8C7+rdOow5iUmCxGizxhTw+7
	IyvjVYD2T4RgJOCDJH6a6hWAdjQMpROnjeSOlK6pV01xQXqOcfvIFH6wei7JYB/Y
	z3VcgcpiHvMa5/0AijOMUs257yQacidNIVSckB7suJ+2fHn3u4pP1963ooqPRHg2
	sjMkTEFJcFhCFeTcctkol/ZAb75V7+TLuFP1cN5hECGYckwApSjXaYid3oQP0cZh
	gPstgePZCUNO6V4pGufqQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796130465; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:HMPRlP9kZ0C4473x7CoI5zPjS0xJAu0fQe6NyjR3LY6kU91
	heWda/hDszfzW9/K6a89wSHXfbaQGi8/i9Mo9/YG6JzW1VTdgojHphjYaYbjHYpu
	CtyJEPrM1MWaHjjFMEJHr81vtgXzcbWqI3ce9irJFSnOg9pxTXAi8nUiJqn7LtiZ
	yK0bNQ+jXXE7+9PcdF+yruYP1/Di7YNl1lX0I0Nc+hXGeg+RuVDi4rwvxSdEOSKI
	3uDmRFybWQAQYyljmu1YKMZO/L4SYq7yMCQIajfQfWp2ULDChjZ+tJerE7F/S5ml
	tgjiQ7rjA1OLNM+ttqe8ivqrnVF3ImWDRSTC2+A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:GFhl6VvkfjF8EFe80UjvDgthRtrrbwg+yUPnNxkeSfg=:xUuQmwc9Uk4jFamJPS1JPG6r8XZKRvr0Tl+YrFWmxMI=;
X-ME-Sender: <xms:ocYOa-1-2TsCxop5IrbzHXzZpEl2MAUJEVhPt2qDyjZbUR_xfFVTFQ>
    <xme:ocYOa78UHOLn1ZwRxPNLhaK9ZSFQz3AVVv8BOP8a9rIcAEEquVB3A10JFWLCTSEeg
    -oQhTwEQ5Nb-b-7-_SejbiC2R-aDHgoX-99XzJ1rRdZkTF5VII02g>
X-ME-Received: <xmr:ocYOaxG7EhRdj57ITHXOWbKc4DyS526SkRIiIzIjq95_XQZ299jpdLwU7r4oY9I2Km-uCF-mLzj9ggk7v4Qm8OiV>
X-ME-Proxy-Cause: dmFkZTGsi4yhS9Z/PAORCI/5e2NT8dPmGhT/tjDrAQfy62g+LyOcV9U4uwB3zimPqG/sVH
    twU5QOJ/+An+ikdb7jhoTLpz9C35RWEiuzktKh7/rHRzm9oQXdeQBVjs+yaAM84ihWrf9A
    5Lv81+Wl6JaTFsrtn72YZZU2tZhj8AvuKMDXid6KlIbhwUUWln0GMRz0AHiwQEWxJWbpiX
    b/CRDpHVvITBPuB4DTFvhuWYRYTNR5E59dYzMxSEgxM7o8LsffQLR4iOf5MuwoiWJ3mLZO
    HAgSbo9XO7WXdsM7yeJV3MUwHu8eUhRUC2n+gU262c0p4TVgbs8VfSDedK42Pt/j2GDHoC
    HGP9fPWJqW/EVcWy5SWalF5b3ei+zA8su6YAX1Gz+6D49MSR/7/bs1VYXFDvGKIlza9qEc
    5qobY610bwXcGcjf51b1OLQGQAs5r7DL91ILaWvOweNWOG/WWk3Mgfr6YKEkWoWkasyIba
    gDKjlbBoBP/3AniqEsHJNA3p8eX3q2uQ/FeoS3DF8I41/ODL+qrfAiiTB3WV9erQsZYKau
    ZHA0/qhCW6kKXWra7QMgNVV+qwnwxuxi6Y3ikmsm26U8Z74fqii7VM4q4L+frFQ8BdZayg
    w52MaFnBJiDOcLfWZfsBVfVH+MgXBrfZRjSsB+Jfh40VPfw5BFCL6hPpb9kQ
X-ME-Proxy: <xmx:ocYOaxgqtmEkZPHPXqTY4PoE1tEPu0fqJ3UNDEgMEBKU5Dl4lyAnkA>
    <xmx:ocYOa2_6uR6Kwntwhkt46JL7UXi9w3WjVd-HJqRW_l2xq--Ic1IJwA>
    <xmx:ocYOaxZhMCtqO1egfavc0tt-XrmjE6dE-DsX1VR2gCWIwgrbCvVPEg>
    <xmx:ocYOa0vknByjcuo9xAJC0akp3mdX_i8ITDSIJKeF5O0rEiB5oW3NeQ>
    <xmx:ocYOaw07sw4I2s5vp6-j2OE-xFcGGbU8d4bR96RX2p4bCc-BSP58kdSz>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 08:07:41 -0500 (EST)
Date: Tue, 01 Dec 2026 22:07:38 +0900 (JST)
Message-Id: <20261201.220738.1651547911672493849.tomo@flapping.org>
To: gary@garyguo.net
Cc: tomo@flapping.org, aliceryhl@google.com, ojeda@kernel.org,
 a.hindborg@kernel.org, acourbot@nvidia.com, bjorn3_gh@protonmail.com,
 boqun@kernel.org, dakr@kernel.org, daniel.almeida@collabora.com,
 lossin@kernel.org, mbkchelofficialdev@gmail.com, tamird@kernel.org,
 tmgross@umich.edu, work@onurozkan.dev, rust-for-linux@vger.kernel.org,
 fujita.tomonori@gmail.com
Subject: Re: [PATCH v1 1/2] rust: bug: make warn_flags! take a once flag
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <DN9EON332NQD.1FXSQA8GSUFCT@garyguo.net>
References: <20261130230914.739923-1-tomo@flapping.org>
	<20261130230914.739923-2-tomo@flapping.org>
	<DN9EON332NQD.1FXSQA8GSUFCT@garyguo.net>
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

On Tue, 01 Dec 2026 12:47:40 +0000
"Gary Guo" <gary@garyguo.net> wrote:

> On Mon Nov 30, 2026 at 11:09 PM GMT, FUJITA Tomonori wrote:
>> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>>
>> Prepare for warn_on_once!, the Rust version of C WARN_ON_ONCE().
>>
>> warn_flags! now takes a bool for "once" instead of bug flags. The once
>> state is kept as C does:
>>
>> - When warn_flags! uses the bug table (x86_64, arm64, riscv and s390),
>>   set BUGFLAG_ONCE in the bug entry. warn_bugflags(), which replaces
>>   bugflag_taint(), builds the flags.
>>
>> - On UML and ARM, use do_once_lite!, as C does with DO_ONCE_LITE_IF().
>>   LoongArch uses it too, since Rust calls a C helper there. A
>>   WARN_ON_ONCE() helper would share one once state among all Rust
>>   callers.
> 
> I think it's better to spelt this out a bit. Something like "WARN_ON_ONCE"
> cannot be defined as a C helper as doing so would cause ..." perhaps?

I will change it to the following in v2:

- On UML, ARM and LoongArch, use do_once_lite!. A WARN_ON_ONCE() C
  helper does not work. The helper would have only one once state, and
  all Rust callers would share it. After one Rust caller warns, no
  other Rust caller would warn.

>> @@ -108,14 +129,21 @@ macro_rules! warn_flags {
>>  #[cfg(not(testlib))]
>>  #[cfg(all(CONFIG_BUG, any(CONFIG_LOONGARCH, CONFIG_ARM)))]
>>  macro_rules! warn_flags {
>> -    ($file:expr, $flags:expr) => {
>> +    ($file:expr, $once:expr) => {
>>          if false {
>>              _ = $file;
>> -            _ = $flags;
>>          }
>>  
>> -        // SAFETY: It is always safe to call `WARN_ON()`.
>> -        unsafe { $crate::bindings::WARN_ON(true) }
>> +        let warn = || {
>> +            // SAFETY: It is always safe to call `WARN_ON()`.
>> +            unsafe { $crate::bindings::WARN_ON(true) };
>> +        };
>> +
>> +        if $once {
>> +            $crate::do_once_lite!(warn())
> 
> It feels to me that it's better to split this path. We shouldn't turn a
> compile-time known value into an additional branch and rely on optimizer to then
> fold it out. Especially that the case here you will generate an additioanl
> STATIC and rely on LLVM to figure out that it's unused and get removed.
> 
> It's better to just have a once-variant that expands to
> `$crate::do_once_lite!(warn_flags!($file, $flags))` internally.

Agreed. I'll fix the UML path too.
