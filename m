Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796994245;
	b=IS94wPmUmEWFmmqexPswkpVM+xQJ2i8T9J0A2HUJw/z/HqXT7MD2jw8I/CeN8jNX6HUb
	 QQ0s2DqWrEHXpdt8ToDAXo8kJzNEt8aZoB6Gg5/M4k755x1Mbs1L1oUq9m0TQB0VCkK2E
	 +Bne+W4YBlJzGBJTpd5/kdWUCsU3c9KGkVsNdLPvyXwIb63Fccwx1+3dN3HSP0Z9lDz/+
	 XYv8x0hjDqhdCrHN2PwtKl4g0LSJvL4RZBDctU33Q9n/c4IXUmT8oXPTrUv7T/uzLEIqY
	 QxyzGMRAUkGaOzlnZ4z6vvRFtQS/fb+1CWXSC7RFs3Xjcb2QqywSFuusni2F9hQW6tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fMXRkToFN5Wi2nz+AlCy/VGmflEO6QYmXT9csWrezHg=;
	b=2masLDuhtA1kZT+N0qqsB3OXed3NnbmqhrVq9ToPlM24xxdiq4EDqe9Lwox/HQ/YSj4a
	 ruaMy8rFHfBAYE/NtvQn+qA/ODHDL/290ZXb30/8BRX3CSk2ERZENiT+7WHZvmED7ZDFO
	 SgVmexq1LWsNDPzG1bF8ezhZFXnAhHH91shtfN+8V2Vz92BMek3jXw8i/4DSv59LWptOE
	 VwISP3wYyPJPhiEyTiCLrvLar/2R5Ug8VOkjRs4/rBeghzOmMBOQZvV19wzgO0+aYbl2h
	 b2PKPdJy0MJV3ClfLf5vhTYQny/bkRUCz1BS64EruxzvooY1qXysblDvbGwphAF57og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdJt7BYN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DAF8606A31D
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 13:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DAF8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdJt7BYN
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3ae3b5b1027so1257581fa.2
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 05:04:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796994243; cv=none;
        d=google.com; s=arc-20260327;
        b=eCI+wt24CX6VHK/j7YRu8Vafa87pL3WFY+5/1vWuEdbi35Bax5LFDmT96JeQGadhpw
         F4L4HtRVTmVKAJKHrtb6k4QtMRXesHyq6b0Zq3LhYVBb+sBYHVT/t7CYYrlYUl6RdH2C
         rJuo3TlzlRXAiOyrSnG6ojNC13zlXYACXt6cQ5gYhGdgDeNUheodNxZQZUdFXoNrRqHR
         v82+M/8/qQnylVYDjWfVnYznTpcj/jk+T8W3mI0cGbkq9azNmrl02JjfVxa7JbvTunRm
         qnFknBkp6SDtjMjFYmn7UUGRayCps8U/F6qD9OKxJypcbO7H4rXZG5GOu1n4J8ZLJFvq
         DMyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fMXRkToFN5Wi2nz+AlCy/VGmflEO6QYmXT9csWrezHg=;
        fh=tS3kPcGAWJto2a4Mav+uRAmlXFhK6IeEimV+f3IiteI=;
        b=chr4kflfgl+6uXVMFpsK1+1+g7du3fWEqaZUrIrPAAwwQsrODxDI0sKLgYxDSkLLFE
         /xMraEn7O9DOQlO99DUztnHqjLCjA0fxBLtbJBA0w0xdaKX8Vq+lRkMtDpKks1jfKpAG
         Vmk24IhLLdm1qqblhtzd+BIDdh4Ui/Q3fbbzQ6LrNINRv5liDsvPh1udkxMjcs6RSQP3
         9TeIIkfI3MHaOBBa+ys1n0V8ALMN577G9A1NHnn0aasgkHawvuoaxfDEWwH2P0u4tmQz
         oktAYB0ijgu7zAxHkYeimelKld309bKJRomD8l8sWT+DixJkmCzrySvdR42cpJZbCjsQ
         EX7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994243; x=1797599043; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fMXRkToFN5Wi2nz+AlCy/VGmflEO6QYmXT9csWrezHg=;
        b=IdJt7BYNnNC/jCQviTj4J+O3gZeSXHCD/bmGpjz3eGhaTzsftDdfNO1/5lz5qZBXbx
         lhNgan/l1q2qcIRsH9MwWswcICisU52EfB8QlnklnKhlitXr0ZmYDOeGKyt351bzWVWi
         AknDutjYwuvi0tFMVRdyZaFGNSosKSJjGL4DrH9kW6rtn8kcBpwbPNKEWyudQAd7AQ4j
         sYpdTvUl8amVCioAFudZAiwO45CmPywErqwUnm2NoYJr+oktdjvWxkCV5FPn1RmKZ2hg
         4PQ/By9WDFEBu6ZyezgpKznm+MfFgXSqjEZ9gyoHm6CQAju635uteCkBy9aUyZQ4+74x
         rFpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994243; x=1797599043;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fMXRkToFN5Wi2nz+AlCy/VGmflEO6QYmXT9csWrezHg=;
        b=nz/g47HGhzKsKs8SEHGNNeUEd1nDFFI3qDHFwIeX+cB97zSAVVI5tnPjILTOfbd9ho
         goXLhqG2iifKubPqe3X1cHgwsS2ljVxXVcVeTlAP2WdEoxnJTqaBP8D0gEhJLsJk84W0
         hctjR5z+P+S9MxqNGX/87svW11RSwtP+SGHeJnfIZsfln9WeYVbTx6VoAEz7rPgXDU/l
         UHIbLie4H739M1zrJasDqc3OdiBNvB24lu5JvZyddQ8kZrgIqribcN6qXJoDYoyiGqL4
         dFH0ihveDRpxCci34Lo+Mqa4IbFFTKNyaO2jIcA2iWwsxuQp9gDCKZCOPmQe80A7K3BY
         STvg==
X-Forwarded-Encrypted: i=1; AL+hErEtdjJn4F/BEb7WQa0arU3QfJzbmRrcLquai7zyeCd+AX58AAg8upKgXqo3vpsTbd5QoUinV9oaGwlQOrp6Yw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHPD3c1Bwt5ZE+KO8x2hV8F1OPAgstlP+OxVugEFD8XZD0jmvaF
	3af8BQKznaERIyOoKQsFoIMOB8jO37MM1AOcRr+RZWBmvg/h5EPPoP5qyCwCeGmAPWPHWatqg2S
	udrXJl3KcY1Er4xcxgUAEYLI8IgJ3G4Y=
X-Gm-Gg: AZFdTZfxzEly3HGl/CA5oGPdduJYmQCFTams/RDRdBPDCOmPqWtzaqzkB87OGoOb/g6
	vB9X3VBjqoNB4CqjqK+5OZmC0qvFNw3bH61JxIWjWEhktLvgN51umMbws1v6UQ8FmDCaDffbkmX
	rJJJmRQPJM1YwXED6FCMpQUhF7vW1ZD2JpmmCOy6vvRfwN0OsNZ2ZXMGwDvco3KM+40yI4pLZU4
	1uDTbae3iKXFsF5XrYCcx8wORTe9+b/v5tq+BH0ezErkiLbpHnXd20tqRiypHfPGH4U+XNTCPRB
	ey/ApZ/mVTlwZMnZYpl0c6bsUHDePPMVq8aVKyVgX4uk5HJtvV/z53Iwnuki70nFNC6qPRe3+/h
	lxA6T9kAtjAQ3YZYtQsVGwwSIvJ/5q7SdxfgIldn01Ru+w+UDp8HHLelTZlYyYIkkdKsb5zK3Tz
	bK3bhL2Mnp01ep5mTzq7rjwOZKnOFvKbl0zHaGmNxdTsiqxU3f0g2FwI4IT52SYW/6HaUEZQBoj
	LgUfKsmgTwPv1JaONHhYFNWbZ03+98+q26kPUpDvzrT/ieFpOH6NB3uYRbH7ph+VMT+OeLwUw==
X-Received: by 2002:a05:6512:671c:b0:5c5:1094:9139 with SMTP id
 2adb3069b0e04-5c5109493a3mr72561e87.0.1796994243331; Fri, 11 Dec 2026
 05:04:03 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261030-num-cpus-v4-1-6b59d5470da2@kernel.org>
In-Reply-To: <20261030-num-cpus-v4-1-6b59d5470da2@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Fri, 11 Dec 2026 14:03:51 +0100
X-Gm-Features: Aa3M54qsV_ioGekQwqF6DgJJwGNCGHiooEQTmFTnzg5dvlP_wEqY_vLO05_y__k
Message-ID: <CANiq72nY0jXfbQUH5d1jTTxMSmavwB=nkG4P+h6PLZZwFV7tSA@mail.gmail.com>
Subject: Re: [PATCH v4] rust: add a wrapper for the `num_possible_cpus` C function
To: Andreas Hindborg <a.hindborg@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Thomas Gleixner <tglx@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Yury Norov <yury.norov@gmail.com>, Dirk Behme <dirk.behme@de.bosch.com>, 
	Yury Norov <ynorov@nvidia.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Oct 30, 2026 at 5:08=E2=80=AFPM Andreas Hindborg <a.hindborg@kernel=
.org> wrote:
>
> This function returns the maximum number of CPUs that can be online.
>
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> Reviewed-by: Gary Guo <gary@garyguo.net>
> Assisted-by: LLM
> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>

Applied to `rust-next` -- thanks everyone!

Viresh: I am not sure if you wanted me to pick this up given the
Acked-by (normally you commit these, I believe), but I thought perhaps
it was due to this coming from a bigger series in earlier versions (?)
-- please let me know if you prefer that I drop it, thanks!

Cheers,
Miguel
