Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209637;
	b=pwNexsOHJlG4tNiUNwgOWdjT59I+Lh12xTNocmNXzXguH2x8VY8c2K71wcvbapXgdPzW
	 5FXf9X8z+sBMR0v56gbgW/eS20zHhRVUjaJlCa4aRhsMsWVIyZQkGbGOQDUwuVlkB5255
	 OwXXd8P7kgoghhhlPG+cf6wcUisnvN7k9a2+4O+RlQaFdPUVM08ighkes/45UwjvQRz/3
	 eZXj+Sv4eCTDH3R3cNjOe163besLp4kIbGWjdsZ4hLRdvn+eBIGZ1DiQtxcROF28RVT1b
	 518hn/KewLrLwzQAs5cM5TASeALOuubFE+tEHCTSqVHkrTXiyr2BiOXQ6zmnIvg27BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209637;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=pJssPnVDJv0v4p8ywTSuJzbTo62etH/qwMNMq9VhUjw=;
	b=KKZHAeL2rsyVPKjTUbX0tHLjp1MqXZGr/Qi4bg5v0fsIftlyXgbVEiZpdtoJQm6aBiMc
	 j+iISusNZbjqn7GoTO2ezB2+gc2ow5aWCBMLqt67fCi7sIckfowd+QtsXCQ9dAWeTtxcL
	 ABmprSu4X8X5b7RaZ1wDv5GRIb5lJBgC3Djm9GswldulzYJL0BJEzRENxlfz4ZcM5d08a
	 07tCJ9vmQzfjTOfooRzqlOgODUD+T5U49EFEj3WJ/JvRoI23vnVC4gFF/Uwuslu0ApeIJ
	 vQgK77NN1SVgj9vcxIdmFnFIddF/vjqCE6hIa5RAV8LJFTtQKZaXM2knIyYwhvS+gxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=IzjDMPt7;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="QW/U3n+S";
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFAD606A322
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 11:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FFAD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=IzjDMPt7;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=QW/U3n+S
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 7960D7A0142
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 06:07:16 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Wed, 02 Dec 2026 06:07:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796209634;
	 x=1796296034; bh=pJssPnVDJv0v4p8ywTSuJzbTo62etH/qwMNMq9VhUjw=; b=
	IzjDMPt7CrYlt7khu6Q1DKyw5qjZUYMGBE/txhMaoIyRTsgUxStrk4By6zOA0iy2
	f22wpm9IcpHXlkGouNT3ohsY4Zqo5AQR38684JQo6Q0T76vSnFvs/RDbbmLFnLBM
	AoWsCvKsmSA/rlJLpEtBfAfF0rF8Kgi3vIwPdw15GjAZR0gJFGpBDlCYReQqYjq3
	sEZuN41PmcEn1eF4MsQW/lylKRlgC5VXzQlsX/edkEHbbj9UON/KReqru58uGjMF
	L9Mltzc5tTcldYO/HMPdfotdNX2mXeqwbRAs0i1/+S5oGRy9pk/1dHkS8rbwSRMg
	gq5yu/dWmMvHMZJ48/+ZiQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796209634; x=
	1796296034; bh=pJssPnVDJv0v4p8ywTSuJzbTo62etH/qwMNMq9VhUjw=; b=Q
	W/U3n+S3wcw+he6/cLkXBSQt7G2S6zAagPXs8Jt5PKfD3DFqFgMWYV8dp7GzX7zQ
	1+IPjuiQ4R1Mwhn61rYxGVrjjM1vmuc5uMWDu/B05HLelp00P/Ch9t1kVqacXnMg
	60Zc9B7Rh9Rmv38cIVBCrEePLcNuNidbN8PFZX+t7H6GxFvCRU/fKEqpWH9GkAiQ
	4/PvAGN1P4PAU/G7hmZD7Rgtb+NIRxUCz7vexbRKNbXkO9BZR5dUVOc6F6yO1uFd
	XTCNDBQ29ebg9tTHTOjUXmU0J3fYZV20qnykC7Lupqv5EuqOkxbFKgtdEcjpbwwE
	J+Ax0F7Fc0mtc/lP8iiww==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796209634; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:t9GTaRIyZS7LW6i+MOLwCQOvjXB9pkm9wS3+hbwXWx5U0xC
	cAElpqyT5+a9eq0kI0Bf6YKqdf/n7/62ONrjGb/VGCKS819K/Z4eODVNjVcj4OOX
	uNhY+mOLOr4mxtVIHezwkKY+lxze+WfpMhL11s/aMRUfHQ5hj0voDMAWHAWNnzgA
	3Bm8SCvYI3Wu1cq3cr8QljGHEHpxf8snqMLW3T+mrxCItajUiN3zjrBzqYLsgNI6
	GN49JaaW7rdNOGjcz+fIE9dGi8hhqoAl1Z9JHDYLKzMglnqLQkCP/7XYhsQ8M1kQ
	oKQS0bbYQiW1KzNpdProPf4Ox76yuJOBwsKEgew==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:rqD/G59QCU59tJvV1KLCEdf+OTSZCuF4ie1K1J81e6g=:Gpxvry/w0pdOBl0uBV1dGsh3xrxrNA7AfwagVvfjU4k=;
X-ME-Sender: <xms:4fsPa-GHbXHOVIVY_FbMlPO0SWj48P2LKlUG3NRTisDVk0eLG_dLcg>
    <xme:4fsPa90-qfQ5Kxkf6cTlXA_IWyozbY3i-B34vWIWQGPwzV8X8fmlERS4FZ3R4EePz
    xLN_ycP8a2CLvu6IgAXnIBH8QMAntZY9x0034vslCMb8VZuhUjb0Yid>
X-ME-Received: <xmr:4fsPa-9tQkopX3DZetyCgMNCFgCH94VM2mNE2G-lpJD5IsRo-jooqn03X5aG59E0cGg0FUfpqOPmXF_wwHEaobQL>
X-ME-Proxy-Cause: dmFkZTEfMUISpzTzwwToU+WtJYswRSx1JM+ur2P3tebmLBANz32pFiT+zVzzyBXqsQHJk3
    pcJ0IO9D7934OalteJSwrNETbqIPGyOBB+wQd7/k57oT1CxWsSUXWeMvGGp12srxgFKb6J
    NEdBWKq2wPLJatmOGwAObi52SsI5nMTUqltjnSZSSakZrutG2o/FAU/eGkdsDBE49ckyqF
    HG27FLVrCJ3OUVD+GfPBZbcJO8Vc0SXOtUuBlIyXSdHsQ9dszXHUK+pWaGh8XDMd2HbGhb
    WZ44GQUIOvXqgiIEmZ6XZwkJQxTMU/rDgTs7x4KUR6GsGF8QyqBYi1IZeWHOmXQ3cumUaL
    en4dSux380tCLcYZbA0RPGN/wV6lqQeNpHsv8+bIb9S8ITBu+NUpnz0iRslEI5mcZCLgZj
    qkor2Z3Mk7mgEuB3aD0sdzQQT3qTSYF1elAiAPBnx4Vs5BHnR7pIH0mucG7P37ru4CLjXy
    hjiw1DMc+0A2fdnXWVBmsd0fwcC6r2VziZrGcF403I+2XWyz7uj1RF8POT8bxTcZSR1+B6
    1Z4iEhgJ5daOdcZdvZi8u5PadyM6FwpQAM3PYC6xpplOPRKG1Csb52XzmM7xtkPDolvua5
    MyBM9cmHfv2AeSkDH3+sHJJ+x0TCjTuVK2D6XAA3Giqt9Pu+5vG2+5Y5mzPg
X-ME-Proxy: <xmx:4fsPa4HUx7juqrazulhhyCSuidmnAiV32KjulBhSp4XKslQBH9AKDg>
    <xmx:4fsPa8ie7MqH7p2PXfG4XV1mbJlmOXkqVx2oNssJo8v243bcZwKBAA>
    <xmx:4fsPa1_J_wmXr-L9GUfZs_rN0erC8PUfT_aprdAwYABGxM5O7KSv5g>
    <xmx:4fsPa0YdFfUb11loTIBiwmZz7UzEE6DUyKYdi3NadiQG17jMozz7JQ>
    <xmx:4vsPa3mKOgQZAw51BgZyffdFhrq3IfM2WN7kOSNMDIFcydUOjqN7BFgl>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 06:07:09 -0500 (EST)
Date: Wed, 02 Dec 2026 20:07:08 +0900 (JST)
Message-Id: <20261202.200708.657898694098339557.tomo@flapping.org>
To: aliceryhl@google.com
Cc: tomo@flapping.org, ojeda@kernel.org, a.hindborg@kernel.org,
 acourbot@nvidia.com, bjorn3_gh@protonmail.com, boqun@kernel.org,
 dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net,
 lossin@kernel.org, mbkchelofficialdev@gmail.com, tamird@kernel.org,
 tmgross@umich.edu, work@onurozkan.dev, rust-for-linux@vger.kernel.org,
 fujita.tomonori@gmail.com
Subject: Re: [PATCH v2 2/2] rust: bug: add warn_on_once!
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <20261202100617.4181036-1-aliceryhl@google.com>
References: <20261202010150.1202355-1-tomo@flapping.org>
	<20261202010150.1202355-3-tomo@flapping.org>
	<20261202100617.4181036-1-aliceryhl@google.com>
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

On Wed,  2 Dec 2026 10:06:17 +0000
Alice Ryhl <aliceryhl@google.com> wrote:

> On Wed, Dec 02, 2026 at 10:01:49AM +0900, FUJITA Tomonori wrote:
>> Add warn_on_once!, the Rust version of C WARN_ON_ONCE(). It reports a
>> warning only the first time the condition is true, and it returns the
>> condition every time.
>> 
>> Move the body of warn_on! to warn_inner!, which takes the once flag, and
>> make warn_on! and warn_on_once! call it.
>> 
>> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
>> Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
> 
> Looks great, thank you for sending this!
> 
> One small note on `test_warn_on_once()`: it might be worth adding a brief
> comment noting that `kunit_is_suppressed_warning()` runs before the
> `BUGFLAG_ONCE` / `BUGFLAG_DONE` check in `__report_bug()`, which is why the
> test only invokes `warn_on_once!(true)` once rather than asserting the
> once-only suppression across repeated calls. Either way:

Yes. With the bug table, a suppressed warning does not set
BUGFLAG_DONE, so the test cannot check the once behavior there. I
didn't want a test that works only on some archs. I'll add a comment
about this if I send v3.

> Reviewed-by: Alice Ryhl <aliceryhl@google.com>

Thanks!
