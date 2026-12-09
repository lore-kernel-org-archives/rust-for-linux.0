Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825302;
	b=Dob98eG+DmMgsWDxZY2Gv6jWTLDghSkmTlS+curj0nSRs82uB94a0mfiDxuesqBw3e10
	 orRGzhnkfPvmBroKTVnFcqS28cq4iBDS/wwTc5Ns6mtD58/4kaY3eN7s+/GoPjyQduUep
	 6yiyFK9piecJ7a2VefKeNp2fXPZCucko0WA74au41vU4vVN3a4/4HMODAG0KVicnYrewO
	 Dz2kwYPdKCJYUAqKkN3kFNzlTqUYrBS7gnZlGoKH+MqqXhzC7AL0F5gI5OzCwQUjyWScK
	 uxI/VjZbTTjTkCcBmmvD0mTvYvKzvFL/SLgR47hsNDRep8u25LdUHakW2N+ux7vkC9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=UJhh5CwK6pmGQrw2aetfsU3M9PQ32fDsB3oJUqwBudk=;
	b=nZUSifQwwC/hPI8Jk8Vge0WwjkRMLNMOf9bd2JI9DtJDlulblb92KGrbcBjUsGlBQB8z
	 ebaHyOf4glOyVEUm+rFjx/Ecv64bUXx3uwj5O50IQH0Tyj1szad79iCObwE6rK9pnCsx9
	 bpisZQcmcyRLJej9EuPTicNnxKw9dU9vY4vPNVcz+oa3UczzcXEjmWjOHuUNintvRhEDT
	 1bycuA6hpRu95+i6a3BIFRVZFk3HydGOWMel62NUlzIdW4UW0zTcTCU93hTN1N+Mg74if
	 90S6OKnCf8sG3vc5c6ERC3zHK5DlGK/JhbUuEuEY+SL+MBIDb3Qoo1/3XEr8Zh9I4vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Nhx2gZQU;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA248606A338
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 14:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA248606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Nhx2gZQU
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a3c08d6928so1358791c88.0
        for <rust-for-linux@vger.kernel.org>; Wed, 09 Dec 2026 06:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796825301; x=1797430101; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UJhh5CwK6pmGQrw2aetfsU3M9PQ32fDsB3oJUqwBudk=;
        b=Nhx2gZQUFcgGZfQ5sbYa/ZeVAYWyxNQkPQUu9CN2pruUkzdqwaF0JACzViEr9Jagpd
         pEu1ficYzOzN668iOR0ydaLfrguQUQ6C/EtREf171IsMmSHtn1nRnwyKYNbD/MhpHR7Z
         AzfLx78fNTeAeu/xjU19i6rk0zdQi0qgCwILcjiZ320YnViLiXbazZ5Kb4GyOnHx0iEX
         65tmQzONAqcb5t/q1U7P7vqvhTyuXNw8Z94ILeTTlSBlyHW/Ho23E0KPYhNQtCOFW6s1
         JM9L/jdwnNVqdnP/yFNVVHDWTzc5kTckqvSSnmi3t6EsmVf3cnW8TgXU/J7Oi+LFvY5d
         ns1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825301; x=1797430101;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UJhh5CwK6pmGQrw2aetfsU3M9PQ32fDsB3oJUqwBudk=;
        b=JKctxoncDBKW8LyzNpq1F46UZxrGU00b+2P2rQPdtvlN1VGnzyiKiexLMNG1+hkNrX
         nL8nk8OvRN2bQoSM1fb9afH2qLJCX3pffGbAnin+Se5mJ9o5NbTQeovZp4uA4q9V4HQx
         DZwbVUMn1KSX6s7GTZ/aipu2UXNyes/uiZdXfTRHlYgWuDcqIbH7dJ0jc+t/WYSAhain
         dkykTl9lccKCoyoGUBpWCjTHJE/9OCGZC1aQCVgxYHZEqEoeZqwRItaryZtRqFUdP5GZ
         vazo666c5Q8hMeI4m5InD9Y9mJ/Dt9AbWr9yYXIO6rGsfSqwNES7opc2AERUBLxmP31B
         V4QQ==
X-Forwarded-Encrypted: i=1; AL+hErGwszZGL4DZr4LR1rR0N/iwcxpBAYGAgCHehkrsH6WmPyNfwxrOn2+B5mTsMt3mxRoa0xrTHS2u4XCLWzb0hg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHrZfDwz/xt7gaCCggYNpp1FRGL577kA/YmxQBapVx1MiImN9HB
	djBnIjV2yRXOYhWORJyyrnDlfyKF1m8lDw+UIhFbAzu9WAL8V4FhQsB5s9Ob994lPzc=
X-Gm-Gg: AZFdTZekdD6RvlGc41X6l8zvMCSh+s+VJ8Uo/rTkZp/V3nCejH680tCXHIbh9QDpMxJ
	e0mZaGdCUEn/XvpVkeiVo05C7FOxxhr8AZG0cjivnzL1R2lwWiXE4H3Lyaq3UwZez8f3u72q4w1
	Odk26okbLS6xWf+8ZIyXxsW+zsEO9wqyLdz1hfmvNF7inUydiZLC/bVZnkMqvm4MXxRpoGJm1AJ
	5dqtHdQrRE+/YgZVkXd2fa7fnXmlA/ZJazGfDI4m+vkqFER0I20XpZ7WvRKh6uFGX6+hJ1MbJoP
	azDpefirYE4aoDGYf8eMZbHEbHO8uOs0MmVYwVOSxqrmsYLJJOHxoVqJsN6x/4PQrvmOgvfA44V
	gA9TqZnpH7iQeS6qNGC69covtbhOW63zKWP7tnRmK6NG5VxS5l5CVQ9P410vM5mXkjM/If6jCwe
	/0XuRYAblQZDj9oNYnqMFEgokRUUW61w2oId8cFrM3MbmtBvjBXkTtZWcVv6RcZciLiq7rlXvaD
	lgHWdseKte1QN4dNLDj0AqYIaNAqqMIAfcAIp1p1ze1KqSeUExSRMeg490JgdZRB+T6v8R2zuL2
	oHCn+Dv6g0wW6HUYDDe3uut2fkSMx02tORBuPtUgGjk4DPZozmN4U7v3IIBCdhtZmE2N80jJ4Xu
	dzoonvo/uvkmEthbNbfObqFXQhBCS8w43YgDjSOHWJ+1S7m5V
X-Received: by 2002:a05:693c:4144:10b0:387:2ecc:c5bc with SMTP id 5a478bee46e88-389bc6667c2mr2874950eec.41.1796825300663;
        Wed, 09 Dec 2026 06:08:20 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm10142834eec.17.2026.12.09.06.08.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:08:20 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Andreas Hindborg <a.hindborg@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Akari Tsuyukusa <akkun11.open@gmail.com>
Cc: linux-block@vger.kernel.org, rust-for-linux@vger.kernel.org
In-Reply-To: <20261209122150.62736-1-akkun11.open@gmail.com>
References: <20261209122150.62736-1-akkun11.open@gmail.com>
Subject: Re: [PATCH] rnull: Add license header to Makefile
Message-Id: <179682529985.9295.18014185307804419852.b4-ty@b4>
Date: Wed, 09 Dec 2026 07:08:19 -0700
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Wed, 09 Dec 2026 21:21:50 +0900, Akari Tsuyukusa wrote:
> Commit edd8650691c3 ("rnull: move driver to separate directory") split
> the rnull driver into its own directory, but the license header in the
> Makefile was forgotten, leaving an empty first line.
> 
> Add the GPL-2.0 license header inherited from drivers/block/Makefile.
> 
> 
> [...]

Applied, thanks!

[1/1] rnull: Add license header to Makefile
      commit: 4fdf834ac7d24d6f10d3622ab8fd4b1020fca2fa

Best regards,
-- 
Jens Axboe



