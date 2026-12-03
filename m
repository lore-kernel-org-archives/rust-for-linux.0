Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796286011;
	b=P/I7KT1jkB2MnHIjUEU6yYSARsnnakZLG1GYJNzFKvaL5xM3antIBGn+9jg4r5/YD595
	 1NSCGdNzNHr8hFIwHbU/3yX4blpMCYrwbx7zVXUbcCLDBNZwkTNMBlG9TzqmHLAACW61o
	 I6kmEAFRNLcIsN1fdpd6PdShNqPAq91BPVOMyzA9UPZ49XleluM/kTZwEFTIxMcX+yfzm
	 ZODrOoydDLyeTfIIRnRTnftt9/zMmiCQCKFWTAyMsVTcS8pR2GFcMKMZHjE4PAqY6Kcjf
	 W3AdEIcXSevxLFCK8/ct5KysQEHUCVrj/mwq0U+tmTPked9zHSKEXPCukjESeKk7NqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vlp6p3EFkMYom0+QIPYcM92Sx/ORnQuPBv+sZRTDVls=;
	b=4jw2DsdK2i9R/w763LFjixu9U2z4JgOq7h9SQXmuIRujS6ZeMW6xr5So4ibMAheWG23Z
	 T4TwXPf5UHg953iPuGUiF+Q8YLfusZMfciGhdwP79Yqpgs9pIwh+jCGfk4CAZTNstgyGq
	 ecEyZNZOrBXUYQkqG5ubahlAJn2rFti2uFWhqAk24t14cBbNqsakN6+njS2vBmWdW7tSv
	 ysx+Z6lg3lfQuCU8lzvbp3CrBMt/LU7qoA/V79ZOdf5QBHNZltIVDrZXyR0bn2hSom8IZ
	 eZx1ekpCaWb3tQ0ffyxOfzFLV/Vb4ZFtrASS9eyrINehpNvAdp8RJA6hlei3K/YCJdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Yt/76qlg";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC618606A32C
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 08:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC618606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yt/76qlg
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso293255f8f.2
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 00:20:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796286009; cv=none;
        d=google.com; s=arc-20260327;
        b=jISsbbq2HqQLtu5M/DuJfMrPuddAJW9PH2v4JgSFS/axgCtOcJel3Pxkj3u3p1HxwO
         UwkniS3j7/pR8LP7OMF/5t/xPR1BBihiRMqqznCIKrZERs5BTf/Jq75H9xidO2fOqPCk
         EfnsPB89hYXrzzEzwrAhS9EJwCJZQ5Cq3fBuHZU0oPbx3eLRVBd3e0UeoLIUz8Z48/hm
         sbcXpDcnINlkLsU/eljBhzH5kiB7H0ObM/aSgv71XN2ACL1F8aqPJWgiY4q3EFbD6p1b
         yItep25UUXzZonwpa02kPrZ/6akA/VavyChZkdpRDXGHj880IReppt/SugW/42U0ebYn
         LQhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vlp6p3EFkMYom0+QIPYcM92Sx/ORnQuPBv+sZRTDVls=;
        fh=6Vfa3mO4hj8oNB/MvJg+VLP1Jw0gP4uGc7sxAxLrBms=;
        b=LT4cpL3dkHRfS89PjCRJ0tdfXOJw8qp5MeAbvaFGWDEvoklSu4m0HOBhMnbuMCdJCK
         APrDg5S7TUA9l0eFnai6ikG4Dbfn11P5m6NJkOSofpxawrL4JAUctjohcUfh8C3lnuHx
         b0DWE7r2snwrtiEapxxk7cWyUKdO0k1ADov5BYDR4AxRy1cQdWh1BUrXajCCi9cTWHgF
         K38A2Y22kxWfp4bREkP1t564v6TQtGCWj0lFuj/QcxarmAFcrCZP+E5dSiMIgwLpkcSl
         TuLZO0X8xphBDt7z1DdWvCq0tLkF0ub1qGuw4xBd/0i02MfQmnT5Iqsc2Z9B0LDRmIhP
         0nqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796286009; x=1796890809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vlp6p3EFkMYom0+QIPYcM92Sx/ORnQuPBv+sZRTDVls=;
        b=Yt/76qlgCri7TzdBOt2IvEGa+zCC/fxiBNJ01WPufBFPIxkjJCLw2nbsKgQOKTkR9w
         ZYCIQ6+r0+9r1pAmiB5MH6CXmFqL/0SlDFNgbQEJ47ELgbktD2LSFen0VP64hQpZcLNV
         yxSpB1WOzd+2ISYdNHdiYHFgC8xtHRl9CoCWLYwHFMetLkKs+pIfhyTRuVIEWWjTO0oc
         H/NOVQSCJms37bIUWoKjY9ZaO84TjxP1WhWOslheXRnAzUZVNe20ZajjAAxOMVg4f7dv
         S8y+89YE9w/iPOHoiZKvjtbwfJOSBodL+z9pM29YGMpJ30f17pjwJ8gYWD1GZp01nhyo
         5CeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286009; x=1796890809;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vlp6p3EFkMYom0+QIPYcM92Sx/ORnQuPBv+sZRTDVls=;
        b=1bzkoxUdq03UYH9c6j4ujh7pfEzlwpprjQL71pwInHm8maOn5lxvwiPnM3qehL0kW+
         Th3bhVLCdr/OGiAzUOv4O67RkYVVnw6r8R6dW/oqfXMRcs0GVbrdwssFWuZcFWtyGxzM
         e2Z8OV21zMzjZ2Rf7NLZyJq5AV65m2H8hYaBpZHcCXMnH2+IkrfUXx8K+Rg+ulAuQsG/
         gvr114o252pAogGcV9zL3hciX4nbOCdhD54NqLDhGBtZLZ7ZA2E8fI8pZfRK44h9wjAW
         tajYOVCMiJU0XWQvd0ng4eIKjh1FqXKaqpwhMsKE6QnHY6VIaz3m1+l0KTr/g9lB/4li
         Nl0w==
X-Forwarded-Encrypted: i=1; AL+hErHpYkOR6Y67snagkb5cE4Go1CJwQ9kHV7p/KJD5QRrCnFr/Z7Ijs4lnXUsNX1KlKZoPLv2Omy/ltcKhJKP+KA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+unf3YH9izDSION4UrG1I+PxxNdIKtPlATtRV4CzSSjiXQvwin
	TlpZ6S2Vypr4V4YV4WBgOBRxaz1iWi9gOHsnhulaUZXk5iqoV2Rn10sMF/XpdIOMxWpu8LBpUpl
	BsoeldBXCzioG6Ahd2HOgpX+DhzW5QFG6CEZZCRvJ
X-Gm-Gg: AZFdTZch6SgflyXV9LIaKjPF1oDnp8TIhcnPEFD+63EklNeQ34UU/T3ut4oBliwAewO
	1h0G69PHlQfHhHksWpc2yF9wL9DX5CNEE/P0TTIKDGojDZZoi8N5AFHSonzw58U5EyHHv6B4u71
	su68Y6D1r8R9MX9OAGM2oHWqE/MzrYLK1OKjc4pQJzO/k4G31F0SO9TKO6l+JwqqV5NG57q1fgp
	RtJCwJvLEM82ozvujC5qT52ixYnfF9G/rgbm1nk2AJOuf1ZoPSgNG7PT88/bRY09wfb01ZhdPk/
	+zPzsxs8CqqykPXT16HLoULkXRqZSE+709YE7dM8Dd5hstyMrYRFp7c8Ni17cqODEd69vDGUwhW
	rq7R8F/F2kJLiIv/cC4J665kiyXhC5exeOSd0Xq+HVnt4CF7+pTau46iMwRb4OCxjhjFYPHCjQ6
	5E0njoH7uO5Iiu
X-Received: by 2002:a05:6000:470c:b0:4a6:ad0e:6cd4 with SMTP id
 ffacd0b85a97d-4abb759dd4dmr79704656f8f.48.1796286008512; Thu, 03 Dec 2026
 00:20:08 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203032206.1039135-1-poilandgginchi@gmail.com>
In-Reply-To: <20261203032206.1039135-1-poilandgginchi@gmail.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Thu, 3 Dec 2026 09:19:56 +0100
X-Gm-Features: Aa3M54r6FfohZ0gZo-1d1eu9YSfZ_6Jg9qYTxCi4dZcIBvU3XUvE8cTsVw_wsmg
Message-ID: <CAH5fLgjDuAi6-QQ9q9X20oKZdOPr_j71Ncnzpyzmk+dY2jhbxQ@mail.gmail.com>
Subject: Re: [PATCH v4] rust_binder: unregister shrinker if binderfs
 initialization fails
To: Poil Zero <poilandgginchi@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Carlos Llamas <cmllamas@google.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:23=E2=80=AFAM Poil Zero <poilandgginchi@gmail.com>=
 wrote:
>
> BinderModule::init() registers the Binder shrinker before initializing
> binderfs. If init_rust_binderfs() fails, the driver returns an error
> but leaves the shrinker registered and its list_lru allocated.
>
> Unregister the shrinker on this error path before destroying its
> list_lru so that active reclaim callbacks finish before teardown.
> Return the original binderfs error.
>
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Signed-off-by: Poil Zero <poilandgginchi@gmail.com>

I think it'd make sense to also update the safety comment on the
shrinker's new() method to say that the shrinker must not have been
unregistered. Or just make unregister() unsafe.

Alice
