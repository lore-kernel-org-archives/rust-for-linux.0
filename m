Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795961119;
	b=5NYaIF33MJ852WeakiQxhA7/PBo0nvPECm0zOB0TUnFFbReu3XCB5Vt3+VQEoK0I3sr+
	 X8R5vvOLEzXjsMj75/ODX9ArIiV3mmhpBYVVrp8vxhxtJXXqMwfi19mjW0+DCXSa50xSe
	 jjpVhO1iT1ynLrwd8gqcO4/kQP2oCdGUy9uzM4b5Xo/XfiUB02RggcJqFowAJ99g/ICPD
	 JdV0ebewfRBlH4m8wVbugzDTjytF9aDzunSdKTJZMF+9kDKD3M1byGhUlmGulvBMWhguC
	 Capy6cjPm6s86aS2wNF0v9xJZNit7d2mxiQAStAQ6/3ceUQ7buoYoWfk8q92mrDqF/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5i5w3lXKD1c6H8ZLgf9GHDUTrmsUiJEBSuVp8nn+RSc=;
	b=WOyGRJErx4UhNEujpRm3v7DWsY8+hRzkarLglTHXJ94wL3JKegsX1QRifTk4eUlSFEdU
	 BbAIg3ZZVBoRB/E1wNMeIGBSU80b87wy5vsVgqbnc+cAp08TdYP0EB4Y9C2v86Pi/E1cM
	 v4gIpAS6qk74sgRDz4CnoyXoVf0jma6ONPaAG28Hms1kNh8wGhYS53FyeL0mTVdmeLP0o
	 2uIgnnkdcmwLm7eH+5htKIxkDFEu0jAQY5955+N5NwXL3wwUQ+iN/y+Ha5uqXUfjpiUuZ
	 hHWyzgeznj6wN7WX7Z4wyVvM+ldWEgMtEsWiYL5J69ENzB4Kt3goldNyiBGgw0TUMfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOcFtvkU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E592D606A31C
	for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 14:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E592D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOcFtvkU
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ae10409ceaso9736431fa.0
        for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 06:05:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795961117; cv=none;
        d=google.com; s=arc-20260327;
        b=HyRC6Fnq3bIvqssmqhcq9rZP3dR0Hdbqb11SmTuuSDRox9w5TrIoMjy46N15TejFgQ
         ErjVmVFU84Z3tWW5igImKMv0uos7g8+LlJpOX5hXdVN36UoKEhuqG9xej5J/hxiUITW6
         VleZFpN24vHiIj+u1Rv8KYi1EegJ99FSKUa4zJBdNRFf27SfZrlU9kFHRWuvTXVZVBlk
         ngRYiYrxcmwVkj8q9eGTX0AMy1qUML95ovBEbSCjLsr/5wLc1ZjFO88voLWSzt4r1ZBp
         fHlkVhZ7Hzp4cLqOnN0ASGchD4WiQEDLS2hIR3IpQik5fb4S8eE245ZSqX4k5mfRIW63
         KHyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5i5w3lXKD1c6H8ZLgf9GHDUTrmsUiJEBSuVp8nn+RSc=;
        fh=ePgrbczp4cPF9KMHIUPiF04cqL8UG6Ufgu4/jLCGyzM=;
        b=pYFa7kujgQenlQHvtC1B1eqOwnh+haEd2O/4wjj/k5IbBcfe0H8j4zVWBZBDDd5xNF
         t9pHrhx6ZwL0bA0fFLwNdgC1bdn58IpAZFTITGTlr6Txgmw5zZRhm2Kad3vrw33XsLoa
         j/I0EUKHEG0JjwTOWmBr0ngL7JdfDZTAD+/iEB57S7JqHPQ/v6egUaU4XwcIw0Z09fXg
         yUq/FEOdcpGkrNRl2Uj3JRYap6jb9CoFbr/wh9xiUyc6MJyHAZAiMGDui5iLuTeKonSW
         AyXj3MQqYxXbf5R+uv8wGoQ9GBS6pkt3AEuMvDMreOLJN1FPLlGgHXuKMbHEGmKjXcfA
         HJwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795961117; x=1796565917; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5i5w3lXKD1c6H8ZLgf9GHDUTrmsUiJEBSuVp8nn+RSc=;
        b=cOcFtvkU7+kJgQYk3qqjm2AJh9PoT5KDzShzsDLuXHR/hO7RTtZxi4iU0CEbrrtl6m
         NwA3rKIhxCNw37s8GiOA2UERkUXENL3GP5elTPi1b/HXQ8ec6jV4h/Ng1DbXRZm1DW9C
         5sH2qDXPP4OODEq2mTIFgsn8KCO3rtR4NZpQQCsBWfr9XOd+qUpi4kkTO/sLi9pVYba5
         Nk2txBZxSiUqohiwGiZmkwPiWL0gJIXUlaeO6HSfpx5ccMwswgct3JlX+ECgOu3CI435
         tH6zjtgKJ15icQFNdhAyYWOpiCDZQLhaVVj0ormNsM5s+z7eAH15wOl8gLc/eegbfTBE
         6jUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795961117; x=1796565917;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5i5w3lXKD1c6H8ZLgf9GHDUTrmsUiJEBSuVp8nn+RSc=;
        b=BpxULFCEGUIIGqa8W1b98El3GO04YVNCLiovQJw9KOEnsIr0UYQc/L3RxjqEPvkAtV
         UScibYd+Gi8ejlV87XG9VWflez7CPU2pmwA9mufcl8IScxzDiieGV3oXYDRO9efuxGhk
         +vxO9/U8q9Cy/7UaUWze2fbk9PO+TFj+P1WJY7Yn513/80qllZz1DB5aGzjWkwEOeI7f
         OiQjoJb8EGZcbugS2sWNp5wI3YL3P0m0Or+Ye9YxWsSSasM7FUC7HyzcGnTEpt89O0wB
         AMQ2WdUYjUs9vDE2lBeghPpMEhbDMfi241YzKlkCMlJruyhFTNAl1SwfBkQlJIXI5kM1
         ZC7g==
X-Forwarded-Encrypted: i=1; AL+hErH/3YX1YFQEBPyzbQFv5HealXzMqStdF5E7E+nsTq/P7H9kbBnxdhE91aVuTpe3Uah6qhJVOljweiudgWEsig==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Gs8OAZI9t1ytJy6YvBH8C1XdOZLOP4Rl14mDXdRHwYr5/yfka
	Fx9CHuSOVjKWmp3bStsdLrN0nUNvQDShKs/on0dVhsylylr2onx/HhGGPc4m9uJhEpE8D7+RkGJ
	gcX5avRsjI1w+fqgv7Is+wVmP2l08AFprzcih
X-Gm-Gg: AZFdTZeaY2ywnUQ8BI+n9gL/d7KcFpuh2asqca2jVfofNT7+STegVidtBCfI8+7MtiQ
	X8eUfYQhvBmanAEzqKLlsqahXexq4g8K+Er60mXeZP0JJ0e9hGNNIf2CLN8kG3kNXS+LcUOPlud
	kRwa9boMfO7g8pjYcsfiIzosvDRfGwJCmW3mjyN/q5Y3h3G26ks6ftxDxeB+X4m9UIjV+NwML4G
	BNpKIhsytqhyJ3etFL+Q0Kw7fjFJKHbRiPyNAQp+N3noUE/RvazMumGSjEh2IY8/i29aCLiZwOv
	O5Uh1OPHXsAEFU0Y44YDIi2eyc1TZ794GJs1cdaNIbmYodUCB217EsDpANhjGrdSZSzXalU4MH6
	sl7bMMeIh9/p7I6D3W3SGK8+GNyu5Q5KAJLIO0zlFmh3Cji1bq4RO5segdQkzIIi7AbLvL6j+oG
	vY+ngNdLPp3wudmF4VqY5R0esQMSvDCw0AjuXtcIWq1bYFLRoHF3bZ3tQIlqbXU3HfxVS39yuBA
	eoV5WsagMnLjzOVsN4aCCSxhYPKThZdXIfkjwLcR5cWqNkcDRloTmrLSjVsl+lTmBrp+RoWkQ==
X-Received: by 2002:a05:6512:85c5:20b0:5c3:2506:4c1 with SMTP id
 2adb3069b0e04-5c32506083fmr3464413e87.4.1795961116867; Sun, 29 Nov 2026
 06:05:16 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128175631.27887-1-adhyanshverma2010@gmail.com>
 <20261128194924.53915-1-adhyanshverma2010@gmail.com> <2026112904-swimming-error-d7d2@gregkh>
 <CACyGsJ3o4Fzgderu3+ZDTkgantnZyUa5r1FOpWWUo+Rc6W+FtQ@mail.gmail.com>
In-Reply-To: <CACyGsJ3o4Fzgderu3+ZDTkgantnZyUa5r1FOpWWUo+Rc6W+FtQ@mail.gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sun, 29 Nov 2026 15:05:05 +0100
X-Gm-Features: Aa3M54pf-_oeY_F1zzC_uHO2LUi-u-JkgTcz2ea8rNjGD8FspkqbHJsQnfvA1mo
Message-ID: <CANiq72ncQCyXQhSK9uUZ_2fp1YK9JdzzPv4fyteiyUVGjTuJhA@mail.gmail.com>
Subject: Re: [PATCH v3] rust_binder: unfreeze process before returning on
 allocation failure
To: Adhyansh Verma <adhyanshverma2010@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Alice Ryhl <aliceryhl@google.com>, 
	Carlos Llamas <cmllamas@google.com>, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 2:54=E2=80=AFPM Adhyansh Verma
<adhyanshverma2010@gmail.com> wrote:
>
> Understood. My mail to vger had been rate-limited for few hours,
> so patches piled up and I sent them all in one burst once it cleared.

I think Greg is referring to the repeated versions for the same patch,
not to the independent patches (i.e. it is fine sending 4 different
patches in a row).

For instance, there were 4 versions of the `BR_FROZEN_BINDER` one in
~20 hours. I assume it is due to the Sashiko feedback, but please give
time for maintainers to look at the patch, because it may be that the
patch is not needed, and thus all the versions not needed either.

Each version submitted is essentially a row in someone's spreadsheet... :)

Thanks!

Cheers,
Miguel
