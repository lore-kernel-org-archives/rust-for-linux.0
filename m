Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293066;
	b=C25693VUM9hXhyPyx6SKT6xM/tepDOBTDyvAhzc/W+7tUcUvwFwaYKSs+gIwf9Mo73DI
	 YM2MCC64HW6Ze0/7jJiDBJGVYMeVOP6+PUITy7w5Wp0TH2IwotEWRqS4nkroe6xbhAZ9E
	 BQWjoBySPk299r6CqZfQ0rCUEx5xC7hWYhg63pkOXTNzUx4fbNWmvVeU/odfYMPK+VVG9
	 3tNEUPe2Q+LwDCe0WNGxFsStpd+bwBtD+ZLoMoZdFOd/Sn6CkMN7rjXlFruj5yJVFwdr2
	 N/vdWp2o9SLO6DR3zwkWvNnhKcZap8tAc9rPxbdOnKSU3rMS3B9ox+rf6RbQUR6qHOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CATtzRVXrCe9qsjxVyIOcIrh9Y8T835AiK7U1zhwRgc=;
	b=shxcRNPbZp+iJVrpYL3yGBmiQpVsOXAEEeLj7o7X0Lxnu5bA3pO0Fqv+Ex+JA/ljenm5
	 5SOqnK3jhcGgCoqTbY61JYDDOYXSmo2alh9ktnnXQhNJZMCpiq/WzGPHR8sO8KbTmw69+
	 2BGCo9+9deapGAl53JU0hXtIuSztuzJzkYcfaI22EW+Uaq9uZb0cJNCPm7iEUEx7ZG5u3
	 XirWJv/Im5HlHUSH+qttoyO5K/ZtviGV4k+HdyG/yQYfUWjkgiWx/1eBejEeZusmvpWnv
	 YQPxX1Hd44vlH8lKSqbtbnwdYGhv16YaY/DHd0T00n74cJ9FGZ4pxB6bh8oyIIMogBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=twjNDaXc;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6749A606A322
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 10:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6749A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=twjNDaXc
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f138cc0a18so16615495ad.1
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 02:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796293066; x=1796897866; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CATtzRVXrCe9qsjxVyIOcIrh9Y8T835AiK7U1zhwRgc=;
        b=twjNDaXcIWK4snQWW23+4k4J8J2w/v+yfZs1BZSrRKKgsmobrweHbA4HQ6dvWdjb20
         hbqS2VJc+TBOKF00Um+QVYQ1oUxcX6OxulM6cfp9Kc4YSTve/E2erhRD+WUGEZ67sCBv
         /7iPCmxsfbbpS84c+Bw+aOH8oqfCaQk7ZfWERqh1WzSYB4ppUy5stR3i21QYk/tlnCyP
         DF0IwTJJv0upSFi6btmVUjKsjuK/WXshNxH/U9GrtEGHCVeKPbPd/8ibuV5lkiqGIcnT
         GqJy6ZoiXL3aeOFW/bgc/q5kcJnFEbuYpnx4jiZLN8LZdX0tP+/J5EwiwwcbutLCdjmX
         C0Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293066; x=1796897866;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CATtzRVXrCe9qsjxVyIOcIrh9Y8T835AiK7U1zhwRgc=;
        b=zvgiTTryN6PG4YCTqLp12qlk05J7c7YrWNlBtIHPl1Vxqyzyp/jH+pXlwV82o5iSKl
         OrNnibmewnGTMm2NvBxvt5CVnMWqBj0tQMd47MSXpYozezqNkLcXHzer8o9kuKDpZ4H4
         ElBrxrAzgzCZCRrQRlpkLbfa7M5QrKjR74gF3jrdhgJpBFBdt2uorLjZHDop5y+RTaRe
         C2yXgqIhMx8qRsHifKzMSCW9A4q0Sda348+/soCfpsc68IVYsUNqTir6smgnUbQDhnEJ
         mrWGoLBsyoiItZCpFSIGmwY6LyO8RuAr4TbRlgEKrf4Jje0BXJsXne/xpYZBPxmMOOGP
         A42A==
X-Forwarded-Encrypted: i=1; AL+hErHFwDytdqTcJ3SBCQ8zrG9eMVTZjXeDc2KYQaSXchFRqkPuev4WZg9CkIrPVnvzY6iOXJz0DR7WU0hZtJdspA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/ssi9dC995m5wT60KWhif2Sml+g1+QBkXw7hGb8tetAVz3+bYp
	K+5TzVmt4yVbOk1VSMduL7Uic2ZtEy+G/2FHH2Tdj/V/nVw9PVGOtW6R
X-Gm-Gg: AZFdTZdIcNz+NlRdeCpsYlXQNwRXTmBnZIoKlj0SB5X0wB2Lktlqwd9wLzhdI39hdSe
	6MLvx8gJW6HKeXf6zAUFeDcnmdjZYrOESDW9INid88wf6Lo1bBENWu2gy1J3BcV3CEsAfzqU5cl
	KwblyQOabzuIdnwhOTg8TC7zDHnMHdxzEAtBEQbRZqSQpIaXxHVms+M0sujxOoQcE89PyLtrgMi
	KQ1v4JJ/IkxsDE3ikJUDTXMZhjmAYv8Mf7wf/rYtEOAjqHuQAcGCHTV0dkAJ/Yq5aIR+lIIzdeq
	Ee/6oYric+Rse4Yt/YWHeE9AIz5TOfN8bCkB9wd2/kCDXjYtzAMWYkchN+gpNDg78VvOCPGNRyZ
	qmlwk+fRAw63C5dZN8F+5KmhnKUXX1kIcyORlHvuCS5Uaorgp+Pk5KZUjTlHThqNOAKIrhg2I4s
	JRzGTsYcBPDZNruWaKXAOEkcpI7l40c0p73moXxNInBD9WR3WrQkitNpIKUgGzylnVPCsgXWzdn
	W+IdM/dy6b3PpAHxFInP1cGucCDfuDX9vGqYKNeCGMnwp3n150ooRExJPFFGaTOX3zoRrC7tB2V
	imVMYP0vv0qp1EU2CZ0WRpBE+ZyPLRV86FgktLixoVY/dHhRXL/bZJGWfxNqFQ==
X-Received: by 2002:a17:903:246:b0:2f1:6ccb:e367 with SMTP id d9443c01a7336-2f1770a5fb1mr58430335ad.32.1796293065766;
        Thu, 03 Dec 2026 02:17:45 -0800 (PST)
Received: from nixos ([2409:8a28:ae4:7f20:10b0:cb52:60dc:3888])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee85466sm213607275ad.4.2026.12.03.02.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:17:45 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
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
	rust-for-linux@vger.kernel.org,
	Zixin Wang <w1355457260@gmail.com>
Subject: Re: [PATCH v3] rust: error: add KUnit tests for errno conversions
Date: Thu,  3 Dec 2026 10:17:24 +0000
Message-ID: <20261203101724.127839-1-w1355457260@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261125130930.288234-1-w1355457260@gmail.com>
References: <20261125120959.244175-1-w1355457260@gmail.com> <20261125130930.288234-1-w1355457260@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Miguel,

A friendly ping on this v3.  I kept name_reports_errno_name running in
both configurations, with cfg-gated assertions for the
CONFIG_SYMBOLIC_ERRNAME disabled case, as you suggested.  Both
configurations now run all six tests.

Is there anything else that needs to be changed?  If you have any
suggestions, please let me know.

Thanks,
Zixin
