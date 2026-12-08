Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767265;
	b=0Ll5g1/YiZDLVkgtD6pECToDj3CxiH7U329f7RS7UFqsfb9nz3tRboZbQ6n5Ch0WFG8/
	 DYrre25Zatiy3vQ9phZOe/Fn3TcMsWCbQKa3ZhPM2k2IDXYwR+a+2aN+Vko3RKxEvxLLv
	 WcOX3zQyLxu28RhiQ3z6Kc2A8xRnJLi2R5QnUwdj0GTqA9Rxnl4kCWEzvHXlDtbzFafwv
	 zoVatWQARgkbwOzCNQH+CeCSqyfH0HJQEEDBIqWVQFYlKUpHSpNwGWdbUeOBm3O9CcQyI
	 gZJZLiNHtxpORGAp+jJH0fRFvccV7YY38NW3eBhXFhTKu+t7Ph/9gOB5mvAhm/H0UVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767265;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=gZYK3FgAmyYmb8Gfb0B2hBM80XPt0Pmi5rcPC5mMNuE=;
	b=JAnk8bTx3dDFEic8ejV9dcxodljTovmy9p11uIwcBw2UQqd7CSts2UKJL/ANn8zXdbZr
	 QdcHQWV4BhM/muXJcWbz/vQCm7aF/khht9EF7kZcmYom0bm5vtnBpmfZnGzP2AE++aCWO
	 EHSvyDlwzjfJUaw/n0lgN2pLUFJ69wyqwOav5WS7sv19gEYpXD2AHOpJ12UG/txw3TV36
	 Uz3XiGSjqrgQz8XJz6j57B6RNEabr1UpxIXXmgl4fD/fpr9gyOP0o8anLmqpaF62oSnNa
	 8rOq2PybGRIQw66zPegrrstjhSRCH8FQuYksAvNNnlWIQxABaJ3UpO/Mn21iRUJuXxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b="rO/XJQ0H";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fzn178b6;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D29606A32D
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 22:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49D29606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=rO/XJQ0H;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fzn178b6
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 3E3E9EC046C
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 17:01:03 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 17:01:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796767263;
	 x=1796853663; bh=gZYK3FgAmyYmb8Gfb0B2hBM80XPt0Pmi5rcPC5mMNuE=; b=
	rO/XJQ0HbQdM3yLj8zg0p4zktfAwIvgwzF4SzVlyPjwZ7dCyTe6wBcrkKO1C+A7Y
	a9Any2wcZGwDInfYA3N2yw0Y4JQzg8fzFbyo6of4cqxVFpqtBXYmfTCB+Bvo31Fq
	QjTJ9CfCLOUcM1IR6pEe6duIQCGLwCKW8uod8a1ihIp8viGSGTFChhpqjzARjnXT
	yz3rYztcCJDjsDvqMFweJN5dmFB1RUtAQ+MawWSfzXggC0quQptqk81KemihrGjF
	oq03UG+F6aVh8ccP9jVSkZAG4z3j3rUBIN8P1WHv/p4gTgErHVv9tCaPRVhi350O
	FtB+6gLuvhPa5fAtuh0qEw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796767263; x=
	1796853663; bh=gZYK3FgAmyYmb8Gfb0B2hBM80XPt0Pmi5rcPC5mMNuE=; b=f
	zn178b66bY1XxMRRk090FTkIWWKN4lDKXkpVV4ujzThzrNhUqhhFcb2DsLvW/wH1
	kldtrE2IP0zhmQv2/AYpXWDNJ3ch0XIBzf+qAQzOSLTkAHtuiGzVdFoDz/PY29d6
	MXaPUvt+luAN07HyRbkSob09YaDOms9ECMVV63QC/tH9Hp7uHWrr1uyaoVr3hiXC
	iozYwQYYeef5FWGL9aBUHafNcU8FzjyP1nHp1W8vjFdoScSVKcXjHotQo0RYDwAW
	jFTdDK0Ckziw3fFrO7vu/gSXJOjmbMG1f2AnDMpR2PI4HBQwQ83SllkQpWFXcrrZ
	ccJ3f7SbXKujtxiTWBmSg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796767263; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:FXUGzY/zJO6phmJzD4ssc38FIilX9XGxe0hLp62Sw03RAJX
	qdtwzvp9XLnB+c8GW8+1/bOZG0RWwyZfSgqtFijOnSeH0EYEqNXPVlpC1aFbMy/n
	oDdSaVjLp9LjiH853sdBHNeY2kOn77QZJttg0zVqNy14d9ULtufeVlSwKnVBW/P3
	9tHH094wQc3OVWgOmfjZpVLUJKU07f4ua6jFDzeZ5VZavQjkbuMGOIJDP4ES9lB+
	KwCJ34yGWtRXtgRBBdbJrRhg09JpcheBUFVWAtfxXmyxnDy2glZhkCo4M+py//dO
	QpYQfGI/1hkbDqdGXpPlABCrKorcn3V3nZC6VGw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:RrRWzlBJ7DjaiEKHzr1GSfVrOewrEM4C/QciwIKTtXg=:SUFXlGt7+FqDSLD6uYMW3zpobmsNPY6sQQqC+obn/t0=;
X-ME-Sender: <xms:Hn4YazTCnLSapD2CB1lvZy_6gY7wznFXY0ynIWoXZUId2hYGz1_RQw>
    <xme:Hn4Ya_dAz_8x-118HtFtuzvQotCSbzRAuxWgPjp2WmxwQU2W1IgmuCVlUtkexw4YD
    AZQLexdVaTsisyLlOSxVPyxzypenCODoNEsofgInODmar1_3MTACSUm>
X-ME-Received: <xmr:Hn4Ya_dFEEKQ__36b_NjDUNAvCmP0Myibye_z2v5I1gzD9CQw8mRG9eXFggggdwtIN1uwonFAj5enIsSHqiBNwekTr4HfT4wKg>
X-ME-Proxy-Cause: dmFkZTGETxZGktXBvm/JCDB2tp7dtXDsPt9OfSeS2BHuRCEp3vJcohutHcH7kt4n4VnA2z
    GK/83W7mBdhdYxvbwEOU/phYHI5vXwiQQVMU0QsnNLqMgUCKsVR1RLNMkHEXnMcMpu7S+C
    6uYtQvjiVnP6/jomOmW1ijzPlpU6XyNh1Qdj/6Ux3vtgRhkgX1jbfp+4+JcvGLVrgyX1SS
    ppcZGzRZ5MArNmTtkhUjUE30Nt8CfW25uM+tHmIbLneTlMOh+B7gaB/snJDTsfF25b3DBH
    g3FHswB09GyBs9B804ePo+fVnqrhRUK4KoUJ7NXlCGY3LtGckszp2p0LqMDFRD8+FY4IFR
    aIkAxz+UVY9bMVeuLGnUqBMr0Hx/Prd8ulCbevzVKQTwRqBY8aqqDBbuSknfL/UHfjKDIC
    EPAWmkBcsUt96LhhsX5xNSkko+NQzFcQs6qVphcQZKcKbD4v9vmHj0ZV8zU5cYtRgVykBd
    KDb/X5AVS9+tw4JIoVqb+I9xD+Zhgq2YbKhdP/xZOIuU0gyvYSZxIUcbqt2XQ1VHFoFwHa
    hAI7hDeaSW+ZotqYeuWy0BXdBkZtysJubIXmWO2dSYPhpvbllQtrRj1qSot7bMgYSZpXy/
    qLC+mReErPciNfyp3U1zq6UGRtdAKTWbqt38LCT0efpcNUIp3Et1GA1LE7DA
X-ME-Proxy: <xmx:Hn4Ya99Ppg6Bs1NZOhuEFKsqs2PeicpP6XMAzDotgnfQQ9s7NWlfXw>
    <xmx:Hn4Ya3N7xfYXTyx7nAUlwviv3eL9V0Lwwvd1WxOcTKY9AWwDKEjZlg>
    <xmx:Hn4YazV5HWlNEzh7ihn3c9YhN0OnIHtbbDem9WfjM-cH42tSPMPL9Q>
    <xmx:Hn4Ya_j4BIvrjvNXGSQ_tKcCC1VPfLxI9UPV5ACkTByVLoYAm8dHzQ>
    <xmx:H34YaxBU4hXp9vDh2QT8NleMG13yeaJycStOD53dEK8W4SoqFuN3Birs>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 17:01:01 -0500 (EST)
Date: Tue, 8 Dec 2026 23:00:59 +0100
From: Janne Grunau <j@jannau.net>
To: Danilo Krummrich <dakr@kernel.org>
Cc: =?utf-8?Q?Nicol=C3=A1s?= Antinori <nico.antinori.7@gmail.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Benno Lossin <lossin@kernel.org>,
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Gary Guo <gary@garyguo.net>,
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
	Tamir Duberstein <tamird@kernel.org>,
	Trevor Gross <tmgross@umich.edu>, k@chaosmail.tech,
	asahi@lists.linux.dev, linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: Re: [RFC PATCH 0/2] add platform device registration abstractions
Message-ID: <20261208220059.GC998229@robin.jannau.net>
References: <cover.1796745115.git.nico.antinori.7@gmail.com>
 <DNFJX9J4AOCD.822C29P5VZYQ@kernel.org>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <DNFJX9J4AOCD.822C29P5VZYQ@kernel.org>

On Tue, Dec 08, 2026 at 07:10:01PM +0100, Danilo Krummrich wrote:
> On Tue Dec 8, 2026 at 5:09 PM CET, Nicolás Antinori wrote:
> > This patch series implements a safe abstraction for platform device
> > registration (with `platform_device_register_full()`), following the
> > `Registration` pattern used elsewhere where dropping the guard
> > unregisters the device.
> >
> > This would be used by the Asahi Linux AOP (at the moment downstream)
> > driver [1] to register subdevices. The series consists of two patches:
> 
> Is there an RFC of this driver? What does it do? Why does it need to register
> platform devices? Can't this use auxiliary or mfd?

The driver hasn't been posted yet. It is co-processor with several
attached sensors (lid angle, ambient light, gyro, accelerometer) and in
control of the microphone array. It uses a mailbox and Apple's RtKit
framework and communicates via mailbox registers and shared memory with
the main processor (drivers/soc/apple/{mailbox,rtkit}.c).

The audio device for the microphones together with the complex protocol
used to communicate with the co-processor makes this a bad fit for mfd.
There is already a MFD driver for another co-processor on Apple silicon
platforms (SMC). The MFD maintainer accepted that only reluctantly. The
protocol and sub devices are simpler in this case.

The audio device is the primary reason why platform devices are
convenient. Audio samples are transmitted via dma engine connected via
the standard "dmas" devicetree property.
The setup of the audio device is platform specific and the audio driver
uses its compatible to differentiate.

The ambient light sensor needs device specific calibration data which
ideally is passed via a devicetree property (it currently isn't).

The functionality certainly could be implemented via auxiliary but I
think the devicetree bindings are easier handle if separate
functionality gets their own device nodes.

Janne
