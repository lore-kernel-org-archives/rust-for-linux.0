Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798389936;
	b=Bn7Outxix42IeqqNsZk1Jxl98Zic9MQwZzgCotK5JOtVYiOuSAK3yx8GqjPOz+6SJWrk
	 24J9JaEXcHzmEA4+7SpryUGavG+o5GROVkhB34pIeas9sHCS+dluDKZMVALx7CNuhR3AG
	 4oGE117g5ZGdP+WHJZ1CwzuzrRizZIOleKlV72tlokZZ2xLnLMlpnlNPkfrq+Wtljfd4Y
	 gRsY0sH+gGPNFAl9MuDplNTdKEJztrm5e2t+P2bogGFDjwiB/TNT2vpLWNF+8jji1sC4M
	 m/F/LXoe782L6k+XbpaVeniR8JLfBhWO+Zm8sXNw7Ogpw+18mDRA3EoQ7YnLQ12hImQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798389936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S5OHZScFHKST/jCLsDYfgT0sZ5UzNSxph5KLtjnc+ng=;
	b=L0oDoNj9x9di0KTsP4VErdAN7t+euLkwG/EuhmYhsyuBfJ9BeanZNjLzgzCS8W0TpY1W
	 oYHOuvdLJHsUphGmXOMoBOhQ0NuHy5BfciBMJ/BuCVoKqVh1tg4sACeMM25xhZ+yMa/AT
	 wblxbHy3CMFQ70EVullPGKmheNIvGp1S6DVWbDDdxPfe+GDQwcq1kqejCcZF6Pikg2SpJ
	 YIxraZffGdk38P7MoYVDCPdpCeHkzQj4H8de7mz9JXzm6Jy6cpZm5APGSgPFmh8XxA6Kq
	 8Dnjdt+EoYywttg14r4LRy+MwQ69n+lKJVOdSp6p0rnKCm0NeMXo82rrGcqgcAWl/ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bSCG3Ph9;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5A5606A31F
	for <rust-for-linux@vger.kernel.org>; Sun, 27 Dec 2026 16:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B5A5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bSCG3Ph9
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-56026665960so72304451cf.2
        for <rust-for-linux@vger.kernel.org>; Sun, 27 Dec 2026 08:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798389935; x=1798994735; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S5OHZScFHKST/jCLsDYfgT0sZ5UzNSxph5KLtjnc+ng=;
        b=bSCG3Ph9NVc9S5K71kchJboPO3IiBmYRrVKqwu1ekd/BPQxLRRp9Eo0+vzzgqHZ2S9
         krj9EftYt5AZ07Zk6zxR7wtmWa6sd1lDrLD/UUZBFg4jhGITp6he+JCAXu2ubRBkFkhM
         tMkrl0Q4rg46vNQs/Enc60EBBdy0quQ7F55sIELMNS2FtHGBvt0lHFA9Evajt+XP/D50
         2XgMd5Hm8kI/5epWLA3kNVtwS8S9MiDtvKpS+IkodGUBhz21dfgm9ubKyxp8jv9Suvfu
         SFImPHjs0Yt9oROJMvTZCtEG8BsRie5ZAAKFO0s2IpxW7ovf1WCDJx1rqo3q6wuwqP2q
         JV7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798389935; x=1798994735;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S5OHZScFHKST/jCLsDYfgT0sZ5UzNSxph5KLtjnc+ng=;
        b=aUaRPNWqsABeUQnl9Y1xK3AYrWWB+f6a2Jra1sbwgwAaSGccguChNl8kpnQwdCZLBO
         VGxtp0/dwAEscUKal3V+TqHZmFYeu+A5RTqr5pbPFCNAlW/t19ocnRP6v436OFs/x6VI
         HXD+a7SAvHwMohY5zcSOQBH0NFJPKA/Ben/fkZWOma5SLt39Nd0jeCbZGMX2KF9yi0QM
         3bA1VhxWQDcAAkQRHe2mtTHm4KQPlAJqxrX+8zH391Ie6gRCUwgw8E/Q8UI1vcr/vJuO
         TF5o9nzNZQCOlqMnF7P3iRz6gDwsyIdi32wH70tz7izXXgj+GVA0jP24PwymWm12EzOQ
         DLCg==
X-Forwarded-Encrypted: i=1; AL+hErEYxz2HWld/wygcCK31uIdn6eiFcTbdBt7XKupju45yYz5XTf0haMTGfIeL1rPEP0M7nujNxc2WQy0+wy250Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFmDLIlxvV6LXC/QDgnAHNYs8ZTQrYXGwF5FiddUiHBXD7O2X6k
	kyZY/nugzehIdYP2RiTaVxiH2/kdTrjpFJ1kmQxRkREozv9d665DRUim
X-Gm-Gg: AZFdTZc3Vz+uzyWqNiLbHiqPNWZamMDwVt6hAzh89kkKl/7inlvnQKpULl82UpyLR7V
	soL00d7jBI/7XVgdluhNRaXriDs2GcPKTZJjsmlRn8DxLpeWFg5YiwfOAKC0QYNoiNikNbAvAPe
	rXtKRuO9sX/kzcHlmSVHX8LVb6vBhRtNf6bvFZavV6+eTdLuQYygXl0zN5VzfGNZ5/Y0strw+Dm
	RaH1D0E7b+Ih6GfTQVVI2/Q4NMCczpN9MuLekKA4G9R5C68zjf+XZhMOgK/NtGhizUOLxYp8NEB
	8yWIJ3qlMe1UTXYw8OCCNol+OWWgD7HEVnnBYZUUHAhJBZ+YCTeXEXhHTTf07oyKUlvklejMQhP
	j8v4B8L8p78uNJtOCWu7hAKUHs2b2ChXYexED20PWoJaAd2ZM9+ybFG8wtRJStASzGB4W5LPPh7
	70ksSt5tzx0XEXCtLOizndY7wsl5WvRKDHHhN6Q/gK+9uU1kTGzXqowkoBvXy+8TH7QAwm++AVW
	glnXbI7oRd+CwTjlhCwTfFGJ/kVkUsTVGKQG86pf/v1jbLjgTOUqA2qydi1weqoDfDbiwkx5kKr
	gxxnF23neAJ5hJxxnGqPIj4WqK5UCm+D1TPLfN6B5ciDnD76f65PYJmKlGB0QFUS4nzXVOQ=
X-Received: by 2002:a05:622a:494:b0:560:80b8:495e with SMTP id d75a77b69052e-5608f504947mr331801121cf.59.1798389935034;
        Sun, 27 Dec 2026 08:45:35 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5623925cf65sm15030181cf.8.2026.12.27.08.45.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:45:34 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: git@younes.io
Cc: a.hindborg@kernel.org,
	leitao@debian.org,
	ojeda@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Subject: Re: [PATCH v3] rust: configfs: fix object initialization cleanup
Date: Sun, 27 Dec 2026 11:43:51 -0500
Message-ID: <20261227164351.2860388-1-georgeandrout13@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260818-fix-rust-configfs-registration-state-v1-v3-1-28b5cbfe0a72@younes.io>
References: <20260818-fix-rust-configfs-registration-state-v1-v3-1-28b5cbfe0a72@younes.io>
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

Hi Younes,

I independently reproduced the duplicate subsystem registration issue
on v7.4-rc7 using a safe Rust module, which resulted in a KASAN
null-ptr-deref in configfs_unregister_subsystem().

With your v3 patch applied, duplicate registration correctly returns
-EEXIST. I also verified successful module removal and reloading,
without any KASAN errors.

Tested-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>

Thanks,
Georgios
