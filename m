Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714992;
	b=1Nb7Crx/MnSAz29nOugVLEjcIaXCrlx16b6+5ea3y1lzYh4G+9wDGILe5DAr+xqMiFmK
	 /2/eeoVTBV8v/YyB8WbuOOCFWX2oqUMCvHma6BieZ3jZfDXkNV0iwAJkQ/rxu4W6XKPOa
	 yGbesxVz76C+L12T0lEEP/6cvcyUX9MMg+ic52Qo6bYViKsRNSpJlSTGPl23PGGMYTycI
	 pGpVvm72JlkAstDPQSLkhTuLbUtYMIFhPnZ8eEUd+7R2592BoxmqgJyBEfCQM6bSlA6p+
	 tXN5K1bepbVcXOv2au32l2XA3IIUqHD15c/aTPRb7MqQIgwHH7vSvNYSOyzNuvnkOxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ty4FmoDIeS4yc8PMOcZcu16EPkYGvHKI7pQ9ywTgtCo=;
	b=mpWtTsBWPiQK3q7sPpEvmS0+0CdwWKgUSBnbnrPuCgAtzInzu5SUAd8VbRhJMN8xR8Hy
	 W7W3iyyJEIjXjVS/3W/zIWpOlQDcT7JBrgWkXpCFWU7k2H9SygdWHk4Nbi9jhR2NBTURV
	 nO1o8UkkWNe4wNXLfY2TBz/dPWQDD2DlfpFbpNcGztNeOc4kzz6T1fn9n4bGM9EXn1rrU
	 ka+FNYTeOIHSM7hfR6MutgAsy8slcwkJzjyFgEbuM3fddZCY1R17jSlZD/ijbAQ6zq/Ns
	 K84f59U+ycra8noXniWS2J5UtDPnM0FAaR2y6WMJqqffzZrfifsI+LwXB+R18yJ7nsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4Tc7H4M;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A143F606A32F
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 07:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A143F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4Tc7H4M
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so2019122a12.0
        for <rust-for-linux@vger.kernel.org>; Mon, 07 Dec 2026 23:29:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796714991; x=1797319791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ty4FmoDIeS4yc8PMOcZcu16EPkYGvHKI7pQ9ywTgtCo=;
        b=y4Tc7H4Mt9wfWfpS4h/yFgnzbTyL44bDeB68ffIvaqKLNBy5g5qbT5GdMKcKSBl41X
         HDp837SYlZ9ELgcnL76/ZtsCDMqKE0G55rRdnti2ar8Rh6ROeOvKURJukMeEC4yLe/K/
         M5knQ1NW0UgrcloC6nBKRs8k4q9V40wv/TRT6SJrEVIOgGZDja9Pe5Vj4iTWMuUUCOfb
         RsJaTzKDBH2cw2Kbk7FhApeGFptUYIGOt+S2lRI+o1E/3G7QblsJz6LEqht70Fa/ouc/
         zD+dLS22l7DapUgxk/iGZPGsHsnKYwfhx4vexITCc0cbgSzkYro1IyEaGxEFtytrBePo
         YBNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714991; x=1797319791;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ty4FmoDIeS4yc8PMOcZcu16EPkYGvHKI7pQ9ywTgtCo=;
        b=zkoYXBfJn1vtacPLqXe+hPpHSQFgw5ujUvdXt+LmilI5p1mMVIU5aDElBfxn0tn1Rf
         P95or5PZjIHHo+ZRcMPxZRYYU+rEuwGYzG2n648GxD0IEC4cci1pu87pgelDRlvoSbZw
         DWhrmqhEPX7DgLJi9b/xMSYacTJ5IXSnz+dC8NJboeyMj0SXI7d2NSXhIT3PZ62TCHzX
         lZT7s0a6w1WXGP9gkuRX7hc7IuUEwRf22JNtV/GDu20sbXAyYoigA3vK8kRbXKNEiaAq
         P8lxQJmVIAa7KwT/Auud5b+7dnhn2MJJYwF0b11otOYFgcO5KBhsNEo9tqdCmaWCP4Mk
         YzYQ==
X-Forwarded-Encrypted: i=1; AL+hErHj8Ax6dXnm1Qmd+86qXfy0d4l2jbKzTeeI1l9ABAo+flpZZlj+BFlaKPS2wyk2MweB+c4buoNmw7iWASx4XA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGmRpXFH4+PeBHvQiWCoomEjkSbH04CBXE06wereHByXxIQk9OX
	ROHPzrVnOsB/ByX1AtvaXj8uL+OVMWFlGqgQtF/F1dqNdsmoJGp9VNycARLo5zNV
X-Gm-Gg: AZFdTZcrBWC2DTdxXu2bLiYGMKGa66akdpbXMDZw7OpuWmt7vZp9cn39w0UceYTRNwD
	r8y7D6kkB8FbbWTnE0cp/M3u4GYYyGE6N1BtezZk8whGdrLD7n9eQtIjrmnVtUA15OBMj9FMdEn
	G6cCY+Yb84K4ZfZ/2rL1PggtE5SD/BbqUPvVvy3YiZbpwfpb7K+Bh07+rKc1FjU6HMvebKvu7CT
	hv1YF9/wh+5b+4lTpx/oJk/MwXNTemJhyRR3ajevdX/ynGQnBZCz+TjWYsCXK0MjuOnnq4YPRed
	9GZhLfq4qZXjjeCycYaY6EzOwxOrqBlEVm3+EDElafFyL6fxYT56Eidv/xzzC6b3bo07Zd2Cc4E
	QC6hnNYOKwbe4GxxcRR5PDj+ANMm85O/4ODcRBXuja9d1A1Bzql/HMUMGSjNU040EVbMxVpXjDu
	OQMM6DjuHK6yRIayWQQ5U524jt5Ky+EIeVqLIQ7BwyLDmKuVW04c1sYLGr4Nva8YGv2znuNHGOY
	6ro2McuKS4c2S2WTpn+IJZkkAp6rCa9LLQRduXaP+gqBE2I4solXpjBGfPXtU9H/uDRN+IrXoqR
	ySJ6duCulsgHQt4bkiplYe7w8ir8uXKI
X-Received: by 2002:a17:90b:4987:b0:3b5:cf2c:be2 with SMTP id 98e67ed59e1d1-3b5e0622dc2mr10905844a91.28.1796714990807;
        Mon, 07 Dec 2026 23:29:50 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f8322dcsm1086978a91.2.2026.12.07.23.29.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:29:50 -0800 (PST)
From: Shuoqi Yu <yusq77@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: Michal Wilczynski <m.wilczynski@samsung.com>,
	rust-for-linux@vger.kernel.org,
	linux-pwm@vger.kernel.org
Subject: Re: [PATCH] rust: pwm: remove unsound Device::chip helper
Date: Tue,  8 Dec 2026 15:29:20 +0800
Message-ID: <20261208072920.7600-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CANiq72=2wOWxjnvhMFR=e-cg4POq38R50S9atH9fuSBWw6j3MA@mail.gmail.com>
References: <20261203104241.101453-1-yusq77@gmail.com> <CANiq72=2wOWxjnvhMFR=e-cg4POq38R50S9atH9fuSBWw6j3MA@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit

Hi Miguel,

Franklin-Qi was my GitHub nickname, not my real name; the hyphen is
not part of a legal name. My real name is Shuoqi Yu, and I will use
that in Signed-off-by from now on.

v2 of this patch (same thread) already uses:

  Signed-off-by: Shuoqi Yu <yusq77@gmail.com>

Thanks for checking.

Shuoqi Yu
