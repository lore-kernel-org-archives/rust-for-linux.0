Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796081150;
	b=k8SewvVs7KnWpWzdAeIFKzfTpIn79+pWMOCoZT7S6iwATKC8dmnJEaHz7ezD2vihxggk
	 hcxSoZ8RBkqBJztL4nkKg/fIYcjIlO8vTto3ENti3R4V/faR0hQg5FMg3hZYUJyA08vuj
	 oizZhQSqwFxrcZ3LCIJQsNX3tM0r8b2v8PtKFsvSWR17F1EbQvm6S5Os/Nith8UhFfp+U
	 Niq5Pbie/IDnbwRdN2u5ora8sBdFi0t+S9BvTnxpEJ5oZSn8AIL8U8iaR8nYyU0t6UDFD
	 7kaJHuNNUcoLEcaklTtczYslMtRpf4XBDJ6eCMd7U8eosaCqigCJLhoRqQxuyzPQfjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796081150;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=7F17q5a5nxKHwWDKAfmCZ4lAdaK0iTqR23S2FK3VDc8=;
	b=MxtYVkECZGy8MicxPCnNiShaDExmMPm30BFub1CSTYbJ1wSl211sm1qja9WU4+IG1nHQ
	 zEkLnrdUDfQ74JU1UXBqxlegLZMqHySANQecXlhZXNiHYbkOqgznWbkRYfwm2Jte5weU0
	 +0f4EZeQv1aMerDoZQ+MjE0wOVRzuq8XdXw2yWwc5a+QBemiPJkCWw6h/JAfGUzDAYA5t
	 oMua4974a+3FExs5XRd1CRpsbUnteD8Qy4Ox5sE6aIpxxLhYNf83HkScCVrklrd9BuUjy
	 5qYFrstAsl/jm9PeSWMFYAv/b4Iy7UTTCi7pEwPYBnAMm9AaT2TcFwZ11W+8bz6VdgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b="G/YNdhhT";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="RpUyO/ae";
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3DD606A32A
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 23:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E3DD606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=G/YNdhhT;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=RpUyO/ae
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id D0F1F7A057D
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 18:25:49 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 30 Nov 2026 18:25:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796081146;
	 x=1796167546; bh=7F17q5a5nxKHwWDKAfmCZ4lAdaK0iTqR23S2FK3VDc8=; b=
	G/YNdhhTreaDv6TVVmx/qsCCxpxKHyXeMi7qZRFqJ9AQ7s1W19Yn9pE7PZ6OITZW
	l/JuRqon+yJaapiUUd4ufLdOQsgJ+Ec7I4Ynrv19HIP8M2Z/ttNhKxgFFYsQ7Lj9
	0NWJbRmvTjyighXzHBT3WiO+L5+77tVWoKQ7f2GKRBw3iTdmjhLr92iJFRwN9utU
	jpdKc5PkG2VAhVXFPkaM3LbFip13Rde1nWQ6IkfXBnITTp3uKUc7zYnGD9YECUNA
	GCUPkkMbusa92ApU/DhxFOkOF62KYBY4hdnxl4JCoDrb0uETTLNlwT3Xy/fko7Ka
	zmmYxvK8MolEdPEj2hDdeg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796081146; x=
	1796167546; bh=7F17q5a5nxKHwWDKAfmCZ4lAdaK0iTqR23S2FK3VDc8=; b=R
	pUyO/aefNCJUY61Z4CCYKkMAEcRIdTM2i/Y03SiJfcBlFxhbEqFsyKqjEkXYcz8e
	r8jFLDY0/fxxgPO2ug2o7al2oJq5t27fmqJEyG6nfCRl6iUgqIKPBR60t0drwBIU
	7AvdVXm6qlVRNgrq5Cd8xIB9kSLIoWFV5N7u8Zoa00fv7MO3ILuIUSONdkqrMvdt
	XSZyvAetqh5LmvuCSRX6Au3srWtIvRL09Y9zHiZtusxKe3giidAlk2OJnvV0TD15
	04SbJu/rEGgwRKIbFh/bEzgvZ40oZl3yQdjRs450HocXdVB+ToltGaxgV1iO/bKT
	aNm+oMupQaU87CLdPfBMQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796081146; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:jRIkMXJCk8wChX6qsN4Z68Cl1xP3jiHi2EERtsugUvfxYGX
	x2BuSIpknkDQQ1gnfeA2mThYVshSptGlB3qtv+0DF8sH+nxu+GHYMFIoQxmF5RH/
	fXkf4NZ6zjZZrUTttlg396zbvhxDQOVE5XgPhWimmGwLzgr+dHzhl5tmZ4ozgfev
	4w1af81Qjv6zfN/2ojjxEvfQqY/QWUjk7Szb5WLvZWHW2YS1ONU6AbiWd+71llII
	22d6nwwiH9/p0i2QbmiAxmO06iL4kiN9NQpMOg5jCcfxVvCsXBiQ0TnW4VwWyLeo
	ojhj5M9oWZTnadOPyKerjjLQXVao1hBmhWd6zmA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:nqUekLI/mPvX4qB+RgOlQS9ZNV0jBHtorum2/2wuSu8=:9sXaky5QstifaO9TTuNc1+uRFrRf7N2QQi5Je19YZiw=;
X-ME-Sender: <xms:-QUOa5kAPS3PrnRLzN8mDizC0_xILkBKkK6AN5Tf0c0sAzX0HQS3cw>
    <xme:-QUOawTJ10t78-TJVhzqW66ZH73vpyFNOLCuqJMgnfDd5erWrSK3b4J2nXIwqn2Ke
    EMV-wDMUSlwx5xy0DSxVO0UKZ6XeYLyvhNn8SI8XkmxCr0prvluptgW>
X-ME-Received: <xmr:-QUOa-VUG0GqOikTAcIYcwYlyDf-pD34OBulPHvcn8pfdZurg3OeqtIvS7-c2ZaCVbTHdLmOnirFiAdCVlYDdRM9>
X-ME-Proxy-Cause: dmFkZTEJgQs3tjqX+xvg0fYdSY2LIuT03BIAk4qa+RpKTTcTm81WcYStmkSXnyBqeKiihD
    5lppP1Xa8ywQ39GmF3owKZ9P8qnxYHvSLwPD88V/roatB39Vnr1asKPdQBiMQjyVui8op6
    CYgQW4h0tepHhyoXD3B6GR/eRlAvOMFiD9uKORlQLgzzoDp+GjalNilVg+7YDm/mOYLm+V
    LHoCOPhfQyEimtXg8vwWi2oBJrTTzuobgOBpZPp0cnydy69UHgoW7E4jqavx/gpxPIbGLL
    3BQdX2aWMDyJqvzaZDKFecMHha1ACmlvQ75ieFRqMeaPiVSGWNozFxF15ReNRI5GEXGnLb
    Z3yaoLbUc+99jQdHGMEbYeR6vx87EXNGumryQjN61zfcSuRlzP3GhOW6KFj1zCa/igqbbX
    Lv0+CtnEE+S6I07QtN6gvrvnsHfuf6xlRdEPgSElURZbFO6n9t9PkbRTkVAHpJDF894KJm
    pDSka6GeQItkoZsYloN0mFQ2wtJoAfeAVfbmXx+P1hq5//jyBaKEYcouY0PmO8iXNnAqZ0
    uTb7+FQx6L5+7O+va7fZFnH1Ir1yAqUAUCyXu9oHoKATEc9HcTizBAtJem9O8+1jgf8FO/
    dNcTatnoKKuRzlOmjztiHch/VEbuL3dgfLzA0fKLF/smpnjSxchiI+HSDSkw
X-ME-Proxy: <xmx:-QUOa2sSp3jMZYHIsv1T0ZoycPqU-eDXoMxgaAHRMeAV7-ZWLI5HTw>
    <xmx:-QUOa-NFnWapA-nBB2Wo2GNihE15wIeqg1MjDEMPUc8DVnxX_I16BQ>
    <xmx:-QUOa-pOYdikLiKDZY7-S08Z-3cps6RW0LzmjhiyqQrBx6t0vFIDWA>
    <xmx:-QUOa4uGCzfs3J5ltOkOU-9wygrae9_aSpxJBOiIccg7yKb6PAY3aw>
    <xmx:-gUOa0wEFMCNeJU0DUT7FAT7JvxGkyC8Y2VBxCXmTegtGxwCVEuLChdt>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 18:25:40 -0500 (EST)
Date: Tue, 01 Dec 2026 08:25:37 +0900 (JST)
Message-Id: <20261201.082537.1734709958249065100.tomo@flapping.org>
To: miguel.ojeda.sandonis@gmail.com
Cc: tomo@flapping.org, fustini@kernel.org, guoren@kernel.org,
 ojeda@kernel.org, ukleinek@kernel.org, wefu@redhat.com,
 a.hindborg@kernel.org, acourbot@nvidia.com, aliceryhl@google.com,
 bjorn3_gh@protonmail.com, boqun@kernel.org, chenhan0017.work@gmail.com,
 dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net,
 linux-riscv@lists.infradead.org, lossin@kernel.org,
 m.wilczynski@samsung.com, tamird@kernel.org, tmgross@umich.edu,
 work@onurozkan.dev, linux-pwm@vger.kernel.org,
 rust-for-linux@vger.kernel.org, fujita.tomonori@gmail.com
Subject: Re: [PATCH v4 1/2] rust: math: add div64_u64() and
 div64_u64_round_up()
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <CANiq72=6ZPFC_01p=+jZY7nX0qouNA+k+GP6VBNXtQiR2=HcPw@mail.gmail.com>
References: <20261118224826.2491684-1-tomo@flapping.org>
	<20261118224826.2491684-2-tomo@flapping.org>
	<CANiq72=6ZPFC_01p=+jZY7nX0qouNA+k+GP6VBNXtQiR2=HcPw@mail.gmail.com>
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

On Mon, 30 Nov 2026 18:20:57 +0100
Miguel Ojeda <miguel.ojeda.sandonis@gmail.com> wrote:

> On Wed, Nov 18, 2026 at 11:51 PM FUJITA Tomonori <tomo@flapping.org> wrote:
>>
>> - div64_u64_round_up(), the same as DIV64_U64_ROUND_UP() in C.
> 
> I guess this isn't meant to mean "exactly the same", given the
> wrapping difference between the two, right? Since anyway the actual
> docs don't say it and we have a doctest for that (`1 << 63`), I will
> assume it is expected.

Right, it is intended. Feel free to reword the commit message when
applying.
