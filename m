Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990985;
	b=AJ888qZC/9sdGi5FiRiTjkuUhrr0xh4v0Ffctyq4zMtYO7pyDOz5hX+cX4Xwczi2hvxd
	 LAxmkA652K4560e4N9nGR+NoH7rQDBoEdhQqUUaXpvxa2dZlp6kzWwAeZOhNK1LlSriua
	 BGvf6Ii3PIQamHuhw28puuxMaQyp/qCxY2lIQnTssF8TIBwWVX99mqAPaLcnrGEUKHih1
	 DxO6EHFiQSOCLjRsdJWG5AOojOUEeGUgmgapiKWffgnVtZO5otsZ8G3BujIOyj9vWmqoI
	 +PlQMBI8FnBaknOFoZlm7eZD8DZ348nRp0vZwu54MwfQmzFR8c9HiDnnfiSgoikZ7aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DQaQBsj02Q8jIa7lqHt7gk3Cdj47xfpm8hhk3+NAmnI=;
	b=AClWvhZMjrpK/l0Vwot/gh8nnP7YWRrZOwToXoMoLlL23QQ/WzKi+Wc5BmXvdVW0Smzd
	 RHqOd4PV1IPZU9xd4/LTooJqAV9DyN95+GGnO9vxbS2j/sOgeugZ0XG5URpgQhe67fSib
	 57jRt/wgOhmHpeqcwVJ7OL6NQo3NGZvNHhOKOYgWzTgkZ8i+hux6fhKi8A+OuEswnFGmt
	 JSDTFeU6TrUAl8IYau5cBoolXElgi/78gbtiN+Vm6A7yq2y1GIHtKJret1llVdnKe6wi6
	 AEBBEUCF07nBvwFJozrQNPT1DYfyowR861jRYgn2ZP8Fq5WMRI5g0V9CrmfhFtdyimg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cFHqijjc;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C5A606A31A
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 12:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C5A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cFHqijjc
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f47db694b9so2479415ad.0
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 04:09:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990984; x=1797595784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQaQBsj02Q8jIa7lqHt7gk3Cdj47xfpm8hhk3+NAmnI=;
        b=cFHqijjcqss0bmjtjMmrXtTLQZ9tcvh6y8lqCTibExigos0oGdqK6heYOMriEfaljr
         GyenBxeX5U6na9c0A43qNBfFO6w6hCzni+tsOrkflrhBpIJ44lie5+zl8eNannLNpv/s
         xMdUYIOICwfDErQ9YKimQnRupGRjdWmMSqDGLPxzJ3vkOSmDiYMQu6yk5sWhjlJYupMg
         2nbAENt32c6GsSkzlI6JI3IQ+lUmXtIk1G+KHAuKNVhcyinqXa3p1Atu8Wdwp186Kdw4
         5qhhqkv3uomxPYqP/UwKlZvYnwIxIGiASvDiM4iCXT0WA0MU0Mkvu7gZVVt89/xq9byB
         EAow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990984; x=1797595784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DQaQBsj02Q8jIa7lqHt7gk3Cdj47xfpm8hhk3+NAmnI=;
        b=FRf06zMQnQsz4hNSNyb31i4VlvR1sX9fQrdhf20M4k+BOed8o4wdSRc0+EOez3I5by
         hiSHohEMZ46LMHuFJtIDKX2f4OrgekrUdOmIV50pOYFiHffb0ka46Ky8b0w8RjyzH6Uo
         ACVZctU9JIxeihUFnFAmNEOe5EWLjza+sVUvmqkmhOhBlx7q5ytK0TpAzS1+aSr5D1K5
         lTi/2Sxzz1L0Obz4pH8ZhegH8vqxB7nLjImzzsOAcaSoGPBkQJCgZcCZiGXV3SqcGWn3
         MWEiXjDnBsuwEkQ/koAnsUOCYYEeNSu5DRCHhgGi9Hof6rs3Mu3GmUmP+fqGPAxKeHZ9
         KDzg==
X-Forwarded-Encrypted: i=1; AL+hErF8LD3nqpTwfrT92s4e+U785YNfkr6krxQVYeU0pXY4K3R/a0N78XYOG3N6IiSoXjVpSOc50nE8Kp81XYgGdg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHCIsibTgQyQHJBCZKGgfEzWcZSHU5agd31ywaQVXokRcMhWubx
	95fD12vEjxnyRtVMmKdn6vC3NEcLhcJWtvQPViCUaZPwUanIu+1mw+rO
X-Gm-Gg: AZFdTZcTX3CC+YL2sxURrfjZAdat/sUWuBrsSTXHlAXBcTHVm0QacaZ6s8MPnWSnCDA
	d3O8qk5VvcBVQ42gLyamxxpsgfkyLyea0GkKpDq4FoM5VGFJLzCgcXILgP7+MFyJShEydcjOtyO
	10xmx2K/oVgY4uueynOU+6vbkTNScvewGgbZmCWVYwRff5lm8jP0s5fRaTvfQoFn9oyMp8fG8XP
	duzoK98Rxi1tauza4XfA/a/D0xO61JiFxoLNoLOH9S+9MwtDb7iU/uE8ePBMAdVnliVkeESa+Mm
	pzrHj2li2cM78uBArXqUCg1+DRCjJeduY7e81xePFsRSYdxZQJrDvvNJxn8BoNY2hwl6x8U/xuk
	aQO7cM5QQmq+hLDOp1/xaFez06AzL2YBprbWb7kqbFvyj96UcrxcG7Xf9ThFCRUwZqFAJRs1Afn
	cPY8lj37gs2l+0i9r4KOcDvvvrVBA4UM7KNHgHb6i1s6V1sZ3/hfeePdfcCeTt2bjiztaR5qT1u
	iwkgeA1vnE5+2m0DgzpNoj0FeBJbe8qnBYoGINRcsdTO8kC/XSVOrgSpCJiON0g9jR3v5Tv5AI4
	dEKtTOkypzFi029lfxwqQ+goLDR5a8KVgtdROLu1I2f3YTKqKwVcYsNYTpOm0lvhrZ9lrrckfr1
	vFsmB73c=
X-Received: by 2002:a17:902:ec81:b0:2dd:c053:82f1 with SMTP id d9443c01a7336-2f47ba07f0cmr24262965ad.40.1796990983996;
        Fri, 11 Dec 2026 04:09:43 -0800 (PST)
Received: from nixos ([2409:8a28:ae4:7f20:beff:ed7c:4321:bbcf])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d61bfsm16821955ad.11.2026.12.11.04.09.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:09:43 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Gary Guo <gary@garyguo.net>,
	Boqun Feng <boqun@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v3] rust: error: add KUnit tests for errno conversions
Date: Fri, 11 Dec 2026 12:08:59 +0000
Message-ID: <20261211120904.2987698-1-w1355457260@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <CANiq72mrfAhkde=Sw_1jZLyZFcCpKXecDCoLN_4TGLNRK7-8Kw@mail.gmail.com>
References: <20261125130930.288234-1-w1355457260@gmail.com> <CANiq72mrfAhkde=Sw_1jZLyZFcCpKXecDCoLN_4TGLNRK7-8Kw@mail.gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Miguel,

Thanks for the guidance.

Thanks,
Zixin
