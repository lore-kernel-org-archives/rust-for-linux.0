Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581287;
	b=U9a3wWYECDf9xznhDA0osN7OokhqgwKkUBYNyS0jFFpo/FuVAsHBJfz7ybGfhjter+C5
	 AnNf9E/7f2k+cdbAESJHfCrBNT8iGoWZ++SZdfhkhi1TQXWUy7+DXsNXMYualYFquanga
	 d0Bh6F0xJRNXa9E90NCNQCAxLWEg/dB2Y3byF9V1XLOungX3bxsHq7ueAhhuLsxRum3x3
	 ZfsH8pnu79BnTmiZQ5vP7aBEIiCAByPr0FArWWRy3jLVnS9YLpZt/M2eCwgB2zwZIHMLQ
	 HU8+uBzaWUqU6MI6MNKCTxC7ySyGbl7ZAF29Jw35da0H8S6KseHk7ICYtX+sBmt0Tig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581287;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0vzvQeCTPb2JH22SfO+wd4I/X0Hh0khQp/kagmzV1zc=;
	b=d07FXEcM094g7TGGSWOtsUg+hXTEAxVWMMW1ygexTdUOjGA34cRVtky38CD/PRmaCo71
	 FnjEzBuikTXVleh8RxgB3NHaoZB+R8uNb0KQbJagGcBsnUJ+aH5PnO5MYbpku5ufXiGEw
	 0D12ISGxFmRAXzlJNu6dnit6AW9GiLUfj7dfcCXug/w+yUydz/3mhv/fBa1D85fCZWNmE
	 nElotvpRIlzwZLY+5Td6QlFTbSvph/hpQ5OVpGVLolUOO/QXav7iPMzM6NdHWSE5SpcHE
	 Euc3cR5ZpvmFmkLamv5XcS6rIgA7U9MJllzp05YRiVymFehTxcPjXfkQfsh08VycrWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=vGAfXE9S;
	arc=none smtp.remote-ip=203.205.221.202
Received: from out203-205-221-202.mail.qq.com (out203-205-221-202.mail.qq.com [203.205.221.202])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B6E606A32D;
	Fri, 18 Dec 2026 08:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2B6E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=vGAfXE9S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797581283; bh=0vzvQeCTPb2JH22SfO+wd4I/X0Hh0khQp/kagmzV1zc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vGAfXE9SNqp0vK3twzv+qKN6cyI35g8+1UKOKN0gyqC7E2437TLDbBRD4p39/lPpY
	 8iQXS99mDgIyrG3ke/HYDIs6teBMnshHU3ljT825ySG7WpcAy0xN9GjZsfp0dpFhbI
	 GkikNl6bCYzRlN/QT8PMITAQcRz20wRHmXJuSRRA=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 20035C30; Fri, 18 Dec 2026 16:08:00 +0800
X-QQ-mid: xmsmtpt1797581280t2a7rbx9z
Message-ID: <tencent_946C7722DB5D453A97C5465EBA8903974205@qq.com>
X-QQ-XMAILINFO: OIJV+wUmQOUA9yg1BCisIOsjWxfKyqUFoUhqtuWNnkag43MLA82HL/7Yt3CGhK
	 MU4AVE+m4dVpsgqIVSKgfYnPNWVcQa+hWOCgj9vwNu7BiPr78gUlpZ5IyDmZotrk7/O1duIc1cjh
	 APGj6DF8QrJ626zu3Mz58yGuXEHz7Ra9kziukD+g+jGdWZkUA4SujB6zvU9ITTWKUfTGb6ddSY6j
	 mfif0cQ6VNh4tsVkJKdA2a5/ON3tD90pRslxy2dfRqeMCij4PrRysc5gu5++dUcTo2mBGoPewuzQ
	 S/Uk+eJwbmL1VcKGm1ZjAibLaNJaHyyEW4pxRxcR5XA7/ynu0mn9Cl/6GYa52Fp7y8EHqb3PC4Kz
	 4OtBLhODqf2sa8U0fnCVsukc9WULcRpTr8SWoddgpsyEwK6yVysgnB+kZ+iEeoNg/UHsxNzWnIM8
	 tAddNRfnRgBfmo/4a5bxzcELbZ5uhK9k0VXnwt0aE2ED4xk9Zmk2S2jeDIAiKitzKuZkY8rwtUvF
	 9ckNt9J9Os/6dS1BFzUHDG6jwMOHDrgzgvemzFIPfFvuqcqMfSviej89xoW+39/LBlCfN3nZ3Flv
	 caFLdLdNjbFNO3OFryVkJweVBMj1h93Nomv6x2mezNIUxL8F3DFKIQd75JurkQonJJ4efAY0kGTz
	 nNTdBsx93d2UzGLNilzGiLeGM89WsKGluvXAnCcc/6FY7bP0qoc6Tppae8rCNv+Z0/RIs6KlB8+4
	 V9NLKZWpHv2gpHfBQdfg/pztkIZLkFdYzJLRv1T+VDm+OCy0V0y35tNZSlc71Z3y+GRhHGJnGNRI
	 ANfRU1h7vC+C4qXcMx9G0Qk3cIQxHAX9E3HKZt8nqevizrju5K/ktms8Tp+dgRQZdo2CXGWiIHPl
	 fy1TQE0YYcFLnBVnBRDt1WNtqEmb8PVHzBX+P7uJ1NIIygPkVi2v5G03J8IgqFRE7J4wypWB/SEG
	 kijBepPAl1Z2McDyaCEV6tALZfRTbulGixpqLCicihev5lFaKw6lvcN4ys05olMn0H+2UbOdFL6u
	 pP8yY2kZHPOHOcmer2SWZRAOYtuc75h/hLyuO+M6V1U0GkpHntNpUu+BJh2lcc72gKYJkarJHy1M
	 cRPlXi7wY2TpvU1TYiutIJloLWTA==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Shuai Liu <847807867@qq.com>
To: Kerem KIRMACI <kerem300yt@gmail.com>
Cc: Igor Korotin <igor.korotin@linux.dev>,
	Miguel Ojeda <ojeda@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	847807867@qq.com
Subject: Re: [PATCH] rust: i2c: mark trivial I2cClient and Registration wrappers as inline
Date: Fri, 18 Dec 2026 16:08:00 +0800
X-OQ-MSGID: <20261218080800.177509-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217081954.312274-1-kerem300yt@gmail.com>
References: <20261217081954.312274-1-kerem300yt@gmail.com>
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

Hi Kerem,

Verified the three symbol-backed hunks (inc_ref/dec_ref/drop) apply
cleanly and are consistent with the I2cAdapter impls above. Two
comments:

1. `#[inline]` on `AsRef::as_ref` is a no-op for symbol emission: the
impl is generic over `Ctx`, so the body is already available to
downstream crates via rmeta and no standalone symbol is emitted
regardless -- it also doesn't appear in your nm list. I'd either drop
that hunk or justify it explicitly as consistency-only.

2. The same wrappers in platform.rs, auxiliary.rs, usb.rs, pci.rs,
serdev.rs, device.rs, task.rs etc. are still non-#[inline]; might be
worth tracking in issue #1145 so the sweep doesn't stall here.

With hunk 3 (as_ref) resolved, feel free to add:

Reviewed-by: Shuai Liu <847807867@qq.com>

Best regards,
Shuai Liu

