Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894394;
	b=Z6CPiXfQkqJypaRZIyEbHhyJ7emr3HJRHIOuInUoMS36HJSVMNr1AaWoOD3NftptbEEJ
	 75eA8J5yZMkXucRC71LHwJ9QbymFfzxnigqpzH8qkG7gbMpP39uUWxou5TRSIG5ISFBS8
	 iMGsrUOThrNi2F71oQppGcmYG0iIal5Hrf4Q4Gh4b9KPciFXA4Ofs8zdVC7sz6GVK9kC7
	 b2Y3TCw2wF69I1Ei6Nr+tHU6gdSgxlpk5ri9OWijD6uYOnE25jEKV9y0wwdLjQi6xhXjK
	 2ERsAJ3yN58CQImYHmfnayWJCnk18Xa2hoIgYeTrhcqhBusSf50IBcbRpaMF/i5AiLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894394;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=J1oLqWb2Eqp3jHZctcHtlMGK5GxoTP6mmo2iVfrX04Y=;
	b=wwz/oh1+F3mTMaJVSe8chCw7dMlQi8vfa3XvUpX8mZBQXiy6j4xUmMjUrTRiZh/H8y+R
	 RkGIzPQLNi/Wv63BVGq3Yp7Zen0VyQmf/Af5BtJxK3KOyKVPGe05ccvP9XG8YsPnuoWHr
	 jKpAhcFDjth6H4IxL5H85LEJ7umQ3/rdXCLbBBHf2Y/+Kd7tgBRAAd//1DhAJlCHMoBu9
	 GMiRRwLCjPg7yWoQ2VZUbbfGEoENY5V+IRdJMUSPjksg2kAx26Gr7f0Iue5i81PuQReMN
	 9eu9ljR0mus8XKBYBgAtUcnkxzh2IwffHCq0OPuBRmoxNEhOt4LOtky4ITNKV1ldiIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=MipVAG2x;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=tGXhLRPJ;
	arc=none smtp.remote-ip=23.251.234.4
Received: from e234-4.smtp-out.ap-northeast-1.amazonses.com (e234-4.smtp-out.ap-northeast-1.amazonses.com [23.251.234.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE25F606A31A
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 09:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE25F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=MipVAG2x;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=tGXhLRPJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796894392;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=J1oLqWb2Eqp3jHZctcHtlMGK5GxoTP6mmo2iVfrX04Y=;
	b=MipVAG2xBTh1ZftFzBmki+fZpOA2Zyq3gNYz8rpdCTlrEpYJZylRju+a5yLR9ypS
	ofDyskj5ObOuUhPVecvsmVYIhgw+3n/yvz+I9IKNBbvomYKm9qTipk3NcLBHFIqICMk
	h0sMfERaFHq80cOlx0Y6yznfz25Vy6iznIY9ZQLbiv3JKerwie5VbdFwPwXJzaAg9m6
	8EvQwwY4LySCj/XmXQA4Sr1qbnFh1LbnlF3fqA9+6Kg+Ly05IertVSaLQQAizPE4dih
	eSIo/gh8+PmJqc7bgKBvH+m5aSc9ZX/CNcznjq4Swz33uJ+gkyMoPY/L7HR5RFyIzud
	v5TjrLbE6w==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796894392;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=J1oLqWb2Eqp3jHZctcHtlMGK5GxoTP6mmo2iVfrX04Y=;
	b=tGXhLRPJCfK/mt0ZHH9cIM7P5tBlwP1lm4ORScVSa3icPGtf6l+InxZbH1PwSLVf
	mVM1K0C1WI/RdBtHjW+FnAeul9fJcnD+b1XFERI6LNlksl1mT8ouu1N+6fdcQc6PAnm
	zFSAWhNGKgjWCLN+PRPdodbEkr0lT7yk3k6HdQWE=
From: Customer Care <care@chinamailservice.com>
To: rust-for-linux@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8C=E2=80=8D?=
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
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f408145-27338537-904e-4948-a66e-d1f91a8ccfca-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:19:52 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.4

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8D=E2=80=8D
